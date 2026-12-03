#!/usr/bin/env python3
"""Coteja el PSG que escribe el juego en openMSX (tools/lanza_psg.ps1 + omsx_psg.tcl) con tools/musica.py.

Desde la peticion de la cancion (`S n` de la sonda), cada cuadro del motor (`F`) y sus escrituras (`W r v`) dan el
ESTADO de los registros 0-13 del PSG al acabar ese cuadro; se compara con el estado que da musica.py ejecutando el
mismo motor en nuestro emulador, partiendo del mismo estado del chip. Cuenta los cuadros distintos.

Uso:  coteja_psg.py work/psg_NN/psg.txt
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import musica  # noqa: E402


def lee(ruta):
    """(numero, estado inicial, [escrituras por cuadro]) desde la primera peticion."""
    num, psg, cuadros, ram = None, [0] * 16, [], None
    for ln in open(ruta):
        p = ln.split()
        if not p:
            continue
        if p[0] == "M" and num is None:
            ram = bytes.fromhex(p[1])               # 0xCF20-0xCFA5 al pedir (PSG_MRAM)
        elif p[0] == "W":
            r, v = int(p[1]) & 15, int(p[2])
            if num is not None and cuadros:
                cuadros[-1].append((r, v))
            elif num is None:
                psg[r] = v
        elif p[0] == "S" and num is None:
            num, ini = int(p[1]), list(psg)
        elif p[0] == "F" and num is not None:
            cuadros.append([])
    lee.ram = ram
    return num, ini, cuadros


def estados(ini, cuadros):
    psg, out = list(ini), []
    for c in cuadros:
        for r, v in c:
            psg[r] = v
        out.append(tuple(psg[:14]))
    return out


def coteja(ruta, maximo=None, maquina=None):
    num, ini, omsx = lee(ruta)
    omsx = omsx[:maximo] if maximo else omsx
    g, gr = maquina or musica.maquina()
    siembra = {0xCFA4: lee.ram[0x84], 0xCFA5: lee.ram[0x85]} if lee.ram else None
    nuestro, vuelta, parado = musica.toca(g, gr, num, maximo=len(omsx), corta=False, siembra=siembra)
    a, b = estados(ini, omsx), estados(ini, nuestro)
    n = min(len(a), len(b))
    malos = [k for k in range(n) if a[k] != b[k]]
    print("cancion %d: %d cuadros cotejados, %d distintos%s" % (num, n, len(malos),
          (" (el primero en el %d)" % malos[0]) if malos else ""))
    return num, n, len(malos)


if __name__ == "__main__":
    coteja(sys.argv[1])
