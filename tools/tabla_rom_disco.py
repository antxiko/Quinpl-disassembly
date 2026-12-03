#!/usr/bin/env python3
"""La tabla ROM contra disquete, rutina a rutina, para la web: tools/coteja_rom_disco.empareja() da el veredicto de
cada rutina con nombre del cartucho (IGUAL, MOVIDA, CAMBIADA, NO ESTA) y su sitio en el disco; y las rutinas con
nombre del disco sin pareja en el cartucho (sus notas no llevan [bNN:XXXX]) son las nuevas.

Uso:  tabla_rom_disco.py        -> work/tabla_rom_disco.json y el resumen por banco
"""
import json
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)

MODULOS = ("arranque", "cargador", "juego", "juego_8000", "partida", "jefes", "musica_psg_0", "musica_fm_0")


def descripciones_rom():
    out = {}
    for f in sorted(os.listdir(os.path.join(RAIZ, "src"))):
        m = re.match(r"b([0-9A-F]{2})\.notes$", f)
        if not m:
            continue
        for ln in open(os.path.join(RAIZ, "src", f), encoding="utf-8"):
            p = ln.rstrip("\n").split(None, 3)
            if len(p) >= 3 and p[0] == "L":
                out[(int(m.group(1), 16), p[2])] = p[3] if len(p) > 3 else ""
    return out


def nuevas_disco():
    out = []
    for m in MODULOS:
        for ln in open(os.path.join(RAIZ, "src", "disco", m + ".notes"), encoding="utf-8"):
            p = ln.rstrip("\n").split(None, 3)
            if len(p) >= 3 and p[0] == "L" and not re.search(r"\[b[0-9A-F]{2}:[0-9A-F]{4}", ln):
                out.append(dict(modulo=m, dir="%04X" % int(p[1], 0), nombre=p[2], desc=p[3] if len(p) > 3 else ""))
    return out


def main():
    import coteja_rom_disco as R
    desc = descripciones_rom()
    pares = R.empareja()
    filas = []
    for (b, nom), (v, m, dd, a, fin) in sorted(pares.items(), key=lambda x: (x[0][0], x[1][3])):
        filas.append(dict(banco="%02X" % b, dir="%04X" % a, nombre=nom, veredicto=v, modulo=m or "",
                          disco=("%04X" % dd) if dd is not None else "", desc=desc.get((b, nom), "")))
    resumen = {}
    for f in filas:
        resumen.setdefault(f["banco"], {}).setdefault(f["veredicto"], 0)
        resumen[f["banco"]][f["veredicto"]] += 1
    nuevas = nuevas_disco()
    json.dump(dict(rutinas=filas, resumen=resumen, nuevas=nuevas),
              open(os.path.join(RAIZ, "work", "tabla_rom_disco.json"), "w", encoding="utf-8"), indent=0,
              ensure_ascii=False)
    for b, c in sorted(resumen.items()):
        print("b%s" % b, "  ".join("%s %d" % (v, c.get(v, 0)) for v in ("IGUAL", "MOVIDA", "CAMBIADA", "NO ESTA")))
    print("nuevas en el disco:", len(nuevas))


if __name__ == "__main__":
    main()
