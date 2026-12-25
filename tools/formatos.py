#!/usr/bin/env python3
"""Los datos del cartucho, leidos de la ROM: textos, salas, piezas de decorado, dibujos con transparencia, dibujos rectangulares,
pantallas comprimidas, paletas, heroes, monstruos y objetos. Cada formato es el de la rutina que lo usa, con su direccion.

El programa ve la ROM como 32 paginas de 16 KB; pag(p, a) es el sitio de la direccion a (0x4000-0xBFFF) con la pagina p en
0x4000 y la siguiente en 0x8000, que es como las pone siempre para leer dibujos.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "lance.rom"), "rb") as _f:
    ROM = _f.read()


def pag(p, a):
    return p * 0x4000 + a - 0x4000


def b1(a):
    """Un byte de las paginas 1 y 2 (bancos 2 a 5), que van juntas en 0x4000-0xBFFF."""
    return ROM[pag(1, a)]


def w1(a):
    return b1(a) | b1(a + 1) << 8


def bF(a):
    """Un byte de la pagina 0x1F (bancos 0x3E y 0x3F), en 0x8000-0xBFFF."""
    return ROM[0x7C000 + a - 0x8000]


def wF(a):
    return bF(a) | bF(a + 1) << 8


def b17(a):
    """Un byte de la pagina 0x17 (bancos 0x2E y 0x2F), en 0x8000-0xBFFF."""
    return ROM[0x5C000 + a - 0x8000]


def w17(a):
    return b17(a) | b17(a + 1) << 8


# ---------------------------------------------------------------- textos (pagina 0x1E, tabla de 5000)


def _tabla_msx():
    t = {}
    for i, c in enumerate("をぁぃぅぇぉゃゅょっ"):
        t[0x86 + i] = c
    for i, c in enumerate("あいうえおかきくけこさしすせそ"):
        t[0x91 + i] = c
    for i, c in enumerate("たちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわん"):
        t[0xE0 + i] = c
    for i, c in enumerate("。「」、・ヲァィゥェォャュョッーアイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワン゛゜"):
        t[0xA1 + i] = c
    return t


MSX = _tabla_msx()
_DAK = dict(zip("かきくけこさしすせそたちつてとはひふへほカキクケコサシスセソタチツテトハヒフヘホウ", "がぎぐげござじずぜぞだぢづでどばびぶべぼガギグゲゴザジズゼゾダヂヅデドバビブベボヴ"))
_HAN = dict(zip("はひふへほハヒフヘホ", "ぱぴぷぺぽパピプペポ"))


def limpia(bs):
    """Los bytes de un texto, en Unicode; 0x0D es salto de linea y se escribe |."""
    s = ""
    for c in bs:
        if c in (0xDE, 0xDF) and s:
            d = (_DAK if c == 0xDE else _HAN).get(s[-1])
            if d:
                s = s[:-1] + d
                continue
        s += "|" if c == 0x0D else chr(c) if 0x20 <= c < 0x7F else MSX.get(c, "<%02X>" % c)
    return s


N_TEXTOS = 0xB3
# Los que empiezan con dos bytes de sitio, columna y linea, porque los pinta c000:C905 (b3E:8174, 8147...); los demas, c000:C912
SIN_SITIO = {0x0A, 0x0B, 0x0D, 0x0F, 0x11, 0x13, 0x15, 0x17, 0x19, 0x1B, 0x3B, 0x4A, *range(0x4C, 0x54), *range(0x55, 0x5E), 0x63, *range(0x66, 0x6C),
             0x6F, *range(0x73, 0x84), 0x88, *range(0x8A, 0xA9)}


def texto(n, japones=False):
    """(direccion en la pagina 0x1E, (columna, linea) o None, bytes) del texto n; None si no hay."""
    a = pag(0x1E, 0x5000 + 4 * n + (2 if japones else 0))
    p = ROM[a] | ROM[a + 1] << 8
    if not 0x4000 <= p < 0x8000:
        return None
    o = pag(0x1E, p)
    k = 0 if n in SIN_SITIO else 2
    f = ROM.index(0, o + k)
    return p, tuple(ROM[o:o + 2]) if k else None, ROM[o + k:f]


# ---------------------------------------------------------------- salas (b02:4040, paginas 1 y 2)
SALAS = list(range(1, 0x57))


def sala(n):
    d = w1(0x45C1 + 2 * n)
    r = dict(dir=d, ancho=b1(d), brujula=b1(d + 9))
    q, r["piezas"] = w1(d + 1), []
    while b1(q) != 0xFF:                             # (columna de 12 puntos, lista de dibujos)
        r["piezas"].append((b1(q), w1(q + 1)))
        q += 3
    q, r["simas"] = w1(d + 3), []
    while b1(q):
        r["simas"].append((b1(q), b1(q + 1)))
        q += 2
    q, r["puertas"] = w1(d + 5), []
    while b1(q):                                     # x1, x2 (de 12 puntos), sala, banderas, x de llegada
        r["puertas"].append(tuple(b1(q + i) for i in range(5)))
        q += 5
    r["w7"] = w1(d + 7)
    return r


def dibujo_pieza(n):
    """La pieza de decorado n (tabla de 9CEB, siete bytes): (filas, ancho en trozos de 12 puntos, bytes a 2 bits por punto)."""
    e = 0x9CEB + 7 * n
    p, a, lon, x, y = b1(e), w1(e + 1), w1(e + 3), b1(e + 5), b1(e + 6)
    o = pag(p, a)
    return x, y, ROM[o:o + lon], (p, a)


# ---------------------------------------------------------------- dibujos con transparencia (c000:CB45)
def dibujo(tabla, n):
    """El dibujo n de la lista que hay en `tabla` (c000:C4BE): (dy, [(dx, bytes)]) a 4 bits por punto, y su (pagina, direccion)."""
    e = tabla + 2 + 5 * n
    p, a = b1(e), w1(e + 1)
    lon = w1(e + 3)
    o = pag(p, a + 0x4000)
    return filas(ROM, o) + ((p, a + 0x4000, lon),)


def dibujo_o_nada(tabla, n):
    """(pagina, direccion, bytes) del dibujo n, o None si su ficha esta en blanco."""
    e = tabla + 2 + 5 * n
    p, a, lon = b1(e), w1(e + 1), w1(e + 3)
    return (p, a + 0x4000, lon) if lon else None


def filas(m, o):
    dy, n = m[o], m[o + 1]
    o += 2
    out = []
    for _ in range(n):
        dx, k = m[o], m[o + 1]
        out.append((dx, m[o + 2:o + 2 + k]))
        o += 2 + k
    return dy, out


# ---------------------------------------------------------------- dibujos rectangulares (c000:C96D)
def cuadro(n):
    """El dibujo rectangular n (tabla de 403A, siete bytes): (bytes por fila, filas, puntos a 4 bits)."""
    e = w1(0x403A) + 7 * n
    p, a, lon, x, y = b1(e), w1(e + 1), w1(e + 3), b1(e + 5), b1(e + 6)
    o = pag(p, a + 0x4000)
    return x, y, ROM[o:o + x * y], (p, a + 0x4000, lon)


# ---------------------------------------------------------------- pantallas comprimidas (c000:CE64 y CF13)
def descomprime(m, o):
    """c000:CF36: ventana de 2 KB con repeticiones, literales y series de 1 a 4 bytes. Devuelve los bytes."""
    lon = m[o + 2] | m[o + 3] << 8
    o += 4
    fin = o + lon
    v, pv = bytearray(0x800), 0
    out = bytearray()

    def pon(c):
        nonlocal pv
        out.append(c)
        v[pv] = c
        pv = (pv + 1) & 0x7FF

    while len(out) < 0xB600 and o < fin:
        a = m[o]
        o += 1
        if a & 0x80 and not a & 0x40:                # 10nnnnnn: n + 1 tal cual
            n = (a & 0x3F) + 1
            for c in m[o:o + n]:
                pon(c)
            o += n
        elif a & 0x80:                               # 11tkknnn: un grupo de k + 1 bytes, repetido
            if a & 0x20:
                n = (a & 7) << 8 | m[o]
                o += 1
            else:
                n = a & 7
            k = (a >> 3 & 3) + 1
            g = m[o:o + k]
            o += k
            for _ in range(n + 2):
                for c in g:
                    pon(c)
        else:                                        # 0ddddddd ddddnnnn: copia n + 2 desde d atras
            d = a << 4 | m[o] >> 4
            g = [v[(pv - d + i) & 0x7FF] for i in range((m[o] & 15) + 2)]   # se lee todo antes de apuntarlo en la ventana
            o += 1
            for c in g:
                pon(c)
    return bytes(out)


def pantalla(n):
    """La pantalla n (tabla de 403E, cinco bytes), descomprimida: es un dibujo con transparencia."""
    e = w1(0x403E) + 5 * n
    p, a, lon = b1(e), w1(e + 1), w1(e + 3)
    return descomprime(ROM[pag(p, a):pag(p, a) + lon + 4], 0), (p, a, lon)


# ---------------------------------------------------------------- paletas (b2F:ADCC, tabla de AF0D)
def paleta(n):
    a = w17(0xAF0D + 2 * n)
    return [(b17(a + 2 * i) >> 4 & 7, b17(a + 2 * i + 1) & 7, b17(a + 2 * i) & 7) for i in range(16)]


# ---------------------------------------------------------------- pintar una sala (c000:C12C y C2AA)
ALTO = 124                                           # filas de la sala


def lista_piezas(q):
    """Los trozos de una lista de decorado (c000:C18E): (orden, pieza o (filas, ancho), fila)."""
    out = []
    while b1(q):
        c = b1(q)
        if c == 0xFF:                                # encima de lo que haya
            out.append(("or", b1(q + 1), b1(q + 2)))
            q += 3
        elif c == 0xFE:                              # borra un hueco desde arriba; el tercer byte se lo salta
            out.append(("borra", (b1(q + 1), b1(q + 2)), 0))
            q += 4
        else:
            out.append(("pon", c, b1(q + 1)))
            q += 2
    return out


def pinta_sala(n):
    """La sala n: filas de colores 0 a 3, 124 de alto y 12 puntos por columna."""
    s = sala(n)
    an = 120
    m = bytearray(an * ALTO * 3)                     # tres bytes, 12 puntos, por fila y columna: como 0x0200 de la RAM
    for col, q in s["piezas"]:
        for orden, p, fila in lista_piezas(q):
            if orden == "borra":
                x, y, bs = p[0], p[1], None          # ancho - 1 y filas
                x += 1
            else:
                x, y, bs, _ = dibujo_pieza(p)
            k = 0
            for f in range(y):
                for c in range(x):
                    o = (col + c) * 372 + (fila + f) * 3
                    for i in range(3):
                        v = bs[k] if bs else 0
                        k += 1
                        if o + i < len(m):
                            m[o + i] = m[o + i] | v if orden == "or" else v
    out = []
    for f in range(ALTO):
        r = []
        for c in range(s["ancho"]):
            o = c * 372 + f * 3
            for b in m[o:o + 3]:
                r += [b >> 6, b >> 4 & 3, b >> 2 & 3, b & 3]
        out.append(r)
    return out


# ---------------------------------------------------------------- las tablas del juego (pagina 0x1F)
HEROES = ["Goldmoon", "Sturm Brightblade", "Caramon Majere", "Raistlin Majere", "Tanis", "Tasslehoff Burrfoot", "Riverwind", "Flint Fireforge"]
MONSTRUOS = ["", "Baaz", "Bozak", "Troll", "Wraith", "Spectral minion", "Aghar Lrg", "Aghar", "Men", "Spider", "Hatchling", "Khisanth"]


def nombre(p, japones=False):
    """El nombre al que apunta la direccion p, que guarda un numero de texto."""
    return limpia(texto(bF(p), japones)[2])


def heroe(h):
    """La ficha del heroe h, como sale de b3F:A890."""
    a = 0xA890 + 16 * h
    n = [bF(a + i) for i in range(14)]
    car = dict(zip(("fuerza", "inteligencia", "sabiduria", "destreza", "constitucion", "carisma", "golpe"), zip(n[::2], n[1::2])))
    g = [bF(0xA776 + 6 * h + i) for i in range(6)]
    return dict(car, arma=wF(a + 14), dano=(g[0], g[0] + g[1]), punteria=bF(0xA75A + h), defensa=bF(0xA762 + h), altura=bF(0xA487 + h),
                golpes=[tuple(bF(0xA66A + 12 * h + 4 * k + i) for i in range(4)) for k in range(3)])


def monstruo(c):
    """Los numeros de la clase c, de 1 a 11."""
    v = bF(0xA4EB + c)
    return dict(vida=(v // 2, v // 2 + v - 1), ancho=bF(0xA177 + 2 * c), alto=bF(0xA178 + 2 * c), golpe=(bF(0xA7A4 + 2 * c), bF(0xA7A5 + 2 * c)), punteria=bF(0xA76A + c),
                defensa=bF(0xA74E + c), bajo=bF(0xA4A3 + c), conjuro=bF(0xA4AF + c), a_tiro=bF(0xA4BB + c), experiencia=wF(0xA4C7 + 2 * c), distancia=bF(0xA50F + c), encima=bF(0xA4DF + c),
                puntos=w17(0xB922 + 2 * c), ataques=[tuple(bF(0xA6CA + 12 * (c - 1) + 4 * k + i) for i in range(4)) for k in range(3)])


def monstruos():
    """[(clase, sala, casilla)] de los 101 que estan puestos en el mapa."""
    out, a = [], 0x9A16
    while bF(a) != 0xFF:
        out.append((bF(a), bF(a + 1), bF(a + 2)))
        a += 3
    return out


def objeto(k):
    """La ficha k de b3E:9C1F: clase, que es, sala (0, lo lleva alguien; 0x7F, en ningun sitio), casilla o dueño, altura, dibujo, banderas, nombre y puntos."""
    a = 0x9C1F + 9 * k
    f = [bF(a + i) for i in range(7)]
    p = wF(a + 7)
    i = f[1]
    c = [bF(0x9B49 + 4 * (i - 1) + q) for q in range(4)] if i else None
    return dict(tipo=f[0], indice=i, sala=f[2], x=f[3], alto=f[4], dibujo=f[5], banderas=f[6], nombre=nombre(p) if p and 0x9BF9 <= p < 0x9C1F and texto(bF(p)) else "",
                nombre_ja=nombre(p, True) if p and 0x9BF9 <= p < 0x9C1F and texto(bF(p)) else "", clase=c and c[0], quien=c and c[1], usos=c and (c[2] | c[3] << 8),
                puntos=10000 if k == 0x52 else 5000 if k == 0x13 else b17(0xB8CF + k) if k < 0x53 else 0)


def trampas():
    """[(clase, sala, columna)] de las quince del suelo: 0, 1 y 2; saltan en la casilla 2 x columna - 2."""
    out, a = [], 0xA38B
    while bF(a) != 0x80:
        out.append((bF(a), bF(a + 1), bF(a + 2)))
        a += 3
    return out


def conjuros():
    """(los ocho de Raistlin, los nueve del baculo): [(al momento, nombre, rutina)]."""
    out = []
    for a in (0xA910, 0xA942):
        r = []
        while bF(a) != 0xFF:
            r.append((bF(a + 1), nombre(wF(a + 2)), wF(a + 4)))
            a += 6
        out.append(r)
    return out
