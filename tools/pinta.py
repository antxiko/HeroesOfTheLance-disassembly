#!/usr/bin/env python3
"""Dibujar desde la ROM: salas, dibujos con transparencia, pantallas y rectangulos, con los colores del juego. Todo sale de
tools/formatos.py; el emulador solo sirve para cotejarlo (tools/coteja.py)."""
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402


def rgb(n):
    """La paleta n en RGB de 8 bits."""
    return [tuple(c * 255 // 7 for c in x) for x in F.paleta(n)]


JUEGO = rgb(0)
FONDO = (70, 70, 100)                                # lo que no pinta un dibujo con transparencia


def de_indices(filas, pal=JUEGO, fondo=None):
    """Una imagen de filas de colores; None, transparente (o `fondo`)."""
    al, an = len(filas), max(len(f) for f in filas)
    if fondo is None and any(c is None for f in filas for c in f):
        im = Image.new("RGBA", (an, al), (0, 0, 0, 0))
        im.putdata([(0, 0, 0, 0) if c is None else pal[c] + (255,) for f in filas for c in f + [None] * (an - len(f))])
        return im
    im = Image.new("RGB", (an, al))
    im.putdata([fondo if c is None else pal[c] for f in filas for c in list(f) + [None if fondo else 0] * (an - len(f))])
    return im


def indices(d, ancho=None, gira=False):
    """Un dibujo de filas (hueco, bytes) en filas de colores. El byte 0 deja ver el fondo; el medio byte 0 de un byte con algo, no."""
    dy, fs = d[0], d[1]
    an = 2 * (ancho or max([dx + len(b) for dx, b in fs] + [1]))
    out = []
    for dx, b in fs:
        f = [None] * an
        for i, c in enumerate(b):
            if c:
                f[2 * (dx + i)], f[2 * (dx + i) + 1] = c >> 4, c & 15
        out.append(f[::-1] if gira else f)
    return out


def dibujo(tabla, n, pal=JUEGO):
    """El dibujo n de una lista, sin fondo, y cuanto baja respecto a su linea."""
    d = F.dibujo(tabla, n)
    return de_indices(indices(d), pal), d[0]


def pega(im, tabla, n, x, y, gira=False, pal=JUEGO):
    """Como c000:CB45: x en puntos, y la linea de la lista; el dibujo cuelga de su propio `dy`."""
    dy, fs = F.dibujo(tabla, n)[:2]
    px = im.load()
    for k, (dx, b) in enumerate(fs):
        for i, c in enumerate(b):
            if c:
                for j, v in ((0, c >> 4), (1, c & 15)):
                    q = 2 * (dx + i) + j
                    q = x - q - 1 if gira else x + q
                    if 0 <= q < im.width and 0 <= y + dy + k < im.height:
                        px[q, y + dy + k] = pal[v]


def cuadro(n, pal=JUEGO):
    x, y, bs, _ = F.cuadro(n)
    im = Image.new("RGB", (2 * x, y))
    im.putdata([pal[v] for c in bs for v in (c >> 4, c & 15)])
    return im


def pantalla(n, pal=JUEGO):
    """Una pantalla comprimida, que es un dibujo con transparencia."""
    d, _ = F.pantalla(n)
    return de_indices(indices(F.filas(d, 0)), pal, pal[0])


def sala(n, pal=JUEGO):
    return de_indices(F.pinta_sala(n), pal)


HEROE = [F.w1(0x400C + 2 * i) for i in range(8)]
MONSTRUO = [0] + [F.w1(0x401C + 2 * i) for i in range(1, 12)]
COSAS = F.w1(0x4036)
N_HEROE = 40
