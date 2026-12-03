"""Coteja la primera imagen de la introduccion: nuestra VRAM al pedir el motor de sonido (0x130, PSG) contra la de
openMSX (turbo R GT) al pedir el suyo (0x19C, FM): justo despues de cargar la imagen."""
import sys; sys.path.insert(0,'tools')
from disco_run import Disco
class D(Disco):
    vram = None
    def phydio(self):
        sec = (self.d << 8) | self.e
        if sec == 0x130 and self.vram is None and self.vdp.r[25] & 8:
            self.vram = bytes(self.vdp.vram[:256 * 212])
        super().phydio()
d = D(); d.arranca()
while d.vram is None and d.cuadro < 3000:
    d.cuadros(20)
o = open('work/omsx_disco/s19C.vram', 'rb').read()[:256 * 212]
dif = [i for i, (a, b) in enumerate(zip(d.vram, o)) if a != b]
print('imagen 1: bytes distintos con openMSX', len(dif), 'de', len(o))
if dif:
    filas = sorted({i // 256 for i in dif}); print('filas', filas[:3], filas[-3:], len(filas))
