# Curiosidades

## Nyancle dentro de Quinpl

En 1988 Bit&sup2; hizo tambi&eacute;n <i>Gekis&ocirc; Nyancle</i> (激走ニャンクル, Nyancle Racing; seg&uacute;n [Generation MSX](https://generation-msx.nl/software/matsushita-electric-industrial-bit2/nyancle-racing/1105), publicado por Matsushita). Quinpl guarda restos de ese juego:

- Los **letreros de su t&iacute;tulo**: &laquo;GEKISO NYANCLE&raquo;, &laquo;&copy;1988 BIT&sup2;&raquo; y &laquo;&copy;1988 MATSUSHITA&raquo; (b0:596A, y en el disquete en 0x58B6). Nadie los lee: ni hay punteros a ellos ni se leen en la cobertura.
- Una **imagen de SCREEN 12 entera** en los sectores 0x500-0x56F del disquete: el gato de Nyancle, con su nombre en la camiseta. Ning&uacute;n c&oacute;digo pide esos sectores (<code>tools/disco_mapa.py</code>); pintada con la rutina del juego:

[![Nyancle](../imagenes/nyancle.png)](../imagenes/nyancle_x2.png)

## El c&oacute;digo que comparte con Gryzor

Las coincidencias entre Quinpl y el <i>Gryzor</i> (Contra) de Konami para MSX2 (1989) las descubri&oacute; <b>Manuel Pazos</b>; gracias por compartirlo. Aqu&iacute; solo se miden, rutina a rutina, contra el desensamblado de Contra de esta serie (<code>tools/gryzor.py</code>): 27 tramos iguales byte a byte de 12 a 41 bytes, y 6 rutinas con las mismas instrucciones y otras direcciones. No son solo rutinas de uso general (mandar una orden al VDP, HMMC, el arranque, leer los botones, la interrupci&oacute;n): est&aacute;n el int&eacute;rprete de los guiones del mapa (tramo_guion, pieza, pieza_otra_vez: 82 bytes de esqueleto), la casilla en el mapa, las cifras de la puntuaci&oacute;n, trozos del salto y de la postura del jugador, y hasta <code>bc_3</code>, un trozo de c&oacute;digo que en Quinpl el <code>jr</code> de b0:54E4 se salta y en Contra est&aacute; en p00:4BC4. Que los dos juegos comparten esa base est&aacute; medido; qui&eacute;n la escribi&oacute; no lo dice el c&oacute;digo.

| Quinpl | bytes | Gryzor | rutina de Quinpl |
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

## Las demos leen c&oacute;digo

Las cuatro demos no son partidas grabadas. Lo que leen como pulsaciones (un byte cada 16 cuadros, desde b10:7800) son bytes de c&oacute;digo Z80: empieza <code>call 0x0024 / di / xor a / ld (0x5000),a</code>, escrituras al mapper, y hay trozos iguales a b00:40C0 y b00:45FA. La demo 0 lee b10:7800-7848 (medido). Con eso el chaval se mueve, lanza y salta como si alguien jugara. En el disquete las pulsaciones salen de los sectores 0x3C-0x3F, que son copia de los 0x132-0x135: el m&oacute;dulo de m&uacute;sica del PSG. Otras &laquo;pulsaciones&raquo;, otras demos.

## Una errata en el final

En el texto del final, el nombre del juego lleva el punto 。 (0x7B) donde va el acento ゜ (0x77): en pantalla sale クインフ。ル y no クインプル (b02:8316; escrito con b0:5121 y la fuente del juego). El disquete la conserva.

![errata](../imagenes/errata.png)

## Un fallo del disquete: el final de la segunda vuelta sin m&uacute;sica

En la fase 52 el disquete tiene cargado el m&oacute;dulo de m&uacute;sica 8, que solo trae las canciones 1-5; pero el jefe final de la segunda vuelta (jefes:9353) sigue pidiendo la 0x0C del cartucho. El motor lee fuera de su tabla. Medido en openMSX: con PSG, silencio; con MSX-MUSIC, 9,5 s de algo que no es ninguna canci&oacute;n y despu&eacute;s silencio.

## F2 no hace nada

El juego lee F2 en cada cuadro (b0:562E) y lo apunta en 0xE610, pero la misma interrupci&oacute;n lo borra (b0:55FF) antes de que el bucle lo mire; y si llegara, b0:4541 vuelve al mismo sitio. Medido: con F2 pulsado solo corren esas instrucciones. Parece el resto de una tecla de pruebas.

## Otros restos

- El mensaje de error del cargador del disquete (&laquo;mete el disco del programa y reinicia&raquo;) est&aacute; con su rutina, pero nadie salta a ella.
- La paleta 15, la de la presentaci&oacute;n, son los 32 primeros bytes de su camino de sprites: los mismos bytes valen de paleta y de pasos (b01:78C9, y en el disquete 0x87C9).
- En las colas de los sectores del disquete hay copias de otros m&oacute;dulos (jefes lleva trozos de la partida y del juego; el sector 1, de juego_8000).
- C&oacute;digo saltado y sin llamar del cartucho que el disquete arrastra igual: huerfano_borra_32, colores_viejo, depura_puntero (escrib&iacute;a en pantalla el puntero del mapa en hexadecimal).
