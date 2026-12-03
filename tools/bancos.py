#!/usr/bin/env python3
"""Traza el cartucho entero, modulo a modulo, resolviendo las llamadas que cruzan el mapper y las copias en RAM.

Los modulos (tools/cartucho.py): b0 fijo en 0x4000, b1-b7 en la ventana de 0x8000 (puestos por b0:453C con
A = banco) y dos trozos de codigo que el arranque copia en la RAM (rc000 y rc880), trazados en su direccion de la
RAM. Cada llamada de b0 o de la RAM a la ventana va al banco que se puso antes en esa misma rutina (el ultimo
`ld a,n / call 453C`), o al de cartucho.BANCO_A_MANO. Se repite hasta que no aparece ninguna entrada nueva.

Uso:  bancos.py            traza y escribe work/<mod>.{blocks,trace.json} y work/<mod>.auto.entries
      bancos.py llamadas   cada llamada a la ventana con su banco (y como se ha sabido)
      bancos.py externos   los destinos fuera de todo modulo (BIOS, RAM)
"""
import json
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import z80trace as Z  # noqa: E402


def rom():
    with open(os.path.join(RAIZ, "quinpl.rom"), "rb") as f:
        return f.read()


def bytes_de(d, m):
    a, n, _ = C.MODULOS[m]
    return d[a:a + n]


def lee_entradas(ruta):
    ents, saltos, ajenos = [], {}, set()
    if not os.path.exists(ruta):
        return ents, saltos, ajenos
    for ln in open(ruta, encoding="utf-8"):
        ln = ln.split("#")[0].strip()
        if not ln:
            continue
        p = ln.split()
        if p[0].lower() == "!skip":
            saltos[int(p[1], 0)] = int(p[2], 0)
        elif p[0].lower() == "!ajeno":
            ajenos.add(int(p[1], 0))
        else:
            ents.append(int(p[0], 0))
    return ents, saltos, ajenos


def lee_nocode(ruta):
    out = []
    if os.path.exists(ruta):
        for ln in open(ruta, encoding="utf-8"):
            ln = ln.split("#")[0].strip()
            if ln:
                a, b = ln.split()[:2]
                out.append((int(a, 0), int(b, 0)))
    return out


def copias_en(m):
    """Los trozos de un banco que son una copia en RAM (van con incbin): [(ini, fin)]."""
    return [(a, a + n) for (b, a, n, _) in C.COPIAS_RAM.values() if m == "b%d" % b]


def dueno(dst, banco=None):
    """El modulo que lleva la direccion dst (con `banco` en la ventana de 0x6000), o None si es BIOS/RAM."""
    for v, m in C.FIJOS.items():
        if v <= dst < v + 0x2000:
            return m
    if 0x6000 <= dst < 0x8000:
        return None if banco is None else C.nombre(banco)
    return None


def traza(d, m, extra, datos=()):
    org = C.MODULOS[m][2]
    ents, saltos, ajenos = lee_entradas(os.path.join(RAIZ, "src", "%s.entries" % m))
    nocode = lee_nocode(os.path.join(RAIZ, "src", "%s.nocode" % m)) + list(datos) + copias_en(m)
    t = Z.Tracer(bytes_de(d, m), org, nocode=nocode, saltos=saltos, ajenos=ajenos,
                 inline=C.DESPACHA.get(m, set()))
    t.trace(ents + sorted(extra))
    return t


def banco_de(m, t, pc):
    """(banco, como) de la ventana de 0x6000 en la instruccion pc: el ultimo `ld a,n` seguido de `ld (6800),a`
    (con o sin `ld (E01C),a` en medio) antes de pc en la misma rutina."""
    if (m, pc) in C.BANCO_A_MANO:
        return C.BANCO_A_MANO[(m, pc)], "a mano"
    previas = sorted(a for a in t.starts if pc - 0x100 <= a < pc)
    for a in reversed(previas):
        op = t.byte(a)
        if op == 0x32 and t.word(a + 1) == 0x6800:
            for k in (a - 2, a - 5):
                if k in t.starts and t.byte(k) == 0x3E:
                    return t.byte(k + 1), "ld a,%02X en %04X" % (t.byte(k + 1), k)
            return None, "6800 con A calculado en %04X" % a
        if op in (0xC9, 0xC3, 0x18):
            break
    return C.CASA, "ninguno: el de casa"


def todo():
    d = rom()
    extra = {m: set() for m in C.ORDEN}
    datos = {m: set() for m in C.ORDEN}
    for m, pc, a, n, bv, paso, desp in C.TABLAS:
        datos[m].add((a, a + paso * n))
        for i in range(n):
            o = C.MODULOS[m][0] + a - C.MODULOS[m][2] + paso * i + desp
            w = d[o] | d[o + 1] << 8
            dm = dueno(w, bv)
            if dm:
                extra[dm].add(w)
    while True:
        ts = {m: traza(d, m, extra[m], datos[m]) for m in C.ORDEN}
        nuevas = 0
        for m in C.ORDEN:
            t = ts[m]
            # `ld hl,nn / push hl` o `ld de,nn / push de`: una vuelta empujada a mano (la rutina acaba en ret y
            # sigue en nn, b0:5D63, b0:6BC4). nn es codigo del mismo modulo (o del banco 0).
            for a in t.starts:
                if t.byte(a) in (0x21, 0x11) and a + 3 in t.starts and t.byte(a + 3) == (0xE5 if t.byte(a) == 0x21 else 0xD5):
                    w = t.word(a + 1)
                    dm = m if t.inside(w) else dueno(w)
                    if dm and w not in extra[dm] and w not in ts[dm].starts:
                        extra[dm].add(w)
                        nuevas += 1
            for pc, dst in t.externos:
                if 0x6000 <= dst < 0x8000 and C.MODULOS[m][2] != 0x6000:
                    bb, _ = banco_de(m, t, pc)
                    dm = dueno(dst, bb)
                else:
                    dm = dueno(dst)
                if dm and dm != m and dst not in extra[dm]:
                    extra[dm].add(dst)
                    nuevas += 1
        if not nuevas:
            return d, ts, extra, datos


def main(argv):
    d, ts, extra, datos = todo()
    if len(argv) > 1 and argv[1] == "llamadas":
        for m in C.ORDEN:
            for pc, dst in sorted(ts[m].externos):
                if 0x6000 <= dst < 0x8000 and C.MODULOS[m][2] != 0x6000:
                    bb, como = banco_de(m, ts[m], pc)
                    print("%s:%04X -> b%s:%04X   (%s)" % (m, pc, bb if bb is not None else "?", dst, como))
        return
    if len(argv) > 1 and argv[1] == "externos":
        for m in C.ORDEN:
            for pc, dst in sorted(ts[m].externos):
                if dueno(dst, 0) is None:
                    print("%s:%04X -> %04X" % (m, pc, dst))
        return
    for m in C.ORDEN:
        t = ts[m]
        pre = os.path.join(RAIZ, "work", m)
        with open(pre + ".auto.entries", "w") as f:
            for a in sorted(extra[m]):
                f.write("%#06x  # llamada desde otro modulo\n" % a)
        bl = t.blocks()
        Z.write_z80dasm_blocks(bl, pre + ".blocks")
        r = t.report()
        with open(pre + ".trace.json", "w") as f:
            json.dump(dict(report=r, entries=sorted(t.entries), blind=[[hex(a), k] for a, k in t.blind],
                           params=[[a, b2] for a, b2 in t.params], externos=[[a, b2] for a, b2 in t.externos],
                           copias=copias_en(m), blocks=[[k, a, b2] for k, a, b2 in bl]), f, indent=1)
        print("%-6s org %#06x  codigo %5d (%5.1f %%)  ciegos %d  entradas de fuera %d" % (
            m, C.MODULOS[m][2], r["code_bytes"], r["coverage"] * 100, r["blind_jumps"], len(extra[m])))


if __name__ == "__main__":
    main(sys.argv)
