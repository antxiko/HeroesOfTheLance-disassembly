#!/usr/bin/env python3
"""Los GIF jugados: el cartucho en marcha, con las teclas, al ritmo del MSX (cada imagen dura los cuadros que dura en pantalla).

Uso: escenas.py <carpeta> [escena ...]
partida: trozos de la partida completa (tools/partida.txt), que se vuelve a jugar entera. Las demas arrancan su propia maquina; las que
cambian algo de la memoria o de la ROM lo dicen en su texto de ayuda y en el informe.
"""
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida  # noqa: E402
from jugador import AVISO, BUCLE, Juego, Viaje  # noqa: E402

CARPETA = "work/web"
MS = 1000 / 59.923


class Cinta:
    """Guarda lo que se ve, una imagen por cambio, mirando cada `cada` cuadros."""

    def __init__(self, cada=3):
        self.cada, self.fotos, self.t = cada, [], []

    def __call__(self, m):
        if m.cuadro % self.cada:
            return
        b = bytes(m.px)
        if self.fotos and self.ult == b and self.pal == bytes(m.pal):
            self.t[-1] += self.cada
            return
        self.ult, self.pal = b, bytes(m.pal)
        self.fotos.append(m.foto())
        self.t.append(self.cada)

    def gif(self, nombre, tope=None, esc=1):
        from PIL import Image
        fs, t = self.fotos, list(self.t)
        if tope:                                     # las esperas largas del jugador, recortadas
            t = [min(x, tope) for x in t]
        ac, ms, antes = 0, [], 0
        for x in t:
            ac += x * MS
            q = int(round(ac / 10)) * 10
            ms.append(max(q - antes, 20))
            antes = q
        colores = {}
        for f in fs:
            for _, c in f.getcolors(1 << 16):
                colores.setdefault(c, len(colores))
        if len(colores) <= 256:
            pal = Image.new("P", (1, 1))
            pal.putpalette([v for c in colores for v in c] + [0] * (768 - 3 * len(colores)))
            ps = [f.quantize(palette=pal, dither=Image.Dither.NONE) for f in fs]
        else:
            ps = [f.quantize(255, dither=Image.Dither.NONE) for f in fs]
        if esc > 1:
            ps = [p.resize((p.width * esc, p.height * esc), Image.NEAREST) for p in ps]
        r = os.path.join(CARPETA, nombre + ".gif")
        ps[0].save(r, save_all=True, append_images=ps[1:], duration=ms, loop=0, optimize=False, disposal=1)
        print(nombre, len(fs), "imagenes,", "%.1f s," % (sum(ms) / 1000), len(colores), "colores,", os.path.getsize(r), "bytes", flush=True)


TROZOS = [("jugada_dormir", 2720, 3250), ("jugada_combate", 3520, 4400), ("jugada_agujero", 8150, 9200), ("jugada_cascada", 10100, 11300), ("jugada_pasadizo", 14060, 14560), ("jugada_simas", 22200, 23200),
          ("jugada_guarida", 28500, 29700), ("jugada_final", 29640, 31440)]


def escena_partida():
    for nom, a, b in TROZOS:
        c = Cinta()

        def cada(m):
            m.pinta(a - 8 <= m.cuadro <= b)
            if a <= m.cuadro <= b:
                c(m)
        partida.repite(cada, hasta=b)
        c.gif(nom, tope=60)


def escena_opciones():
    """La pantalla del principio y sus opciones."""
    j = Juego(ciega=False)
    m = j.m
    while m.banco[0] != 2 or m.b(0xD202) != 0x0E:
        m.hasta(0x44D4)
    m.corre(20)
    m.cada = c = Cinta()
    m.corre(40)
    for k in ("derecha", "abajo", "derecha", "abajo", "derecha", "izquierda", "arriba", "izquierda"):
        m.tecla(k), m.corre(6), m.tecla(), m.corre(34)
    c.gif("opciones")


def escena_presentacion(japones=False):
    """El titulo, los creditos, los ocho heroes y la puerta que se abre."""
    j = Juego(ciega=False)
    m = j.m
    while m.banco[0] != 2 or m.b(0xD202) != 0x0E:
        m.hasta(0x44D4)
    m.corre(20)
    if not japones:
        j.pulsa("derecha", n=8)
    m.tecla("A"), m.corre(8), m.tecla()
    m.cada = c = Cinta(4)
    fin = 0
    while fin == 0:
        r = m.hasta(0x5A4D, 0x97D4, tope=20000)
        if r == 0x97D4:
            break
        m.corre(150)
        m.tecla("A"), m.corre(6), m.tecla(), m.corre(6)
    c.gif("presentacion_ja" if japones else "presentacion", tope=150)


def escena_caer():
    """Goldmoon, sola delante, cae en la sima de la primera sala: se pierde para siempre."""
    j = Viaje(ciega=False)
    j.empieza()
    while j.x < 18:
        j.paso("arriba", "derecha")
    j.m.cada = c = Cinta()
    while j.estado != 4:
        j.paso("arriba", "derecha")
    for _ in range(40):
        j.paso()
    c.gif("caer_en_la_sima")


def escena_aliento():
    """Khisanth echa el aliento. Para llegar pronto se cambia la sala en la memoria: 0x28, casilla 40."""
    j = Viaje(ciega=False)
    j.empieza()
    m = j.m
    j.cambia(0, 7), j.cierra()
    m.pon(0xD260, 0x28, 0x08, 20)                    # la puerta de arriba, a la guarida
    m.tecla("arriba")
    m.hasta(0x5DEF)
    m.pon(0xD260, 0x28, 0x08, 20)
    m.hasta(0x97D4, tope=900)
    m.tecla()
    m.hasta(BUCLE, tope=2000)
    while j.sala != 0x28:
        j.paso()
    while not any(c == 11 for c, *_ in j.monstruos()):
        j.paso("derecha")
    m.cada = c = Cinta()
    for _ in range(60):
        if j.acabado or j.orden[0] != 7:
            break
        j.paso("derecha")
    for _ in range(20):
        j.paso()
    c.gif("aliento_de_khisanth")


def escena_perder():
    """El conjuro Final strike de Raistlin, yendo el delante: mueren todos y se acaba."""
    j = Viaje(ciega=False)
    j.empieza()
    j.cambia(0, 3)
    j.cierra()
    m = j.m
    j.lista("M", 6)
    m.corre(30)
    j.toca("A", 0x8532)
    j.cierra()
    m.cada = c = Cinta(4)
    m.tecla("A", "derecha")                          # lo lanza con el disparo, como cualquier otro
    m.hasta(0x8780, tope=600)
    m.tecla()
    m.hasta(0xB109, tope=9000)
    m.corre(700)
    c.gif("final_strike", tope=90)


def escena_menu_autores():
    """El menu escondido de los autores. En este volcado un `jp` salta la pregunta del manual: aqui se quita en la ROM (b2F:B63E, los
    tres bytes de `ld ix,4025`, que es lo que lleva el otro volcado) y se contesta «ex»."""
    import formatos as F
    rom = bytearray(F.ROM)
    rom[0x5F63E:0x5F641] = bytes((0xDD, 0x21, 0x25))
    j = Viaje(ciega=False, rom=bytes(rom))
    m = j.m
    while m.banco[0] != 2 or m.b(0xD202) != 0x0E:
        m.hasta(0x44D4)
    m.corre(20)
    j.pulsa("derecha", n=8), j.pulsa("abajo", n=8), j.pulsa("abajo", n=8), j.pulsa("derecha", n=8)
    m.tecla("A")
    m.hasta(0x97D4, tope=30000)
    m.tecla()
    m.hasta(0xB637)
    m.corre(40)
    m.tecla("A"), m.corre(4), m.tecla()
    m.cada = c = Cinta()
    m.hasta(0xB731, tope=900)
    m.corre(90)
    m.cada(m)
    m.foto().save(os.path.join(CARPETA, "pregunta_manual.png"))
    for k in ("E", "X"):
        m.tecla(k), m.corre(6), m.tecla(), m.corre(30)
    m.tecla("RETURN"), m.corre(8), m.tecla(), m.corre(40)
    for _ in range(12):                              # hasta la sala que se quiera
        m.tecla("derecha"), m.corre(10), m.tecla(), m.corre(10)
    print("sala elegida", m.b(0xD254), "opciones %02X" % m.b(0xD202))
    c.gif("menu_autores")
    return m


def escena_presentacion_ja():
    escena_presentacion(True)


def a_la_sala_4():
    j = Viaje(ciega=False)
    j.empieza()
    j.puerta(0)
    return j


def escena_trampa():
    """Un derrumbe en la sala 4, y Tasslehoff, que cuando va delante encuentra dos de cada tres."""
    j = a_la_sala_4()
    j.m.cada = c = Cinta()
    while j.x > 34:
        j.paso("izquierda")
    for _ in range(30):
        j.paso()
    c.gif("trampa_derrumbe")


def lanza(j, c, letra, linea, pasos=26):
    j.m.cada = None
    j.lista(letra, linea)
    j.cierra()
    j.m.cada = c
    for _ in range(pasos):
        j.paso()


def escena_conjuros():
    """Los de Raistlin que se ven volar, por orden: Charm, Sleep, Magic missile, Web y Burning hands; el menu, recortado."""
    j = Viaje(ciega=False)
    j.empieza()
    c = Cinta()
    for linea in (0, 1, 2, 3, 7):
        lanza(j, c, "M", linea)
    c.gif("conjuros_raistlin")


def escena_conjuros_baculo():
    """Los del baculo, en la sala 4: Find traps, Detect invisible (de Raistlin), Hold person, Spiritual hammer y Deflect dragon breath."""
    j = a_la_sala_4()
    c = Cinta()
    for letra, linea in (("C", 2), ("M", 5), ("C", 3), ("C", 4), ("C", 8)):
        lanza(j, c, letra, linea, 30)
    c.gif("conjuros_baculo")


def escena_disparos():
    """Lo que lanza cada uno: Caramon, Tanis, Tasslehoff, Riverwind y Flint."""
    j = Viaje(ciega=False)
    j.empieza()
    c = Cinta()
    for h in (2, 4, 5, 6, 7):
        j.m.cada = None
        j.cambia(0, j.orden.index(h))
        if h in (4, 5, 6):                           # el carcaj o la bolsa hay que ponerselos con `Use`
            j.lista("U", 0)
        j.cierra()
        j.m.cada = c
        j.paso()
        for i in range(16):
            j.paso(*(("A",) if i < 2 else ("A", "derecha")))
        for _ in range(16):
            j.paso()
    c.gif("disparos")


def escena_menu():
    """El menu del juego y sus listas."""
    j = Juego(ciega=False)
    j.empieza()
    m = j.m
    m.cada = c = Cinta()
    m.corre(30)
    m.tecla("RETURN")
    m.hasta(0x800E, tope=600)
    j.en_menu = True
    m.tecla()
    for letra, bucle in (("H", 0x81D8), ("M", None), ("C", 0x88DF), ("P", None)):
        if letra == "M":
            continue
        j.menu(letra)
        m.corre(150)
        m.tecla("ESC" if letra != "P" else "A"), m.corre(8), m.tecla(), m.corre(20)
        m.hasta(0x800E, tope=900)
    j.cierra()
    m.corre(30)
    c.gif("menu")


ESCENAS = {k[7:]: v for k, v in list(globals().items()) if k.startswith("escena_")}


if __name__ == "__main__":
    CARPETA = sys.argv[1]
    if len(sys.argv) == 3:
        ESCENAS[sys.argv[2]]()
    else:
        for e in sys.argv[2:] or ESCENAS:                # una maquina por proceso
            subprocess.check_call([sys.executable, os.path.abspath(__file__), CARPETA, e])
