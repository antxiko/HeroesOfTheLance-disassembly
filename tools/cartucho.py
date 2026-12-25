"""Lo que la maquinaria (tools/bancos.py) necesita saber de ESTE cartucho, medido en los bytes de la ROM.

MegaROM ASCII de 8 KB, 512 KB, 64 bancos y cuatro ventanas: 0x6000 -> 0x4000, 0x6800 -> 0x6000, 0x7000 -> 0x8000 y
0x7800 -> 0xA000. El programa los maneja siempre de dos en dos, como si fueran 32 paginas de 16 KB: c000:C05E pone
la pagina A en 0x4000-0x7FFF y c000:C06F en 0x8000-0xBFFF. Las llamadas de una pagina a otra pasan por c000:C039.
"""
TAM = 0x2000
BANCOS = list(range(64))
ORG = {b: (0x8000, 0xA000, 0x4000, 0x6000)[b & 3] for b in BANCOS}
ORG.update({0: 0x4000, 1: 0x6000, 0x2E: 0x8000, 0x2F: 0xA000, 0x3C: 0x4000, 0x3D: 0x6000, 0x3E: 0x8000, 0x3F: 0xA000})


def nombre(b):
    return "b%02X" % b


# Modulos: nombre -> (desplazamiento en la ROM, bytes, org)
MODULOS = {nombre(b): (b * TAM, TAM, ORG[b]) for b in BANCOS}
# Lo que corre en RAM: los 0x1035 bytes de b00:44F9 que b00:42F1 copia a 0xC000. Lleva su propio listado.
MODULOS["c000"] = (0x4F9, 0x1035, 0xC000)
ORDEN = [nombre(b) for b in BANCOS] + ["c000"]

LEJOS = 0xC039            # c000:C039: llama a HL con la pagina D en 0x4000 y la E en 0x8000
# Las paginas de 16 KB (4000, 8000) que ve cada modulo si no se dice otra cosa.
CASA = {"b00": (0, 0x1F), "b01": (0, 0x1F), "b3E": (0, 0x1F), "b3F": (0, 0x1F), "c000": (0, 0x1F),
        "b2E": (0, 0x17), "b2F": (0, 0x17), "b02": (1, 2)}
# (modulo, pc) -> modulo de destino, donde no es el de casa
A_MANO = {}
# Tablas de saltos: (modulo, tabla, entradas)
TABLAS = []
TITULOS = {"c000": "lo que corre en RAM (banco 0, 44F9-552D, ejecutado en C000)"}


if __name__ == "__main__":
    import os
    import sys
    if sys.argv[1] == "org":
        print("%#06x" % MODULOS[sys.argv[2]][2])
    elif sys.argv[1] == "modulos":
        print(" ".join(ORDEN))
    elif sys.argv[1] == "titulo":
        print(TITULOS.get(sys.argv[2]) or "banco 0x%s" % sys.argv[2][1:])
    elif sys.argv[1] == "parte":
        with open(sys.argv[2], "rb") as f:
            d = f.read()
        for m, (a, n, _) in MODULOS.items():
            with open(os.path.join(sys.argv[3], m + ".bin"), "wb") as f:
                f.write(d[a:a + n])
