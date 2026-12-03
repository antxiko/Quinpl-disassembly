#!/usr/bin/env python3
"""Las notas del cartucho pasadas a los listados del disco, donde el codigo es el mismo.

1. tools/coteja_rom_disco.empareja() dice donde esta cada rutina de la ROM en el disco (IGUAL o MOVIDA: las mismas
   instrucciones, con otras direcciones).
2. Recorriendo cada pareja instruccion a instruccion, cada operando de 16 bits distinto da una traduccion de la
   ROM al disco (0xE231 -> 0xBD31, 0xE000 -> 0xBC00 ...): la mas repetida para cada valor; si dos origenes dan el
   mismo destino, ninguno de los dos se usa (dudoso).
3. Las L, C y B de src/bNN.mano de esas rutinas pasan a su direccion del disco, con las direcciones del texto
   traducidas; lo que no tiene traduccion medida se queda como estaba y lleva delante "(ROM)".

Escribe src/disco/<modulo>.rom (no se toca a mano: lo rehace este programa) y work/disco/traduccion.json.

Uso: notas_disco.py           escribe
     notas_disco.py cuenta    cuantas notas pasarian a cada modulo
"""
import json
import os
import re
import sys
from collections import Counter, defaultdict

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import coteja_rom_disco as R  # noqa: E402

RE_HEX = re.compile(r"\b(?:0x|b0?[0-9A-Fa-f]{1,2}:)?([0-9A-Fa-f]{4})\b")


def operandos(datos, org, a, n):
    b = datos[a - org:a - org + n]
    if n >= 3 and b[0] not in (0xDD, 0xFD, 0xED, 0xCB):
        return b[-2] | b[-1] << 8
    if n == 4 and b[0] in (0xDD, 0xFD, 0xED) and b[1] in (0x21, 0x22, 0x2A, 0x43, 0x4B, 0x53, 0x5B, 0x73, 0x7B):
        return b[-2] | b[-1] << 8
    return None


def traduccion(pares, rom, dis):
    votos = defaultdict(Counter)
    for (b, nom), (v, m, dd, a, fin) in pares.items():
        if v not in ("IGUAL", "MOVIDA"):
            continue
        datos, org, ins = rom[b]
        ddat, dorg, dins = dis[m]
        x, y = a, dd
        while x < fin:
            n = ins.get(x)
            if n is None:
                x += 1
                y += 1
                continue
            w1 = operandos(datos, org, x, n)
            w2 = operandos(ddat, dorg, y, n) if dins.get(y) == n else None
            if w1 is not None and w2 is not None and w1 >= 0x4000:
                votos[w1][w2] += 1
            x += n
            y += n
    tr = {w: c.most_common(1)[0][0] for w, c in votos.items()}
    # un destino al que llegan dos origenes distintos es dudoso (dos rutinas emparejadas que no hacen lo mismo con la
    # RAM): esas traducciones no se usan
    destinos = Counter(tr.values())
    return {w: v for w, v in tr.items() if destinos[v] == 1}


def traduce(texto, tr):
    def f(mm):
        w = int(mm.group(1), 16)
        if w in tr:
            return "0x%04X" % tr[w]
        return mm.group(0)
    return RE_HEX.sub(f, texto)


def notas_rom(b):
    # las .notes compuestas (a mano + automaticas de tools/anota.py): lo mismo que lleva el listado del cartucho
    ruta = os.path.join(RAIZ, "src", "b%02X.notes" % b)
    out = []
    if os.path.exists(ruta):
        for ln in open(ruta, encoding="utf-8"):
            p = ln.rstrip("\n").split(None, 2)
            if len(p) >= 2 and p[0] in ("L", "C", "B"):
                out.append((p[0], int(p[1], 0), p[2] if len(p) > 2 else ""))
    return out


def alinea(rom, dis, pares):
    """Instruccion a instruccion: {(banco, dir rom): (modulo, dir disco)} por las secuencias de esqueletos iguales
    (difflib) entre cada banco de la ROM y el modulo del disco donde estan la mayoria de sus rutinas emparejadas."""
    import difflib
    destino = defaultdict(Counter)
    for (b, nom), (v, m, dd, a, fin) in pares.items():
        if m:
            destino[b][m] += 1
    out = {}
    for b, m in sorted({(b, m) for b, cnt in destino.items() for m in cnt}):
        datos, org, ins = rom[b]
        ddat, dorg, dins = dis[m]

        def toks(dat, o, inst):
            lista = sorted(inst)
            return lista, [R.esqueleto(dat, o, x, x + inst[x], inst) for x in lista]
        ra, rt = toks(datos, org, ins)
        da, dt = toks(ddat, dorg, dins)
        sm = difflib.SequenceMatcher(None, rt, dt, autojunk=False)
        for i, j, n in sm.get_matching_blocks():
            if n < 3:
                continue                      # tramos de menos de 3 instrucciones iguales: casualidad
            for k in range(n):
                out.setdefault((b, ra[i + k]), []).append((m, da[j + k]))
    return out


def main(argv):
    pares = R.empareja()
    rom = R.rom_trazada()
    dis = {m: R.disco_trazado(m) for m in R.MODULOS_DISCO}
    tr = traduccion(pares, rom, dis)
    os.makedirs(os.path.join(RAIZ, "work", "disco"), exist_ok=True)
    json.dump({"%04X" % k: "%04X" % v for k, v in sorted(tr.items())},
              open(os.path.join(RAIZ, "work", "disco", "traduccion.json"), "w"), indent=0)
    por_mod = defaultdict(list)
    hechas = set()
    for b in C.BANCOS:
        ns = notas_rom(b)
        for (bb, nom), (v, m, dd, a, fin) in pares.items():
            if bb != b or v not in ("IGUAL", "MOVIDA"):
                continue
            for tipo, d, txt in ns:
                if a <= d < fin:
                    nd = dd + (d - a)
                    t = traduce(txt, tr)
                    hechas.add((b, d))
                    if tipo == "L":
                        nombre, _, desc = t.partition(" ")
                        por_mod[m].append("L %#06x %s %s [b%02X:%04X]" % (nd, nombre, desc, b, d))
                    else:
                        por_mod[m].append("%s %#06x %s" % (tipo, nd, t))
    # lo demas: instruccion a instruccion por las secuencias iguales (rutinas cambiadas en el disco)
    ali = alinea(rom, dis, pares)
    for b in C.BANCOS:
        for tipo, d, txt in notas_rom(b):
            if (b, d) in hechas or (b, d) not in ali:
                continue
            t = traduce(txt, tr)
            for m, nd in ali[(b, d)]:
                if tipo == "L":
                    nombre, _, desc = t.partition(" ")
                    por_mod[m].append("L %#06x %s %s [b%02X:%04X, la rutina cambia en el disco]" % (nd, nombre, desc,
                                                                                               b, d))
                else:
                    por_mod[m].append("%s %#06x %s" % (tipo, nd, t))
    # los modulos de musica llevan el mismo motor en las mismas direcciones: las notas de musica_psg_0 (y de
    # musica_fm_0) pasan a los demas de su clase donde los bytes de la instruccion son los mismos
    import disco as D
    import disco_modulos as DM
    dsk = D.dsk()
    for clase in ("psg", "fm"):
        base = "musica_%s_0" % clase
        if base not in por_mod:
            continue
        s0, n0, o0 = DM.MODULOS[base][:3]
        b0 = dsk[s0 * D.SECTOR:(s0 + n0) * D.SECTOR]
        for k in range(1, 9):
            m = "musica_%s_%d" % (clase, k)
            s1, n1, o1 = DM.MODULOS[m][:3]
            b1 = dsk[s1 * D.SECTOR:(s1 + n1) * D.SECTOR]
            for ln in por_mod[base]:
                ad = int(ln.split()[1], 0) - o0
                if b0[ad:ad + 4] == b1[ad:ad + 4]:
                    por_mod[m].append(ln)
    if len(argv) > 1 and argv[1] == "cuenta":
        for m, ls in sorted(por_mod.items()):
            print(m, len(ls))
        print("traducciones", len(tr))
        return
    os.makedirs(os.path.join(RAIZ, "src", "disco"), exist_ok=True)
    for m, ls in por_mod.items():
        with open(os.path.join(RAIZ, "src", "disco", m + ".rom"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Notas del cartucho pasadas a este modulo del disco (tools/notas_disco.py): NO tocar a mano.\n")
            f.write("\n".join(ls) + "\n")
        print(m, len(ls))


if __name__ == "__main__":
    main(sys.argv)
