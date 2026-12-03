#!/usr/bin/env python3
"""Las fases enteras, dibujadas desde los datos con el codigo del juego: tools/quinpl_run.en_fase(n) deja que el juego
monte el mapa (b02:93F8: 0xC000 las casillas, 32 por fila; 0x1000 mas alla la Y de su juego de letras) y cargue
las letras en la pagina 3 de la VRAM (el titulo, b0:4181); cada casilla es la letra (casilla & 31, casilla >> 5) del
juego de su Y. Se pinta del tramo de arriba (fila 22 * 0xE015) a la de abajo (0xCB00 = fila 0x58, el suelo).

Uso:  fases.py <fase> <salida.png>      una (fase 0-0x33)
      fases.py todas <carpeta>          las 52
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from quinpl_run import en_fase  # noqa: E402

FILAS = 0x58 + 1          # de 0xC000 a 0xCB1F: la fila de abajo del todo es la de 0xCB00


def mapa(n):
    g = en_fase(n)
    g.cuadros(120)
    return g


def dibuja(g):
    from PIL import Image
    v = g.vdp
    pal = [v.rgb(c) for c in range(16)]
    alto = 22 * g.mem[0xE015]                  # el tramo de arriba (b02:9443: 0xE015, 3 abajo ... 0 arriba)
    filas = list(range(alto, FILAS))
    im = Image.new("RGB", (256, 8 * len(filas)))
    px = im.load()
    for k, f in enumerate(filas):
        for col in range(32):
            a = 0xC000 + f * 32 + col
            cas = g.mem[a]
            yl = g.mem[a + 0x1000]
            ox = (cas & 31) * 8
            oy = 0x300 + (yl + (cas >> 5) * 8) % 256
            for y in range(8):
                for x in range(8):
                    px[col * 8 + x, k * 8 + y] = pal[v.punto(ox + x, oy + y)]
    return im


if __name__ == "__main__":
    if len(sys.argv) == 3 and sys.argv[1] == "todas":
        os.makedirs(sys.argv[2], exist_ok=True)
        for n in range(0x34):
            dibuja(mapa(n)).save(os.path.join(sys.argv[2], "fase%02d.png" % (n + 1)))
            print(n + 1, flush=True)
    elif len(sys.argv) == 3:
        dibuja(mapa(int(sys.argv[1], 0))).save(sys.argv[2])
    else:
        sys.exit(__doc__)
