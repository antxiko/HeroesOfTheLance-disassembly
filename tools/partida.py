#!/usr/bin/env python3
"""La partida entera, de encender el ordenador a los Discos de Mishakal, solo con teclas.

partida.py busca      la busca: en cada sala prueba varias maneras de cruzarla en una copia guardada de la maquina y se queda con la mejor.
                      Al jugar no se escribe nunca en la memoria. Deja en tools/partida.txt cada cambio de teclas, con su ciclo de reloj.
partida.py repite     enciende otra maquina, aprieta esas teclas en esos ciclos y dice como acaba
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from jugador import BUCLE, HEROES, Viaje  # noqa: E402
from maquina import Maquina  # noqa: E402

FICHERO = os.path.join(os.path.dirname(os.path.abspath(__file__)), "partida.txt")
# De que sala a cual, y que puerta de su lista
RUTA = [(0x01, 0), (0x04, 2), (0x02, 1), (0x05, 2), (0x01, 6), (0x07, 1), (0x0A, 0), (0x09, 2), (0x09, 1), (0x0C, 1), (0x18, 0), (0x37, 14),
        (0x54, 12), (0x42, 0), (0x46, 14), (0x45, 1), (0x14, 1), (0x13, 2)]


def nota(j):
    v = [j.vida(h)[0] for h in range(8)]
    if not v[0] or j.muerto():
        return -9999
    return sum(v) / 10 + 30 * sum(j.vivos) + 2.5 * j.cargas + 1.5 * j.magia - j.m.cuadro / 2000


def busca():
    j = Viaje()
    j.m.registro = []
    j.empieza()
    j.cambia(0, 1)                                   # Sturm delante: es el mas dificil de dar y casi no se aturde
    j.cambia(3, j.orden.index(0))                    # Goldmoon, con el baculo que cura, la cuarta
    j.cambia(2, j.orden.index(3))                    # y Raistlin, el tercero, para dormir a los monstruos
    j.cierra()
    for n, (s, k) in enumerate(RUTA):
        assert j.sala == s
        if s == 0x0C:
            j.cambia(j.orden.index(3), 7)            # en la sala de despues Raistlin no aguanta: al final
            j.cierra()
        g, mejor, ultimo = j.guarda(), None, ""
        for pelea in (0, 9):
            for duerme in (False, True):
                for espera in (0, 2, 3, 5):
                    j.pelea_con, j.duerme = pelea, duerme
                    try:
                        for _ in range(espera):
                            j.paso()
                        j.puerta(k)
                        q = nota(j)
                    except RuntimeError as e:
                        q, ultimo = -9999, str(e)
                    if mejor is None or q > mejor[0]:
                        mejor = q, j.guarda(), (pelea, duerme, espera), list(j.m.registro)
                    j.carga(g)
                    del j.m.registro[len([1 for c, _ in j.m.registro if c <= j.m.reloj]):]
        if mejor[0] < 0:
            raise RuntimeError(ultimo)
        j.carga(mejor[1])
        j.m.registro[:] = mejor[3]
        print("%02d  sala %02X -> %02X  %s  vida %s  baculo %d  Magius %d  cuadro %d" % (n + 1, s, j.sala, mejor[2], [j.vida(h)[0] // 10 for h in range(8)], j.cargas, j.magia, j.m.cuadro), flush=True)
    guarida(j)
    with open(FICHERO, "w", encoding="utf-8", newline="\n") as f:
        f.write("# ciclo del Z80 desde que se enciende, y las teclas que quedan apretadas desde ahi (A es el espacio)\n")
        for c, t in j.m.registro:
            f.write("%d %s\n" % (c, t))
    print(len(j.m.registro), "cambios de teclas;", j.m.cuadro, "cuadros")


def guarida(j):
    """La sala 0x28: Goldmoon delante y curada; el baculo, en cuanto se ve al dragon; los discos; y el nombre en los records."""
    m = j.m
    j.cambia(0, j.orden.index(0))
    j.cierra()
    while j.vida()[0] < j.vida()[1]:
        j.cura(0)
    j.pelea_con, j.duerme = 0, False
    while not any(c == 11 for c, *_ in j.monstruos()):
        j.paso("arriba", "derecha")
    j.paso()
    while not m.b(0xD586):
        assert not j.acabado and j.orden[0] == 0
        j.paso("A", "derecha")
    while j.estado:
        j.paso()
    print("Khisanth ha muerto; quedan", m.b(0xD585), "pasos")
    while j.x != 118:
        j.paso("arriba", "derecha") if j.x < 116 else j.paso("derecha")
    j.lista("T", 0)
    j.cierra()
    print("discos:", j.objeto(0x52), "quedan", m.b(0xD585), "pasos")
    while not j.acabado:
        j.paso()
    m.tecla()
    while m.hasta(0x5A4D, 0xB731, tope=9000) == 0x5A4D:   # cada letrero del final espera el espacio
        m.corre(60)
        m.tecla("A"), m.corre(6), m.tecla(), m.corre(20)
    for c in "LANCE":
        m.corre(20)
        m.tecla("Aa" if c == "A" else c), m.corre(6), m.tecla()
    m.corre(20)
    m.tecla("RETURN"), m.corre(10), m.tecla()
    m.hasta(0xB2B1, tope=3000)
    m.corre(120)


def teclas():
    with open(FICHERO, encoding="utf-8") as f:
        for ln in f:
            if not ln.startswith("#"):
                p = ln.rstrip("\n").split(" ")
                yield int(p[0]), [k for k in p[1:] if k]


def repite(cada=None, ciega=True, hasta=None):
    """Otra maquina, recien encendida, con esas teclas. `cada(m)` se llama en cada cuadro."""
    m = Maquina(ciega=ciega)
    m.cada = cada
    m.tecla()
    for c, t in teclas():
        if hasta and m.cuadro >= hasta:
            return m
        m.hasta_el_ciclo(c)
        m.tecla(*t)
    m.corre(400)
    return m


if __name__ == "__main__":
    if sys.argv[1:] == ["busca"]:
        busca()
    else:
        m = repite()
        r = m.trozo(0xD6DD, 0x79)
        n = r[4] | r[5] << 8
        print("Khisanth muerto:", m.b(0xD586), " discos en la sala", m.trozo(m.w(0xD28B) + 7 * 0x52, 4)[2], "(0: los lleva alguien)")
        print("primero de la tabla: %s, %d puntos; cuadro %d" % (r[30 + n:48 + n].decode("ascii").strip("\0 "), r[0] | r[1] << 8 | r[2] << 16, m.cuadro))
