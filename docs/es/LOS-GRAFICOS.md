# Los gr&aacute;ficos

Todos los dibujos de sprites de la ROM, con qui&eacute;n los usa. La tabla de patrones (VRAM 0xF000-0xF7FF, 64 dibujos de 16 x 16) la llena carga_sprites (b0:520F) en cada fase: los comunes, el jugador seg&uacute;n su traje, las bolas, y las cuatro piezas de enemigos de la fase (b0:5406) o el jefe (banco 0x16). <b>Medido</b> con el juego corriendo (<code>tools/sprites.py</code>: la demo y las 52 fases un rato con el mando al azar): de d&oacute;nde sale cada patr&oacute;n (las LDIRVM a esa tabla) y qu&eacute; dibujos se ven en la tabla de atributos. En las hojas, en blanco los que se ven y en gris los que no salieron en esa cobertura (que no es lo mismo que &laquo;sin uso&raquo;: pueden ser de la fase de bonificaci&oacute;n, de la especial o de un momento que la cobertura no pis&oacute;). El color de cada sprite no est&aacute; en el dibujo: lo pone el c&oacute;digo l&iacute;nea a l&iacute;nea; las hojas van en un solo color.

## comunes (b07:6000-61FF)

16 dibujos, 16 vistos en la cobertura.

[![comunes](../imagenes/sprites-comunes.png)](../imagenes/sprites-comunes_x3.png)

## trajes (b07:6200-64FF)

24 dibujos, 8 vistos en la cobertura.

[![trajes](../imagenes/sprites-trajes.png)](../imagenes/sprites-trajes_x3.png)

## otros (b07:65C0-667F)

6 dibujos, 4 vistos en la cobertura.

[![otros](../imagenes/sprites-otros.png)](../imagenes/sprites-otros_x3.png)

## enemigos (b07:6680-7FFF)

204 dibujos, 64 vistos en la cobertura.

[![enemigos](../imagenes/sprites-enemigos.png)](../imagenes/sprites-enemigos_x3.png)

## bolas (b00:5DF4-5E73)

4 dibujos, 0 vistos en la cobertura.

[![bolas](../imagenes/sprites-bolas.png)](../imagenes/sprites-bolas_x3.png)

## jefes (b16:6000-77FF)

192 dibujos, 142 vistos en la cobertura.

[![jefes](../imagenes/sprites-jefes.png)](../imagenes/sprites-jefes_x3.png)

## Qu&eacute; fases cargan cada pieza de enemigos

Le&iacute;do de las tablas del cartucho (b0:53D2: el juego de cada fase; b0:5406: sus cuatro piezas; b0:5442: d&oacute;nde est&aacute; cada pieza en el banco 7). Las piezas 2 y 10 no las carga ninguna fase normal.

| pieza | b7: | fases |
|---|---|---|
| 1 | 6680 | 12, 17, 18, 19, 31, 32, 33, 35, 36, 37, 39, 41, 43, 44, 45, 47, 48, 49, 51 |
| 2 | 6780 | ninguna |
| 3 | 6800 | 1, 2, 3, 4, 5, 6, 7, 8, 9 |
| 4 | 6900 | 11, 13, 14, 15, 16 |
| 5 | 6A00 | 1, 2, 3, 4, 5, 6, 12, 17, 18, 19, 51 |
| 6 | 6B00 | 21, 22, 23, 24, 25, 28, 29, 31, 32, 33, 35, 36, 37, 39 |
| 7 | 6C00 | 11, 13, 14, 15, 16, 31, 33, 35, 36, 37, 39 |
| 8 | 6D00 | 26, 27, 42, 46 |
| 9 | 6E00 | 37, 39 |
| 10 | 6F00 | ninguna |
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

## Qui&eacute;n pone cada dibujo

Cada sprite lleva su dibujo en el byte +2 de su ficha (0xE700 + 16 n); estas son las instrucciones que lo escriben, medidas (el dibujo es el n&uacute;mero de la tabla de patrones, de 4 en 4):

| dibujo | lo escriben |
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

## Las letras de los tableros y la fuente

Las fases no son mapas de bits: son casillas de 8 x 8 que se copian con HMMM desde la p&aacute;gina 3 de la VRAM (b0:50D5). El t&iacute;tulo deja ah&iacute; tres hojas de 256 x 64 (b6:6380, b4:6000 y b5:6000, copiadas con HMMC) y la fuente (b6:6000, dos bits por punto que b0:5EAF desempaqueta). Aqu&iacute;, las tres hojas dibujadas desde los bytes de la ROM con la paleta de la fase 1; la fuente, de la VRAM de los resultados, ya desempaquetada por el juego:

[![letras-00](../imagenes/letras-00.png)](../imagenes/letras-00_x2.png)

[![letras-40](../imagenes/letras-40.png)](../imagenes/letras-40_x2.png)

[![letras-80](../imagenes/letras-80.png)](../imagenes/letras-80_x2.png)

[![fuente](../imagenes/fuente.png)](../imagenes/fuente_x2.png)

## La presentaci&oacute;n

El logotipo de Bit&sup2; con los sprites siguiendo su camino (b01:7600), hasta el t&iacute;tulo:

![presentacion](../imagenes/presentacion.gif)

![titulo](../imagenes/titulo.png)
