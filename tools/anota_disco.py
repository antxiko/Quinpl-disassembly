#!/usr/bin/env python3
"""Las notas de cada modulo del disco: src/disco/<m>.notes = lo escrito a mano (src/disco/<m>.mano), lo pasado del
cartucho (src/disco/<m>.rom, tools/notas_disco.py) y los automaticos, como tools/anota.py: el nombre de cada rutina a
la que se llama (del mismo modulo o de los de siempre: juego y juego_8000), las variables de tools/variables.py
traducidas a la RAM del disco (work/disco/traduccion.json) y los modismos. A mano manda sobre lo pasado, y los dos
sobre lo automatico.

Uso: anota_disco.py          escribe src/disco/<m>.notes de todos los modulos
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import disco_modulos as DM  # noqa: E402
import variables as V  # noqa: E402

FIJOS = ("juego", "juego_8000")      # siempre en memoria: sus nombres valen desde cualquier modulo
RE_INS = re.compile(r"^\t(\S[^;]*?)\s*;([0-9a-fA-F]{4})\b")
RE_DIR = re.compile(r"\b0?([0-9a-f]{4})h\b")
RE_SALTO = re.compile(r"^(call|jp)\s+(?:(?:n?z|n?c|p[oe]?|m),)?(\w+)$")


def lineas_de(m):
    ruta = [os.path.join(RAIZ, "src", "disco", m + ".mano")]
    if m.startswith("musica_"):                 # lo escrito a mano para todos los de su clase
        ruta.append(os.path.join(RAIZ, "src", "disco", m.rsplit("_", 1)[0] + ".mano"))
    ruta.append(os.path.join(RAIZ, "src", "disco", m + ".rom"))
    out = []
    for r in ruta:
        if os.path.exists(r):
            out += [ln.rstrip("\n") for ln in open(r, encoding="utf-8") if ln.strip() and not ln.startswith("#")]
    return out


def clave(ln):
    p = ln.split(None, 2)
    return (p[0], int(p[1], 0)) if len(p) >= 2 and p[0] in ("L", "C", "D", "F") else None


def nombres(m):
    out = {}
    for mm in set((m,) + FIJOS):
        for ln in lineas_de(mm):
            p = ln.split(None, 3)
            if len(p) >= 3 and p[0] == "L":
                desc = re.sub(r"\s*\[b[0-9A-F]{2}:[0-9A-F]{4}\]$", "", p[3] if len(p) > 3 else "")
                out[int(p[1], 0)] = (p[2], re.split(r"[:;(]", desc)[0].strip()[:60], mm)
    return out


def main():
    tr = {int(k, 16): int(v, 16) for k, v in json.load(open(os.path.join(RAIZ, "work", "disco",
                                                                         "traduccion.json"))).items()}
    variables = {tr[k]: v for k, v in V.VARIABLES.items() if k in tr}
    for m in DM.MODULOS:
        propias = lineas_de(m)
        # a mano (.mano) va primero en lineas_de: lo pasado no pisa lo que ya tiene direccion
        vistos, compuestas = set(), []
        for ln in propias:
            k = clave(ln)
            if k is None or k not in vistos:
                compuestas.append(ln)
                if k:
                    vistos.add(k)
        hechos = {k[1] for k in vistos if k[0] == "C"}
        nom = nombres(m)
        asm = os.path.join(RAIZ, "src", "disco", "quinpl_%s.asm" % m)
        auto = []
        lin = []
        if os.path.exists(asm):
            for ln in open(asm, encoding="utf-8"):
                mm = RE_INS.match(ln)
                if not mm or ln.startswith("\tdef"):
                    continue
                ins, ad = re.sub(r"\s+", " ", mm.group(1)), int(mm.group(2), 16)
                if ad in hechos:
                    lin.append((ad, ins))
                    continue
                txt = None
                s = RE_SALTO.match(ins)
                if s:
                    t = s.group(2)
                    dst = int(t[2:], 16) if re.match(r"^L_[0-9A-F]{4}$", t) else (
                        int(t.rstrip("h"), 16) if re.match(r"^0?[0-9a-f]{4}h$", t) else None)
                    if dst is not None and dst in nom:
                        n, d, mod = nom[dst]
                        txt = n + (": " + d if d else "") + ("" if mod == m else " (%s)" % mod)
                if txt is None:
                    for x in RE_DIR.finditer(ins):
                        v = int(x.group(1), 16)
                        if v in variables and not ins.startswith(("jp", "call", "jr", "djnz")):
                            txt = "0x%04X %s" % (v, variables[v])
                            break
                if txt is None and m.startswith("musica_"):
                    # el motor de sonido: IY apunta a la ficha de un canal (la del cartucho, b14)
                    f = re.search(r"\(iy\+0?([0-9a-f]+)h\)", ins)
                    ficha = V.CANAL_FM if m.startswith("musica_fm") else V.CANAL_PSG
                    if f and int(f.group(1), 16) in ficha:
                        txt = "+0x%02X %s" % (int(f.group(1), 16), ficha[int(f.group(1), 16)])
                if txt:
                    auto.append("C %#06x %s" % (ad, txt))
                    hechos.add(ad)
                lin.append((ad, ins))
        # modismos (los mismos de tools/variables.py): secuencias que hacen siempre lo mismo
        i = 0
        while i < len(lin):
            for pat in V.MODISMOS:
                if i + len(pat) > len(lin):
                    continue
                if all(re.fullmatch(rx, lin[i + k][1]) for k, (rx, _) in enumerate(pat)):
                    for k, (rx, com) in enumerate(pat):
                        a2 = lin[i + k][0]
                        if com and a2 not in hechos:
                            g = re.fullmatch(rx, lin[i + k][1])
                            auto.append("C %#06x %s" % (a2, com.format(*g.groups()) if g.groups() else com))
                            hechos.add(a2)
                    i += len(pat) - 1
                    break
            i += 1
        with open(os.path.join(RAIZ, "src", "disco", m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(compuestas + ["# --- AUTO (tools/anota_disco.py) ---"] + auto) + "\n")
        print("%-14s %5d notas, %5d automaticas" % (m, len(compuestas), len(auto)))


if __name__ == "__main__":
    main()
