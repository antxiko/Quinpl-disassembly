# Cartucho y disquete

Quinpl sali&oacute; en cartucho (MegaROM de 256 KB con mapper ASCII de 8 KB, 128 KB distintos) y en disquete para MSX2+. El disquete no es una copia: es el mismo juego rehecho para cargar del disco, en 24 m&oacute;dulos que se leen sector a sector, con cosas que el cartucho no tiene. Los dos est&aacute;n desmontados aqu&iacute;, y el disquete se rehace byte a byte (Por dentro).

## Las im&aacute;genes de SCREEN 12

Con un MSX2+ (0xBC0A), el disquete ense&ntilde;a cuatro im&aacute;genes de SCREEN 12 al arrancar (b:607B, cada una con su m&uacute;sica, dos veces) y otra al final (b:6048: la 0x3D0 en la primera vuelta y la 0x440 en la segunda). Son 112 sectores cada una, en YJK. Las cuatro de la introducci&oacute;n son, byte a byte, las de la VRAM de openMSX (Panasonic FS-A1GT; <code>tools/coteja_intro.py</code>); las del final las pinta el mismo camino del juego (<code>tools/imagenes_disco.py</code>). La peque&ntilde;a enlaza a la real, 256 x 212.

| | |
|---|---|
| [![1](../imagenes/intro-1.png)](../imagenes/intro-1_x2.png) | [![2](../imagenes/intro-2.png)](../imagenes/intro-2_x2.png) |
| [![3](../imagenes/intro-3.png)](../imagenes/intro-3_x2.png) | [![4](../imagenes/intro-4.png)](../imagenes/intro-4_x2.png) |
| [![final 1](../imagenes/final-1.png)](../imagenes/final-1_x2.png) | [![final 2](../imagenes/final-2.png)](../imagenes/final-2_x2.png) |

Y en los sectores que sobran hay una s&eacute;ptima que nadie pide (Curiosidades).

## Lo que cambia

- **Cuatro vidas** de reserva en vez de dos (b:4237).
- **DISK LOAD**, tercera opci&oacute;n del t&iacute;tulo (b:4247), y **DISK SAVE**: manteniendo la tecla S mientras sale el texto de los resultados, al acabar la fase se guarda la partida (b:49BC, b:5F0A). Se guarda en el sector 0xF0 de un disco cuyo sector 0 lleve la firma &laquo;QUINPL  -BIT2-&raquo; (juego_8000:824B): el del juego o una copia. La partida del FM-PAC sigue como en el cartucho.
- **M&uacute;sica**: un m&oacute;dulo por situaci&oacute;n, con piezas nuevas (La m&uacute;sica).
- **Textos** nuevos: el aviso del jefe, los de guardar y cargar (Los textos).
- Las **demos** leen sus pulsaciones del disco (sectores 0x3C-0x3F) en vez del cartucho, y son otras (Curiosidades).

## Rutina a rutina

Cada rutina con nombre del cartucho, buscada en el c&oacute;digo del disco (<code>tools/tabla_rom_disco.py</code>): IGUAL (los mismos bytes), MOVIDA (las mismas instrucciones con otras direcciones), CAMBIADA (empieza igual pero cambia) o NO EST&Aacute;. Para que una rutina corta no se empareje por casualidad, solo cuenta si es &uacute;nica y de 16 bytes o m&aacute;s, o si sus operandos casan con la traducci&oacute;n de direcciones medida, o si va pegada a otra ya emparejada.

| banco | IGUAL | MOVIDA | CAMBIADA | NO EST&Aacute; |
|---|---|---|---|---|
| 00 | 13 | 66 | 20 | 28 |
| 01 | 1 | 4 | 1 | 0 |
| 02 | 33 | 113 | 11 | 50 |
| 03 | 112 | 192 | 9 | 24 |
| 14 | 63 | 156 | 3 | 3 |
| 15 | 78 | 104 | 0 | 7 |

Las que el disco tiene y el cartucho no (64 con nombre): el cargador y su protecci&oacute;n, la lectura de sectores, DISK SAVE y LOAD, la introducci&oacute;n y el final con im&aacute;genes, la carga de cada m&oacute;dulo de m&uacute;sica. La lista entera, rutina a rutina, en <code>work/tabla_rom_disco.json</code> tras <code>tools/tabla_rom_disco.py</code>.
