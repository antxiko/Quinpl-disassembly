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


def _todas(hay, aguja):
    k = hay.find(aguja)
    while k >= 0:
        yield k
        k = hay.find(aguja, k + 1)


def operando(datos, org, a, n):
    """El operando de 16 bits que esqueleto() tapa (o None)."""
    b = datos[a - org:a - org + n]
    if n >= 3 and b[0] not in (0xDD, 0xFD, 0xED, 0xCB):
        w = b[-2] | b[-1] << 8
    elif n == 4 and b[0] in (0xDD, 0xFD, 0xED) and b[1] in (0x21, 0x22, 0x2A, 0x43, 0x4B, 0x53, 0x5B, 0x73, 0x7B):
        w = b[-2] | b[-1] << 8
    else:
        return None
    return w if w >= 0x4000 else None


def _pares_de_operandos(rom_b, dis_m, a, fin, dd):
    """[(w rom, w disco)] de los operandos tapados de la rutina [a, fin) puesta en dd."""
    datos, org, ins = rom_b
    ddat, dorg, dins = dis_m
    out = []
    x, y = a, dd
    while x < fin:
        n = ins.get(x)
        if n is None:
            x += 1
            y += 1
            continue
        w1 = operando(datos, org, x, n)
        if w1 is not None and dins.get(y) == n:
            out.append((w1, operando(ddat, dorg, y, n)))
        x += n
        y += n
    return out


def _traduccion(aceptadas, rom, dis):
    from collections import Counter, defaultdict
    votos = defaultdict(Counter)
    for (b, nom), (v, m, dd, a, fin) in aceptadas.items():
        for w1, w2 in _pares_de_operandos(rom[b], dis[m], a, fin, dd):
            if w2 is not None:
                votos[w1][w2] += 1
    tr = {w: c.most_common(1)[0][0] for w, c in votos.items()}
    destinos = Counter(tr.values())
    return {w: v for w, v in tr.items() if destinos[v] == 1}


def empareja():
    """{(banco, nombre): (veredicto, modulo, direccion en el disco, inicio, fin)}.

    Una rutina corta (un `call X / jp c,Y / jr Z`) tiene el mismo esqueleto que decenas de otras: buscarla y quedarse
    con la primera coincidencia emparejaba rutinas que no tienen nada que ver. Por eso, en tres pasos:
    1. Candidatas: todas las posiciones (en principio de instruccion del disco) donde estan sus bytes (IGUAL) o su
       esqueleto (MOVIDA).
    2. Seguras: una sola candidata y al menos 16 bytes. De ellas sale la traduccion de direcciones ROM -> disco.
    3. Las demas, por vueltas: vale la candidata cuyos operandos casan TODOS con la traduccion (y al menos uno), o la
       que queda justo detras de la rutina anterior del cartucho ya emparejada (o justo delante de la siguiente).
       Si ninguna candidata se puede probar, la rutina queda en NO ESTA (aunque el esqueleto aparezca por ahi).
    """
    rom = rom_trazada()
    dis = {m: disco_trazado(m) for m in MODULOS_DISCO}
    esq_d = {m: esqueleto(d, o, o, o + len(d), ins) for m, (d, o, ins) in dis.items()}
    crudo_d = {m: d for m, (d, o, ins) in dis.items()}
    rut = [r for r in rutinas_rom() if r[2] in rom[r[0]][2]]
    cand = {}
    for b, nom, a, fin in rut:
        datos, org, ins = rom[b]
        e = esqueleto(datos, org, a, fin, ins)
        cr = datos[a - org:fin - org]
        cs = []
        for m in MODULOS_DISCO:
            o, dins = dis[m][1], dis[m][2]
            for k in _todas(crudo_d[m], cr):
                if o + k in dins:
                    cs.append(("IGUAL", m, o + k))
        if not cs:
            for m in MODULOS_DISCO:
                o, dins = dis[m][1], dis[m][2]
                for k in _todas(esq_d[m], e):
                    if o + k in dins:
                        cs.append(("MOVIDA", m, o + k))
        cand[(b, nom)] = (cs, len(e), a, fin)
    out = {}
    for (b, nom), (cs, n, a, fin) in cand.items():
        if len(cs) == 1 and n >= 16:
            out[(b, nom)] = cs[0] + (a, fin)
    # vecinas en el cartucho
    previa, siguiente = {}, {}
    orden = sorted(rut, key=lambda r: (r[0], r[2]))
    for i, (b, nom, a, fin) in enumerate(orden):
        if i and orden[i - 1][0] == b and orden[i - 1][3] == a:
            previa[(b, nom)] = (b, orden[i - 1][1])
        if i + 1 < len(orden) and orden[i + 1][0] == b and orden[i + 1][2] == fin:
            siguiente[(b, nom)] = (b, orden[i + 1][1])
    # ventanas: rutinas seguidas del cartucho buscadas juntas (bytes o esqueleto); si la ventana mide al menos 16
    # bytes y esta una sola vez, valen todas las que la forman
    for i in range(len(orden)):
        b, nom, a, _ = orden[i]
        if (b, nom) in out:
            continue
        datos, org, ins = rom[b]
        j = i
        while j + 1 < len(orden) and j - i < 8 and orden[j + 1][0] == b and orden[j + 1][2] == orden[j][3]:
            j += 1
            fin = orden[j][3]
            e = esqueleto(datos, org, a, fin, ins)
            if len(e) < 16:
                continue
            cr = datos[a - org:fin - org]
            cs = []
            for m in MODULOS_DISCO:
                o, dins = dis[m][1], dis[m][2]
                ks = [("IGUAL", k) for k in _todas(crudo_d[m], cr)] or [("MOVIDA", k) for k in _todas(esq_d[m], e)]
                cs += [(v, m, o + k) for v, k in ks if o + k in dins]
            if len(cs) != 1:
                break
            v, m, dd = cs[0]
            for bb, nn, aa, ff in orden[i:j + 1]:
                if (bb, nn) not in out:
                    vv = "IGUAL" if crudo_d[m][dd - dis[m][1] + aa - a:][:ff - aa] == datos[aa - org:ff - org] else "MOVIDA"
                    out[(bb, nn)] = (vv, m, dd + aa - a, aa, ff)
            break
    cambia = True
    while cambia:
        cambia = False
        tr = _traduccion(out, rom, dis)
        for (b, nom), (cs, n, a, fin) in cand.items():
            if (b, nom) in out or not cs:
                continue
            buenas = []
            for v, m, dd in cs:
                ops = _pares_de_operandos(rom[b], dis[m], a, fin, dd)
                casan = ops and all(w2 is not None and tr.get(w1) == w2 for w1, w2 in ops)
                p = out.get(previa.get((b, nom)))
                s = out.get(siguiente.get((b, nom)))
                junto = (p and p[1] == m and p[2] + (a - p[3]) == dd) or (s and s[1] == m and s[2] - (s[3] - a) == dd)
                if casan or junto:
                    buenas.append((v, m, dd))
            if len(buenas) == 1:
                out[(b, nom)] = buenas[0] + (a, fin)
                cambia = True
    for b, nom, a, fin in rut:
        if (b, nom) in out:
            continue
        datos, org, ins = rom[b]
        e = esqueleto(datos, org, a, fin, ins)
        res = ("NO ESTA", None, None)
        if len(e) >= 16:
            for m in MODULOS_DISCO:
                k = esq_d[m].find(e[:16])
                if k >= 0:
                    res = ("CAMBIADA", m, dis[m][1] + k)
                    break
        out[(b, nom)] = res + (a, fin)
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
