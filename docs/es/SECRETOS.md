# Secretos

## Vidas sin fin: DEL y BS al arrancar

Manteniendo **DEL** al encender, el juego borra la partida guardada en el FM-PAC (b0:4154); y si adem&aacute;s se mantiene **BS**, pone 0xE003 = 1 (b0:4160): al perder una vida, b0:4594 la perdona y se sigue jugando. BS sola no hace nada (el c&oacute;digo solo la mira con DEL pulsada). Medido: rendirse con F1 con DEL+BS no quita vida, y sin ellas s&iacute; (<code>work/prueba_teclas.py</code>). El disquete hace lo mismo (b:40F1).

## Las otras teclas

- **F** al arrancar: no se usa la SRAM del FM-PAC (b0:4147).
- **F1**: rendirse (b0:5617).
- **F2**: se lee cada cuadro y no hace nada (Curiosidades).
- **S** en el disquete: guardar en el disco al acabar la fase (Cartucho y disquete).

## La bonificaci&oacute;n escondida

En algunas fases hay un objeto 0x0B tapado por una pared (b03:BF3E): al romperla y tocarlo se va a la fase de bonificaci&oacute;n cuyo n&uacute;mero es la &uacute;ltima cifra del reloj en ese momento (la 10 si es 0; en la segunda vuelta, al azar). Se usa una sola vez (0xE23F).
