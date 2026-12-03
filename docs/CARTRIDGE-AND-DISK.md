# Cartridge and disk

Quinpl came out on cartridge (a 256 KB MegaROM with an 8 KB ASCII mapper, 128 KB distinct) and on disk for the MSX2+. The disk is not a copy: it is the same game rebuilt to load from disk, in 24 modules read sector by sector, with things the cartridge does not have. Both are taken apart here, and the disk is rebuilt byte by byte (Under the hood).

## The SCREEN 12 pictures

With an MSX2+ (0xBC0A), the disk shows four SCREEN 12 pictures at start-up (b:607B, each with its music, twice) and another at the end (b:6048: 0x3D0 on the first round and 0x440 on the second). They are 112 sectors each, in YJK. The four of the intro are, byte by byte, those in openMSX's VRAM (Panasonic FS-A1GT; <code>tools/coteja_intro.py</code>); the ending ones are drawn by the same path of the game (<code>tools/imagenes_disco.py</code>). The small one links to the real one, 256 x 212.

| | |
|---|---|
| [![1](imagenes/intro-1.png)](imagenes/intro-1_x2.png) | [![2](imagenes/intro-2.png)](imagenes/intro-2_x2.png) |
| [![3](imagenes/intro-3.png)](imagenes/intro-3_x2.png) | [![4](imagenes/intro-4.png)](imagenes/intro-4_x2.png) |
| [![final 1](imagenes/final-1.png)](imagenes/final-1_x2.png) | [![final 2](imagenes/final-2.png)](imagenes/final-2_x2.png) |

And in the spare sectors there is a seventh nobody asks for (Curiosities).

## What changes

- **Four spare lives** instead of two (b:4237).
- **DISK LOAD**, third option of the title (b:4247), and **DISK SAVE**: holding the S key while the results text is written, the game is saved when the stage ends (b:49BC, b:5F0A). It goes to sector 0xF0 of a disk whose sector 0 carries the &ldquo;QUINPL  -BIT2-&rdquo; signature (juego_8000:824B): the game's own or a copy. The FM-PAC save stays as on the cartridge.
- **Music**: one module per situation, with new pieces (The music).
- New **texts**: the boss warning, the save and load ones (The texts).
- The **demos** read their input from the disk (sectors 0x3C-0x3F) instead of the cartridge, and it is different (Curiosities).

## Routine by routine

Each named routine of the cartridge, looked for in the disk's code (<code>tools/tabla_rom_disco.py</code>): SAME (the same bytes), MOVED (the same instructions with other addresses), CHANGED (starts the same but changes) or MISSING. So that a short routine is not paired by chance, it only counts if it is unique and 16 bytes or more, or its operands match the measured address translation, or it sits right next to one already paired.

| bank | SAME | MOVED | CHANGED | MISSING |
|---|---|---|---|---|
| 00 | 13 | 66 | 20 | 28 |
| 01 | 1 | 4 | 1 | 0 |
| 02 | 33 | 113 | 11 | 50 |
| 03 | 112 | 192 | 9 | 24 |
| 14 | 63 | 156 | 3 | 3 |
| 15 | 78 | 104 | 0 | 7 |

The ones the disk has and the cartridge does not (64 named): the loader and its protection, reading sectors, DISK SAVE and LOAD, the intro and the ending with pictures, loading each music module. The whole list, routine by routine, in <code>work/tabla_rom_disco.json</code> after <code>tools/tabla_rom_disco.py</code>.
