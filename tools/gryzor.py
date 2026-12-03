#!/usr/bin/env python3
"""Quinpl (Bit2, 1988) contra Gryzor / Contra (Konami, 1989, MSX2): las coincidencias que descubrio Manuel Pazos, medidas.
Se mide con el desensamblado de Contra de la serie (../CONTRA_DISAM: contra.rom y sus listados contra_pNN.asm, 16
paginas de 8 KB con su org y la direccion de cada instruccion).

1. Tramos iguales byte a byte de al menos MINIMO bytes entre el codigo de Quinpl (los bancos trazados) y Contra
   entero, sin contar rellenos (un solo valor repetido).
2. Rutinas con nombre de Quinpl (las L de src/bNN.mano, al menos 16 bytes de esqueleto) cuyo esqueleto (los
   operandos de 16 bits que son direcciones, tapados; tools/coteja_rom_disco.esqueleto) esta en el codigo de Contra,
   en principio de instruccion: la misma rutina con otras direcciones.
Cada hallazgo con el nombre y la nota de los dos lados.

Resultado (2026-12-03): 27 tramos byte a byte de 12-41 bytes y 6 rutinas por esqueleto. No son solo rutinas de
uso general (orden al VDP, HMMC, arranque, lectura de botones, la interrupcion): estan el interprete de los guiones
del mapa (tramo_guion, guion_llamada, pieza, pieza_otra_vez / tramo_repite: 82 bytes de esqueleto), sitio_en_mapa,
las cifras de la puntuacion, trozos del salto y de la postura del jugador, y hasta `bc_3`, codigo que en Quinpl el
`jr` de b0:54E4 se salta (en Contra p00:4BC4). Que los dos juegos compartan esa base es medida; quien la escribio
no lo dice el codigo.

Uso:  gryzor.py        -> work/gryzor.json y la lista
"""
import json
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
CONTRA = os.path.join(RAIZ, "..", "CONTRA_DISAM")
sys.path.insert(0, AQUI)
import coteja_rom_disco as R  # noqa: E402

MINIMO = 12
RE_INS = re.compile(r"^\t(?!defb|defw|defs)\S.*;([0-9a-f]{4})\b")


def contra_paginas():
    """{pagina: (bytes, org, {dir: largo}, [(dir, etiqueta, nota)])}"""
    rom = open(os.path.join(CONTRA, "contra.rom"), "rb").read()
    out = {}
    for p in range(16):
        ruta = os.path.join(CONTRA, "src", "contra_p%02d.asm" % p)
        org, starts, etiq = None, [], []
        ultima = None
        for ln in open(ruta, encoding="utf-8"):
            m = re.match(r"^\s*org\s+0x([0-9a-fA-F]+)", ln)
            if m and org is None:
                org = int(m.group(1), 16)
            m = re.match(r"^([A-Za-z_][A-Za-z_0-9]*):\s*(?:;\s*(.*))?$", ln)
            if m:
                ultima = (m.group(1), (m.group(2) or "").strip())
                continue
            m = RE_INS.match(ln)
            if m:
                a = int(m.group(1), 16)
                starts.append(a)
                if ultima:
                    etiq.append((a, ultima[0], ultima[1]))
                    ultima = None
            elif ln.startswith("\tdef"):
                ultima = None
        datos = rom[p * 0x2000:(p + 1) * 0x2000]
        ins = {}
        for i, a in enumerate(starts):
            sig = starts[i + 1] if i + 1 < len(starts) else org + 0x2000
            n = sig - a
            if 1 <= n <= 4:
                ins[a] = n
        out[p] = (datos, org, ins, etiq)
    return out


def etiqueta_de(etiq, a):
    best = None
    for x, nom, nota in etiq:
        if x <= a:
            best = (x, nom, nota)
        else:
            break
    return best


def main():
    cp = contra_paginas()
    rom = R.rom_trazada()
    hallazgos = []
    # 1. tramos iguales byte a byte
    contra_bytes = {p: v[0] for p, v in cp.items()}
    vistos = set()
    for b, (datos, org, ins) in rom.items():
        codigo = sorted(ins)
        i = 0
        while i < len(codigo):
            a = codigo[i]
            ch = datos[a - org:a - org + MINIMO]
            if len(ch) < MINIMO or len(set(ch)) < 3:
                i += 1
                continue
            for p, cb in contra_bytes.items():
                k = cb.find(ch)
                while k >= 0:
                    n = MINIMO
                    while a - org + n < len(datos) and k + n < len(cb) and datos[a - org + n] == cb[k + n]:
                        n += 1
                    clave = (b, a, p, k)
                    if clave not in vistos:
                        vistos.add(clave)
                        e = etiqueta_de(cp[p][3], cp[p][1] + k)
                        hallazgos.append(dict(tipo="bytes", banco="%02X" % b, dir="%04X" % a, largo=n,
                                              contra="p%02d:%04X" % (p, cp[p][1] + k),
                                              contra_rutina=e[1] if e else "", contra_nota=e[2] if e else ""))
                    k = cb.find(ch, k + 1)
            i += 1
    # 2. esqueletos de las rutinas con nombre
    esq_c = {p: R.esqueleto(d, o, o, o + len(d), ins) for p, (d, o, ins, et) in cp.items()}
    for b, nom, a, fin in R.rutinas_rom():
        datos, org, ins = rom[b]
        if a not in ins:
            continue
        e = R.esqueleto(datos, org, a, fin, ins)
        if len(e) < 16:
            continue
        for p, s in esq_c.items():
            d, o, cins, et = cp[p]
            k = s.find(e)
            while k >= 0:
                if o + k in cins:
                    ee = etiqueta_de(et, o + k)
                    hallazgos.append(dict(tipo="esqueleto", banco="%02X" % b, dir="%04X" % a, largo=len(e), rutina=nom,
                                          contra="p%02d:%04X" % (p, o + k), contra_rutina=ee[1] if ee else "",
                                          contra_nota=ee[2] if ee else ""))
                k = s.find(e, k + 1)
    json.dump(hallazgos, open(os.path.join(RAIZ, "work", "gryzor.json"), "w", encoding="utf-8"), indent=0,
              ensure_ascii=False)
    for h in sorted(hallazgos, key=lambda h: (h["tipo"], -h["largo"])):
        print("%-9s b%s:%s %3d B  %-24s -> %s %s" % (h["tipo"], h["banco"], h["dir"], h["largo"], h.get("rutina", ""),
                                                      h["contra"], h["contra_rutina"]))


if __name__ == "__main__":
    main()
