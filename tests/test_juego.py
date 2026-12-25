"""Pruebas lentas: el cartucho ejecutado en tools/maquina.c. Piden gcc, numpy, PIL y la BIOS y la SUB-ROM de un MSX2 japones; sin
ellas fallan. Las de los otros volcados piden LANCE_ALT (el .rom [a]) y se saltan si no esta."""
import ctypes
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import partida  # noqa: E402
from jugador import BUCLE, Juego, Viaje  # noqa: E402
from maquina import Maquina  # noqa: E402


def nuevo(**k):
    j = Viaje(**k)
    j.empieza()
    return j


class Dibujos(unittest.TestCase):
    def test_todo_cotejado(self):
        r = coteja.todo()
        self.assertEqual({k: v[0] for k, v in r.items()}, {"salas": 86, "dibujos": 1407, "cuadros": 30, "pantallas": 13})
        for k, (_, mal) in r.items():
            self.assertEqual(mal, [], k)


class Partida(unittest.TestCase):
    def test_partida_completa_solo_con_teclas(self):
        """Encender, apretar las teclas de tools/partida.txt y ganar: no se escribe nada en la memoria."""
        escritos = []
        pon = Maquina.pon
        Maquina.pon = lambda s, *a: escritos.append(a)
        try:
            m = partida.repite()
        finally:
            Maquina.pon = pon
        self.assertEqual(escritos, [])
        self.assertEqual(m.b(0xD586), 1)                                       # Khisanth
        self.assertEqual(m.trozo(m.w(0xD28B) + 7 * 0x52, 4)[2], 0)             # los discos, encima
        r = m.trozo(0xD6DD, 0x79)
        self.assertEqual(r[0] | r[1] << 8 | r[2] << 16, 26175)
        self.assertEqual(bytes(m.sram)[0x1FFF], 0x56)                          # y los records, en la pila
        # ni la pregunta del manual ni los dibujos sin lista se han tocado
        self.assertEqual(sum(m.hecho[0x5F641:0x5F720]) + sum(m.hecho[0x5F782:0x5F8A2]), 0)
        for a, b in ((0x25962, 0x25AB1), (0x29198, 0x29575), (0x2EDF3, 0x2F01C), (0x30522, 0x30659), (0x36151, 0x362A9), (0x37729, 0x37831), (0x3B6B2, 0x3B98C), (0x428B2, 0x42A9F), (0x455C5, 0x4575E)):
            self.assertEqual(sum(m.leido[a:b]), 0, hex(a))


class Secretos(unittest.TestCase):
    def test_tab_y_select_borran_la_pila(self):
        for teclas, borra in (((), False), (("TAB", "SELECT"), True)):
            m = Maquina(sram=bytes(range(256)) * 32)
            m.tecla(*teclas)
            m.hasta(0x975D)
            self.assertEqual(set(m.sram) == {0xFF}, borra, teclas)

    def test_solo_encuentra_el_fm_pac(self):
        """Con la marca del MSX-MUSIC interno, APRLOPLL, no lo da por bueno."""
        for marca, hay in ((b"PAC2OPLL", 1), (b"APRLOPLL", 0)):
            m = Maquina(fm=True)
            r = (ctypes.c_uint8 * 0x10000).in_dll(m.d, "fmpac")
            r[0x18:0x20] = marca
            m.hasta(0x975D)
            self.assertEqual(m.b(0xD1C0), hay, marca)

    def test_conjuros_que_no_hacen_nada(self):
        """Prayer y Protection from evil solo gastan cargas."""
        j = nuevo()
        m = j.m
        for rutina, cuesta in ((0x8A9E, 3), (0x89DA, 1)):
            g = m.guarda()
            antes = m.trozo(0xD36C, 0xD6A9 - 0xD36C)
            m.z.sp = 0xF37C
            m.z.pc = rutina
            m.hasta(0x7FDF)
            ahora = m.trozo(0xD36C, 0xD6A9 - 0xD36C)
            self.assertEqual([(0xD36C + i, a - b) for i, (a, b) in enumerate(zip(antes, ahora)) if a != b], [(0xD4A5, cuesta)])
            m.carga(g)

    def test_caramon_no_da_a_los_muertos(self):
        """El mismo golpe bajo, cien veces, a un Wraith y a un Trol: Caramon solo hiere al Trol; Sturm, a los dos."""
        j = nuevo()
        m = j.m
        g = m.guarda()
        for heroe in (1, 2):
            for clase in (3, 4, 5):
                dado = 0
                for n in range(100):
                    m.carga(g)
                    f = m.w(0xD283)                                            # un monstruo delante, con 200 de vida
                    m.pon(f, 200, m.b(0xD4C1) + 4, 0x80, 0)
                    a = m.w(0xD287) + 5 * (clase - 1)
                    m.pon(a, 0, 4, 0, f & 0xFF, f >> 8)
                    m.pon(0xD37C, heroe)
                    m.pon(0xD478, 2)
                    m.pon(0xD6BA, n)
                    m.llama(0x6516, e=0x06)
                    dado += m.b(f) < 200
                self.assertEqual(dado > 0, not (heroe == 2 and clase in (4, 5)), (heroe, clase, dado))

    def test_se_coge_lo_invisible(self):
        """El cuchillo de la sala 4 no se ve sin `Detect invisible`, pero sale en la lista de coger."""
        j = nuevo()
        j.puerta(0)
        self.assertEqual(j.sala, 4)
        self.assertTrue(j.objeto(0x31)[6] & 0x20)
        j.duerme = False
        j.hacia(36)
        for _ in range(3):
            j.paso()
        j.lista("T", 0)
        j.cierra()
        self.assertEqual(j.objeto(0x31)[2:4], (0, j.orden[0]))
        self.assertFalse(j.objeto(0x31)[6] & 0x20)

    def test_guardar_y_recuperar(self):
        j = nuevo()
        for _ in range(6):
            j.paso("derecha")
        x = j.x
        j.menu("S")
        j.toca("A", 0x96AD)
        j.cierra()
        self.assertEqual((j.m.sram[0x1FFE], j.m.sram[0x1FFF]), (0x53, 0xFF))
        for _ in range(20):
            j.paso("derecha")
        self.assertNotEqual(j.x, x)
        j.menu("R")
        j.toca("A", 0x96E1)
        j.cierra()
        self.assertEqual(j.x, x)

    def test_el_menu_de_los_autores(self):
        """Quitando el salto de b2F:B63E, contestar «ex» abre el selector de sala; M hace inmortal."""
        import tempfile

        import escenas
        with tempfile.TemporaryDirectory() as d:
            escenas.CARPETA = d
            m = escenas.escena_menu_autores()
            v = m.b(0xD202)
            m.tecla("M")
            m.corre(20)
            m.tecla()
            m.corre(5)
            self.assertEqual((v & 1, m.b(0xD202) & 1), (0, 1))

    def test_caer_es_para_siempre(self):
        j = nuevo()
        while j.estado != 4:
            j.paso("arriba", "derecha")
        for _ in range(40):
            j.paso()
        self.assertEqual(j.m.b(0xD36C), 0xFF)
        self.assertEqual(j.vida(0)[0], 0)
        self.assertEqual(j.orden[-1], 0)

    def test_el_otro_volcado(self):
        if not os.environ.get("LANCE_ALT"):
            self.skipTest("hace falta el otro volcado: LANCE_ALT=ruta del .rom [a]")
        with open(os.environ["LANCE_ALT"], "rb") as f:
            d = f.read()
        self.assertEqual([i for i in range(len(d)) if d[i] != F.ROM[i]], list(range(0x50, 0x62)) + [0x398, 0x5F63E, 0x5F63F, 0x5F640])


class Lejos(unittest.TestCase):
    def test_el_baculo_mata_sin_ver_al_dragon(self):
        """En la guarida, el baculo que se va por la derecha de la pantalla acaba con Khisanth aunque no se le haya visto. Para llegar
        se cambia en la memoria la puerta que se cruza."""
        j = nuevo()
        m = j.m
        m.tecla("arriba")
        m.hasta(0x5DEF)
        m.pon(0xD260, 0x28, 0x08, 2)
        m.hasta(0x97D4, tope=900)
        m.tecla()
        m.hasta(BUCLE, tope=2000)
        j.paso()
        self.assertEqual((j.sala, j.x), (0x28, 4))
        for _ in range(60):
            j.paso("A", "derecha")
            self.assertFalse(any(c == 11 for c, *_ in j.monstruos()))
            if m.b(0xD586):
                break
        self.assertEqual(m.b(0xD586), 1)


if __name__ == "__main__":
    unittest.main()
