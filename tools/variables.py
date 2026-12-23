"""Los nombres de lo que se sabe de la RAM de Homerun Contest, de las fichas a las que apuntan IX/IY, de los parametros de las
rutinas y de los modismos que se repiten. Lo usa tools/anota.py. Cada nombre sale de leer el codigo que lo escribe y lo lee."""
import re

# Ficha de 0x20 bytes de cada actor, desde 0x7D00 (b11:59FD y b11:5A34 las recorren).
FICHA = {0x00: "marcas", 0x01: "postura o figura", 0x02: "lista de sprites (bajo)", 0x03: "lista de sprites (alto)", 0x04: "Y, fraccion", 0x05: "Y",
         0x06: "X, fraccion", 0x07: "X", 0x08: "altura, fraccion", 0x09: "altura", 0x0A: "velocidad en Y, fraccion", 0x0B: "velocidad en Y",
         0x0C: "velocidad en X, fraccion", 0x0D: "velocidad en X", 0x0E: "velocidad hacia arriba, fraccion", 0x0F: "velocidad hacia arriba", 0x10: "lo que se pulsa", 0x11: "cuenta",
         0x12: "efecto en Y, fraccion", 0x13: "efecto en Y", 0x14: "efecto en X, fraccion", 0x15: "efecto en X", 0x16: "velocidad del bote, fraccion", 0x17: "velocidad del bote",
         0x18: "Y de antes, fraccion", 0x19: "Y de antes", 0x1A: "X de antes, fraccion", 0x1B: "X de antes", 0x1E: "patron de sprite donde va", 0x1F: "figura que tiene"}
BATEADOR = {**FICHA, **{0x01: "postura; bit 3, zurdo; bit 4, el otro dibujo", 0x14: "tope izquierdo", 0x15: "tope derecho"}}
LANZADOR = {**FICHA, **{0x02: "postura que quiere", 0x03: "postura pintada", 0x0D: "X pintada", 0x1A: "ordenador: hacia donde anda", 0x1B: "ordenador: cuadros"}}
PELOTA = {**FICHA, **{0x1E: "velocidad en Y, mas fraccion", 0x1F: "velocidad en X, mas fraccion", 0x10: "cuadros hasta frenar"}}
LANZADA = {**FICHA, **{0x11: "km/h"}}
ORDEN_COLA = {0: "X de origen", 1: "Y de origen", 2: "paginas de origen y destino", 3: "X de destino", 4: "Y de destino", 5: "ancho", 6: "alto", 7: "orden"}
# Ficha de 0x26 bytes de cada voz del sonido: nueve desde 0xD85C (b02:8048).
VOZ = {0x00: "que suena: 0 tono, 1 ruido, 2 no toca el volumen, 3 la nota es el ruido, 4 ligada, 5 reinicia", 0x01: "volumen", 0x02: "envolvente",
       0x03: "vibrato", 0x04: "transporte", 0x05: "velocidad: lo que se suma por cuadro", 0x06: "canal del chip", 0x07: "por donde va (bajo)",
       0x08: "por donde va (alto)", 0x09: "instrumento (0, PSG)", 0x0A: "tambor", 0x0B: "marcas", 0x0C: "marcas, 2", 0x0D: "cuadros de la nota",
       0x0E: "lo que dura la nota", 0x0F: "cuenta de la velocidad", 0x10: "bucle de dentro", 0x11: "bucle de fuera", 0x12: "duracion de costumbre",
       0x13: "nota", 0x14: "sonido al que pertenece", 0x15: "corte de la nota", 0x16: "periodo (bajo)", 0x17: "periodo (alto)",
       0x18: "bajada de volumen: paso", 0x19: "bajada de volumen: cuenta", 0x1A: "bajada de volumen: hasta", 0x1B: "nota que suena",
       0x1C: "ruido: lo que cambia", 0x1D: "ruido: periodo", 0x1E: "paso de la envolvente", 0x1F: "paso del vibrato", 0x20: "cuanto se desliza",
       0x21: "desafinado", 0x22: "segunda voz (bajo)", 0x23: "segunda voz (alto)", 0x24: "lo ultimo que se mando"}

VARIABLES = {}
_ACTORES = {0: "bateador o bola golpeada", 1: "sombra de la golpeada", 4: "lanzador", 5: "receptor", 6: "bola lanzada", 7: "sombra de la lanzada"}
for _i, _q in _ACTORES.items():
    for _k, _t in FICHA.items():
        VARIABLES[0x7D00 + 0x20 * _i + _k] = "%s: %s" % (_q, _t)
for _b, _q in ((0xCC14, "bateador"), (0xCC24, "lanzador")):
    VARIABLES[_b] = "%s: nombre (5 letras)" % _q
VARIABLES.update({
    0x8000: "el banco leido del disco", 0xA000: "el banco leido, segunda mitad",
    0xCC00: "marcas: bit 7, ha dado a la bola; bit 6, se acabo la jugada", 0xCC01: "modo: 0 batear, 1 lanzar, 2 dos jugadores, 3 demostracion", 0xCC02: "resultado: 0 ha ganado, 0xFF ha perdido, 0x1E ha ganado a los 30",
    0xCC03: "estadio: 0 Dome, 1 Aozora", 0xCC04: "que ha pasado; en la vista de cerca, el rotulo", 0xCC05: "la musica ya suena", 0xCC06: "0xFF: hay V9958", 0xCC07: "strikes", 0xCC08: "bolas", 0xCC09: "eliminados del marcador: siempre 0",
    0xCC0A: "jonrones", 0xCC0B: "eliminados", 0xCC0C: "bateador: cual (0 a 29)", 0xCC0D: "lanzador: cual (0 a 29)", 0xCC0E: "para continuar: estadio", 0xCC0F: "para continuar: bateador", 0xCC10: "para continuar: lanzador",
    0xCC11: "campo que hay en la VRAM", 0xCC12: "bateador que hay en la VRAM", 0xCC13: "lanzador que hay en la VRAM",
    0xCC19: "bateador: equipo", 0xCC1A: "bateador: bit 0 zurdo, bit 1 los dos lados, bit 2 uniforme", 0xCC1B: "bateador: jonrones", 0xCC1E: "bateador: media", 0xCC20: "golpe: lo pronto que ha sido", 0xCC21: "golpe: parte del bate", 0xCC22: "postura al soltar el boton",
    0xCC29: "lanzador: equipo", 0xCC2A: "lanzador: bit 0 zurdo, bit 1 de lado", 0xCC2B: "lanzador: km/h", 0xCC2D: "lanzador: sus dos curvas", 0xCC2F: "lanzador: la que cae", 0xCC30: "lanzador: carreras limpias",
    0xCD00: "orden del VDP: X de origen", 0xCD02: "orden: Y de origen", 0xCD04: "orden: X de destino", 0xCD06: "orden: Y de destino", 0xCD07: "orden: pagina de destino", 0xCD0F: "banco leido en 0x8000",
    0xCD10: "cuadros", 0xCD11: "ultimo cuadro esperado", 0xCD12: "fila 7 del teclado: ahora y antes", 0xCD13: "fila 7, antes", 0xCD14: "mando 1: ahora y antes", 0xCD15: "mando 1, antes", 0xCD16: "mando 2: ahora y antes", 0xCD17: "mando 2, antes",
    0xCD18: "que tabla de sprites se escribe", 0xCD19: "juego de patrones de sprites (R#6)", 0xCD1A: "repeticion del mando: cada cuantos cuadros", 0xCD1B: "repeticion: cuenta", 0xCD1C: "la primera orden de la cola", 0xCD1D: "ordenes del VDP en cola",
    0xCD1E: "hoja de letras (su Y), o columnas del mapa", 0xCD1F: "semilla del azar", 0xCD20: "camara: Y, fraccion", 0xCD21: "camara: Y", 0xCD22: "camara: X, fraccion", 0xCD23: "camara: X", 0xCD24: "lo que se ve: Y", 0xCD25: "lo que se ve: Y, alto",
    0xCD26: "lo que se ve: X", 0xCD27: "lo que se ve: X, alto", 0xCD28: "camara: velocidad en Y", 0xCD29: "camara: velocidad en Y, alto", 0xCD2A: "camara: velocidad en X", 0xCD2B: "camara: velocidad en X, alto", 0xCD2C: "camara: ultimo sentido en Y",
    0xCD2D: "camara: ultimo sentido en X", 0xCD2E: "fila del mapa", 0xCD2F: "columna del mapa", 0xCD30: "primera fila que se pinta", 0xCD31: "primera columna que se pinta", 0xCD32: "colores de los sprites, tabla 0", 0xCD33: "colores, el segundo", 0xCD52: "colores de los sprites, tabla 1",
    0xC800: "ranura que se prueba", 0xC801: "ranura", 0xC802: "ranura de la ventana 0", 0xC803: "de la 0x4000", 0xC804: "de la 0x8000", 0xC805: "de la 0xC000", 0xC806: "unidad", 0xC807: "disco: ranura, o pagina de la VRAM", 0xC808: "disco: sectores que quedan",
    0xC809: "disco: sectores de esta vez", 0xC80A: "disco: sector", 0xC80C: "disco: a donde o de donde", 0xC80E: "puntero a la rutina de error del disco", 0xC810: "`ret` o `jp` a la rutina de errores", 0xC811: "la rutina de errores", 0xC813: "error del disco", 0xC814: "A de quien llamo",
    0xC815: "BC", 0xC817: "DE", 0xC819: "HL", 0xC81B: "SP", 0xC81D: "llamadas al disco en marcha", 0xC81E: "H.KEYI de la BIOS", 0xC823: "H.KEYI del juego", 0xC828: "almacen de un sector",
    0xD000: "la cola del VDP (256 ordenes de 8 bytes)", 0xF674: "STKTOP: la pila que deja el disco",
    0xD800: "altura de la bola, para el sonido; 0xFF, sin bola", 0xD801: "aviso del sonido", 0xD803: "marcas del sonido: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva", 0xD804: "registros del PSG",
0xD80A: "PSG, R6: ruido", 0xD80B: "PSG, R7: mezclador", 0xD80C: "PSG, volumen A", 0xD80D: "PSG, volumen B", 0xD80E: "PSG, volumen C", 0xD80F: "fundido: rapidez", 0xD810: "fundido: cuenta", 0xD811: "fundido: hasta", 0xD812: "fundido: volumen",
0xD813: "FM: tono, bajo (9 canales)", 0xD81C: "FM: tono, alto (9)", 0xD825: "FM: instrumento y volumen (9)", 0xD82B: "FM: volumen de los tambores (3)", 0xD82E: "FM: instrumento de cada canal", 0xD82F: "FM: instrumento, siguiente", 0xD834: "FM: instrumento de los tres ultimos canales",
0xD840: "FM: tambores que suenan", 0xD841: "FM: tambores que vuelven a sonar", 0xD842: "FM: lo ultimo mandado", 0xD848: "FM: lo mandado a los tres ultimos", 0xD84B: "FM: el volumen mandado", 0xD851: "FM: el volumen de los tres ultimos", 0xD854: "FM: tambores, lo mandado", 0xD855: "FM: tambores, lo mandado",
0xD857: "FM: instrumento propio; bit 7, por mandar", 0xD859: "que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores", 0xD85B: "volumen de esta voz", 0xD85C: "voz 0", 0xD868: "voz 0: marcas, 2", 0xD98C: "voz 8, la que calla a las demas",
    0xFD9A: "H.KEYI", 0xFD9B: "a donde salta H.KEYI", 0xFD9F: "H.TIMI", 0xFCC0: "EXPTBL, menos uno: la ranura de la BIOS", 0xFCC1: "EXPTBL", 0xFEDA: "H.STKE", 0xFEDB: "H.STKE: la ranura", 0xFEDC: "H.STKE: la direccion", 0xFEDE: "se vino por H.STKE",
    0xF323: "puntero a la rutina de error del disco", 0xF3DF: "copia de R#0", 0xF3E0: "copia de R#1", 0xF3E4: "copia de R#5", 0xFFE7: "copia de R#8", 0xFFE8: "copia de R#9", 0xFB20: "HOKVLD: BIOS ampliada", 0x0007: "el puerto del VDP",
})
BIOS = {0x000C: "RDSLT", 0x0014: "WRSLT", 0x001C: "CALSLT", 0x0024: "ENASLT", 0x0093: "WRTPSG", 0x0096: "RDPSG", 0x0138: "RSLREG", 0x0141: "SNSMAT", 0xFFCA: "EXTBIO", 0xF37D: "BDOS"}
BIOS.update({0xC100: "b01 c_prepara", 0xC103: "b01 c_lee", 0xC109: "b01 c_lee_ranura", 0x9E60: "motor: s_empieza", 0x9E63: "motor: s_cuadro", 0x9E66: "motor: s_toca", 0x9E69: "motor: s_calla", 0x9E6C: "motor: s_pausa", 0x9E6F: "motor: s_sigue"})

FICHA_IX = {2: VOZ, 3: VOZ}
FICHA_IY = {}
# (modulo, desde, hasta, ficha de IX, ficha de IY)
RANGOS = [
    (0x11, 0x4A42, 0x4AC4, FICHA, None), (0x11, 0x506C, 0x5167, None, ORDEN_COLA), (0x11, 0x521C, 0x5435, FICHA, {0: "su color"}), (0x11, 0x59AA, 0x5A85, FICHA, None), (0x11, 0x5A85, 0x5ABC, FICHA, None),
    (0x11, 0x5AE8, 0x5B99, BATEADOR, LANZADA), (0x11, 0x5B99, 0x5BDB, PELOTA, None), (0x11, 0x5BDB, 0x5CC8, FICHA, None), (0x11, 0x5CC8, 0x5D2A, BATEADOR, LANZADA), (0x11, 0x5D2A, 0x5D9F, LANZADOR, None), (0x11, 0x5D9F, 0x5DC9, LANZADA, None),
    (0x11, 0x5DC9, 0x653D, BATEADOR, LANZADA), (0x11, 0x653D, 0x668E, LANZADOR, FICHA), (0x11, 0x668E, 0x6ACF, FICHA, None), (0x11, 0x6ACF, 0x6CBF, LANZADA, LANZADOR), (0x11, 0x6CBF, 0x715C, PELOTA, FICHA), (0x11, 0x715C, 0x71F1, FICHA, PELOTA),
    (2, 0x9FB6, 0xA2B6, {0: "tono, bajo", 9: "tono, alto, y tecla", 0x12: "volumen", 0x1B: "instrumento", 0x24: "instrumento mandado"}, {k: "instrumento: byte %d" % k for k in range(8)}),
    (3, 0x9FB6, 0xA2B6, {0: "tono, bajo", 9: "tono, alto, y tecla", 0x12: "volumen", 0x1B: "instrumento", 0x24: "instrumento mandado"}, {k: "instrumento: byte %d" % k for k in range(8)}),
]

PARAMS = {
    "suena": [("a", "sonido 0x%02X")], "lee_banco": [("a", "banco 0x%02X")], "sube_8000": [("a", "%d x 256 bytes"), ("hl", "VRAM 0x%02X%02X")], "sube_a000": [("a", "%d x 256 bytes"), ("hl", "VRAM 0x%02X%02X")],
    "texto": [("hl", "X = %d, Y = %d"), ("de", None)], "texto_n": [("hl", "X = %d, Y = %d"), ("b", "%d letras")], "sitio": [("hl", "X = %d, Y = %d")], "letra": [("a", "letra 0x%02X")], "texto_letras": [("b", "%d letras")],
    "vdp_orden_hl": [("hl", "la orden, en 0x%02X%02X")], "pinta_pagina2": [("hl", "las casillas"), ("c", "%d filas")], "pinta_pagina3": [("hl", "las casillas"), ("c", "%d filas")], "pon_paleta": [("hl", "la paleta")],
}

_VOZ_BITS = {"d": {1: "suena ruido", 2: "sin tocar el volumen", 3: "la nota es el ruido", 5: "calla los demas"},
             "e": {0: "suena en dos canales", 1: "ha llegado al volumen", 2: "nota soltada", 5: "va bajando el volumen", 6: "desliza hacia arriba", 7: "desliza"},
             "c": {1: "repetida, no suena"}}

_CERCA = {"bateador": ["se ve", "preparado", "ha movido el bate", "cambia de dibujo", "recoge el bate", None, "le ha dado la bola", None]}
_MARCAS = [
    (0x5B1B, 0x5B99, "ix", [None, None, None, None, "recoge el bate", None, "le ha dado la bola", None]), (0x5B99, 0x5BDB, "ix", [None, None, None, "ha botado", "es falta", None, "es buena", None]), (0x5CAC, 0x5CC8, "ix", [None, None, None, None, None, "ha pasado por la zona", None, None]),
    (0x5D2A, 0x5D9F, "ix", [None, None, None, "ya se coloca", "ya ha elegido", None, None, None]), (0x5DCF, 0x5FC0, "ix", _CERCA["bateador"]), (0x653D, 0x668E, "ix", [None, "preparado", "lanzando", "ordenador: se coloca", "ordenador: ha elegido", None, None, None]),
    (0x668E, 0x6ACF, "ix", ["se ve", "preparado", None, None, None, None, None, None]), (0x6ACF, 0x6C5B, "ix", ["se ve", "preparada", "la ha soltado", "ya se ha mirado si cae", "va a caer", "ha pasado por la zona", None, None]), (0x6C5B, 0x6CBF, "ix", ["se ve", "preparada", "hay bola", "ha botado", None, None, None, None]),
    (0x6CBF, 0x70C7, "ix", ["se ve", "preparada", "es jonron", "ha botado", "es falta", "ha llegado a la valla", "es buena", None]), (0x715C, 0x71F1, "ix", ["se ve", "preparada", "acaba de botar", "polvo", None, None, None, None]),
]


def propio(b, ad, ins):
    """Lo que depende del valor: las marcas de una voz y las de los actores."""
    if b in (2, 3):
        g = re.match(r"^(bit|set|res) ([0-7]),([cde])$", ins)
        t = _VOZ_BITS.get(g[3], {}).get(int(g[2])) if g else None
        return {"bit": "¿%s?", "set": "%s", "res": "ya no: %s"}[g[1]] % t if t else None
    if b != 0x11:
        return None
    g = re.match(r"^(bit|set|res) ([0-7]),\((ix)\+000h\)$", ins)
    if g:
        for a, z, r, l in _MARCAS:
            if a <= ad < z and l[int(g[2])]:
                return {"bit": "¿%s?", "set": "%s", "res": "ya no: %s"}[g[1]] % l[int(g[2])]
    g = re.match(r"^bit ([0-4]),(?:\(ix\+010h\)|l)$", ins)
    if g and 0x5CC8 <= ad < 0x6CBF:
        return "¿%s?" % ["arriba", "abajo", "izquierda", "derecha", "boton 1"][int(g[1])]
    return None


MODISMOS = [
    [(r"exx", "a las marcas"), (r"(?:bit|set|res) .,[cde]", None), (r"exx", "y de vuelta")],
    [(r"exx", "a las marcas"), (r"ld a,[de]", None), (r"exx", None)],
    [(r"out \(0c0h\),a", "registro del MSX-AUDIO"), (r"ld a,(?:[a-z]|\S+)", None), (r"out \(0c1h\),a", "su valor")],
    [(r"out \(0c0h\),a", "registro del MSX-AUDIO")], [(r"out \(0c1h\),a", "su valor")],
    [(r"out \(07ch\),a", "registro del MSX-MUSIC")], [(r"out \(07dh\),a", "su valor")],
    [(r"(push|pop) (?:hl|ix|iy)", None), (r"(push|pop) (?:hl|ix|iy)", None)],
    [(r"and 0ffh", "no hace nada: pierde tiempo")], [(r"nop", "tiempo")], [(r"bit 0,a", "tiempo")],
    [(r"ld de,00026h", "0x26 bytes por ficha")], [(r"inc de", "al parametro"), (r"ld a,\(de\)", "lo lee")],
    [(r"exx", "cambia de registros")],
    [(r"ex af,af'", "guarda A")],
    [(r"xor a", "0"), (r"sbc hl,(?:de|bc)", None)], [(r"or a", "sin acarreo"), (r"sbc hl,(?:de|bc)", None)],
    [(r"ld a,020h", "R#32, y seguidos"), (r"out \(c\),a", None), (r"ld a,091h", "R#17"), (r"out \(c\),a", None)],
    [(r"ld a,002h", "S#2"), (r"out \(c\),a", None), (r"ld a,08fh", "R#15"), (r"out \(c\),a", None), (r"in a,\(c\)", "el estado")],
    [(r"ld a,002h", "S#2"), (r"out \(c\),a", None), (r"ld a,08fh", "R#15"), (r"out \(c\),a", None), (r"in a,\(c\)", "el estado")],
    [(r"ld b,000h", "S#0"), (r"out \(c\),[ab]", None), (r"ld b,08fh", "R#15"), (r"out \(c\),b", None)],
    [(r"ld a,097h", "R#23: desplazamiento"), (r"out \(c\),a", None)], [(r"ld a,082h", "R#2: pagina"), (r"out \(c\),a", None)],
    [(r"ld a,088h", "R#8: sprites si o no"), (r"out \(c\),a", None)], [(r"ld a,080h", "R#0"), (r"out \(c\),a", None)],
    [(r"ld a,081h", "R#1"), (r"out \(c\),a", None)], [(r"ld a,085h", "R#5: tabla de sprites"), (r"out \(c\),a", None)],
    [(r"ld a,08eh", "R#14"), (r"out \(c\),a", None)], [(r"ld a,090h", "R#16: color de la paleta"), (r"out \(c\),a", None)],
    [(r"add a,a", "x2"), (r"add a,a", "x4"), (r"add a,a", "x8"), (r"add a,a", "x16")],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8"), (r"add hl,hl", "x16")],
    [(r"add hl,hl", "x2"), (r"add hl,hl", "x4"), (r"add hl,hl", "x8")],
    [(r"add a,a", "x2"), (r"add a,a", "x4"), (r"add a,a", "x8")], [(r"sla l", "x2"), (r"sla l", "x4"), (r"sla l", "x8")],
    [(r"add a,a", "x2"), (r"add a,a", "x4")], [(r"sla l", "x2"), (r"sla l", "x4")], [(r"add a,a", "x2")], [(r"sla [cl]", "x2")], [(r"add hl,hl", "x2")],
    [(r"rrca", "la cifra alta"), (r"rrca", None), (r"rrca", None), (r"rrca", None)],
    [(r"daa", "en BCD")], [(r"ld a,l", "¿HL = 0?"), (r"or h", None)], [(r"ld a,e", "¿DE = 0?"), (r"or d", None)], [(r"ld a,d", "¿DE = 0?"), (r"or e", None)],
    [(r"ld a,c", "¿BC = 0?"), (r"or b", None)],
    [(r"ld a,h", "¿ha cambiado?"), (r"cp l", None)],
    [(r"cp 0d8h", "¿por debajo de la pantalla?")], [(r"push ix", None), (r"pop hl", "su propia ficha")],
    [(r"add hl,de", "a la ficha siguiente"), (r"djnz .*", None)],
    [(r"ld a,\(hl\)", None), (r"inc hl", None), (r"ld h,\(hl\)", None), (r"ld l,a", None), (r"jp \(hl\)", "salta")],
]
VARIABLES_TRAMO = [
    (0x11, 0x4241, 0x4366, {0xCC04: "como acaba el golpe: 0 eliminado, 1 falta, 2 jonron"}), (0x11, 0x6CBF, 0x70C7, {0xCC04: "como acaba el golpe: 0 eliminado, 1 falta, 2 jonron"}),
    (0x11, 0x410E, 0x4241, {0xCC04: "como acaba el lanzamiento: 0 strike, 1 bola, 2 base por bolas, 3 pelotazo, 4 tres strikes, 5 pausa"}),
]
BITS = {0xD803: ("piden pausa", "en pausa", "ya dentro", None, "fundido hacia arriba", "hay fundido", "nota nueva", "nota nueva"),
        0xD859: (None, None, None, None, None, "MSX-AUDIO", "sin tambores", "hay FM"), 0xF3E0: (None, None, None, None, None, "interrupcion", "pantalla", None), 0xFFE7: (None, "sprites no", None, None, None, None, None, None)}
VDP_ORDEN = {32: "X de origen", 33: "su bit alto", 34: "Y de origen", 35: "la pagina de origen", 36: "X de destino",
             37: "su bit alto", 38: "Y de destino", 39: "la pagina de destino", 40: "ancho", 41: "su bit alto", 42: "alto",
             43: "su bit alto", 44: "el color o el primer dato", 45: "hacia la derecha y abajo", 46: "la orden"}
