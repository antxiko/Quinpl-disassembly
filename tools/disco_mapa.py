#!/usr/bin/env python3
"""El mapa de sectores del disquete: cada sector con su dueno. Lo medido sale de ejecutar el disco
(work/cob_disco.json: cada lectura de PHYDIO/BDOS con su sector, cuantos, destino y quien la pide, y los bytes del
disco que se ejecutan); lo que ninguna lectura toca se explica aqui a mano (RESTO).

Uso: disco_mapa.py lecturas     las lecturas distintas, por sector
     disco_mapa.py mapa         tramos de sectores con su dueno; sale con 1 si queda alguno sin dueno
     disco_mapa.py codigo       los tramos de bytes ejecutados, por sector
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SECTORES = 1440
SECTOR = 512

# Los tramos que no lee el juego, explicados a mano: (desde, hasta (sin incluir), que son).
RESTO = []


def carga():
    return json.load(open(os.path.join(RAIZ, "work", "cob_disco.json")))


def duenos():
    c = carga()
    dueno = [None] * SECTORES
    for tipo, sec, n, dest, quien in c["lecturas"]:
        for k in range(n):
            if dueno[sec + k] is None:
                dueno[sec + k] = "%s: %d desde 0x%03X a 0x%04X (pide 0x%04X)" % (tipo, n, sec, dest, quien)
    for a, b, que in RESTO:
        for k in range(a, b):
            dueno[k] = dueno[k] or que
    return dueno


def tramos(dueno):
    out = []
    for k, d in enumerate(dueno):
        if out and out[-1][2] == d:
            out[-1][1] = k + 1
        else:
            out.append([k, k + 1, d])
    return out


def main(argv):
    if len(argv) > 1 and argv[1] == "lecturas":
        for l in sorted(carga()["lecturas"], key=lambda x: (x[1], x[2])):
            print("%-6s sector 0x%03X x%-3d -> 0x%04X  (llama 0x%04X)" % tuple(l))
        return 0
    if len(argv) > 1 and argv[1] == "codigo":
        cod = sorted(carga()["codigo"])
        tr = []
        for o in cod:
            if tr and o <= tr[-1][1] + 8:
                tr[-1][1] = o
            else:
                tr.append([o, o])
        for a, b in tr:
            print("bytes 0x%06X-0x%06X  sectores 0x%03X-0x%03X" % (a, b, a // SECTOR, b // SECTOR))
        return 0
    sin = 0
    for a, b, d in tramos(duenos()):
        print("0x%03X-0x%03X  %4d  %s" % (a, b - 1, b - a, d or "SIN DUENO"))
        if d is None:
            sin += b - a
    print("sectores sin dueno: %d" % sin)
    return 1 if sin else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
