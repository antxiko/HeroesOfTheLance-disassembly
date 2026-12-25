#!/usr/bin/env python3
"""Lo que hay en cada tramo de datos, recorriendo las tablas del cartucho con los formatos de tools/formatos.py: salas, decorado,
dibujos, pantallas, textos, sonidos. tools/anota.py lo convierte en directivas D y F de cada modulo.

Uso:  datos.py            lo que hay, por orden; y lo que se solapa
      datos.py huecos     lo que no alcanza ninguna tabla en los bancos 2 a 0x2D y 0x30 a 0x3D
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cartucho as C  # noqa: E402
import formatos as F  # noqa: E402

R = F.ROM
P1 = 0x4000 - 0x4000                                 # direccion de las paginas 1 y 2 -> sitio en la ROM: + 0
HEROES = ["Goldmoon", "Sturm", "Caramon", "Raistlin", "Tanis", "Tasslehoff", "Riverwind", "Flint"]
CLASES = ["", "Baaz", "Bozak", "Troll", "Wraith", "Spectral minion", "Large Aghar", "Aghar", "Men", "Giant spider", "Hatchling", "Khisanth"]
LISTAS = [(0x400C + 2 * i, "heroe_%d" % i, h) for i, h in enumerate(HEROES)] + [(0x401C + 2 * i, "monstruo_%d" % i, CLASES[i]) for i in range(1, 12)] \
    + [(0x4036, "cosas", "objetos y efectos")]
N_LISTA = [40, 40, 40, 40, 40, 40, 43, 40] + [24, 23, 17, 18, 17, 16, 16, 17, 17, 16, 8] + [254]


def tramos():
    """[(sitio en la ROM, bytes, nombre, descripcion, formato de fila)]"""
    out = {}

    def pon(o, n, nom, des, fmt=""):
        if n > 0 and o not in out:
            out[o] = (n, nom, des, fmt)

    a = lambda d: F.pag(1, d)                        # noqa: E731
    pon(a(0x400C), 16, "listas_heroes", "Donde esta la lista de dibujos de cada heroe", "w8")
    pon(a(0x401C), 24, "listas_monstruos", "Y la de cada clase de monstruo; la 0 no existe", "w12")
    pon(a(0x4034), 6, "listas_cosas", "Un dibujo suelto, y las dos mitades de la de objetos y efectos", "w3")
    pon(a(0x403A), 6, "tablas_dibujo", "Los dibujos rectangulares, las letras y las pantallas comprimidas", "w3")
    # salas
    pon(a(0x45C1), 0xAE, "tabla_salas", "Donde esta cada sala, de la 1 a la 0x56; la 0 no existe", "w8")
    for n in F.SALAS:
        s = F.sala(n)
        d = s["dir"]
        pon(a(d), 10, "sala_%02X" % n, "Sala 0x%02X: ancho, decorado, simas, puertas, la ultima lista y la brujula" % n, "1,w4,1")
        q = F.w1(d + 1)
        pon(a(q), 3 * len(s["piezas"]) + 1, "decorado_%02X" % n, "Decorado de la sala 0x%02X: columna y lista de piezas" % n, "3")
        for _, l in s["piezas"]:
            k = l
            while F.b1(k):
                k += 3 if F.b1(k) == 0xFF else 4 if F.b1(k) == 0xFE else 2
            pon(a(l), k + 1 - l, "piezas_%04X" % l, "Piezas de decorado y la linea de cada una", "16")
        pon(a(F.w1(d + 3)), 2 * len(s["simas"]) + 1, "simas_%02X" % n, "Simas de la sala 0x%02X: desde y hasta que casilla" % n, "2")
        pon(a(F.w1(d + 5)), 5 * len(s["puertas"]) + 1, "puertas_%02X" % n, "Puertas de la sala 0x%02X: desde, hasta, a que sala, banderas y donde se llega" % n, "5")
        k = s["w7"]
        pon(a(k), 1, "ultima_%02X" % n, "La ultima lista de la sala 0x%02X; solo se copia su primer byte" % n, "1")
    # piezas de decorado
    np = max(p if isinstance(p, int) else 0 for n in F.SALAS for _, l in F.sala(n)["piezas"] for _, p, _ in F.lista_piezas(l)) + 1
    pon(a(0x9CEB), 7 * np, "tabla_piezas", "Las piezas de decorado: pagina, direccion, bytes, ancho y filas", "7")
    for i in range(np):
        x, y, bs, (p, d) = F.dibujo_pieza(i)
        pon(F.pag(p, d), len(bs), "pieza_%02X" % i, "Pieza de decorado 0x%02X: %d x %d puntos, dos bits por punto" % (i, 12 * x, y), "%d" % min(3 * x, 24))
    # listas de dibujos
    for (w, nom, que), n in zip(LISTAS, N_LISTA):
        t = F.w1(w)
        pon(a(t), 2 + 5 * n, "dibujos_" + nom, "Dibujos de %s: dos bytes y, de cada uno, pagina, direccion y bytes" % que, "2,5")
        for i in range(n):
            q = F.dibujo_o_nada(t, i)
            if q:
                p, d, lon = q
                pon(F.pag(p, d), lon, "%s_%02X" % (nom, i), "%s, dibujo 0x%02X: %d filas; de cada una, hueco, bytes y puntos" % (que, i, R[F.pag(p, d) + 1]), "16")
    t = F.w1(0x4034)
    pon(a(t), 20, "dibujos_sueltos", "Cuatro fichas de dibujo que no pide nadie", "5")
    # rectangulares
    t = F.w1(0x403A)
    nr = (F.w1(0x403E) - t) // 7
    pon(a(t), 7 * nr, "tabla_cuadros", "Los dibujos rectangulares: pagina, direccion, bytes, ancho en bytes y filas", "7")
    for i in range(nr):
        x, y, bs, (p, d, lon) = F.cuadro(i)
        pon(F.pag(p, d), lon, "cuadro_%02X" % i, "Dibujo rectangular 0x%02X: %d x %d puntos" % (i, 2 * x, y), "%d" % min(x, 24))
    t = F.w1(0x403E)
    pon(a(t), 5 * 13, "tabla_pantallas", "Las trece pantallas comprimidas: pagina, direccion y bytes", "5")
    for i in range(13):
        p, d, lon = F.pantalla(i)[1]
        pon(F.pag(p, d), lon, "pantalla_%02X" % i, "Pantalla 0x%02X, comprimida" % i, "16")
    t = F.w1(0x403C)
    pon(a(t), 8 * 96, "letras", "Las letras, de 8 x 8: noventa y seis, desde el espacio", "8")
    # textos
    b = 0x78000 - 0x4000
    pon(b + 0x5000, 4 * F.N_TEXTOS, "tabla_textos", "Los textos: donde esta en ingles y donde en japones", "w2")
    for n in range(F.N_TEXTOS):
        for j in (False, True):
            t = F.texto(n, j)
            if t:
                q = R.index(0, b + t[0] + (2 if t[1] else 0)) + 1
                pon(b + t[0], q - b - t[0], "texto_%02X_%s" % (n, "ja" if j else "en"), "Texto 0x%02X, en %s" % (n, "japones" if j else "ingles"), "16")
    # sonido (pagina 0x17, en 0x8000)
    b = 0x5C000 - 0x8000
    pon(b + 0x8798, 50, "tabla_efectos", "Los 25 efectos; el 1 es el primero", "w8")
    ef = sorted({F.w17(0x8798 + 2 * i) for i in range(25)})
    mus = [F.w17(0x8057 + 2 * i) for i in range(8)]
    for i in range(25):
        q = F.w17(0x8798 + 2 * i)
        fin = min(x for x in ef + mus if x > q)
        pon(b + q, fin - q, "efecto_%02d" % (i + 1), "Efecto %d: notas con su espera, y 0x8A volumen, 0x95 resbala, 0x85 tono o ruido, 0xFF fin" % (i + 1), "16")
    for i, q in enumerate(mus):
        pon(b + q, 14, "musica_%d" % i, "Musica %d: donde empiezan el ritmo y sus voces, contando desde aqui" % i, "w7")
        voces = sorted({F.w17(q + 2 * k) for k in range(7)} - {0})
        fin = (mus + [0xA9D4])[i + 1] - q
        for k, v in enumerate(voces):
            w = [x for x in range(7) if F.w17(q + 2 * x) == v][0]
            pon(b + q + v, (voces + [fin])[k + 1] - v, "musica_%d_%s" % (i, "voz_%d" % w if w else "ritmo"), "Musica %d, %s, en el formato del FM-PAC" % (i, "voz %d" % w if w else "el ritmo"), "16")
    return sorted((o, n, nom, des, fmt) for o, (n, nom, des, fmt) in out.items())


def recorta():
    """Los tramos, sin solapes: el que empieza dentro de otro acorta al de antes."""
    t = tramos()
    out = []
    for i, (o, n, nom, des, fmt) in enumerate(t):
        if i + 1 < len(t) and o + n > t[i + 1][0]:
            n = t[i + 1][0] - o
        out.append((o, n, nom, des, fmt))
    return out


def directivas():
    """{modulo: [lineas D y F]}; lo que cruza de un banco a otro se parte."""
    out = {m: [] for m in C.ORDEN}
    for o, n, nom, des, fmt in recorta():
        k = 0
        while n > 0:
            m = C.nombre(o >> 13)
            org = C.MODULOS[m][2]
            q = min(n, 0x2000 - (o & 0x1FFF))
            d = org + (o & 0x1FFF)
            out[m].append("D 0x%04X 0x%04X %s%s  %s%s" % (d, d + q, nom, "_%d" % (k + 1) if k else "", des, " (sigue)" if k else ""))
            if fmt and not k:
                out[m].append("F 0x%04X %s" % (d, fmt))
            o, n, k = o + q, n - q, k + 1
    return out


def huecos():
    lib = bytearray(len(R))
    for o, n, *_ in recorta():
        lib[o:o + n] = b"\1" * n
    out, i = [], 0
    while i < len(R):
        if lib[i]:
            i += 1
            continue
        j = i
        while j < len(R) and not lib[j] and (j == i or j & 0x1FFF):
            j += 1
        out.append((i, j))
        i = j
    return out


if __name__ == "__main__":
    if sys.argv[1:] == ["huecos"]:
        for a, b in huecos():
            m = a >> 13
            if m in (0, 1, 0x2E, 0x2F, 0x3E, 0x3F):
                continue
            x = R[a:b]
            print("b%02X:%04X-%04X %5d  %s%s" % (m, C.ORG[m] + (a & 0x1FFF), C.ORG[m] + (b - 1 & 0x1FFF), b - a, x[:16].hex(" "), "" if len(set(x)) > 1 else "  todo igual"))
    else:
        t = tramos()
        print(len(t), "tramos")
        for x, y in zip(t, t[1:]):
            if x[0] + x[1] > y[0]:
                print("solape b%02X:%04X %d %s con %s en +%d" % (x[0] >> 13, x[0] & 0x1FFF, x[1], x[2], y[2], y[0] - x[0]))
