#!/usr/bin/env python3
"""Jugar con las teclas: arrancar el cartucho, elegir en la pantalla del principio y dar pasos del bucle principal (b3E:9865), que lee
las teclas una vez por vuelta. Todo se hace apretando teclas; la RAM solo se lee.

    j = Juego(); j.empieza()            titulo quitado, en ingles y con sonido
    j.paso("derecha")                   una vuelta del bucle con esa tecla
    j.menu(7)                           abre el menu y elige esa opcion
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

BUCLE = 0x9865
AVISO = 0x5A4D
ESPERA = 0x9862
CASCADA = 0x42C6
FINAL = 0xB109                                       # la cuenta del final, gane o pierda
HEROES = ["Goldmoon", "Sturm", "Caramon", "Raistlin", "Tanis", "Tasslehoff", "Riverwind", "Flint"]


class Juego:
    def __init__(self, ciega=True, **k):
        self.m = Maquina(ciega=ciega, **k)
        self.m.tecla()
        self.pasos = 0
        self.en_menu = False
        self.acabado = False
        self.diario = None                           # si es una lista, apunta [teclas] de cada paso

    # ---------------------------------------------------------- lo que hay
    sala = property(lambda s: s.m.b(0xD254))
    x = property(lambda s: s.m.b(0xD4C1))
    camara = property(lambda s: s.m.b(0xD266))
    estado = property(lambda s: s.m.b(0xD474))
    mira = property(lambda s: "izquierda" if s.m.b(0xD475) & 0x20 else "derecha")
    pelea = property(lambda s: bool(s.m.b(0xD47B) & 0x20))
    orden = property(lambda s: list(s.m.trozo(0xD37C, 8)))
    vivos = property(lambda s: [not b for b in s.m.trozo(0xD36C, 8)])

    def vida(self, h=None):
        """Decimas de punto de golpe: (las que le quedan, las que puede tener)."""
        h = self.orden[0] if h is None else h
        a = 0xD384 + 30 * h + 0x18
        return self.m.w(a), self.m.w(a + 2)

    def monstruos(self):
        """[(clase, vida, x, banderas, a que distancia)] de los que hay en la sala y estan vivos."""
        out = []
        p = self.m.w(0xD287)
        for k in range(11):
            a = p + 5 * k
            q = self.m.w(a + 3)
            if q != 0xFFFF and self.m.b(q + 2) & 0x80:
                out.append((k + 1, self.m.b(q), self.m.b(q + 1), self.m.b(q + 2), self.m.b(a + 1)))
        return out

    def objeto(self, k):
        return tuple(self.m.trozo(self.m.w(0xD28B) + 7 * k, 7))

    # ---------------------------------------------------------- las teclas
    def pulsa(self, *k, n=6):
        self.m.tecla(*k)
        self.m.corre(n)
        self.m.tecla()
        self.m.corre(n)

    def empieza(self, japones=False, sonido=True, titulo=False):
        """De encender a la primera vuelta del bucle, por la pantalla de opciones (b02:449D)."""
        m = self.m
        while m.banco[0] != 2 or m.b(0xD202) != 0x0E:   # hay otras rutinas en esa direccion de otros bancos
            m.hasta(0x44D4)
        m.corre(20)
        for i, quita in enumerate((not japones, not sonido, not titulo)):
            if quita:
                self.pulsa("derecha", n=8)
            if i < 2:
                self.pulsa("abajo", n=8)
        m.tecla("A")
        m.hasta(0x97D4, tope=30000)
        m.tecla()
        m.hasta(0xB637)                              # la tabla de records
        m.corre(40)
        m.tecla("A")
        m.hasta(0x9850)
        m.tecla()
        m.hasta(BUCLE)

    def paso(self, *k):
        """Una vuelta entera del bucle con esas teclas."""
        self.m.tecla(*k)
        while True:
            r = self.m.hasta(BUCLE, AVISO, ESPERA, CASCADA, FINAL, tope=6000)
            if r == AVISO:
                self.aviso()
            elif r == CASCADA:                       # la cascada que cura (b02:4271) espera el espacio
                self.m.tecla("A")
                self.m.corre(1)
            elif r == ESPERA:                        # al entrar en una sala espera a que se suelte arriba o abajo
                self.m.tecla()
            else:
                break
        self.acabado = r == FINAL
        self.pasos += 1
        if self.diario is not None:
            self.diario.append(" ".join(k))

    def aviso(self):
        """Un letrero que espera una tecla (b00:5A4D): se suelta todo y se aprieta el espacio."""
        self.m.tecla()
        self.m.corre(12)
        self.m.tecla("A")
        self.m.corre(4)
        self.m.tecla()

    # ---------------------------------------------------------- el menu (b01:7FC3)
    def menu(self, letra):
        """Abre el menu, si no esta abierto, elige con la letra de la opcion y aprieta el espacio."""
        m = self.m
        if not self.en_menu:
            m.tecla("RETURN")
            m.hasta(0x800E, tope=600)
            self.en_menu = True
        m.tecla()
        m.corre(8)
        m.hasta(0x800E)
        m.tecla(letra)
        m.corre(4)
        m.tecla()
        m.corre(8)
        m.hasta(0x800E)
        m.tecla("A")
        m.hasta(0x8033)
        m.tecla()

    def cierra(self):
        """Sale del menu con ESC, y sigue hasta la vuelta siguiente del bucle."""
        self.m.hasta(0x800E, tope=600)
        self.m.tecla("ESC")
        while self.m.hasta(BUCLE, AVISO, tope=4000) == AVISO:
            self.m.tecla()
            self.aviso()
        self.m.tecla()
        self.en_menu = False

    def toca(self, k, bucle):
        """Aprieta una tecla cuando el programa vuelve a mirarlas en `bucle`, y la suelta."""
        m = self.m
        m.tecla()
        m.corre(3)
        m.hasta(bucle, tope=900)
        m.tecla(k)
        m.corre(5)
        m.tecla()
        m.corre(3)

    def senala(self, k, bucle=0x81D8):
        """Mueve el recuadro de los retratos hasta el puesto k (0 a 3 arriba, 4 a 7 abajo) y lo elige."""
        m = self.m
        m.corre(8)
        m.hasta(bucle, tope=900)
        while m.b(0xD4E3) != k & 3:
            self.toca("derecha", bucle)
        while m.b(0xD4E4) != k >> 2:
            self.toca("abajo", bucle)
        self.toca("A", bucle)

    def cambia(self, a, b):
        """Opcion `Hero select`: cambia de puesto a dos."""
        self.menu("H")
        self.senala(a)
        self.senala(b)

    LISTAS = {"M": 0x84D6, "C": 0x88DF, "U": 0x8C9C, "T": 0x9048, "G": 0x9216, "D": 0x94EE}

    def lista(self, letra, n):
        """Abre una lista (M conjuros del mago, C del baculo, U usar, T coger, G dar, D soltar) y elige la linea n."""
        self.menu(letra)
        b = self.LISTAS[letra]
        if n:
            self.toca("%d" % n, b)
        self.toca("A", b)

    def cura(self, puesto):
        """Cure critical wounds (cinco cargas del baculo) para el heroe de ese puesto."""
        while True:
            self.lista("C", 6)
            if self.m.hasta(0x93AC, 0x800E, tope=900) == 0x93AC:
                break
            print("otra vez")
        self.senala(puesto, 0x93AC)
        self.cierra()

    def conjuro(self, n):
        """Un conjuro de Raistlin (0 a 7), que tiene que ir entre los cuatro primeros: sale al cerrar el menu."""
        self.lista("M", n)
        self.cierra()

    magia = property(lambda s: s.m.b(0xD4A3))
    cargas = property(lambda s: s.m.b(0xD4A5))

    def guarda(self):
        return self.m.guarda(), self.pasos, None if self.diario is None else len(self.diario)

    def carga(self, g):
        self.m.carga(g[0])
        self.acabado = False
        self.pasos = g[1]
        if self.diario is not None:
            del self.diario[g[2]:]


# ---------------------------------------------------------- caminar por el mapa
import formatos as F  # noqa: E402

ALCANCE = 7                                          # el golpe cae 7 casillas por delante (5 Raistlin y Flint): b3F:A66A
MEDIO = [F.bF(0xA177 + 2 * k) for k in range(12)]    # ancho de cada monstruo


class Viaje(Juego):
    """Ir de sala en sala con las teclas, saltando las simas (saltos de 12 casillas, b3F:A853). `pelea_con` es la distancia a la que se
    para a pegar a lo que tenga delante; 0, pasa corriendo."""
    voz = False
    pelea_con = 0
    duerme = False
    tope_golpes = 60

    def dice(self, *a):
        if self.voz:
            print(*a)

    def muerto(self):
        return self.acabado or self.estado == 4

    def atiende(self):
        """Con el menu parado el tiempo no corre: cura a quien lo necesite de los cuatro primeros, si Goldmoon va entre ellos."""
        if self.estado != 0 or 0 not in self.orden[:4]:
            return
        for k in range(4):
            v, t = self.vida(self.orden[k])
            while 0 < v < min(t - 100, 150 if k == 0 else 80) and self.cargas >= 5:
                self.cura(k)
                self.dice("    cura a %s: %d -> %d  cargas %d" % (HEROES[self.orden[k]], v, self.vida(self.orden[k])[0], self.cargas))
                v = self.vida(self.orden[k])[0]

    def adormece(self, d):
        """Si por donde va hay un monstruo despierto a la vista, le lanza Sleep (una carga). True si lo ha hecho."""
        if not self.duerme or self.estado != 0 or 3 not in self.orden[:4] or self.magia < 1 or self.dormidos > 5:
            return False
        for c, v, x, b, _ in self.monstruos():
            q = x - self.x if d == "derecha" else self.x - x
            if v and not b & 0x47 and 2 < q < 24 and c != 10:
                if self.mira != d:
                    self.paso(d)
                    if self.estado:
                        self.paso()
                self.dormidos += 1
                self.conjuro(1)
                for _ in range(4):
                    self.paso()
                return True
        return False

    def golpea(self):
        """Si hay un monstruo a tiro por delante, le da un golpe bajo, que vale para todos. True si ha gastado el paso."""
        if not self.pelea_con:
            return False
        for c, v, x, b, d in self.monstruos():
            if not v or b & 0x47 or c == 11:
                continue
            delante = x + MEDIO[c] >= self.x
            dist = x - self.x if delante else self.x - (x + MEDIO[c])
            if dist > self.pelea_con or self.golpes >= self.tope_golpes:
                continue
            lado = "derecha" if delante else "izquierda"
            if self.mira != lado:
                self.paso(lado)
            elif not self.pelea or not (x < self.x + (ALCANCE if delante else -3) <= x + MEDIO[c]):
                self.paso()                          # que venga el
            else:
                self.paso("abajo", lado, "A")
            self.golpes += 1
            return True
        return False

    def hacia(self, x, tope=500):
        """Corre hasta la casilla x."""
        n = self.golpes = self.dormidos = 0
        while self.x != x:
            n += 1
            if n > tope or self.muerto():
                raise RuntimeError("no llega: sala %02X x %d estado %d" % (self.sala, self.x, self.estado))
            self.atiende()
            if self.estado not in (2, 3) and self.golpea():
                continue
            d = "derecha" if x > self.x else "izquierda"
            if self.duerme and self.estado in (1, 2) and any(v and not b & 0x47 and c != 10 and 2 < abs(q - self.x) < 24 and (q > self.x) == (x > self.x)
                                                             for c, v, q, b, _ in self.monstruos()) and self.dormidos <= 5 and self.magia:
                self.paso()
                continue
            if self.adormece(d):
                continue
            v = self.x + 2
            borde = any(v == (a if d == "derecha" else b) for a, b in F.sala(self.sala)["simas"])
            if borde and self.estado == 1:
                self.paso()                          # al echar a correr desde andando ya da el paso
            elif borde and self.estado != 3:
                self.salta(d)
            elif abs(x - self.x) > 2 and self.orden[0] != 3:
                self.paso("arriba", d)
            else:
                self.paso(d)

    def salta(self, d):
        """Salta la sima. Si un golpe corta el salto se cae dentro, asi que lo prueba en la copia guardada esperando cada vez un paso mas."""
        g, x = self.guarda(), self.x
        for w in range(60):
            for _ in range(w):
                self.paso()
            while self.x == x and self.estado != 4 and self.pasos < g[1] + w + 12:
                self.paso(*(("arriba", d, "A") if self.estado == 2 else ("arriba", d)))
            while self.estado == 3:
                self.paso("arriba", d)
            if abs(self.x - x) >= 12 and not self.muerto():
                return
            self.carga(g)
        raise RuntimeError("no hay manera de saltar en %02X x %d" % (self.sala, x))

    def puerta(self, k):
        """Va a la puerta k de la sala y la cruza."""
        x1, x2, dst, ban, dx = F.sala(self.sala)["puertas"][k]
        a, b = max(2 * x1 - 2, 0), 2 * x2 + 1
        simas = F.sala(self.sala)["simas"]
        libres = [q for q in range(a, b + 1) if not any(u < q + 2 < v for u, v in simas)]
        self.hacia(min(libres, key=lambda q: abs(q - self.x)))
        self.cruza("abajo" if ban & 0x80 else "arriba")

    def cruza(self, tecla):
        s, x = self.sala, self.x
        for _ in range(40):
            self.paso(tecla)
            if self.muerto():
                break
            if self.sala != s or abs(self.x - x) > 1:
                self.dice("  %02X x%d -> %02X x%d  %s  cuadro %d" % (s, x, self.sala, self.x, [self.vida(h)[0] for h in range(8)], self.m.cuadro))
                return
        raise RuntimeError("no cruza en %02X x %d" % (s, x))
