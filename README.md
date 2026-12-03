# Quinpl - commented disassembly (cartridge and disk)

*(Tambien [en castellano](README.es.md).)*

The commented disassembly of **Quinpl** (クインプル, Bit2, 1988) for the MSX2: the cartridge (a 256 KB MegaROM with an
8 KB ASCII mapper, 128 KB distinct) and the MSX2+ disk, both in one repository.

- `src/quinpl_b00.asm` ... `b17.asm`: the 16 distinct banks, commented, which reassemble the ROM byte by byte
  (`make verify`). Every byte explained: 29,367 bytes of code and 101,705 of data, 40.0% of the instructions
  commented, no routine below 10%.
- `src/disco/`: the disk's 24 modules, which rebuild the .dsk byte by byte (`make disco-verify`), 42.3% commented,
  no sector without an owner.
- The 52 stages built by the game; the demos and the bosses in GIF; the 13 songs in PSG and MSX-MUSIC, and the
  disk's, identical to openMSX; the SCREEN 12 pictures; every text translated; the sprites with who uses them; the
  routine by routine table between cartridge and disk; and what they keep inside (Nyancle, Gryzor).

The website: **https://antxiko.github.io/Quinpl-disassembly/**

## Rebuilding it

Neither the ROM nor the disk is distributed. Put your cartridge in the root as `quinpl.rom` (sha1 `c82c6e05...`) and
the disk in `disk/quinpl.dsk` (sha1 `b96445ff...`), and run `make`. The details, in
[UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Bit2 and its rights holders. The licence in `LICENSE` covers only the tools, the comments, the
analysis and the documentation in this repository. See [LEGAL-NOTICE](LEGAL-NOTICE.md).
