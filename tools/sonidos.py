#!/usr/bin/env python3
"""Las musicas y los efectos, tocados por el propio cartucho: se enciende la maquina, se pide el sonido con las rutinas del juego
(c000:C628 y C633) y se apunta lo que la interrupcion escribe en los chips. tools/fmsynth.c lo sintetiza.

Sin FM-PAC, la musica suena en el PSG con tres voces; con el, en su YM2413. Los efectos van siempre por el PSG.

Uso: sonidos.py <carpeta>            todos: musica_N_psg.mp3, musica_N_fm.mp3 y efecto_NN.mp3
"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from jugador import Juego  # noqa: E402
from maquina import CUADRO, GCC  # noqa: E402

FS = 3579545.0 / 72
SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = {False: (1.43, 0.90), True: (0.42, 0.90)}     # PSG solo; PSG y FM juntos
MUSICAS, EFECTOS = range(8), range(1, 26)
BUCLE_QUIETO = 0xE000 - 0x400                            # un `jr $` en un hueco de la RAM, para que solo trabaje la interrupcion


def prepara(fm=False):
    """La maquina en la primera vuelta del juego, callada y dando vueltas a un `jr $`."""
    j = Juego(fm=fm)
    j.empieza()
    m = j.m
    m.llama(0xC63C)                                      # calla la musica
    return m


def toca(m, estado, musica=None, efecto=None, tope=60 * 400):
    """[(ciclo, registro, valor)] desde que se pide hasta que se calla, y los cuadros que dura."""
    m.carga(estado)
    m.sonidos()
    if musica is not None:
        m.llama(0xC628, a=musica, b=1)
    else:
        m.llama(0xC633, a=efecto)
    ini = m.reloj
    m.z.sp = 0xF37C
    m.pon(0xF300, 0x18, 0xFE)
    m.z.pc = 0xF300
    m.z.iff = 1
    ev, n, callado = m.sonidos(), 0, 0
    while n < tope:
        m.corre(1)
        n += 1
        s = m.sonidos()
        ev += s
        if efecto is not None:
            if n > 2 and m.b(0xD1C5) == 0:
                break
        elif m.b(0xD1C0) == 0:
            if n > 2 and m.b(0xD1F1) == 0:
                break
        else:                                            # el FM-PAC: se acaba cuando deja de escribir
            callado = 0 if any(r >= 0x100 for _, r, _ in s) else callado + 1
            if callado > 90:
                break
    return [(max(c - ini, 0), r, v) for c, r, v in ev], n


def sintetiza(ev, cuadros, fm):
    import numpy as np
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
    ent, sal = os.path.join(RAIZ, "work", "fm_ev.bin"), os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for c, r, v in ev:
            if r < 0x100 and r > 13:
                continue
            f.write(struct.pack("<IBBBB", c // 72, r >> 8, r & 0xFF, v, 0))
    gp, gf = GANANCIA[fm]
    subprocess.check_call([EXE, ent, sal, str(int(cuadros * CUADRO / 72))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    return np.fromfile(sal, dtype=np.int16).astype(float)


def mp3(x, ruta):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x))
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(96), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())
    return os.path.getsize(ruta)


def main(carpeta):
    import numpy as np
    os.makedirs(carpeta, exist_ok=True)
    m = prepara()
    g = m.guarda()
    for n in MUSICAS:
        ev, c = toca(m, g, musica=n)
        x = sintetiza(ev, c + 30, False)
        print("musica %d, PSG: %.1f s, %d escrituras, pico %d, %d bytes" % (n, c / 60, len(ev), np.max(np.abs(x)), mp3(x, os.path.join(carpeta, "musica_%d_psg.mp3" % n))), flush=True)
    for n in EFECTOS:
        ev, c = toca(m, g, efecto=n)
        x = sintetiza(ev, c + 24, False)
        print("efecto %02d: %.2f s, %d escrituras, pico %d, %d bytes" % (n, c / 60, len(ev), np.max(np.abs(x)), mp3(x, os.path.join(carpeta, "efecto_%02d.mp3" % n))), flush=True)
    return 0


def main_fm(carpeta):
    import numpy as np
    m = prepara(fm=True)
    assert m.b(0xD1C0) == 1
    g = m.guarda()
    for n in MUSICAS:
        ev, c = toca(m, g, musica=n)
        x = sintetiza(ev, c, True)
        print("musica %d, FM: %.1f s, %d escrituras, pico %d, %d bytes" % (n, c / 60, len(ev), np.max(np.abs(x)), mp3(x, os.path.join(carpeta, "musica_%d_fm.mp3" % n))), flush=True)


if __name__ == "__main__":
    if sys.argv[2:] == ["fm"]:
        main_fm(sys.argv[1])
    else:
        main(sys.argv[1])
        subprocess.check_call([sys.executable, os.path.abspath(__file__), sys.argv[1], "fm"])   # otra maquina: una por proceso
