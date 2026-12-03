#!/usr/bin/env python3
"""Coteja las cuatro imagenes de SCREEN 12 de la introduccion: nuestra VRAM cada vez que, tras pintar una imagen,
pinta_imagen (b:60BF) recarga el modulo de musica (b:71E7: sector 0x130 sin MSX-MUSIC) contra la de openMSX (turbo R
GT, que pide el de MSX-MUSIC, 0x19C) en el mismo punto: work/omsx_disco/s19C.vram, s19C_2, _3 y _4 (tools/lanza_disco.ps1
-sectores "280 2F0 360 19C" -maquina Panasonic_FS-A1GT). Se compara la pagina que se ve (R#2), 256 x 212 bytes.

Uso: coteja_intro.py
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from disco_run import Disco  # noqa: E402

TAM = 256 * 212


class D(Disco):
    def __init__(self):
        super().__init__()
        self.imagenes = []

    def phydio(self):
        sec = (self.d << 8) | self.e
        if sec == 0x130 and self.vdp.r[25] & 8 and len(self.imagenes) < 4:
            pag = (self.vdp.r[2] >> 5) & 1
            self.imagenes.append((pag, bytes(self.vdp.vram[pag * 0x10000:pag * 0x10000 + TAM])))
        super().phydio()


def main():
    d = D()
    d.arranca()
    while len(d.imagenes) < 4 and d.cuadro < 8000:
        d.cuadros(20)
    malas = 0
    for k, (pag, v) in enumerate(d.imagenes):
        nombre = "s19C" + ("" if k == 0 else "_%d" % (k + 1))
        o = open(os.path.join(RAIZ, "work", "omsx_disco", nombre + ".vram"), "rb").read()
        o = o[pag * 0x10000:pag * 0x10000 + TAM]
        dif = sum(1 for a, b in zip(v, o) if a != b)
        malas += dif
        print("imagen %d (pagina %d): bytes distintos con openMSX %d de %d" % (k + 1, pag, dif, TAM))
    return malas


if __name__ == "__main__":
    sys.exit(1 if main() else 0)
