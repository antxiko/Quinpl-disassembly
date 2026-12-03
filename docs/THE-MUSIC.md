# The music

The sound engine lives in bank 0x14 (b14:6000) and the interrupt calls it every frame (b0:55C1, with banks 0x14 and 0x15 in place). It has two whole engines: if at start-up it finds MSX-MUSIC (b02:97CC looks for the APRLOPLL or PAC2OPLL signature in the 16 slots) it plays the FM version, six OPLL channels plus drums, with its own instruments; otherwise the PSG one, three channels. The 13 songs exist in both versions.

These MP3s are the engine itself: the PSG one run in our emulator and synthesized (<code>tools/musica.py</code>); the MSX-MUSIC one recorded in openMSX (Panasonic FS-A1GT). <b>Check:</b> all 26 (13 PSG on a Sony HB-F900 and 13 FM on the FS-A1GT), recorded in openMSX with <code>tools/lanza_musica.ps1</code>, give the same PSG and OPLL registers frame by frame as our engine: <b>0 different frames</b> in all 26 (<code>tools/coteja_musica.py</code>). The looping ones come with one whole loop and an 8 s fade.

| n | song | asked by | PSG | MSX-MUSIC |
|---|---|---|---|---|
| 0x01 | The title | b0:4206 | [MP3](musica/01-titulo-psg.mp3) | [MP3](musica/01-titulo-fm.mp3) |
| 0x02 | Stages, set 1 | b0:455A (0xE012 + 2) | [MP3](musica/02-tanda-1-psg.mp3) | [MP3](musica/02-tanda-1-fm.mp3) |
| 0x03 | Stages, set 2 | b0:455A | [MP3](musica/03-tanda-2-psg.mp3) | [MP3](musica/03-tanda-2-fm.mp3) |
| 0x04 | Stages, set 3 | b0:455A | [MP3](musica/04-tanda-3-psg.mp3) | [MP3](musica/04-tanda-3-fm.mp3) |
| 0x05 | Stages, set 4 | b0:455A | [MP3](musica/05-tanda-4-psg.mp3) | [MP3](musica/05-tanda-4-fm.mp3) |
| 0x06 | Stages, set 5 | b0:455A | [MP3](musica/06-tanda-5-psg.mp3) | [MP3](musica/06-tanda-5-fm.mp3) |
| 0x07 | Against the clock | b0:4580 | [MP3](musica/07-contrarreloj-psg.mp3) | [MP3](musica/07-contrarreloj-fm.mp3) |
| 0x08 | Special stage | b0:4569 | [MP3](musica/08-especial-psg.mp3) | [MP3](musica/08-especial-fm.mp3) |
| 0x09 | Special stage (6) | b0:4578 | [MP3](musica/09-especial-2-psg.mp3) | [MP3](musica/09-especial-2-fm.mp3) |
| 0x0A | Life lost | b0:45D7 (fin_de_vida) | [MP3](musica/0A-vida-perdida-psg.mp3) | [MP3](musica/0A-vida-perdida-fm.mp3) |
| 0x0B | Stage clear | b0:482C (fase_superada); b0:456D | [MP3](musica/0B-fase-superada-psg.mp3) | [MP3](musica/0B-fase-superada-fm.mp3) |
| 0x0C | The ending (second round) | b15:7CD8 (jefe final en la 2a vuelta); b0:457C | [MP3](musica/0C-final-psg.mp3) | [MP3](musica/0C-final-fm.mp3) |
| 0x0D | Game over | b0:4745 (game_over) | [MP3](musica/0D-game-over-psg.mp3) | [MP3](musica/0D-game-over-fm.mp3) |

## The disk's

The disk carries the same engine, but in 18 modules of 12 sectors, one per situation and per chip (sectors 0x130 + 12 k for the PSG and 0x19C + 12 k for MSX-MUSIC), which b:71E7 loads at 0xA400 before each stage: the title, the five sets, the time trial and the two special stages. Each module numbers its songs again (1 is the main one). Most are the cartridge's, the same in what they write (<code>tools/musica_disco.py</code>); these are the ones only the disk has. <b>Check:</b> the 32 different pieces of the 18 modules, in openMSX with the disk (<code>tools/lanza_musica_disco.ps1</code>), <b>0 different frames</b>.

| piece | PSG | MSX-MUSIC |
|---|---|---|
| Intro, picture 2 | [MP3](musica/disco-intro-2-psg.mp3) | [MP3](musica/disco-intro-2-fm.mp3) |
| Intro, picture 3 | [MP3](musica/disco-intro-3-psg.mp3) | [MP3](musica/disco-intro-3-fm.mp3) |
| Intro, picture 4 | [MP3](musica/disco-intro-4-psg.mp3) | [MP3](musica/disco-intro-4-fm.mp3) |
| Stages, set 5 | [MP3](musica/disco-tanda-5-psg.mp3) | [MP3](musica/disco-tanda-5-fm.mp3) |
| Life lost | the cartridge's | [MP3](musica/disco-vida-perdida-fm.mp3) |
| Stage clear | the cartridge's | [MP3](musica/disco-fase-superada-fm.mp3) |
| The ending (with the SCREEN 12 picture) | the cartridge's | [MP3](musica/disco-final-fm.mp3) |
