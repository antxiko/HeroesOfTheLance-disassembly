#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde la ROM (tools/pinta.py). Las que llevan rotulos salen en dos versiones, nombre.png en
español y nombre_en.png en ingles; las grandes, ademas, con una reducida _peq. Los GIF van al ritmo del juego: una vuelta del bucle
principal cada 5 o 6 cuadros (medido en la partida grabada).

Uso: imagenes.py <carpeta> [parte ...]
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import datos as D  # noqa: E402
import formatos as F  # noqa: E402
import pinta as P  # noqa: E402

PASO = 90                                            # milisegundos por vuelta del bucle: 5,4 cuadros de 1/60
PAPEL, TINTA, GRIS, AMARILLO, ROJO, VERDE, AZUL = (24, 24, 30), (235, 235, 235), (150, 150, 160), (250, 220, 90), (255, 110, 100), (130, 220, 130), (130, 180, 255)
IDIOMAS = (("", 0), ("_en", 1))
CARPETA = "work/web"
_letras = {}


def letra(n):
    if n not in _letras:
        try:
            _letras[n] = ImageFont.truetype("arial.ttf", n)      # la de por defecto no lleva tildes
        except OSError:
            _letras[n] = ImageFont.load_default(n)
    return _letras[n]


def ancho(t, n=13):
    return int(letra(n).getlength(t)) + 1


def escribe(d, xy, t, color=TINTA, n=13):
    d.text(xy, t, font=letra(n), fill=color)
    return xy[0] + ancho(t, n)


def guarda(im, nombre, peq=None):
    im.save(os.path.join(CARPETA, nombre + ".png"), optimize=True)
    if peq:
        im.convert("RGB").resize((im.width // peq, im.height // peq), Image.BOX).save(os.path.join(CARPETA, nombre + "_peq.png"), optimize=True)
    print(nombre, im.size, flush=True)


def gif(cuadros, nombre, ms=PASO, esc=2, vueltas=0):
    """Un GIF con la paleta exacta de los cuadros. ms: uno para todos o una lista."""
    cs = [c.convert("RGB").resize((c.width * esc, c.height * esc), Image.NEAREST) for c in cuadros]
    colores = []
    for c in cs:
        for _, k in c.getcolors(70000):
            if k not in colores:
                colores.append(k)
    assert len(colores) <= 256, (nombre, len(colores))
    pal = Image.new("P", (1, 1))
    pal.putpalette([v for k in colores for v in k] + [0] * (768 - 3 * len(colores)))
    ps = [c.quantize(palette=pal, dither=Image.Dither.NONE) for c in cs]
    ps[0].save(os.path.join(CARPETA, nombre + ".gif"), save_all=True, append_images=ps[1:], duration=ms, loop=vueltas, optimize=False, disposal=1)
    print(nombre, len(cs), "cuadros", cs[0].size, os.path.getsize(os.path.join(CARPETA, nombre + ".gif")), flush=True)


def lienzo(w, h, color=PAPEL):
    im = Image.new("RGB", (w, h), color)
    return im, ImageDraw.Draw(im)


# ---------------------------------------------------------------- pantallas
PANTALLAS = [(0, 2, "portada"), (9, 11, "puerta"), (10, 12, "cascada"), (11, 0, "caida"), (12, 1, "pergamino")]


def pantallas():
    for n, pal, nom in PANTALLAS:
        guarda(P.pantalla(n, P.rgb(pal)), "pantalla_" + nom)
    for h in range(8):
        guarda(P.pantalla(1 + h, P.rgb(3 + h)), "retrato_" + F.HEROES[h].split()[0].lower())
    guarda(P.pantalla(9, P.rgb(13)), "pantalla_final")
    # las dos hojas de la puerta, encima de la portada de las ruinas
    p = P.rgb(11)
    base = P.pantalla(9, p)
    fs = [base]
    for k in (0x1C, 0x1D):
        q = base.copy()
        q.paste(P.cuadro(k, p), (0, 0x63))
        fs.append(q)
    gif(fs, "puerta_se_abre", ms=[1000, 330, 1000], esc=2)
    # la cascada: diez colores que giran
    pal = P.rgb(12)
    fs = []
    for g in range(10):
        q = list(pal)
        for i in range(10):
            q[6 + (g + i) % 10] = pal[6 + i]
        fs.append(P.pantalla(10, q))
    gif(fs, "cascada_agua", ms=50, esc=2)


# ---------------------------------------------------------------- heroes y monstruos
def anima(tabla, dibujos, nombre, pal=P.JUEGO, esc=3, ms=PASO, avance=None):
    """Un GIF con esos dibujos de una lista, cada uno en su sitio, sobre negro."""
    ds = [F.dibujo(tabla, k)[:2] for k in dibujos]
    an = max(2 * (dx + len(b)) for dy, fs in ds for dx, b in fs)
    arriba, abajo = min(dy for dy, _ in ds), max(dy + len(fs) for dy, fs in ds)
    fs = []
    x = 0
    total = sum(avance or [0])
    for i, k in enumerate(dibujos):
        im = Image.new("RGB", (an + 6 * total, abajo - arriba), (0, 0, 0))
        P.pega(im, tabla, k, 6 * x, -arriba)
        x += avance[i] if avance else 0
        fs.append(im)
    gif(fs, nombre, ms=ms, esc=esc)


def lista_ff(a, orden=()):
    """Los numeros de dibujo de una lista de b3F, hasta el 0xFF, sin las ordenes 0xFD y 0xFE."""
    out = []
    while F.bF(a) != 0xFF:
        if F.bF(a) not in (0xFD, 0xFE):
            out.append(F.bF(a) & 0x3F)
        a += 1
    return out


def heroes():
    for h, t in enumerate(P.HEROE):
        nom = "heroe_" + F.HEROES[h].split()[0].lower()
        anima(t, range(8), nom + "_anda")
        if h != 3:
            anima(t, range(8, 16), nom + "_corre")
        s = lista_ff(F.wF(0xA843 + 2 * h))
        anima(t, s + [0x16], nom + "_salta", avance=[1] * (len(s) + 1))
        for g, q in enumerate(("alto", "medio", "bajo")):
            anima(t, lista_ff(F.wF(0xA5DA + 6 * h + 2 * g)) + [0x16], nom + "_golpe_" + q, ms=[PASO] * len(lista_ff(F.wF(0xA5DA + 6 * h + 2 * g))) + [3 * PASO])
        d = lista_ff(F.wF(0xA7D4 + 2 * h))
        anima(t, d, nom + "_dispara", ms=[PASO] * (len(d) - 1) + [3 * PASO])
    # todos los dibujos de los ocho
    for h, t in enumerate(P.HEROE):
        hoja(t, 43 if h == 6 else 40, "dibujos_" + F.HEROES[h].split()[0].lower())


def hoja(t, n, nombre, W=1100):
    """Todos los dibujos de una lista, con su numero."""
    piezas = [(k, P.de_indices(P.indices(F.dibujo(t, k)), fondo=P.FONDO)) for k in range(n) if F.dibujo_o_nada(t, k)]
    x = y = al = 0
    sitio = []
    for k, i in piezas:
        i = i.resize((2 * i.width, 2 * i.height), Image.NEAREST)
        w = max(i.width, 26) + 8
        if x + w > W:
            x, y, al = 0, y + al + 22, 0
        sitio.append((x, y, i, k))
        x, al = x + w, max(al, i.height)
    im, d = lienzo(W, y + al + 22)
    for x, y, i, k in sitio:
        escribe(d, (x + 2, y), "%02X" % k, GRIS, 12)
        im.paste(i, (x, y + 16))
    guarda(im, nombre)


NOMBRE_M = ["", "baaz", "bozak", "troll", "wraith", "spectral", "aghar_grande", "aghar", "hombre", "arana", "cria", "khisanth"]


def monstruos():
    for c in range(1, 12):
        t = P.MONSTRUO[c]
        nom = "monstruo_" + NOMBRE_M[c]
        anima(t, [F.bF(F.wF(0xA40C + 2 * (c - 1)) + k) if c < 11 else k for k in range(6 if c == 4 else 8)], nom + "_anda")
        if c < 11:
            vistos = []
            for k in range(3):
                s = lista_ff(F.wF(0xA51B + 6 * (c - 1) + 2 * k))
                if s in vistos:
                    continue
                vistos.append(s)
                anima(t, s, "%s_ataque_%d" % (nom, k + 1), ms=[PASO] * (len(s) - 1) + [3 * PASO])
            s = lista_ff(F.wF(0xA43A + 2 * (c - 1)))
            s = [k for k in s if F.dibujo_o_nada(t, k)]
            if len(s) > 1:
                anima(t, s, nom + "_muere", ms=[PASO] * (len(s) - 1) + [6 * PASO])
        hoja(t, D.N_LISTA[7 + c], "dibujos_" + NOMBRE_M[c])


# ---------------------------------------------------------------- objetos y efectos
COLOR = {"Green Potion": 0, }


def objetos():
    """Los objetos del suelo, con su nombre, y los efectos."""
    t = P.COSAS
    vistos = []
    for k in list(range(0, 0x53)) + [0x5F, 0x60]:
        o = F.objeto(k)
        clave = (o["nombre"], bytes(str(F.dibujo(t, o["dibujo"])[:2]), "ascii"))
        if o["nombre"] and clave not in vistos:
            vistos.append(clave)
            vistos.append(None)
            vistos[-1] = (o, )
    lista = [v[0] for v in vistos if len(v) == 1]
    trad = traducciones()
    for suf, i in IDIOMAS:
        im, d = lienzo(980, 40 + 62 * ((len(lista) + 3) // 4))
        for n, o in enumerate(lista):
            x, y = 12 + 242 * (n % 4), 12 + 62 * (n // 4)
            q = P.de_indices(P.indices(F.dibujo(t, o["dibujo"])), fondo=P.FONDO)
            e = 2 if q.height <= 26 and q.width <= 45 else 1
            q = q.resize((q.width * e, q.height * e), Image.NEAREST)
            im.paste(q, (x, y))
            escribe(d, (x + 96, y + 4), o["nombre"] if i else trad[o["nombre"]], n=13)
            escribe(d, (x + 96, y + 22), "0x%02X" % o["dibujo"], GRIS, 12)
        guarda(im, "objetos" + suf)
    grupos = [("nube", range(0xCD, 0xD6)), ("rocas_magicas", range(0x96, 0x9E)), ("proyectil_misil", range(0x7E, 0x86)), ("aliento_khisanth", range(0xFA, 0xFE)), ("pinchos", range(0xF5, 0xF9)),
              ("destello", range(0xAE, 0xB2))]
    for nom, r in grupos:
        anima(t, list(r), "efecto_" + nom)
    hoja(t, 254, "dibujos_cosas", 1300)


def traducciones():
    out = {}
    with open(os.path.join(F.RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
        for ln in f:
            if ln.startswith("en:"):
                _, o, es, en = ln.rstrip("\n").split("\t")
                out.setdefault(o.strip("| "), es.strip("| "))
    return out


# ---------------------------------------------------------------- letras, brujula, retratos, paletas y restos
def varios():
    o0 = F.pag(1, F.w1(0x403C))
    im, d = lienzo(16 * 20 + 8, 6 * 20 + 8, P.rgb(1)[9])
    for k in range(96):
        for f in range(8):
            for i in range(8):
                if F.ROM[o0 + 8 * k + f] >> (7 - i) & 1:
                    d.rectangle((6 + k % 16 * 20 + 2 * i, 6 + k // 16 * 20 + 2 * f, 7 + k % 16 * 20 + 2 * i, 7 + k // 16 * 20 + 2 * f), fill=(0, 0, 0))
    guarda(im, "letras")
    im, d = lienzo(8 * 56 + 8, 2 * 72 + 8)
    for k in range(17):
        q = P.cuadro(1 + k).resize((48, 64), Image.NEAREST)
        if k < 16:
            im.paste(q, (8 + k % 8 * 56, 8 + k // 8 * 72))
    guarda(im, "retratos_pequenos")
    P.cuadro(17).resize((48, 64), Image.NEAREST).save(os.path.join(CARPETA, "lapida.png"))
    im, d = lienzo(8 * 34, 34 * 2)
    for k in range(8):
        im.paste(P.cuadro(0x12 + k).resize((24, 28), Image.NEAREST), (6 + k * 34, 6))
    im.paste(P.cuadro(0x1A).resize((72, 16), Image.NEAREST), (6, 44))
    im.paste(P.cuadro(0x1B).resize((72, 16), Image.NEAREST), (90, 44))
    guarda(im, "brujula_y_combat")
    im = P.cuadro(0)
    guarda(im, "marco")
    # paletas
    es = ["juego", "pergamino", "portada", "Goldmoon", "Sturm", "Caramon", "Raistlin", "Tanis", "Tasslehoff", "Riverwind", "Flint", "puerta", "cascada", "final"]
    en = ["game", "parchment", "title", "Goldmoon", "Sturm", "Caramon", "Raistlin", "Tanis", "Tasslehoff", "Riverwind", "Flint", "gate", "waterfall", "ending"]
    for suf, i in IDIOMAS:
        im, d = lienzo(170 + 16 * 26, 14 * 26 + 8)
        for k in range(14):
            escribe(d, (8, 8 + 26 * k), "%d  %s" % (k, (es, en)[i][k]))
            for c, q in enumerate(P.rgb(k)):
                d.rectangle((160 + 26 * c, 6 + 26 * k, 182 + 26 * c, 26 + 26 * k), fill=q, outline=GRIS)
        guarda(im, "paletas" + suf)
    # dibujos que no pide ninguna lista
    R = F.ROM
    piezas = []
    for a, b in D.huecos():
        m = a >> 13
        if m in (2, 0x0D, 0x0E, 0x3C, 0x3D, 4, 5) or b - a < 200 or len(set(R[a:b])) < 4 or m in (0, 1, 0x2E, 0x2F, 0x3E, 0x3F):
            continue
        o = a
        while o < b - 4:
            fs = F.filas(R, o)
            piezas.append(("%02X:%04X" % (m, 0x4000 + (o & 0x1FFF)), fs, o))
            o += 2 + sum(2 + len(q) for _, q in fs[1])
    x = 8
    w = sum(max(2 * P.de_indices(P.indices(f), fondo=P.FONDO).width, 70) + 10 for _, f, _ in piezas) + 8
    im, d = lienzo(w, 130)
    for t, f, o in piezas:
        q = P.de_indices(P.indices(f), fondo=P.FONDO)
        q = q.resize((2 * q.width, 2 * q.height), Image.NEAREST)
        import cartucho as C
        escribe(d, (x, 4), "%02X:%04X" % (o >> 13, C.ORG[o >> 13] + (o & 0x1FFF)), GRIS, 12)
        im.paste(q, (x, 24))
        x += max(q.width, 70) + 10
    guarda(im, "dibujos_sin_uso")
    print([hex(o) for _, _, o in piezas])


# ---------------------------------------------------------------- mapas
NOMBRES = {"es": ["", "Baaz", "Bozak", "trol", "espectro", "espíritu", "Aghar grande", "Aghar", "hombre", "araña", "cría de dragón", "Khisanth"],
           "en": ["", "Baaz", "Bozak", "troll", "wraith", "spectral minion", "large Aghar", "Aghar", "man", "spider", "hatchling", "Khisanth"]}
RUMBO = (("norte", "este", "sur", "oeste"), ("north", "east", "south", "west"))
TRAMPA = (("trampa: una piedra", "trampa: derrumbe", "trampa: derrumbe"), ("trap: a rock", "trap: rockfall", "trap: rockfall"))


def rotulos(d, y, lista, W, n=12):
    """Rotulos [(x centro, texto, color)] en las filas que hagan falta, sin pisarse; devuelve donde acaban."""
    filas = []
    for x, t, c in sorted(lista):
        w = ancho(t, n)
        a = max(2, min(x - w // 2, W - w - 2))
        for f in filas:
            if a >= f[-1][1] + 8:
                f.append((a, a + w, t, c, x))
                break
        else:
            filas.append([(a, a + w, t, c, x)])
    for k, f in enumerate(filas):
        for a, _, t, c, x in f:
            if d:
                escribe(d, (a, y + k * (n + 4)), t, c, n)
    return y + len(filas) * (n + 4)


def sala_anotada(n, i, trad):
    """La sala con lo que hay en ella: puertas, simas, monstruos, objetos y trampas."""
    s = F.sala(n)
    W = max(12 * s["ancho"], 420)
    base = Image.new("RGB", (W, 124), PAPEL)
    base.paste(P.sala(n), (0, 0))
    arriba, medio, abajo = [], [], []
    for c, q, x in F.monstruos():
        if q == n:
            P.pega(base, P.MONSTRUO[c], 0, 6 * x, 0x73 - F.bF(0xA178 + 2 * c))
            arriba.append((6 * x + 18, NOMBRES["en" if i else "es"][c], ROJO))
    for k in range(0x61):
        o = F.objeto(k)
        if o["sala"] == n and o["nombre"]:
            P.pega(base, P.COSAS, o["dibujo"], 6 * o["x"], 0x73 - o["alto"] - F.bF(0xA190 + 2 * o["dibujo"]))
            t = o["nombre"] if i else trad[o["nombre"]].lower()
            medio.append((6 * o["x"] + 10, t + ((" (invisible)") if o["banderas"] & 0x20 else ""), AMARILLO))
    d = ImageDraw.Draw(base)
    for a, b in s["simas"]:
        d.rectangle((6 * a, 121, 6 * b, 123), fill=ROJO)
    for c, q, x in F.trampas():
        if q == n:
            abajo.append((12 * x, TRAMPA[i][c], (255, 170, 80)))
            d.polygon([(12 * x - 5, 113), (12 * x + 5, 113), (12 * x, 122)], fill=(255, 170, 80))
    for x1, x2, dst, ban, dx in s["puertas"]:
        t = "%s %02X" % ("\u2193" if ban & 0x80 else "\u2191", dst)
        if ban & 0x40:
            t += (" (pasadizo mágico)", " (magic passage)")[i]
        if ban & 0x10:
            t += (" (agujero: no se vuelve)", " (hole: no way back)")[i]
        if ban & 0x20:
            t = ("\u2191 cascada que cura", "\u2191 healing waterfall")[i]
        abajo.append((6 * (x1 + x2 + 1), t, VERDE))
    y1 = rotulos(None, 0, arriba, W)
    y2, y3 = rotulos(None, 0, medio, W), rotulos(None, 0, abajo, W)
    im, d = lienzo(W + 8, 20 + y1 + 124 + y3 + y2 + 12)
    escribe(d, (4, 2), ("Sala %02X   (arriba es el %s)", "Room %02X   (up is %s)")[i] % (n, RUMBO[i][s["brujula"]]), TINTA, 14)
    rotulos(d, 20, arriba, W)
    im.paste(base, (4, 20 + y1))
    rotulos(d, 20 + y1 + 128, abajo, W)
    rotulos(d, 20 + y1 + 128 + y3, medio, W)
    return im


def mapa(salas, nombre, titulo):
    trad = traducciones()
    for suf, i in IDIOMAS:
        ims = [sala_anotada(n, i, trad) for n in salas]
        W = max(q.width for q in ims) + 16
        im, d = lienzo(W, 34 + sum(q.height + 8 for q in ims))
        escribe(d, (8, 8), titulo[i], AMARILLO, 18)
        y = 34
        for q in ims:
            im.paste(q, (8, y))
            y += q.height + 8
        guarda(im, nombre + suf, peq=3)


def calles():
    """Las treinta calles: 0x37 a 0x45, de oeste a este; 0x46 a 0x54, de norte a sur. Cuatro puntos por casilla."""
    trad = traducciones()
    E, M = 5, 70
    for suf, i in IDIOMAS:
        im, d = lienzo(240 * E + 2 * M + 60, 240 * E + 2 * M + 60)
        escribe(d, (8, 6), ("Segundo nivel: las calles de Xak Tsaroth", "Second level: the streets of Xak Tsaroth")[i], AMARILLO, 18)
        p = lambda v: M + 30 + v * E                 # noqa: E731
        for k in range(15):
            u = p(16 * k + 8)
            d.rectangle((p(0), u - 5, p(240), u + 5), fill=(70, 70, 84))
            d.rectangle((u - 5, p(0), u + 5, p(240)), fill=(70, 70, 84))
        for k in range(15):
            u = p(16 * k + 8)
            escribe(d, (p(0) - 26, u - 8), "%02X" % (0x37 + k), TINTA)
            escribe(d, (u - 8, p(0) - 22), "%02X" % (0x46 + k), TINTA)
            for a, b in F.sala(0x37 + k)["simas"]:
                d.rectangle((p(a), u - 5, p(b), u + 5), fill=(170, 40, 40))
            for a, b in F.sala(0x46 + k)["simas"]:
                d.rectangle((u - 5, p(a), u + 5, p(b)), fill=(170, 40, 40))
        puntos = []
        for c, s, x in F.monstruos():
            if 0x37 <= s <= 0x54:
                puntos.append((s, x + F.bF(0xA177 + 2 * c) // 2, NOMBRES["en" if i else "es"][c], ROJO))
        for k in range(0x53):
            o = F.objeto(k)
            if 0x37 <= o["sala"] <= 0x54:
                puntos.append((o["sala"], o["x"], (o["nombre"] if i else trad[o["nombre"]].lower()) + (" (invisible)" if o["banderas"] & 0x20 else ""), AMARILLO))
        for c, s, x in F.trampas():
            if 0x37 <= s <= 0x54:
                puntos.append((s, 2 * x, TRAMPA[i][c], (255, 170, 80)))
        for s, x, dst in ((0x37, 233, 0x18), (0x45, 6, 0x14)):
            puntos.append((s, x, ("a la sala %02X", "to room %02X")[i] % dst, VERDE))
        ocupado = []
        for s, x, t, c in sorted(puntos):
            fila = s <= 0x45
            u = p(16 * (s - (0x37 if fila else 0x46)) + 8)
            px, py = (p(x), u) if fila else (u, p(x))
            d.ellipse((px - 4, py - 4, px + 4, py + 4), fill=c)
            w = ancho(t, 12)
            for dx, dy in [(-w // 2, 7), (-w // 2, -20), (8, 7), (8, -20), (-w - 8, 7), (-w - 8, -20), (-w // 2, 20), (-w // 2, -33)]:
                r = (min(px + dx, im.width - w - 4), py + dy, min(px + dx, im.width - w - 4) + w, py + dy + 13)
                if not any(r[0] < q[2] + 4 and q[0] < r[2] + 4 and r[1] < q[3] and q[1] < r[3] for q in ocupado):
                    break
            ocupado.append(r)
            escribe(d, (r[0], r[1]), t, c, 12)
        y = p(240) + 14
        x = p(0)
        for t, c in ((("sima (se cae y se pierde al que va delante)", "pit (the leader falls and is lost)")[i], (230, 80, 80)), (("monstruo", "monster")[i], ROJO), (("objeto", "item")[i], AMARILLO), (("trampa", "trap")[i], (255, 170, 80)), (("salida", "exit")[i], VERDE)):
            d.rectangle((x, y + 2, x + 10, y + 12), fill=c)
            x = escribe(d, (x + 16, y), t) + 24
        escribe(d, (p(240) + 14, p(0)), "N \u2191", TINTA, 16)
        guarda(im, "mapa_calles" + suf, peq=2)


def mapas():
    mapa(range(1, 9), "mapa_nivel_1", ("Primer nivel", "First level"))
    mapa(list(range(9, 0x11)) + list(range(0x12, 0x19)) + [0x26, 0x27, 0x33, 0x34, 0x35, 0x36], "mapa_nivel_2", ("Segundo nivel: los edificios", "Second level: the buildings"))
    calles()
    mapa([0x19] + list(range(0x1A, 0x25)) + list(range(0x29, 0x33)) + [0x28], "mapa_nivel_3", ("Tercer nivel: los tubos y la guarida de Khisanth", "Third level: the pipes and the lair of Khisanth"))
    for n in F.SALAS:
        if n in (0x11, 0x55, 0x56):
            continue
        if n < 0x38 or n in (0x46,):
            guarda(P.sala(n), "sala_%02X" % n)


PARTES = dict(mapas=mapas, pantallas=pantallas, heroes=heroes, monstruos=monstruos, objetos=objetos, varios=varios)


if __name__ == "__main__":
    CARPETA = sys.argv[1]
    os.makedirs(CARPETA, exist_ok=True)
    for p in sys.argv[2:] or PARTES:
        PARTES[p]()
