#!/usr/bin/env python3
"""Los modulos de codigo del disquete: los corta del .dsk, los traza desde los bytes que se ejecutan de verdad
(work/cob_disco.json, tools/disco_run.py) mas las entradas de src/disco/<modulo>.entries, y deja lo mismo que
tools/bancos.py para que tools/mkasm.py haga el listado: work/disco/<modulo>.{bin,trace.json,blocks}.

Uso:  disco.py trazar           corta y traza todos
      disco.py org <modulo>     el org (para el Makefile)
      disco.py nombres          los modulos
      disco.py monta <salida>   rehace el .dsk: los modulos ensamblados (work/disco/<m>.out.bin) y lo demas del
                                original
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import disco_modulos as DM  # noqa: E402
import z80trace as Z  # noqa: E402

SECTOR = 512
DSK = os.path.join(RAIZ, "disk", "quinpl.dsk")
WORK = os.path.join(RAIZ, "work", "disco")


def dsk():
    return open(DSK, "rb").read()


def lee_entradas(m):
    # los modulos de musica de una clase comparten tambien src/disco/musica_<clase>.entries (el mismo motor)
    rutas = [os.path.join(RAIZ, "src", "disco", "%s.entries" % m)]
    if m.startswith("musica_"):
        rutas.append(os.path.join(RAIZ, "src", "disco", "%s.entries" % m.rsplit("_", 1)[0]))
    ents, nocode = [], []
    for ruta in rutas:
        if not os.path.exists(ruta):
            continue
        for ln in open(ruta, encoding="utf-8"):
            ln = ln.split("#")[0].strip()
            if not ln:
                continue
            p = ln.split()
            if p[0] == "!datos":
                nocode.append((int(p[1], 0), int(p[2], 0)))
            else:
                ents.append(int(p[0], 0))
    return ents, nocode


def ejecutados(m):
    """Las direcciones (en el org del modulo) de los bytes del modulo que se ejecutan en la cobertura. Los modulos de
    musica de una clase (psg / fm) llevan el mismo motor en las mismas direcciones: lo ejecutado en cualquiera de
    ellos vale para todos los de su clase."""
    cob = json.load(open(os.path.join(RAIZ, "work", "cob_disco.json")))
    clase = [m] if not m.startswith("musica_") else [x for x in DM.MODULOS if x.rsplit("_", 1)[0] == m.rsplit("_", 1)[0]]
    org = DM.MODULOS[m][2]
    out = set()
    for x in clase:
        sec, n = DM.MODULOS[x][:2]
        ini, fin = sec * SECTOR, (sec + n) * SECTOR
        out |= {org + o - ini for o in cob["codigo"] if ini <= o < fin}
    return sorted(out)


def trazar(m, d):
    sec, n, org = DM.MODULOS[m][:3]
    datos = d[sec * SECTOR:(sec + n) * SECTOR]
    os.makedirs(WORK, exist_ok=True)
    open(os.path.join(WORK, m + ".bin"), "wb").write(datos)
    ents, nocode = lee_entradas(m)
    t0 = Z.Tracer(datos, org, nocode=nocode)
    ej = set(ejecutados(m))
    t0.trace(sorted(set(ents) | ej))
    # se traza desde los comienzos de tramo (los ejecutados a los que no se cae desde la instruccion de antes): asi
    # las etiquetas salen donde se llega saltando, y el trazador anade los destinos que ve
    caen = {a + t0.ilen(a) for a in ej if a in t0.starts and t0.byte(a) not in (0xC3, 0xC9, 0x18, 0xE9)}
    t = Z.Tracer(datos, org, nocode=nocode)
    t.trace(sorted(set(ents) | {a for a in ej if a not in caen}))
    bl = t.blocks()
    pre = os.path.join(WORK, m)
    Z.write_z80dasm_blocks(bl, pre + ".blocks")
    r = t.report()
    json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind], params=[],
                   externos=[], copias=[], blocks=[[k, a, b] for k, a, b in bl]),
              open(pre + ".trace.json", "w"), indent=1)
    return r


def monta(salida):
    d = bytearray(dsk())
    for m, v in DM.MODULOS.items():
        sec, n = v[:2]
        out = os.path.join(WORK, m + ".out.bin")
        b = open(out, "rb").read()
        assert len(b) == n * SECTOR, (m, len(b))
        d[sec * SECTOR:(sec + n) * SECTOR] = b
    open(salida, "wb").write(bytes(d))


def main(argv):
    if len(argv) > 1 and argv[1] == "trazar":
        d = dsk()
        for m in DM.MODULOS:
            r = trazar(m, d)
            print("%-14s org %#06x  codigo %5d (%5.1f %%)  ciegos %d" % (m, DM.MODULOS[m][2], r["code_bytes"],
                                                                     r["coverage"] * 100, r["blind_jumps"]))
    elif len(argv) > 2 and argv[1] == "org":
        print("%#06x" % DM.MODULOS[argv[2]][2])
    elif len(argv) > 1 and argv[1] == "nombres":
        print(" ".join(DM.MODULOS))
    elif len(argv) > 2 and argv[1] == "monta":
        monta(argv[2])
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
