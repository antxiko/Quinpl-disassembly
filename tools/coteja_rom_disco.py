#!/usr/bin/env python3
"""ROM contra disquete, rutina a rutina. Cada rutina con nombre del cartucho (las L de src/bNN.mano, con su codigo
hasta la etiqueta siguiente) se busca en el codigo del disco:

- IGUAL: los mismos bytes en el disco (en la misma direccion o en otra).
- MOVIDA: las mismas instrucciones con otras direcciones (el "esqueleto": los operandos de 16 bits que caen en
  0x4000-0xFFFF se tapan, porque el disco pone la RAM y las rutinas en otros sitios).
- CAMBIADA: el principio (16 bytes de esqueleto) esta, pero no la rutina entera.
- NO ESTA: ni eso.

El codigo del disco: los tramos de sectores que tools/disco_mapa.py da por codigo, cada uno en su direccion.

Uso: coteja_rom_disco.py [resumen | lista]
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import z80trace as Z  # noqa: E402

LARGO = {}


def esqueleto(datos, org, inicio, fin, inst):
    """Los bytes de [inicio, fin) con los operandos de 16 bits de cada instruccion tapados si son direcciones."""
    out = bytearray()
    a = inicio
    while a < fin:
        n = inst.get(a)
        if n is None:
            out.append(datos[a - org])
            a += 1
            continue
        b = bytearray(datos[a - org:a - org + n])
        op = b[0]
        # operandos de 16 bits: los dos ultimos bytes de ld rr,nn / jp / call / ld (nn),a ... (los de 3 bytes que
        # no son prefijo, y los ED/DD/FD de 4 bytes)
        if n >= 3 and op not in (0xDD, 0xFD, 0xED, 0xCB):
            w = b[-2] | b[-1] << 8
            if w >= 0x4000:
                b[-2:] = b"\x00\x00"
        elif n == 4 and op in (0xDD, 0xFD, 0xED) and b[1] in (0x21, 0x22, 0x2A, 0x43, 0x4B, 0x53, 0x5B, 0x73, 0x7B):
            w = b[-2] | b[-1] << 8
            if w >= 0x4000:
                b[-2:] = b"\x00\x00"
        out += b
        a += n
    return bytes(out)


def rom_trazada():
    """{banco: (bytes, org, {pc: largo})} con el trazado de tools/bancos.py."""
    import bancos as B
    d, ts, extra, datos = B.todo()
    out = {}
    for b in C.BANCOS:
        m = C.nombre(b)
        t = ts[m]
        out[b] = (bytes(t.data) if hasattr(t, "data") else B.bytes_de(d, m), C.MODULOS[m][2],
                  {a: t.ilen(a) for a in t.starts})
    return out


def rutinas_rom():
    """[(banco, nombre, inicio, fin)] de las rutinas con nombre del cartucho."""
    out = []
    for b in C.BANCOS:
        ruta = os.path.join(RAIZ, "src", "b%02X.mano" % b)
        if not os.path.exists(ruta):
            continue
        ls = []
        for ln in open(ruta, encoding="utf-8"):
            p = ln.split()
            if len(p) >= 3 and p[0] == "L":
                ls.append((int(p[1], 0), p[2]))
        ls.sort()
        for i, (a, n) in enumerate(ls):
            fin = ls[i + 1][0] if i + 1 < len(ls) else C.MODULOS[C.nombre(b)][2] + 0x2000
            out.append((b, n, a, fin))
    return out


def disco_trazado(m):
    import disco as D
    import disco_modulos as DM
    sec, n, org = DM.MODULOS[m][:3]
    datos = D.dsk()[sec * D.SECTOR:(sec + n) * D.SECTOR]
    ents, nocode = D.lee_entradas(m)
    t = Z.Tracer(datos, org, nocode=nocode)
    t.trace(sorted(set(ents + D.ejecutados(m))))
    return datos, org, {a: t.ilen(a) for a in t.starts}


MODULOS_DISCO = ("juego", "juego_8000", "partida", "jefes", "musica_psg_0", "musica_fm_0", "cargador")


def empareja():
    """{(banco, nombre): (veredicto, modulo, direccion en el disco)} y los esqueletos del disco."""
    rom = rom_trazada()
    dis = {m: disco_trazado(m) for m in MODULOS_DISCO}
    esq_d = {m: esqueleto(d, o, o, o + len(d), ins) for m, (d, o, ins) in dis.items()}
    crudo_d = {m: d for m, (d, o, ins) in dis.items()}
    out = {}
    for b, nom, a, fin in rutinas_rom():
        datos, org, ins = rom[b]
        if a not in ins:
            continue                                   # datos con nombre
        e = esqueleto(datos, org, a, fin, ins)
        cr = datos[a - org:fin - org]
        res = ("NO ESTA", None, None)
        for m in MODULOS_DISCO:
            o = dis[m][1]
            k = crudo_d[m].find(cr)
            if k >= 0:
                res = ("IGUAL", m, o + k)
                break
            k = esq_d[m].find(e)
            if k >= 0:
                res = ("MOVIDA", m, o + k)
                break
        if res[0] == "NO ESTA" and len(e) >= 16:
            for m in MODULOS_DISCO:
                k = esq_d[m].find(e[:16])
                if k >= 0:
                    res = ("CAMBIADA", m, dis[m][1] + k)
                    break
        out[(b, nom)] = (res[0], res[1], res[2], a, fin)
    return out


if __name__ == "__main__":
    r = empareja()
    from collections import Counter
    if len(sys.argv) > 1 and sys.argv[1] == "lista":
        for (b, nom), (v, m, d, a, fin) in sorted(r.items(), key=lambda x: x[1][3]):
            print("b%02X:%04X %-28s %-8s %s" % (b, a, nom, v, ("%s:%04X" % (m, d)) if m else ""))
    else:
        c = Counter((b, v) for (b, nom), (v, m, d, a, fin) in r.items())
        for b in sorted({k[0] for k in c}):
            print("b%02X  " % b + "  ".join("%s %d" % (v, c[(b, v)]) for v in ("IGUAL", "MOVIDA", "CAMBIADA", "NO ESTA")))
