# Under the hood

## Rebuilding it

Neither the ROM nor the disk is distributed. Put the cartridge in <code>quinpl.rom</code> (262,144 bytes, sha1 c82c6e05...; Quinpl (1988)(Bit2)(JP)[!][GoodMSX]) and the disk in <code>disk/quinpl.dsk</code> (737,280 bytes, sha1 b96445ff...; [MSX2+ Enhanced]). <code>make verify</code> reassembles the cartridge's 16 banks and gives the same ROM byte by byte; <code>make disco-verify</code> reassembles the disk's 24 modules and rebuilds the .dsk byte by byte. You need pasmo, z80dasm, make and Python 3. <code>make test</code> checks it all.

## The cartridge

A 256 KB MegaROM with the 8 KB ASCII mapper, but only 128 KB distinct: banks 8-15 repeat 0-7 and 24-31 repeat 16-23. The listing covers the 16 distinct ones: 29,367 bytes of code and 101,705 of named data, not one unexplained; 1,860 labels and 40.0% of the instructions commented.

## The disk

It has no file system to speak of (the directory only has deleted entries): sector 0 boots and reads sector 1, the loader, which passes the protection, reads the game's 32 sectors into page 1 RAM and juego_8000's 8, and jumps to 0x4010. From there, everything is read when needed: the game or the bosses (16 sectors at 0x8500), the music (12 at 0xA400), the pictures (112 each). <code>tools/disco_mapa.py</code> gives every sector an owner: 0 without one. The 24 code modules, 42.3% commented and 0 unnamed data blocks.

## The protection

The loader reads sector 0x0E through the BDOS with its own error handler (DISKVE): the sector must give a data error or sector not found, and what was read must add up to 0x0A or contain &ldquo;HPR-0006&rdquo; at +0xF0 (cargador:8131, 0x817A). This dump passes.

## The checks

Nothing shown is a screenshot: the cartridge and the disk run in our own emulator (<code>tools/quinpl_run.py</code>, <code>tools/disco_run.py</code>, on z80run and a V9938) and the VRAM is photographed. And it is checked against openMSX:

- **Music**: 26 songs of the cartridge and 32 pieces of the disk, PSG and OPLL registers frame by frame, 0 different.
- **SCREEN 12 pictures**: the four of the intro, 0 different bytes.
- **Demos**: the player's position at every step, the same in all four (but for one dot in the first step of two). The closing fade lasts about 33 frames longer in openMSX: our emulator does not wait for the VDP. The screen VRAM, the same.
- **Boss rooms**: the VRAM of 10 and 52, the same but for the clock digits (the moment of the dump).

## The tools

- <code>tools/bancos.py</code>, <code>tools/disco.py</code>: tracing; <code>tools/mkasm.py</code>: the listings; <code>tools/anota.py</code> and <code>tools/anota_disco.py</code>: the notes.
- <code>tools/notas_disco.py</code>: carries the cartridge's notes to the disk where the code is the same, only if the operands match.
- <code>tools/fases.py</code>, <code>tools/gif_juego.py</code>, <code>tools/sprites.py</code>, <code>tools/imagenes_disco.py</code>: the pictures.
- <code>tools/musica.py</code>, <code>tools/musica_disco.py</code>, <code>tools/coteja_musica.py</code>: the music.
- <code>tools/textos.py</code>, <code>tools/tabla_rom_disco.py</code>, <code>tools/gryzor.py</code>.
