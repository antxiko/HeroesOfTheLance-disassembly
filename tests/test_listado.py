"""Pruebas rapidas: el listado, las notas, los textos, las tablas y el mapa. Sin numpy ni PIL."""
import csv
import glob
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import cartucho as C  # noqa: E402
import datos as D  # noqa: E402
import formatos as F  # noqa: E402
import mano as M  # noqa: E402
import ver  # noqa: E402

RE_COD = re.compile(r"^\t[a-z][^;]*;([0-9a-f]{4})(.*)$")


def lee(m):
    with open(ver.ruta(m), encoding="utf-8") as f:
        return f.read()


def codigo(m):
    return [(int(g.group(1), 16), ";" in g.group(2)) for g in map(RE_COD.match, lee(m).splitlines()) if g and not g.group(0).startswith("\tdef")]


class Listado(unittest.TestCase):
    def test_nombre_en_la_cabecera(self):
        for m in C.ORDEN:
            self.assertIn("Heroes of the Lance", lee(m)[:400], m)

    def test_la_mitad_comentado(self):
        n = c = 0
        for m in C.ORDEN:
            x = codigo(m)
            n, c = n + len(x), c + sum(k for _, k in x)
        self.assertGreater(n, 14000)
        self.assertGreaterEqual(c / n, 0.5)

    def test_notas_en_su_sitio(self):
        self.assertEqual(M.main(), 0)

    def test_rutinas_con_nombre(self):
        """Todo destino de un `call` lleva nombre."""
        for m in C.ORDEN:
            self.assertEqual(re.findall(r"^\tcall (?:\w+,)?(L_[0-9A-F]{4})", lee(m), re.M), [], m)

    def test_datos_con_descripcion(self):
        for m in C.ORDEN:
            self.assertFalse("sin identificar" in lee(m), m)

    def test_sin_restos_de_otros_juegos(self):
        pal = "drag" + "on ?buster|buta" + "maru|shin" + "an|out" + "run|puyo|family sta" + "dium|goem" + "on"
        for r in glob.glob(os.path.join(RAIZ, "tools", "*.*")) + glob.glob(os.path.join(RAIZ, "src", "*.mano")) + [os.path.join(RAIZ, "Makefile")]:
            with open(r, encoding="utf-8") as f:
                self.assertIsNone(re.search(pal, f.read(), re.I), r)

    def test_el_azar_no_mira_el_registro_r(self):
        for m in C.ORDEN:
            self.assertNotRegex(lee(m), r"\tld a,r\b")


class Datos(unittest.TestCase):
    def test_traducciones(self):
        """El original de cada texto es lo que hay en la ROM, y ninguno se queda sin traducir."""
        with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
            filas = [r for r in csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE) if not r[0].startswith("#")]
        vistos = set()
        for q, ori, es, en in filas:
            self.assertTrue(es and en, q)
            if q.startswith("img:"):                     # lo que va dibujado
                continue
            a, b, c = q.split(":")
            if a in ("en", "ja"):
                n = int(b, 16)
                t = F.texto(n, a == "ja")
                self.assertEqual((t[0], F.limpia(t[2])), (int(c, 16), ori), q)
                vistos.add((n, t[0]))
            else:
                o = C.MODULOS[a][0] + int(b, 16) - C.MODULOS[a][2]
                self.assertEqual(F.ROM[o:o + int(c)].decode("ascii"), ori, q)
        self.assertEqual(vistos, {(n, F.texto(n, j)[0]) for n in range(F.N_TEXTOS) for j in (False, True) if F.texto(n, j)})

    def test_las_salas(self):
        """Todas las puertas llevan a una sala que existe y a una casilla de dentro; a cuatro no se llega nunca."""
        vis, q = {1}, [1]
        while q:
            for p in F.sala(q.pop())["puertas"]:
                self.assertIn(p[2], F.SALAS)
                self.assertLess(p[4], F.sala(p[2])["ancho"])
                if p[2] not in vis:
                    vis.add(p[2])
                    q.append(p[2])
        self.assertEqual(sorted(set(F.SALAS) - vis), [0x11, 0x25, 0x55, 0x56])

    def test_tablas(self):
        self.assertEqual(len(F.monstruos()), 102)
        self.assertEqual(len(F.trampas()), 15)
        self.assertEqual([len(x) for x in F.conjuros()], [8, 9])
        self.assertEqual([F.heroe(h)["golpe"][1] for h in range(8)], [19, 29, 36, 8, 35, 15, 34, 40])
        self.assertEqual((F.objeto(0x52)["nombre"], F.objeto(0x52)["sala"], F.objeto(0x52)["x"]), ("Disks of Mishakal", 0x28, 120))
        self.assertEqual([m for m in F.monstruos() if m[0] == 11], [(11, 0x28, 84)])

    def test_ningun_dibujo_solapa(self):
        """Lo que cada tabla dice que mide cada dibujo cuadra con sus filas."""
        for (w, nom, _), n in zip(D.LISTAS, D.N_LISTA):
            for i in range(n):
                q = F.dibujo_o_nada(F.w1(w), i)
                if q:
                    fs = F.dibujo(F.w1(w), i)[1]
                    self.assertEqual(2 + sum(2 + len(b) for _, b in fs), q[2], (nom, i))

    def test_pantallas(self):
        """Cada pantalla descomprimida mide lo que dicen sus propias filas."""
        for i in range(13):
            d, _ = F.pantalla(i)
            self.assertLessEqual(2 + sum(2 + len(b) for _, b in F.filas(d, 0)[1]), len(d))


if __name__ == "__main__":
    unittest.main()
