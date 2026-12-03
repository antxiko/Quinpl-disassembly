# Por dentro

## Rehacerlo

Ni la ROM ni el disquete se distribuyen. Pon el cartucho en <code>quinpl.rom</code> (262.144 bytes, sha1 c82c6e05...; Quinpl (1988)(Bit2)(JP)[!][GoodMSX]) y el disquete en <code>disk/quinpl.dsk</code> (737.280 bytes, sha1 b96445ff...; [MSX2+ Enhanced]). <code>make verify</code> reensambla los 16 bancos del cartucho y da la misma ROM byte a byte; <code>make disco-verify</code> reensambla los 24 m&oacute;dulos del disquete y rehace el .dsk byte a byte. Hacen falta pasmo, z80dasm, make y Python 3. <code>make test</code> lo comprueba todo.

## El cartucho

Un MegaROM de 256 KB con el mapper ASCII de 8 KB, pero solo 128 KB distintos: los bancos 8-15 repiten los 0-7 y los 24-31 los 16-23. El listado cubre los 16 distintos: 29.367 bytes de c&oacute;digo y 101.705 de datos con nombre, ni uno sin explicar; 1.860 etiquetas y el 40,0 % de las instrucciones comentadas.

## El disquete

No tiene sistema de ficheros que valga (el directorio solo lleva entradas borradas): el sector 0 arranca y lee el 1, el cargador, que pasa la protecci&oacute;n, lee los 32 sectores del juego a la RAM de la p&aacute;gina 1 y los 8 de juego_8000, y salta a 0x4010. Desde ah&iacute;, cada cosa se lee cuando hace falta: la partida o los jefes (16 sectores a 0x8500), la m&uacute;sica (12 a 0xA400), las im&aacute;genes (112 cada una). <code>tools/disco_mapa.py</code> da due&ntilde;o a cada sector: 0 sin due&ntilde;o. Los 24 m&oacute;dulos de c&oacute;digo, con el 42,3 % comentado y 0 bloques de datos sin nombre.

## La protecci&oacute;n

El cargador lee el sector 0x0E por el BDOS con su propio gestor de errores (DISKVE): el sector tiene que dar error de datos o de sector no hallado, y lo le&iacute;do tiene que sumar 0x0A o contener, a +0xF0, &laquo;HPR-0006&raquo; (cargador:8131, 0x817A). Con este volcado pasa.

## Los cotejos

Nada de lo que se ense&ntilde;a es una captura: el cartucho y el disquete corren en un emulador propio (<code>tools/quinpl_run.py</code>, <code>tools/disco_run.py</code>, sobre z80run y un V9938) y se fotograf&iacute;a la VRAM. Y se coteja con openMSX:

- **M&uacute;sica**: 26 canciones del cartucho y 32 piezas del disquete, registros del PSG y del OPLL cuadro a cuadro, 0 distintos.
- **Im&aacute;genes de SCREEN 12**: las cuatro de la introducci&oacute;n, 0 bytes distintos.
- **Demos**: la posici&oacute;n del jugador en cada paso, igual en las cuatro (salvo un punto en el primer paso de dos). El fundido de salida dura en openMSX unos 33 cuadros m&aacute;s: nuestro emulador no espera al VDP. La VRAM de pantalla, igual.
- **Salas de jefe**: la VRAM de la 10 y la 52, igual salvo las cifras del reloj (el instante del volcado).

## Las herramientas

- <code>tools/bancos.py</code>, <code>tools/disco.py</code>: el trazado; <code>tools/mkasm.py</code>: los listados; <code>tools/anota.py</code> y <code>tools/anota_disco.py</code>: las notas.
- <code>tools/notas_disco.py</code>: pasa las notas del cartucho al disco donde el c&oacute;digo es el mismo, solo si los operandos casan.
- <code>tools/fases.py</code>, <code>tools/gif_juego.py</code>, <code>tools/sprites.py</code>, <code>tools/imagenes_disco.py</code>: las im&aacute;genes.
- <code>tools/musica.py</code>, <code>tools/musica_disco.py</code>, <code>tools/coteja_musica.py</code>: la m&uacute;sica.
- <code>tools/textos.py</code>, <code>tools/tabla_rom_disco.py</code>, <code>tools/gryzor.py</code>.
