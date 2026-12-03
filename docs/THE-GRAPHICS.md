# The graphics

Every sprite drawing in the ROM, with who uses it. The pattern table (VRAM 0xF000-0xF7FF, 64 drawings of 16 x 16) is filled by carga_sprites (b0:520F) in each stage: the common ones, the player according to his suit, the balls, and the stage's four pieces of enemies (b0:5406) or the boss (bank 0x16). <b>Measured</b> with the game running (<code>tools/sprites.py</code>: the demo and the 52 stages for a while with random input): where each pattern comes from (the LDIRVMs into that table) and which drawings are seen in the attribute table. In the sheets, white for the ones seen and grey for the ones that did not show up in that run (which is not the same as &ldquo;unused&rdquo;: they may belong to the bonus stage, the special one or a moment the run did not reach). A sprite's colour is not in the drawing: the code sets it line by line; the sheets are in one colour.

## comunes (b07:6000-61FF)

16 drawings, 16 seen in the run.

[![comunes](imagenes/sprites-comunes.png)](imagenes/sprites-comunes_x3.png)

## trajes (b07:6200-64FF)

24 drawings, 8 seen in the run.

[![trajes](imagenes/sprites-trajes.png)](imagenes/sprites-trajes_x3.png)

## otros (b07:65C0-667F)

6 drawings, 4 seen in the run.

[![otros](imagenes/sprites-otros.png)](imagenes/sprites-otros_x3.png)

## enemigos (b07:6680-7FFF)

204 drawings, 64 seen in the run.

[![enemigos](imagenes/sprites-enemigos.png)](imagenes/sprites-enemigos_x3.png)

## bolas (b00:5DF4-5E73)

4 drawings, 0 seen in the run.

[![bolas](imagenes/sprites-bolas.png)](imagenes/sprites-bolas_x3.png)

## jefes (b16:6000-77FF)

192 drawings, 142 seen in the run.

[![jefes](imagenes/sprites-jefes.png)](imagenes/sprites-jefes_x3.png)

## Which stages load each enemy piece

Read from the cartridge's tables (b0:53D2: each stage's set; b0:5406: its four pieces; b0:5442: where each piece is in bank 7). Pieces 2 and 10 are loaded by no normal stage.

| piece | b7: | stages |
|---|---|---|
| 1 | 6680 | 12, 17, 18, 19, 31, 32, 33, 35, 36, 37, 39, 41, 43, 44, 45, 47, 48, 49, 51 |
| 2 | 6780 | none |
| 3 | 6800 | 1, 2, 3, 4, 5, 6, 7, 8, 9 |
| 4 | 6900 | 11, 13, 14, 15, 16 |
| 5 | 6A00 | 1, 2, 3, 4, 5, 6, 12, 17, 18, 19, 51 |
| 6 | 6B00 | 21, 22, 23, 24, 25, 28, 29, 31, 32, 33, 35, 36, 37, 39 |
| 7 | 6C00 | 11, 13, 14, 15, 16, 31, 33, 35, 36, 37, 39 |
| 8 | 6D00 | 26, 27, 42, 46 |
| 9 | 6E00 | 37, 39 |
| 10 | 6F00 | none |
| 11 | 7000 | 12, 17, 18, 19, 21, 22, 23, 25, 28, 29 |
| 12 | 7200 | 32, 34, 38, 41, 43, 44, 45, 47, 48, 49 |
| 13 | 7400 | 21, 22, 23, 25, 26, 27, 28, 29 |
| 14 | 7500 | 24, 41, 42, 43, 44, 45, 46, 47, 48, 49 |
| 15 | 7600 | 7, 8, 9, 11, 13, 14, 15, 16 |
| 16 | 7700 | 34, 38, 42, 46 |
| 17 | 7800 | 51 |
| 18 | 7900 | 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13, 14, 15, 16 |
| 19 | 7A00 | 24, 51 |
| 20 | 7B00 | 31, 33, 34, 35, 36, 38 |
| 21 | 7C00 | 7, 8, 9 |
| 22 | 7D00 | 1, 2, 3, 4, 5, 6 |
| 23 | 7E00 | 26, 27 |
| 24 | 7F00 | 26, 27 |

## Who sets each drawing

Each sprite keeps its drawing in byte +2 of its record (0xE700 + 16 n); these are the instructions that write it, measured (the drawing is the pattern table number, in steps of 4):

| drawing | written by |
|---|---|
| 0x00 | 4060, 45F0, 51C1, 70E5, 76B0, 777B, 858A, 99D2 ... |
| 0x04 | 45F4, 76B4, 777F, 858F |
| 0x08 | 4620, 5DEB, 76B8, 7783, 858A |
| 0x0C | 4624, 5DEB, 76BC, 858F |
| 0x10 | 5DEB, 858A |
| 0x14 | 5DEB, 858F |
| 0x18 | 5DEB, 858A |
| 0x1C | 5DEB, 858F |
| 0x20 | 858A |
| 0x24 | 858F |
| 0x28 | 858A |
| 0x2C | 858F |
| 0x30 | 4608, 858A |
| 0x34 | 460C, 858F |
| 0x38 | 5DEB, 858A |
| 0x3C | 5DEB, 858F |
| 0x40 | 8ABB |
| 0x44 | 8ABB |
| 0x48 | 8ABB |
| 0x4C | 8ABB |
| 0x50 | 8BDC |
| 0x54 | 8BDC |
| 0x58 | 8BDC |
| 0x5C | 8BDC |
| 0x70 | 79A0, B6E7 |
| 0x74 | A9D2 |
| 0x78 | A9D2, A9DE |
| 0x7C | A9D2, A9DE |
| 0x80 | 7476, 76B1, 7EFB, A9D2 |
| 0x84 | 747B, 76B6, 7F00, A9DE |
| 0x88 | 7476, 76B1, 7EFB, A9D2 |
| 0x8C | 747B, 76B6, 7F00, A9DE |
| 0x90 | 7EFB, A9D2 |
| 0x94 | 7F00, A9DE |
| 0x98 | 7480, 7EFB, A9D2 |
| 0x9C | 7485, 7F00, A9DE |
| 0xA0 | 7480, 76BB, 7EFB, A9D2 |
| 0xA4 | 7485, 76C0, 7F00, A9DE |
| 0xA8 | 7480, 76BB, 7EFB, A9D2 |
| 0xAC | 7485, 76C0, 7F00, A9DE |
| 0xB0 | 74DD, 7F05, A9D2 |
| 0xB4 | 74E2, 7F0A, A9DE |
| 0xB8 | 7480, 74DD, 7F05, A9D2 |
| 0xBC | 7485, 74E2, 7F0A, A9DE |
| 0xC0 | 7480, 7F05, A9D2 |
| 0xC4 | 7485, 7F0A, A9DE |
| 0xC8 | 7480, 7F0F, A9D2 |
| 0xCC | 7485, 7F14, A9DE |
| 0xD0 | 7476, 7F0F, A9D2 |
| 0xD4 | 747B, 7F14, A9DE |
| 0xD8 | 7F0F, A9D2 |
| 0xDC | 7F14, A9DE |
| 0xE0 | 795C, A9D2 |
| 0xE4 | A9DE |
| 0xE8 | 7480, 795C, A9D2 |
| 0xEC | 7485, A9DE |
| 0xF0 | 7480, A9D2 |
| 0xF4 | 7485, A9DE |
| 0xF8 | A9D2 |
| 0xFC | A9DE |

## The letters of the boards and the font

The stages are not bitmaps: they are 8 x 8 tiles copied with HMMM from VRAM page 3 (b0:50D5). The title leaves three 256 x 64 sheets there (b6:6380, b4:6000 and b5:6000, sent with HMMC) and the font (b6:6000, two bits per dot unpacked by b0:5EAF). Here, the three sheets drawn from the ROM's bytes with stage 1's palette; the font from the results' VRAM, already unpacked by the game:

[![letras-00](imagenes/letras-00.png)](imagenes/letras-00_x2.png)

[![letras-40](imagenes/letras-40.png)](imagenes/letras-40_x2.png)

[![letras-80](imagenes/letras-80.png)](imagenes/letras-80_x2.png)

[![fuente](imagenes/fuente.png)](imagenes/fuente_x2.png)

## The presentation

The Bit&sup2; logo with the sprites following their path (b01:7600), up to the title:

![presentacion](imagenes/presentacion.gif)

![titulo](imagenes/titulo.png)
