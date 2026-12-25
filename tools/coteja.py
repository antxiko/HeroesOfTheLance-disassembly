#!/usr/bin/env python3
"""Coteja los dibujos hechos desde la ROM con lo que pinta el cartucho: se llama a sus propias rutinas, con sus datos, y se compara
la RAM y la VRAM punto a punto.

Uso: coteja.py            salas, dibujos, rectangulos y pantallas; sale con 1 si algo no cuadra
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import datos as D  # noqa: E402
import formatos as F  # noqa: E402
import pinta as P  # noqa: E402
from jugador import Juego  # noqa: E402


def linea(m, pag, y, x=0, n=256):
    """n puntos de la VRAM desde (x, y) de una pagina."""
    o = pag * 0x8000 + y * 128
    return [v for c in m.vram[o + x // 2:o + (x + n) // 2] for v in (c >> 4, c & 15)]


def prepara():
    j = Juego()
    j.empieza()
    return j


def salas(j):
    """Las 86 salas: la RAM de 0x0200 que deja c000:C12C (dos bits por punto, en columnas de 6) y la VRAM del fondo tras C35E."""
    m = j.m
    g = m.guarda()
    mal = []
    for n in F.SALAS:
        m.carga(g)
        m.pon(0xD254, n)
        m.pon(0x5555, 0)
        m.llama(0xC12C)
        s = F.sala(n)
        mio = F.pinta_sala(n)
        an = 12 * s["ancho"]
        ok = True
        for col in range(0, min(2 * s["ancho"], 240)):       # columnas de 6 puntos: 186 bytes, a 1,5 por linea
            b = m.trozo(0x200 + 186 * col, 186)
            v = [q for c in b for q in (c >> 6, c >> 4 & 3, c >> 2 & 3, c & 3)]
            for f in range(124):
                if v[6 * f:6 * f + 6] != mio[f][6 * col:6 * col + 6]:
                    ok = False
        cam = max(0, min(2 * s["ancho"] - 40, 7))
        m.llama(0xC35E, a=cam)
        for f in range(124):
            if linea(m, 0, 6 + f, 8, 240) != (mio[f] + [0] * 240)[6 * cam:6 * cam + 240]:
                ok = False
        if not ok:
            mal.append(n)
        assert an <= 1440
    m.carga(g)
    return len(F.SALAS), mal


def dibujos(j):
    """Cada dibujo de las listas, del derecho y del reves, con c000:CAC2 y CADF sobre una pagina llena de un color."""
    m = j.m
    g = m.guarda()
    n = 0
    mal = []
    for (w, nom, _), k in zip(D.LISTAS, D.N_LISTA):
        for i in range(k):
            if not F.dibujo_o_nada(F.w1(w), i):
                continue
            real = i if w != 0x4036 or i < 0x80 else i - 0x80
            ww = w if w != 0x4036 or i < 0x80 else 0x4038
            for gira in (0, 0x80):
                if real | gira == 0xFF:              # c000:CAC2 no pinta el 0xFF: ese dibujo no se puede ver del reves
                    continue
                m.carga(g)
                p = m.b(0xD28F) >> 1 & 1
                for o in range((p + 1) * 0x8000, (p + 1) * 0x8000 + 0x6A00):
                    m.vram[o] = 0x55
                m.pon(0xD6A9, 1)
                m.pon(0xD6AA, *divmod(m.w(0xD27F) + 5, 256)[::-1])
                m.pon(m.w(0xD27F), 0, 0, 0xFF, 0, 0)
                x, y = 12 if not gira else 28, 40
                m.llama(0xCAC2, a=real | gira, h=ww >> 8, l=ww & 255, d=x, e=y)
                m.llama(0xCADF)
                im = [[5] * 256 for _ in range(212)]
                dy, fs = F.dibujo(F.w1(w), i)[:2]
                col = 3 * x + 4
                for f, (dx, b) in enumerate(fs):
                    yy = y + 6 + dy + f
                    if not 6 <= yy < m.b(0xCB79):    # 0x82 jugando: por debajo van los retratos
                        continue
                    for q, c in enumerate(b):
                        bx = col + dx + q if not gira else col - dx - 1 - q
                        if c and 4 <= bx < 0x7C:
                            im[yy][2 * bx:2 * bx + 2] = [c >> 4, c & 15] if not gira else [c & 15, c >> 4]
                n += 1
                if any(linea(m, p + 1, f) != im[f] for f in range(6, 206)):
                    mal.append((nom, i, gira))
    m.carga(g)
    return n, mal


def cuadros(j):
    m = j.m
    g = m.guarda()
    mal = []
    n = (F.w1(0x403E) - F.w1(0x403A)) // 7
    for i in range(n):
        m.carga(g)
        m.pon(0xD6AC, 4, 8, 1)
        m.llama(0xC96D, a=i)
        x, y, bs, _ = F.cuadro(i)
        px = [v for c in bs for v in (c >> 4, c & 15)]
        if any(linea(m, 1, 8 + f, 8, 2 * x) != px[2 * x * f:2 * x * (f + 1)] for f in range(y)):
            mal.append(i)
    m.carga(g)
    return n, mal


def pantallas(j):
    """Las trece, descomprimidas por c000:CE64 y pintadas en la columna 4, linea 0."""
    m = j.m
    g = m.guarda()
    mal = []
    for i in range(13):
        m.carga(g)
        p = m.b(0xD28F) >> 1 & 1
        for o in range((p + 1) * 0x8000, (p + 1) * 0x8000 + 0x6A00):
            m.vram[o] = 0
        m.pon(0xCB79, 0xCE)
        m.llama(0xCE64, a=i, d=4, e=0)
        d, _ = F.pantalla(i)
        dy, fs = F.filas(d, 0)
        ok = True
        for f, (dx, b) in enumerate(fs):
            fila = [0] * 256
            for q, c in enumerate(b):
                if c and 4 <= 4 + dx + q < 0x7C:
                    fila[2 * (4 + dx + q):2 * (4 + dx + q) + 2] = [c >> 4, c & 15]
            if 6 <= 6 + dy + f < 0xCE and linea(m, p + 1, 6 + dy + f) != fila:
                ok = False
        if not ok:
            mal.append(i)
    m.carga(g)
    return 13, mal


def todo():
    j = prepara()
    return {f.__name__: f(j) for f in (salas, dibujos, cuadros, pantallas)}


if __name__ == "__main__":
    r = todo()
    for k, (n, mal) in r.items():
        print("%s: %d cotejados, %d distintos %s" % (k, n, len(mal), mal[:20]))
    sys.exit(1 if any(mal for _, mal in r.values()) else 0)
