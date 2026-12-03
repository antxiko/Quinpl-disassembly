# La m&uacute;sica

El motor de sonido est&aacute; en el banco 0x14 (b14:6000) y lo llama la interrupci&oacute;n cada cuadro (b0:55C1, con los bancos 0x14 y 0x15 puestos). Tiene dos motores enteros: si al arrancar encuentra MSX-MUSIC (b02:97CC busca la firma APRLOPLL o PAC2OPLL en los 16 slots) toca la versi&oacute;n FM, seis canales del OPLL y la bater&iacute;a, con instrumentos propios; si no, la del PSG, tres canales. Las 13 canciones existen en las dos versiones.

Estos MP3 son el propio motor: el del PSG, ejecutado en nuestro emulador y sintetizado (<code>tools/musica.py</code>); el de MSX-MUSIC, grabado en openMSX (Panasonic FS-A1GT). <b>Cotejo:</b> las 26 (13 PSG en un Sony HB-F900 y 13 FM en la FS-A1GT), grabadas en openMSX con <code>tools/lanza_musica.ps1</code>, dan los mismos registros del PSG y del OPLL cuadro a cuadro que nuestro motor: <b>0 cuadros distintos</b> en las 26 (<code>tools/coteja_musica.py</code>). Las que se repiten van con una vuelta entera y 8 s de fundido.

| n | canci&oacute;n | la pide | PSG | MSX-MUSIC |
|---|---|---|---|---|
| 0x01 | El título | b0:4206 | [MP3](../musica/01-titulo-psg.mp3) | [MP3](../musica/01-titulo-fm.mp3) |
| 0x02 | Fases de la tanda 1 | b0:455A (0xE012 + 2) | [MP3](../musica/02-tanda-1-psg.mp3) | [MP3](../musica/02-tanda-1-fm.mp3) |
| 0x03 | Fases de la tanda 2 | b0:455A | [MP3](../musica/03-tanda-2-psg.mp3) | [MP3](../musica/03-tanda-2-fm.mp3) |
| 0x04 | Fases de la tanda 3 | b0:455A | [MP3](../musica/04-tanda-3-psg.mp3) | [MP3](../musica/04-tanda-3-fm.mp3) |
| 0x05 | Fases de la tanda 4 | b0:455A | [MP3](../musica/05-tanda-4-psg.mp3) | [MP3](../musica/05-tanda-4-fm.mp3) |
| 0x06 | Fases de la tanda 5 | b0:455A | [MP3](../musica/06-tanda-5-psg.mp3) | [MP3](../musica/06-tanda-5-fm.mp3) |
| 0x07 | Contrarreloj | b0:4580 | [MP3](../musica/07-contrarreloj-psg.mp3) | [MP3](../musica/07-contrarreloj-fm.mp3) |
| 0x08 | Fase especial | b0:4569 | [MP3](../musica/08-especial-psg.mp3) | [MP3](../musica/08-especial-fm.mp3) |
| 0x09 | Fase especial (6) | b0:4578 | [MP3](../musica/09-especial-2-psg.mp3) | [MP3](../musica/09-especial-2-fm.mp3) |
| 0x0A | Vida perdida | b0:45D7 (fin_de_vida) | [MP3](../musica/0A-vida-perdida-psg.mp3) | [MP3](../musica/0A-vida-perdida-fm.mp3) |
| 0x0B | Fase superada | b0:482C (fase_superada); b0:456D | [MP3](../musica/0B-fase-superada-psg.mp3) | [MP3](../musica/0B-fase-superada-fm.mp3) |
| 0x0C | El final (segunda vuelta) | b15:7CD8 (jefe final en la 2a vuelta); b0:457C | [MP3](../musica/0C-final-psg.mp3) | [MP3](../musica/0C-final-fm.mp3) |
| 0x0D | Game over | b0:4745 (game_over) | [MP3](../musica/0D-game-over-psg.mp3) | [MP3](../musica/0D-game-over-fm.mp3) |

## Las del disquete

El disquete lleva el mismo motor, pero en 18 m&oacute;dulos de 12 sectores, uno por situaci&oacute;n y por chip (sectores 0x130 + 12 k para el PSG y 0x19C + 12 k para MSX-MUSIC), que b:71E7 carga en 0xA400 antes de cada fase: el t&iacute;tulo, las cinco tandas, la contrarreloj y las dos fases especiales. Cada m&oacute;dulo renumera sus canciones (la 1 es la principal). Casi todas son las del cartucho, byte a byte en lo que escriben (<code>tools/musica_disco.py</code>); estas son las que solo trae el disquete. <b>Cotejo:</b> las 32 piezas distintas de los 18 m&oacute;dulos, en openMSX con el disquete (<code>tools/lanza_musica_disco.ps1</code>), <b>0 cuadros distintos</b>.

| pieza | PSG | MSX-MUSIC |
|---|---|---|
| Introducción, imagen 2 | [MP3](../musica/disco-intro-2-psg.mp3) | [MP3](../musica/disco-intro-2-fm.mp3) |
| Introducción, imagen 3 | [MP3](../musica/disco-intro-3-psg.mp3) | [MP3](../musica/disco-intro-3-fm.mp3) |
| Introducción, imagen 4 | [MP3](../musica/disco-intro-4-psg.mp3) | [MP3](../musica/disco-intro-4-fm.mp3) |
| Fases de la tanda 5 | [MP3](../musica/disco-tanda-5-psg.mp3) | [MP3](../musica/disco-tanda-5-fm.mp3) |
| Vida perdida | la del cartucho | [MP3](../musica/disco-vida-perdida-fm.mp3) |
| Fase superada | la del cartucho | [MP3](../musica/disco-fase-superada-fm.mp3) |
| El final (con la imagen de SCREEN 12) | la del cartucho | [MP3](../musica/disco-final-fm.mp3) |
