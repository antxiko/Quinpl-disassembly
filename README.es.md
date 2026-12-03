# Quinpl - desensamblado comentado (cartucho y disquete)

*(Also [in English](README.md).)*

El desensamblado comentado de **Quinpl** (クインプル, Bit2, 1988) para MSX2: el cartucho (MegaROM de 256 KB con mapper
ASCII de 8 KB, 128 KB distintos) y el disquete para MSX2+, los dos en un repositorio.

- `src/quinpl_b00.asm` ... `b17.asm`: los 16 bancos distintos, comentados, que reensamblan byte a byte la ROM
  (`make verify`). Cada byte explicado: 29.367 bytes de codigo y 101.705 de datos, el 40,0 % de las instrucciones
  comentadas, ninguna rutina por debajo del 10 %.
- `src/disco/`: los 24 modulos del disquete, que rehacen el .dsk byte a byte (`make disco-verify`), el 42,3 %
  comentado, ningun sector sin dueno.
- Las 52 fases montadas por el juego; las demos y los jefes en GIF; las 13 canciones en PSG y MSX-MUSIC, y las del
  disquete, identicas a openMSX; las imagenes de SCREEN 12; todos los textos traducidos; los sprites con quien los usa;
  la tabla rutina a rutina entre cartucho y disquete; y lo que guardan dentro (Nyancle, Gryzor).

La web: **https://antxiko.github.io/Quinpl-disassembly/es/**

## Volver a montarlo

Ni la ROM ni el disquete se distribuyen. Pon tu cartucho en la raiz como `quinpl.rom` (sha1 `c82c6e05...`) y el
disquete en `disk/quinpl.dsk` (sha1 `b96445ff...`), y ejecuta `make`. El detalle, en
[POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de Bit2 y de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el
analisis y la documentacion de este repositorio. Ver [AVISO-LEGAL](AVISO-LEGAL.md).
