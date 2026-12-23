#!/usr/bin/env python3
"""Los sonidos, ejecutando el motor del disquete (banco 2): AB2A prepara el chip, 9E66 pide un sonido y 9E63 es un cuadro. Lo que
escribe a los puertos va a tools/fmsynth.c, que sintetiza el PSG, el YM2413 (MSX-MUSIC) y el Y8950 (MSX-AUDIO). La vuelta es el
cuadro en que todas las voces vuelven al mismo punto de su partitura; una musica que da vueltas se corta tras la segunda, con fundido.

Uso: sonidos.py <carpeta_mp3> [sonido ...]      (sonido en hexadecimal)
"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from homerun_run import GCC, Homerun  # noqa: E402

CHIPS = {"psg": 0x00, "music": 0x80, "audio": 0xA0}     # lo que deja b02:AF46 en 0xD859
CPU = 3579545.0
FS = CPU / 72
SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
# lo que sube cada chip: el equilibrio entre PSG y FM es el de openMSX (ver fmsynth.c); la version del PSG va mas alta
GANANCIA = {"psg": (1.43, 0.90), "music": (0.42, 0.90), "audio": (0.42, 0.90)}
MUSICAS, EFECTOS = range(1, 6), range(0x20, 0x32)
# de cada voz, lo que tiene que repetirse para que sea la misma vuelta (ver b02:9EBA): todo menos las cuentas que corren solas
CLAVE = [c for c in range(0x24) if c not in (0x0B, 0x0C, 0x0F, 0x16, 0x17, 0x19, 0x1B, 0x1C, 0x1D, 0x1E, 0x1F)]
SITIO = 0xE000                                          # RAM libre para el trocito que llama al motor


def corre(n, chip, tope=60 * 300, bola=None):
    """(preparacion, cuadros [(chip, registro, valor)], (inicio, duracion) o None)."""
    g = Homerun()
    g.hasta(0x4033)                         # el banco 2, leido y preparado
    # di / ld a,chip / call AB2A / <PIDE> ld a,n / call 9E66 / <CUADRO> nop / call 9E63 / jr CUADRO
    cod = bytes([0xF3, 0x3E, CHIPS[chip], 0xCD, 0x2A, 0xAB, 0x3E, n, 0xCD, 0x66, 0x9E, 0x00, 0xCD, 0x63, 0x9E, 0x18, 0xFA])
    for i, b in enumerate(cod):
        g.mem[SITIO + i] = b
    g.z.pc, g.z.sp, g.z.iff = SITIO, 0xDF00, 0
    g.vr[1] &= 0xDF                         # 9E66 acaba con `ei`: sin esto la interrupcion del juego meteria cuadros de mas
    if bola is None:
        g.mem[0xD800] = 0xFF
    g.sonidos()
    pide, cuadro = SITIO + 6, SITIO + 11
    g.hasta(pide)
    ini = [x[1:] for x in g.sonidos()]
    g.hasta(cuadro)
    out, visto, ant = [[x[1:] for x in g.sonidos()]], {}, None
    for k in range(1, tope):
        if bola is not None:
            g.mem[0xD800] = bola[k] if k < len(bola) else 0xFF
        g.hasta(cuadro)
        out.append([x[1:] for x in g.sonidos()])
        if not any(g.mem[0xD85C + 0x26 * v] for v in range(9)) or (bola is not None and k > len(bola) + 2):
            return ini, out, None
        e = b"".join(bytes(g.mem[v + c] for c in CLAVE) for v in range(0xD85C, 0xD85C + 9 * 0x26, 0x26) if g.mem[v])
        if e == ant:                        # ninguna voz ha avanzado
            continue
        ant = e
        if e in visto and bola is None:
            return ini, out, (visto[e], k - visto[e])
        visto[e] = k
    raise RuntimeError("no acaba: %02X" % n)


def sintetiza(inicio, cuadros, chip):
    import numpy as np
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
    ent, sal = os.path.join(RAIZ, "work", "fm_ev.bin"), os.path.join(RAIZ, "work", "fm_sal.raw")
    with open(ent, "wb") as f:
        for k, c in enumerate([inicio] + cuadros):
            t = int(round(max(k - 1, 0) * FS / 60))
            for q, r, v in c:
                f.write(struct.pack("<IBBBB", t, q, r, v, 0))
    gp, gf = GANANCIA[chip]
    subprocess.check_call([EXE, ent, sal, str(int(len(cuadros) * FS / 60))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    return np.fromfile(sal, dtype=np.int16)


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


def saca(n, chip, ruta, bola=None):
    import numpy as np
    ini, cuadros, vuelta = corre(n, chip, bola=bola)
    fund = 0
    if vuelta:
        i, t = vuelta
        una = cuadros[i + 1:i + 1 + t]
        while len(cuadros) < i + 1 + 2 * t or len(cuadros) < 180:
            cuadros = cuadros + una
        fund = min(8 * 60, t) if t >= 60 else 30
    else:
        cuadros = cuadros + [[]] * 40
    x = sintetiza(ini, cuadros, chip).astype(float)
    if np.max(np.abs(x)) < 30:
        return None
    if fund:
        k = min(int(fund / 60 * SALIDA), len(x))
        x[-k:] *= np.linspace(1.0, 0.0, k)
    mp3(x, ruta)
    return len(cuadros) / 60, vuelta


def curva_bola():
    """La altura de la bola (D800) cuadro a cuadro en un golpe alto: la cuarta parte de la suya, con la gravedad del juego (12 por cuadro)."""
    z, v, out = 0x500, 0x380, []
    while z > 0:
        out.append(min(z >> 10, 0x3F))
        v -= 12
        z += v
    return out


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for q in sys.argv[2:] or ["%02X" % n for n in list(MUSICAS) + list(EFECTOS)]:
        n = int(q, 16)
        for chip in CHIPS:
            r = os.path.join(sys.argv[1], "sonido_%02X_%s.mp3" % (n, chip))
            print("%02X %-5s %s" % (n, chip, saca(n, chip, r, curva_bola() if n == 0x25 else None)), flush=True)
