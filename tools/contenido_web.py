"""EL CONTENIDO de la web de este disquete: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui. Las cifras estan
medidas sobre los listados y tests/test_web.py comprueba que siguen siendo esas.
"""

NOMBRE = "Family Stadium - Homerun Contest"
EDITOR = "Namcot"
ANIO = 1989
REPOSITORIO = "https://github.com/antxiko/HomerunContest-disassembly"
SHA1 = "ebcabafe5936317f19b7db957f448a4952a17011"          # homeruncontest.dsk

CODIGO = 19900
DATOS = 250436
RUTINAS = 1205
INSTRUCCIONES = 9817
COMENTARIOS = 5201


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Pro Yaky&ucirc; Family Stadium - Homerun Contest</em> es de Namco; lo public&oacute; Namcot en 1989 para MSX2, en un "
          "disquete. Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de "
          "preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del disquete no se distribuye.",
    "en": "<em>Pro Yaky&ucirc; Family Stadium - Homerun Contest</em> belongs to Namco; it was published by Namcot in 1989 for the MSX2 on a "
          "floppy disk. All rights in the game remain with their holders. This is preservation, study and documentation work, and the "
          "disk image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Family Stadium - Homerun Contest - desensamblado comentado",
        claim="El concurso de jonrones de Namco para MSX2, desmontado y comentado: un lanzador contra un bateador. C&oacute;mo se calcula "
              "cada golpe, los 60 jugadores con sus nombres en japon&eacute;s y su lectura, los dos estadios enteros, una lanzadora "
              "dibujada que el juego nunca ense&ntilde;a, el fallo que te da por perdedor cuando ganas a todos y las cinco m&uacute;sicas. "
              "Todas las im&aacute;genes y los sonidos salen de leer el disquete o de ejecutarlo.",
        ficha=["Namcot - <b>1989</b>", "Disquete de <b>720 KB</b>", "<b>MSX2</b> (y mejor en un MSX2+)", "Volcado <b>ebcabafe...</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Cada imagen sale de <b>leer el disquete</b> o de <b>ejecutarlo</b> en un emulador "
              "propio. Los dibujos, los campos y las paletas montados desde los datos son id&eacute;nticos a los que el juego deja "
              "en la VRAM.",
    ),
    "en": dict(
        titulo="Family Stadium - Homerun Contest - commented disassembly",
        claim="Namco's home run contest for the MSX2, taken apart and commented: one pitcher against one batter. How every hit is worked "
              "out, the 60 players with their Japanese names and how they read, both ballparks in full, a woman pitcher who was drawn "
              "and never shown, the bug that calls you a loser when you beat everyone, and the five tunes. Every picture and sound "
              "comes from reading the disk or running it.",
        ficha=["Namcot - <b>1989</b>", "<b>720 KB</b> floppy disk", "<b>MSX2</b> (better on an MSX2+)", "Dump <b>ebcabafe...</b>"],
        aviso="<b>There are no screenshots here.</b> Every picture comes from <b>reading the disk</b> or <b>running it</b> on our own "
              "emulator. The graphics, ballparks and palettes put together from the data are identical to what the game leaves in "
              "VRAM.",
    ),
}

PAGINAS = [
    [("THE-GAME.html", "LA-PARTIDA.html", "The game", "La partida",
      "modes, controls, pitching, batting and how a hit is worked out", "los modos, los mandos, lanzar, batear y c&oacute;mo se calcula un golpe"),
     ("THE-PLAYERS.html", "LOS-JUGADORES.html", "The players", "Los jugadores",
      "30 batters and 30 pitchers, with their figures and uniforms", "30 bateadores y 30 lanzadores, con sus cifras y sus uniformes"),
     ("THE-GRAPHICS.html", "LOS-DIBUJOS.html", "The graphics", "Los dibujos",
      "both ballparks in full, batters, pitchers, figures and calls", "los dos estadios enteros, los bateadores, los lanzadores, las figuras y los r&oacute;tulos"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "everything in Japanese, translated", "todo lo que est&aacute; en japon&eacute;s, traducido"),
     ("THE-SOUND.html", "EL-SONIDO.html", "The sound", "El sonido",
      "5 tunes and 18 effects on three chips, in MP3", "5 m&uacute;sicas y 18 efectos con tres chips, en MP3")],
    [("SECRETS.html", "SECRETOS.html", "Secrets and leftovers", "Secretos y restos",
      "the pitcher nobody has seen, how to carry on, the winning bug and the gift for the cartridge",
      "la lanzadora que nadie ha visto, c&oacute;mo continuar, el fallo al ganar y el regalo para el cartucho")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "the disk without files, the banks, the two views, MSX2 and MSX2+, and how to rebuild it",
      "el disquete sin ficheros, los bancos, las dos vistas, MSX2 y MSX2+, y c&oacute;mo rehacerlo")],
]

LOGOTIPO = "titulo.png"
VIEJAS = {}
