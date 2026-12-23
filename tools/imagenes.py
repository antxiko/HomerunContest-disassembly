#!/usr/bin/env python3
"""Las imagenes fijas: las hojas de dibujos, los campos y los jugadores, montados desde los datos del disquete (tools/formatos.py); y las
pantallas, del juego en marcha (tools/homerun_run.py).

Uso: imagenes.py <carpeta> [parte ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image  # noqa: E402

import formatos as F  # noqa: E402
import homerun_run as H  # noqa: E402

SAL = [""]
PARTIDO, TITULO, RESULTADO, ESTADIO = 0x76B1, 0x76D1, 0x76F1, 0x7711


def ruta(n):
    r = os.path.join(SAL[0], n)
    os.makedirs(os.path.dirname(r), exist_ok=True)
    return r


def imagen(an, al, idx, pal):
    im = Image.frombytes("P", (an, al), bytes(idx))
    im.putpalette([c * 255 // 7 for p in pal for c in p])
    return im


def guarda(im, n):
    im.save(ruta(n), optimize=True)


def sobre(an, al, idx, pal, fondo):
    """Un dibujo con el color 0 transparente, sobre un fondo."""
    im = imagen(an, al, idx, pal).convert("RGB")
    f = Image.new("RGB", (an, al), fondo)
    f.paste(im, (0, 0), Image.frombytes("L", (an, al), bytes(255 if c else 0 for c in idx)))
    return f


HIERBA = tuple(c * 255 // 7 for c in F.paleta(PARTIDO)[0])


def titulo():
    v = F.pantalla(0x8300, hoja=0x60)
    guarda(imagen(256, 192, v.indices(512, 192), F.paleta(TITULO)).crop((16, 8, 248, 184)), "titulo.png")


def campos():
    for e, n in ((0, "dome"), (1, "aozora")):
        an, al, c = F.campo(e)
        im = imagen(an, al, c, F.paleta_partido(0, 1))
        guarda(im, "campo_%s.png" % n)
        im.convert("RGB").resize((an // 2, al // 2), Image.LANCZOS).quantize(64).save(ruta("campo_%s_mini.png" % n), optimize=True)
        guarda(imagen(256, 128, sum(([x >> 4, x & 15] for x in F.by(6 + e, 0x8000, 0x4000)), []), F.paleta_partido(0, 1)), "casillas_%s.png" % n)


def hojas():
    f = lambda b, a, n: sum(([x >> 4, x & 15] for x in F.by(b, a, n)), [])   # noqa: E731
    p = F.paleta_partido(0, 1)
    guarda(imagen(256, 80, f(9, 0x8000, 0x2800), p), "rotulos.png")
    guarda(imagen(256, 56, f(5, 0x8000, 0x1C00), p), "casillas_cerca.png")
    guarda(imagen(256, 40, f(5, 0xA000, 0x1400), F.paleta(ESTADIO)), "casillas_menus.png")
    guarda(imagen(256, 64, f(8, 0x8000, 0x2000), F.paleta(TITULO)), "casillas_titulo.png")
    guarda(imagen(256, 64, f(8, 0xA000, 0x2000), F.paleta(RESULTADO)), "casillas_resultado.png")


def tira(n, poses, an, al, fondo=HIERBA):
    im = Image.new("RGB", (an * len(poses), al), fondo)
    for k, p in enumerate(poses):
        im.paste(p, (an * k, 0))
    im.quantize(32, dither=0).save(ruta(n), optimize=True)


def lanzadora(nom, z, pal):
    """La del banco 0x0B, que el juego no lee: la hoja a 3x, y lanzando de las dos formas con la secuencia de b11:667E, diez cuadros por
    postura (b11:65B3). Los colores son los del equipo HZ, el de la bateadora: no hay paleta suya."""
    ps = [sobre(*F.lanzador(k, z, 0x0B), pal, HIERBA) for k in range(16)]
    im = Image.new("RGB", (256, 64), HIERBA)
    for k, p in enumerate(ps):
        im.paste(p, (32 * (k % 8), 32 * (k // 8)))
    im.resize((768, 192), Image.NEAREST).quantize(32, dither=0).save(ruta("lanzadora_%s.png" % nom), optimize=True)
    for modo, a in (("arriba", 0), ("lado", 8)):
        fs = [ps[k].resize((160, 160), Image.NEAREST).quantize(32, dither=0) for k in F.by(F.P, 0x667E + a, 8)]
        fs[0].save(ruta("lanzadora_%s_%s.gif" % (nom, modo)), save_all=True, append_images=fs[1:], duration=[600] + [170] * 6 + [900], loop=0, disposal=1)


def jugadores():
    p, q = F.paleta_partido(5, 0), F.paleta_partido(16, 16)
    for nom, k0, un, pal in (("bateador_derecho", 0, 0, p), ("bateador_zurdo", 8, 0, p), ("bateadora_derecha", 16, 1, q)):
        tira(nom + ".png", [sobre(*F.bateador(k0 + k, un), pal, HIERBA) for k in range(7)], 56, 88)
    tira("bateadora_zurda.png", [sobre(*F.bateadora_zurda(k), q, HIERBA) for k in range(7)], 56, 88)
    for z, nom in ((0, "diestro"), (1, "zurdo")):
        tira("lanzador_%s.png" % nom, [sobre(*F.lanzador(k, z), F.paleta_partido(1, 0), HIERBA) for k in range(16)], 32, 32)
        lanzadora(nom, z, q)
    im = Image.new("RGB", (20 * 16, 20 * 5), HIERBA)
    for n in range(80):
        a, b = F.figura(n)
        o = [(13 if x else 0) | (14 if y else 0) for x, y in zip(a, b)]
        im.paste(sobre(16, 16, o, F.paleta_partido(1, 0), HIERBA), (20 * (n % 16) + 2, 20 * (n // 16) + 2))
    im.resize((640, 200), Image.NEAREST).quantize(32, dither=0).save(ruta("figuras.png"), optimize=True)
    an, al, o = F.letrero()
    guarda(imagen(an, al, o, F.paleta(PARTIDO)).resize((512, 128), Image.NEAREST), "letrero.png")
    # receptor, bola, sombras y polvo
    r = F.monta([(y, x, F.cerca(pt), c) for y, x, pt, c in F.lista(0x66B7)], -8, -16, 32, 16)
    ims = [sobre(*r, p, HIERBA)]
    for a in (0x6C56, 0x6CB5, 0x6CBA, 0x7143, 0x7148, 0x714D, 0x7152, 0x7157, 0x71E1, 0x71E6):
        ims.append(sobre(*F.monta([(y, x, F.cerca(pt), c) for y, x, pt, c in F.lista(a)], -8, -8, 16, 16), p, HIERBA))
    im = Image.new("RGB", (32 + 18 * 10 + 4, 16), HIERBA)
    x = 0
    for q2 in ims:
        im.paste(q2, (x, 0))
        x += q2.width + 2
    im.resize((im.width * 3, 48), Image.NEAREST).quantize(32, dither=0).save(ruta("bolas.png"), optimize=True)


def uniformes():
    for n in sorted({x["color"] for x in F.bateadores() + F.lanzadores()}):
        q = F.paleta_partido(n, n)
        im = Image.new("RGB", (92, 80), HIERBA)
        mujer = any(x["color"] == n and x["uniforme"] for x in F.bateadores())
        im.paste(sobre(*F.bateador(16 if mujer else 0, int(mujer)), q, HIERBA), (0, -4))
        im.paste(sobre(*F.lanzador(0), q, HIERBA), (56, 40))
        im.quantize(32, dither=0).save(ruta("uniformes/u%02d.png" % n), optimize=True)


# ---------------------------------------------------------------- pantallas, del juego en marcha
def foto(g, n):
    guarda(g.foto().quantize(64, dither=0), "pantallas/%s.png" % n)


def lista_entera(g, n):
    """Las dos paginas que ocupa la lista, a partir de lo que hay en la VRAM."""
    im = Image.frombytes("P", (256, 256), bytes(v for a in range(0x10000, 0x18000) for v in (g.vram[a] >> 4, g.vram[a] & 15)))
    im.putpalette([v for c in g.colores() for v in c])
    guarda(im, "pantallas/%s.png" % n)


def pantallas():
    g = H.hasta_el_titulo()
    foto(g, "titulo")
    g.pulsa("abajo"), g.pulsa("abajo"), g.pulsa("espacio", cuadros=2)
    g.hasta(0x459E), g.corre(3), lista_entera(g, "bateadores"), g.pulsa("espacio", cuadros=2)
    g.hasta(0x4662), g.corre(3), lista_entera(g, "lanzadores"), g.pulsa("2boton1", cuadros=2)
    g.hasta(0x4714), g.corre(3), foto(g, "estadio")
    for e, n in ((0, "dome"), (1, "aozora")):
        for v in (0, 1):
            g = H.hasta_el_titulo(v9958=v)
            g.pulsa("espacio", cuadros=2)
            g.hasta(0x459E), g.corre(2), g.pulsa("espacio", cuadros=2)
            g.hasta(0x4714), g.corre(2)
            if e:
                g.pulsa("derecha")
            g.pulsa("espacio", cuadros=2)
            g.hasta(0x4459, tope=3000), g.corre(10)
            if not v:
                foto(g, "presenta_" + n)
        g.pulsa("espacio", cuadros=2)
        g.hasta(0x4172, tope=3000), g.corre(10), foto(g, "cerca_" + n)
    # los cuatro finales: se pone la cuenta y el juego decide
    for n, modo, pon in (("gana", 0, {0xCC0A: 1}), ("pierde", 0, {0xCC0B: 5}), ("gana_30", 0, {0xCC0A: 1, 0xCC0D: 29}), ("dos", 2, {0xCC0A: 5}), ("gana_lanzando", 1, {0xCC0B: 3})):
        g = H.partida(modo)
        g.corre(5)
        for a, x in pon.items():
            g.mem[a] = x
        g.z.pc = 0x41C9                         # ¿ha terminado el duelo?
        g.hasta(0x4779, tope=3000), g.corre(5), foto(g, "resultado_" + n)


if __name__ == "__main__":
    SAL[0] = sys.argv[1]
    for q in sys.argv[2:] or ["titulo", "campos", "hojas", "jugadores", "uniformes", "pantallas"]:
        globals()[q]()
        print(q, flush=True)
