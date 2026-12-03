#!/usr/bin/env python3
"""Coteja una cancion grabada en openMSX (tools/lanza_musica.ps1 + omsx_musica.tcl) con la que toca nuestro motor
(tools/musica.py): el estado de los registros del PSG (0-13) y del OPLL (0x100 + n) al acabar cada cuadro, desde la
peticion. Solo cuentan los registros que el motor ya ha escrito (antes, su valor viene de lo que sonara).

Uso:  coteja_musica.py <carpeta de work/musica> <n> [fm]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)


def lee_omsx(ruta):
    cuadros, empezado = [], False
    for ln in open(ruta):
        p = ln.split()
        if not p:
            continue
        if p[0] == "S":
            empezado = True
        elif p[0] == "F" and empezado:
            cuadros.append([])
        elif p[0] in ("W", "O") and cuadros:
            r = int(p[1]) if p[0] == "W" else 0x100 + int(p[2 - 1])
            v = int(p[2])
            if p[0] == "W" and r > 13:
                continue                    # R#14/15: los mandos, no la musica
            cuadros[-1].append((r, v))
    return cuadros


def estados(cuadros):
    regs, out = {}, []
    for c in cuadros:
        for r, v in c:
            regs[r] = v
        out.append(dict(regs))
    return out


def coteja(carpeta, n, fm=False):
    import musica as MU
    om = lee_omsx(os.path.join(carpeta, "escrituras.txt"))
    g, gr = MU.maquina(fm)
    nuestros, vuelta, parado = MU.toca(g, gr, n, maximo=len(om))
    nuestros = [[(r, v) for r, v in c if r < 14 or r >= 0x100] for c in nuestros]
    a, b = estados(om), estados(nuestros)
    k = min(len(a), len(b))
    distintos = [i for i in range(k) if a[i] != b[i]]
    print("%s: %d cuadros de openMSX, %d nuestros, %d comparados, %d distintos%s" % (
        os.path.basename(carpeta), len(a), len(b), k, len(distintos),
        (" (el primero, %d: %s)" % (distintos[0], sorted(set(a[distintos[0]].items()) ^ set(b[distintos[0]].items()))[:6]))
        if distintos else ""))
    return len(distintos), k


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    coteja(sys.argv[1], int(sys.argv[2], 16), len(sys.argv) > 3 and sys.argv[3] == "fm")
