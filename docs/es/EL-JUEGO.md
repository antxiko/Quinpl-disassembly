# El juego

Unos dioses aburridos se divierten a costa de un chaval, Quinpl, y amenazan con convertirlo en rana (los textos, en Los textos). Cada una de las 52 fases es una sala cerrada de paredes de bloques; hay que llegar a su puerta y pulsar arriba delante de ella.

## Estacas y paredes

La herramienta del juego es la estaca (クイ). Con el bot&oacute;n A (disparador 1 o ESPACIO) Quinpl lanza la que lleva en la mano en la direcci&oacute;n de la palanca (b02:8903); vuela 2 puntos por cuadro y, si da en una pared de las casillas 0x50-0x6F, se queda clavada (b02:8BBD) durante 60 cuadros. Clavada, se puede pisar: es un escal&oacute;n (b02:8CDB). Y si se pisa una estaca clavada, la pared se agrieta y, a la segunda, se rompe (b02:8EFD): as&iacute; se abren caminos. Con el bot&oacute;n B (disparador 2 o GRAPH) salta (b02:879A).

Hay cinco estacas, cada una con sus usos al cogerla (b02:9FA8) y su color de tiro (b02:9FA3); la que se lleva en la mano se elige en la pausa. Frente a los enemigos, una estaca que les da por detr&aacute;s los aturde (50 puntos, b03:A3A6); de frente rebota.

## Objetos y marcas

Por las fases hay objetos que se cogen al pasar (b03:BCF5): m&aacute;s estacas de cada clase, tiempo, puntos, una vida y el traje, que cambia de 0 a 2 los dibujos del jugador (b03:BDAB); con el traje 2 una estaca puede clavarse encima de otra (b02:8C05). Algunos est&aacute;n enterrados en la pared y salen al romperla (b03:BC98). Los enemigos aturdidos sueltan a veces una de las cuatro marcas (b03:B377, 200 puntos); con las cuatro se va a la fase de bonificaci&oacute;n (b03:B3E0).

## La pausa

STOP abre una ventana con los objetos que se llevan (b02:99C0): con la palanca se elige y con A se coge (b02:9ED7). El cuarto es &laquo;salir de la fase&raquo;: la da por superada a medias (b02:9F98).

## El reloj, las vidas y la segunda vuelta

Cada fase tiene reloj (b0:5BA8, un segundo cada 0x60 cuadros); lo que sobra, por 30, es la bonificaci&oacute;n (el letrero BONUS &times;30). Se empieza con 2 vidas de reserva (4 en el disquete) y cada 10.000 puntos dan una (b0:5BDF). Pasada la fase 52 se empieza otra vez con la segunda vuelta (0xE013): sin reloj, y al final, otro texto.

## Las demos

El juego trae cuatro demos (b0:441B), en las fases 1, 15, 24 y 38. Estos GIF son el cartucho jugando solo en nuestro emulador; cotejados con openMSX en la posici&oacute;n del jugador a cada paso (<code>tools/omsx_demos.tcl</code>). Lo que leen como pulsaciones tiene su historia (Curiosidades).

| | |
|---|---|
| ![demo 1](../imagenes/demo-0.gif) | ![demo 2](../imagenes/demo-1.gif) |
| ![demo 3](../imagenes/demo-2.gif) | ![demo 4](../imagenes/demo-3.gif) |

## Los jefes

Las fases 10, 20, 30, 40 y 50 son de jefe, y la 52 la del jefe final (b0:529D carga su dibujo del banco 0x16). Aqu&iacute; cada jefe hace lo suyo con su propio c&oacute;digo, 20 segundos con el jugador quieto (<code>tools/gif_juego.py jefes</code>; las salas, cotejadas con la VRAM de openMSX).

| | | |
|---|---|---|
| ![10](../imagenes/jefe-10.gif) | ![20](../imagenes/jefe-20.gif) | ![30](../imagenes/jefe-30.gif) |
| ![40](../imagenes/jefe-40.gif) | ![50](../imagenes/jefe-50.gif) | ![52](../imagenes/jefe-final.gif) |
