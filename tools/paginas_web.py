#!/usr/bin/env python3
"""Escribe docs/*.md y docs/es/*.md. Las tablas de jugadores y sonidos salen de los datos del disquete (tools/formatos.py); la prosa, de
tools/contenido_paginas.py y tools/contenido_paginas_en.py.

Uso: paginas_web.py
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402


def im(es):
    return "../imagenes/" if es else "imagenes/"


def cif(x, es, d=2):
    t = "%.*f" % (d, x)
    return t.replace(".", ",") if es else t


def nombre(t):
    r = F.romaji(t)
    return "%s (%s)" % (t, r) if any(ord(c) > 0x3000 for c in t) else t


def brazo(x, es):
    return (("izquierdo" if x["zurdo"] else "derecho") + (", de lado" if x["lado"] else "")) if es else (("left" if x["zurdo"] else "right") + (", sidearm" if x["lado"] else ""))


def t_bateadores(es):
    out = ["| | Bateador | Equipo | Batea | Media | Jonrones |" if es else "| | Batter | Team | Bats | Average | Home runs |", "|---|---|---|---|---|---|"]
    lados = dict(derecho=("derecha", "right"), zurdo=("izquierda", "left"), ambos=("los dos", "both"))
    for x in F.bateadores():
        out.append("| %d | %s | %s | %s | .%03d | %d |" % (x["n"] + 1, nombre(x["nombre"]), x["equipo"], lados[x["lado"]][not es], x["media"], x["jonrones"]))
    return "\n".join(out)


def t_lanzadores(es):
    out = ["| | Lanzador | Equipo | Brazo | Efectividad | km/h | Curva izq. | Curva der. | Caída |" if es else "| | Pitcher | Team | Arm | ERA | km/h | Left curve | Right curve | Drop |", "|---|---|---|---|---|---|---|---|---|"]
    for x in F.lanzadores():
        out.append("| %d | %s | %s | %s | %s | %d | %d | %d | %d |" % (x["n"] + 1, nombre(x["nombre"]), x["equipo"], brazo(x, es), cif(x["efectividad"] / 100, es), x["kmh"], x["izquierda"], x["derecha"], x["caida"]))
    return "\n".join(out)


def t_uniformes(es):
    ns = sorted({x["color"] for x in F.bateadores() + F.lanzadores()})
    out = []
    for i in range(0, len(ns), 6):
        f = ns[i:i + 6]
        out += ["| %s |" % " | ".join(F.equipo(n) for n in f), "|" + "---|" * len(f), "| %s |" % " | ".join("![%s](%suniformes/u%02d.png)" % (F.equipo(n), im(es), n) for n in f), ""]
    return "\n".join(out)


def t_regalo(es):
    out = ["| Equipo | Los dos que gana |" if es else "| Team | The two it gains |", "|---|---|"]
    p = F.plantilla_h()
    for n in range(18):
        out.append("| %s | %s |" % (EQUIPOS_FS[n], ", ".join("%s .%03d, %d" % (nombre(x["nombre"]), x["media"], x["jonrones"]) for x in p if x["color"] == n)))
    out.append("")
    out.append("Detrás de cada nombre, su media y sus jonrones." if es else "After each name, the average and the home runs.")
    return "\n".join(out)


# Los 18 equipos del cartucho, en su orden
EQUIPOS_FS = ["G", "D", "C", "W", "S", "T", "L", "Bu", "F", "H", "B", "O", "N", "M", "OB", "A", "Hz", "Ns"]
MUSICAS = {1: ("La presentación del estadio", "Introducing the ballpark"), 2: ("El duelo", "The duel"), 3: ("Las listas y elegir estadio", "The lists and choosing the ballpark"), 4: ("El título y los jonrones", "The title and the home runs"),
           5: ("El resultado", "The result")}
EFECTOS = {
    0x20: ("Un lanzamiento lento", "A slow pitch"), 0x21: ("Un lanzamiento normal", "A normal pitch"), 0x22: ("Un lanzamiento rápido", "A fast pitch"), 0x23: None, 0x24: ("La bola llega al receptor", "The ball reaches the catcher"),
    0x25: ("La bola golpeada, mientras vuela: el tono es su altura", "The batted ball in flight: its height is the pitch"), 0x26: ("La bola bota", "The ball bounces"), 0x27: ("La bola le da al bateador", "The ball hits the batter"),
    0x28: None, 0x29: None, 0x2A: ("La bola da en la valla", "The ball hits the wall"), 0x2B: None, 0x2C: None, 0x2D: None, 0x2E: ("El bate da a la bola", "The bat meets the ball"), 0x2F: None,
    0x30: ("Eliminado por strikes", "Struck out"), 0x31: ("Falta", "Foul")}


def audio(es, f):
    return '<audio controls src="%s%s"></audio>' % ("../audio/" if es else "audio/", f)


def t_sonidos(D, es):
    out = ["| N.º | Cuándo suena | PSG | MSX-MUSIC | MSX-AUDIO |" if es else "| No. | When it plays | PSG | MSX-MUSIC | MSX-AUDIO |", "|---|---|---|---|---|"]
    for k, q in D.items():
        t = q[not es] if q else "**No lo pide nadie**" if es else "**Nobody asks for it**"
        cs = []
        for c in ("psg", "music", "audio"):
            f = "sonido_%02X_%s.mp3" % (k, c)
            cs.append(audio(es, f) if os.path.exists(os.path.join("docs/audio", f)) else ("callado" if es else "silent"))
        out.append("| %d | %s | %s |" % (k, t, " | ".join(cs)))
    return "\n".join(out)


TABLAS = dict(BATEADORES=t_bateadores, LANZADORES=t_lanzadores, UNIFORMES=t_uniformes, REGALO=t_regalo, MUSICAS=lambda es: t_sonidos(MUSICAS, es), EFECTOS=lambda es: t_sonidos(EFECTOS, es))


def cifras(t, es):
    import contenido_web as W
    for k in ("CODIGO", "DATOS", "INSTRUCCIONES", "COMENTARIOS", "RUTINAS"):
        n = f"{getattr(W, k):,}"
        t = t.replace("%" + k + "%", n.replace(",", ".") if es else n)
    return t.replace("%DENSIDAD%", W.densidad("es" if es else "en"))


def en_fila(t):
    """Dos o mas imagenes en la misma linea, en una tabla: una al lado de otra."""
    out = []
    for ln in t.split("\n"):
        ims = re.findall(r"!\[[^\]]*\]\([^)]+\)", ln)
        if len(ims) > 1 and ln.strip() == " ".join(ims):
            ln = "| %s |\n|%s\n| %s |" % (" | ".join(" " for _ in ims), "---|" * len(ims), " | ".join(ims))
        out.append(ln)
    return "\n".join(out)


def main():
    from contenido_paginas import ES
    from contenido_paginas_en import EN
    for d, T, es in (("docs/es", ES, True), ("docs", EN, False)):
        os.makedirs(d, exist_ok=True)
        for n, t in T.items():
            for m, f in TABLAS.items():
                if "{{%s}}" % m in t:
                    t = t.replace("{{%s}}" % m, f(es))
            t = cifras(t, es)
            assert "{{" not in t, n
            with open(os.path.join(d, n + ".md"), "w", encoding="utf-8", newline="\n") as fh:
                fh.write(en_fila(t).strip("\n") + "\n")
    print("paginas escritas")


if __name__ == "__main__":
    main()
