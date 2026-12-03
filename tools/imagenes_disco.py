#!/usr/bin/env python3
"""Las seis imagenes de SCREEN 12 del disquete (solo con MSX2+): las cuatro de la introduccion (sectores 0x210, 0x280,
0x2F0, 0x360; b:607B) y las dos del final (0x3D0, y 0x440 en la segunda vuelta; b:6048). Y una septima que el juego no usa: el gato de
Nyancle en 0x500-0x56F. Todas las pinta la misma
rutina, imagen (juego_8000:809F, 112 sectores cada una), en nuestro emulador del disco, y se pasan de YJK a RGB
(tools/yjk.py). Las cuatro de la introduccion son las mismas, byte a byte, que la VRAM de openMSX (tools/coteja_intro.py).
Las del final no se ven sin acabar el juego: aqui la introduccion corre igual pero la lectura de su primera imagen
(sectores 0x210-0x27F) se desvia a los de la imagen del final; asi las pinta el mismo camino que las cotejadas.

Salen dos de cada una: la real (256 x 212, 1:1) y la de ensenar (x2 con NEAREST, sin suavizar).

Uso:  imagenes_disco.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import coteja_intro as CI  # noqa: E402

INTRO = ["intro-1", "intro-2", "intro-3", "intro-4"]
FINAL = [(0x3D0, "final-1"), (0x440, "final-2"),
         (0x500, "nyancle")]          # SIN USO: ningun codigo pide 0x500 (tools/disco_mapa.py)


class Desvia(CI.D):
    def __init__(self, a):
        super().__init__()
        self.destino = a

    def phydio(self):
        sec = (self.d << 8) | self.e
        if 0x210 <= sec < 0x280:
            sec += self.destino - 0x210
            self.d, self.e = sec >> 8, sec & 0xFF
        super().phydio()


def corre(d):
    d.arranca()
    while len(d.imagenes) < 1 and d.cuadro < 8000:
        d.cuadros(20)
    return d


def guarda(d, pag, vram, carpeta, nombre):
    from yjk import yjk
    im = yjk(vram)
    im.save(os.path.join(carpeta, nombre + ".png"))
    im.resize((512, 424), 0).save(os.path.join(carpeta, nombre + "_x2.png"))
    print(nombre, "pagina", pag)


def main(carpeta):
    os.makedirs(carpeta, exist_ok=True)
    d = CI.D()
    d.arranca()
    while len(d.imagenes) < 4 and d.cuadro < 8000:
        d.cuadros(20)
    for (pag, vram), nombre in zip(d.imagenes, INTRO):
        guarda(d, pag, vram, carpeta, nombre)
    for sec, nombre in FINAL:
        d = corre(Desvia(sec))
        pag, vram = d.imagenes[0]
        guarda(d, pag, vram, carpeta, nombre)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
