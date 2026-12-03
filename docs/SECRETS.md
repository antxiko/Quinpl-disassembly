# Secrets

## Endless lives: DEL and BS at start-up

Holding **DEL** at power-on, the game erases the game saved in the FM-PAC (b0:4154); and if **BS** is held too, it sets 0xE003 = 1 (b0:4160): when a life is lost, b0:4594 forgives it and play goes on. BS alone does nothing (the code only looks at it with DEL held). Measured: giving up with F1 with DEL+BS does not take a life, and without them it does (<code>work/prueba_teclas.py</code>). The disk does the same (b:40F1).

## The other keys

- **F** at start-up: the FM-PAC SRAM is not used (b0:4147).
- **F1**: give up (b0:5617).
- **F2**: read every frame and does nothing (Curiosities).
- **S** on the disk: save to disk when the stage ends (Cartridge and disk).

## The hidden bonus

Some stages have an item 0x0B covered by a wall (b03:BF3E): breaking it and touching it takes you to the bonus stage whose number is the last digit of the clock at that moment (10 if it is 0; on the second round, at random). It can be used once (0xE23F).
