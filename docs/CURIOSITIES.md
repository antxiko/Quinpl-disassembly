# Curiosities

## Nyancle inside Quinpl

In 1988 Bit&sup2; also made <i>Gekis&ocirc; Nyancle</i> (激走ニャンクル, Nyancle Racing; according to [Generation MSX](https://generation-msx.nl/software/matsushita-electric-industrial-bit2/nyancle-racing/1105), published by Matsushita). Quinpl keeps leftovers of that game:

- The **titles of its title screen**: &ldquo;GEKISO NYANCLE&rdquo;, &ldquo;&copy;1988 BIT&sup2;&rdquo; and &ldquo;&copy;1988 MATSUSHITA&rdquo; (b0:596A, and on the disk at 0x58B6). Nobody reads them: there are no pointers to them and they are not read in the coverage run.
- A **whole SCREEN 12 picture** in sectors 0x500-0x56F of the disk: Nyancle's cat, with its name on the shirt. No code asks for those sectors (<code>tools/disco_mapa.py</code>); drawn with the game's routine:

[![Nyancle](imagenes/nyancle.png)](imagenes/nyancle_x2.png)

## The code it shares with Gryzor

The coincidences between Quinpl and Konami's <i>Gryzor</i> (Contra) for the MSX2 (1989) were discovered by <b>Manuel Pazos</b>; thanks for sharing it. Here they are only measured, routine by routine, against this series' Contra disassembly (<code>tools/gryzor.py</code>): 27 stretches identical byte by byte, 12 to 41 bytes long, and 6 routines with the same instructions and other addresses. They are not only general-purpose routines (sending a command to the VDP, HMMC, the start-up, reading the buttons, the interrupt): there are the interpreter of the map scripts (tramo_guion, pieza, pieza_otra_vez: 82 bytes of skeleton), the map cell, the score digits, pieces of the player's jump and pose, and even <code>bc_3</code>, a piece of code that in Quinpl the <code>jr</code> at b0:54E4 skips and in Contra sits at p00:4BC4. That both games share that base is measured; who wrote it, the code does not say.

| Quinpl | bytes | Gryzor | Quinpl routine |
|---|---|---|---|
| b00:5939 | 41 | p00:507E | orden_vdp |
| b00:5091 | 40 | p00:4819 | hmmc |
| b00:4022 | 25 | p00:404B | arranque |
| b00:5661 | 23 | p00:4F02 | mandos_de_verdad |
| b02:931B | 22 | p03:BD02 | sitio_en_mapa |
| b02:87CE | 21 | p03:B62E | salto |
| b00:57CA | 20 | p00:4F07 | demo_cortar |
| b02:94BA | 17 | p03:BBB0 | tramo_guion |
| b00:554E | 16 | p00:4BDF | interrupcion |
| b00:5C6C | 16 | p00:5FCE | cifras_puntuacion |
| b02:95CF | 16 | p03:BCEB | sitio_en_tramo |
| b02:85A8 | 15 | p03:B2D5 | postura_final |
| b02:91C8 | 15 | p03:BBB2 | guion_llamada |
| b00:506B | 13 | p00:4841 | descomprime |
| b00:50D6 | 13 | p00:486E | letra |
| b00:54E6 | 12 | p00:4BC4 | bc_3 |

## The demos read code

The four demos are not recorded games. What they read as input (one byte every 16 frames, from b10:7800) is Z80 code: it starts <code>call 0x0024 / di / xor a / ld (0x5000),a</code>, writes to the mapper, and there are pieces identical to b00:40C0 and b00:45FA. Demo 0 reads b10:7800-7848 (measured). With that the kid moves, throws and jumps as if someone were playing. On the disk the input comes from sectors 0x3C-0x3F, a copy of 0x132-0x135: the PSG music module. Other &ldquo;input&rdquo;, other demos.

## A typo in the ending

In the ending text, the game's name carries the full stop 。 (0x7B) where the accent ゜ (0x77) belongs: on screen it reads クインフ。ル and not クインプル (b02:8316; written with b0:5121 and the game's font). The disk keeps it.

![typo](imagenes/errata.png)

## A bug of the disk: the second round's ending without music

On stage 52 the disk has music module 8 loaded, which only carries songs 1-5; but the final boss of the second round (jefes:9353) still asks for the cartridge's 0x0C. The engine reads past its table. Measured in openMSX: with the PSG, silence; with MSX-MUSIC, 9.5 s of something that is no song and then silence.

## F2 does nothing

The game reads F2 every frame (b0:562E) and notes it in 0xE610, but the same interrupt clears it (b0:55FF) before the loop looks at it; and if it got there, b0:4541 jumps back to the same place. Measured: with F2 held only those instructions run. It looks like what is left of a test key.

## Other leftovers

- The disk loader's error message (&ldquo;insert the program disk and reset&rdquo;) is there with its routine, but nothing jumps to it.
- Palette 15, the presentation's, is the first 32 bytes of its sprite path: the same bytes serve as palette and as steps (b01:78C9, and on the disk 0x87C9).
- The tails of the disk's sectors carry copies of other modules (jefes has pieces of partida and juego; sector 1, of juego_8000).
- Skipped and uncalled code of the cartridge that the disk carries along: huerfano_borra_32, colores_viejo, depura_puntero (it wrote the map pointer on screen in hexadecimal).
