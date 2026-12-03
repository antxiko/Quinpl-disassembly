#!/usr/bin/env python3
"""El cartucho ejecutado: tools/ejecuta.py (Z80, interrupcion por cuadro, la BIOS en Python, lo que se apunta)
con el mapper ASCII de 8 KB y el V9938 del MSX2 (tools/msx2run.py).

El mapper (ASCII8, la base de juegos de openMSX para este sha1): escribir n en 0x6000-0x67FF, 0x6800-0x6FFF,
0x7000-0x77FF o 0x7800-0x7FFF pone el banco n de 8 KB en 0x4000, 0x6000, 0x8000 o 0xA000. El fichero son 256 KB
(32 bancos) pero solo 16 distintos: los 8-15 repiten los 0-7 y los 24-31 los 16-23. El juego usa 0-7 y 0x10-0x17.

Uso:  quinpl_run.py cobertura N [salida.json]   corre N cuadros sin tocar nada y apunta cada (banco, pc)
                                                ejecutado y cada byte leido como dato
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from ejecuta import Partida  # noqa: E402

VENTANAS = {0x6000: 0x4000, 0x6800: 0x6000, 0x7000: 0x8000, 0x7800: 0xA000}


class Quinpl(Partida):
    def __init__(self, rom=None):
        if rom is None:
            rom = open(os.path.join(RAIZ, "quinpl.rom"), "rb").read()
        super().__init__(rom, msx2=True)
        for v, b in ((0x4000, 0), (0x6000, 0), (0x8000, 0), (0xA000, 0)):
            self.pon_banco(v, b)

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        if 0x6000 <= d < 0x8000:
            self.pon_banco(VENTANAS[d & 0xF800], v & 0x1F)
            return
        if 0x4000 <= d < 0xC000:
            return                                  # escribir en la ROM no hace nada
        self.mem[d] = v

    def bios(self, pc):
        """La BIOS de verdad acaba DISSCR, ENASCR, WRTVDP, WRTPSG y SNSMAT con `ei`: el juego hace `di` en b0:4043 y no vuelve a
        abrir las interrupciones hasta el ENASCR de b0:41F5 (el titulo); b0:5906 hace `di` y vuelve tras WRTPSG."""
        super().bios(pc)
        if pc in (0x0041, 0x0044, 0x0047, 0x0093, 0x0141):
            self.iff = True

    def arranca(self):
        self.arranca_cartucho(0x4010)

    def rutina(self, pc, **regs):
        guarda = (self.pc, self.sp, self.iff)
        self.iff = False
        self.llama(pc, **regs)
        self.pc, self.sp, self.iff = guarda


def en_fase(fase, modo=0, vuelta=0):
    """Una partida de verdad que empieza en la fase `fase` (0-0x33): titulo, 2P si modo = 1 (abajo en el titulo,
    b0:4222), el boton (0xE600), y al llegar a b0:4282 (la fase, con 0xE010 ya borrada en b0:425B) se pone la
    fase y la vuelta (0xE013). Lo demas lo hace el juego: tanda (b0:5F61), mapa, jefes."""
    g = Quinpl()
    g.arranca()
    g.cuadros(700)
    if modo:
        g.palanca = {0: 5}
        g.cuadros(3)
        g.palanca = {}
        g.cuadros(3)
    g.mem[0xE600] = 0xFF                 # el boton, como lo deja b0:5680 (el bucle del titulo lo mira en b0:4215)
    for _ in range(2_000_000):
        if g.pc == 0x4282:
            break
        g.paso()
    else:
        raise RuntimeError("no llega a b0:4282")
    g.mem[0xE010] = fase
    g.mem[0xE013] = vuelta
    return g


def cobertura(n, salida=None, teclas=None):
    import time
    t0 = time.time()
    g = Quinpl()
    g.arranca()
    g.cuadros(n)
    print("%.0f s" % (time.time() - t0))
    ej = sorted({k for k in g.ejecutado if k[0] is not None}, key=lambda k: (k[0], k[1]))
    le = sorted({k for k in g.leido if k[0] is not None}, key=lambda k: (k[0], k[1]))
    por = {}
    for b, pc in ej:
        por[(b, pc & 0xE000)] = por.get((b, pc & 0xE000), 0) + 1
    print("cuadros %d, pc %04X; instrucciones distintas por (banco, ventana): %s" % (
        g.cuadro, g.pc, {"%02X@%04X" % k: v for k, v in sorted(por.items())}))
    if salida:
        json.dump(dict(ejecutado=ej, leido=le), open(salida, "w"))
    return g


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "cobertura":
        cobertura(int(sys.argv[2]), sys.argv[3] if len(sys.argv) > 3 else None)
    else:
        sys.exit(__doc__)
