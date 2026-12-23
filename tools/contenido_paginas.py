"""La prosa de la web en castellano."""
ES = {}
ES["LA-PARTIDA"] = """# La partida

[![El título](../imagenes/titulo.gif)](../imagenes/titulo.gif)

Un lanzador contra un bateador, y nada más: no hay corredores, ni entradas, ni defensa. Es béisbol reducido a una pregunta: ¿sale de la valla o no?

| Modo | Qué es | Se gana | Se pierde |
|---|---|---|---|
| **1P BATTER** | bateas contra los 30 lanzadores, uno tras otro | un jonrón y pasas al siguiente | cinco eliminados sin jonrón |
| **1P PITCHER** | lanzas contra los 30 bateadores | tres eliminados y pasas al siguiente | un jonrón |
| **VS PLAY** | dos personas; se eligen los dos jugadores | quien batea, con cinco jonrones | quien lanza gana con diez eliminados |

Si no se toca nada en 768 cuadros (unos 13 segundos) empieza una demostración con jugadores al azar.

![La demostración](../imagenes/demostracion.gif)

## Cómo se cuenta

En el marcador, **B** son los puntos del que batea y **P** los del que lanza. Cada jonrón vale dos y cada eliminado uno: en VS PLAY gana el primero que llega a diez.

- **Todo lo que no es jonrón ni falta es un eliminado**, aunque la bola pegue en la valla.
- **Cuatro bolas valen lo mismo que un jonrón.** Darle al bateador, también.
- Una falta suma un strike, pero no el tercero. **Si era un toque, sí elimina.**
- La O del marcador, la de los eliminados, está siempre vacía: el juego la pinta, pero nunca la suma (`marcador`, b11:4B09).

![Tres strikes](../imagenes/tres_strikes.gif) ![Base por bolas](../imagenes/base_por_bolas.gif) ![Golpe al bateador](../imagenes/pelotazo.gif)

## Los mandos

| | Mando | Jugador 1, teclado | Jugador 2, teclado |
|---|---|---|---|
| direcciones | direcciones | cursores | W, Z, A y S |
| botón 1 | A | la barra o / | SHIFT |

STOP para el juego, menos cuando el lanzador ya ha empezado a moverse.

![Pausa](../imagenes/pausa.gif)

## Lanzar

Con izquierda y derecha el lanzador se mueve por el montículo; el botón 1 lanza. Lo que cuenta es la dirección apretada **en el momento de pulsar el botón**
(`bola_ini`, b11:6ADA):

| | | |
|---|---|---|
| ![Normal](../imagenes/bola_normal.gif) | ![Rápida](../imagenes/bola_rapida.gif) | ![Lenta](../imagenes/bola_lenta.gif) |
| nada: 20 km/h menos que la cifra del lanzador | abajo: 4 menos | arriba: 52 menos |

A eso se le suman de 0 a 7 km/h al azar. Es la cifra que sale en la pantalla.

Con la bola en el aire, **izquierda y derecha la siguen curvando**. Las que no son lentas curvan el doble:

![Curva a la izquierda](../imagenes/curva_izquierda.gif) ![Curva a la derecha](../imagenes/curva_derecha.gif)

Solo la lenta puede **caer** antes de llegar: es un sorteo de 1 a 16 contra la cifra de caída del lanzador. Si bota, es bola... salvo que el bateador haya movido el bate.

![Una que cae](../imagenes/caida.gif)

![Strike](../imagenes/strike.gif) ![Bola](../imagenes/bola.gif)

## Batear

Las direcciones mueven al bateador en su cajón. El bate avanza mientras se mantiene el botón 1; si se **suelta a medias**, se queda ahí y es un toque.

![Un toque](../imagenes/toque.gif)

La cuenta del golpe está en `pelota_ini` (b11:6CC8):

- **Fuerza**: a la parte del bate que da (de 0 en los extremos a 120 en el centro) se le suma la media entre 32; eso, por los jonrones del bateador y entre 256, más 192. Un toque sale siempre con 48.
- **Altura**: la decide la parte del bate. Cerca de las manos, la bola sube; en la punta, va rasa.
- **Rumbo**: lo pronto o tarde que se gire. Hay nueve momentos, con un poco de azar dentro de cada uno.

Los jonrones del jugador pesan mucho más que su media.

| Dome | Aozora |
|---|---|
| ![Jonrón en Dome](../imagenes/jonron_dome.gif) | ![Jonrón en Aozora](../imagenes/jonron_aozora.gif) |

![Eliminado](../imagenes/eliminado.gif) ![Contra la valla](../imagenes/valla.gif) ![Falta](../imagenes/falta.gif)

La bola pierde la mitad de la altura en cada bote y rueda hasta pararse. Si llega a la valla por debajo del borde, rebota.

## Los defensores están de adorno

El que lanza puede mover a los nueve, todos a la vez. Pero **no hay código para que cojan la bola** (`corre`, b11:6708): la atraviesan.

![Los defensores](../imagenes/defensores.gif)

## El ordenador

- Batea (`mando_batea`, b11:5CC8) colocándose a la altura de la bola, y aprieta el botón cuando pasa por la zona. Cada cuadro hay una posibilidad entre ocho de que no lo haga.
- Lanza (`mando_lanzador`, b11:5D2A) tras moverse un rato al azar, y la bola tuerce hacia un lado hasta la mitad del camino y luego hacia el otro.

## El resultado

![Ganas](../imagenes/pantallas/resultado_gana.png) ![Pierdes](../imagenes/pantallas/resultado_pierde.png)

Lo cuenta la presentadora de **Namcot News**. Lo que dice, en [Los textos](LOS-TEXTOS.html).
"""
ES["LOS-JUGADORES"] = """# Los jugadores

30 bateadores y 30 lanzadores. Cada uno son 16 bytes: cinco de nombre, el equipo y sus cifras (b11:71F1 y b11:73F1).

| | |
|---|---|
| ![La lista de bateadores](../imagenes/pantallas/bateadores.png) | ![La lista de lanzadores](../imagenes/pantallas/lanzadores.png) |

Los nombres van tal como los escribe el juego, con su lectura al lado. No llevan los signos pequeños: つ y や valen por っ y ゃ.

**El orden de la lista es el orden de los rivales.** Bateando, el primero es とうあま y el último KON2; lanzando, el primero es る y el último たかぴい.

## Los bateadores

- **Jonrones**: es lo que más cuenta para la fuerza del golpe.
- El que batea por los dos lados se pondría en el contrario al brazo del lanzador; en esta lista no hay ninguno.

{{BATEADORES}}

## Los lanzadores

- **Curvas** y **caída**: ver [La partida](LA-PARTIDA.html).
- La efectividad solo se enseña: ningún cálculo la usa.

{{LANZADORES}}

## Los uniformes

Dos colores por equipo. El bateador usa los suyos y el lanzador los del suyo.

{{UNIFORMES}}
"""
ES["LOS-DIBUJOS"] = """# Los dibujos

Todo sale de leer el disquete. Las imágenes montadas desde los datos se comparan con la memoria de vídeo del juego en marcha.

## Los dos estadios

Pincha para verlos a tamaño real: 768 por 576 puntos.

| Dome | Aozora |
|---|---|
| [![Dome](../imagenes/campo_dome_mini.png)](../imagenes/campo_dome.png) | [![Aozora](../imagenes/campo_aozora_mini.png)](../imagenes/campo_aozora.png) |

Cada campo son 96 por 72 casillas de 8 por 8, en nueve pantallas. Las 24 filas de arriba usan media hoja de casillas y las otras 48, la otra media:

![Casillas de Dome](../imagenes/casillas_dome.png) ![Casillas de Aozora](../imagenes/casillas_aozora.png)

![Elegir estadio](../imagenes/pantallas/estadio.png)

![Presentación de Dome](../imagenes/pantallas/presenta_dome.png) ![Presentación de Aozora](../imagenes/pantallas/presenta_aozora.png)

## El bateador

Siete posturas por lado: guardia, cinco del golpe y la del pelotazo. Son hasta 17 sprites cada una.

![Bateador derecho](../imagenes/bateador_derecho.png)

![Bateador zurdo](../imagenes/bateador_zurdo.png)

あいどる (Idol) tiene dibujo propio:

![Bateadora](../imagenes/bateadora_derecha.png)

## El lanzador

No es un sprite: se copia de una hoja de 32 por 32 puntos por postura. De lado usa las ocho primeras, en orden; por arriba, las tres primeras, la 9, la 10, la 11, la 7 y la 8 (b11:667E). Las cinco últimas no se usan.

![Lanzador diestro](../imagenes/lanzador_diestro.png)

![Lanzador zurdo](../imagenes/lanzador_zurdo.png)

Hay una hoja más, que el juego no usa: ver [Secretos](SECRETOS.html).

## La vista de lejos

80 huecos de 16 por 16. Son las figuras del cartucho *Family Stadium*, con corredores y jueces que aquí no salen nunca:

![Figuras](../imagenes/figuras.png)

El receptor, la bola lanzada, su sombra, el bote, los cinco tamaños de la bola golpeada, su sombra y el polvo:

![La bola](../imagenes/bolas.png)

## El letrero del jonrón

«ホームラン», *home run*. Dieciséis sprites, que la pantalla enseña al doble de tamaño (`letrero_jonron`, b11:4A42):

![El letrero](../imagenes/letrero.png)

## Rótulos y pantallas

![Rótulos y letras](../imagenes/rotulos.png)

![Casillas del título](../imagenes/casillas_titulo.png) ![Casillas del resultado](../imagenes/casillas_resultado.png)

![Casillas de los menús](../imagenes/casillas_menus.png) ![Casillas de la vista de cerca](../imagenes/casillas_cerca.png)

![La vista de cerca](../imagenes/pantallas/cerca_dome.png)
"""
ES["LOS-TEXTOS"] = """# Los textos

Todo lo que está en japonés, traducido.

## Dibujado

| En la pantalla | Lectura | Qué dice |
|---|---|---|
| プロ野球 ファミリースタジアム | Puro yakyū Famirī Sutajiamu | Béisbol profesional: Family Stadium |
| ホームラン コンテスト | Hōmuran Kontesuto | Concurso de jonrones |
| ストライク | sutoraiku | strike |
| ボール | bōru | bola |
| フォアボール | foa bōru | base por bolas |
| デッドボール | deddo bōru | golpe al bateador |
| アウト | auto | eliminado |
| ホームラン | hōmuran | jonrón |
| ナムコット ニュース | Namukotto Nyūsu | Namcot News |
| 只今の結果 … 選手 の | tadaima no kekka … senshu no | Resultado de última hora: … del jugador |
| 提供 namco | teikyō | Patrocinado por namco |

En la hoja de rótulos hay tres que este juego no enseña: ゲームセット (fin del partido), ファール (falta) y un ホームラン pequeño. TIME sale en la pausa.

## Escrito

Están en el programa como letras (b11:4C1A en adelante). La hoja de letras los dibuja en hiragana.

| En la pantalla | Qué dice | Cuándo |
|---|---|---|
| BATTER を えらんでください。 | Elige BATTER | la lista de bateadores |
| PITCHER を えらんでください。 | Elige PITCHER | la lista de lanzadores |
| きゅうじょうを えらんでください。 | Elige el estadio | la de los estadios; va en las casillas, no en el programa |
| どーむ / あおぞら | Dome / Aozora («cielo azul») | los dos estadios |
| の かち | victoria | el resultado: «victoria de …» |
| の まけ | derrota | «derrota de …» |
| つづきます。 | Continúa | viene otro rival |
| おわります。 | Se acabó | has perdido, o VS PLAY |
| 'ぺなんとれーす' も かってね。 | ¡Gana también el 'Pennant Race'! | al vencer a los 30 |

El *Pennant Race* es la liga del cartucho *Family Stadium*. El mensaje sale con un [fallo](SECRETOS.html).

![Al ganar a los 30](../imagenes/pantallas/resultado_gana_30.png)

En las listas, 右 es derecho, 左 zurdo y 下 «por debajo»: el que lanza de lado.

## Si falla el disco

`boot error`, el número del error y `set disk & hit any key`, desde el sector de arranque (b00:C0AF).
"""
ES["EL-SONIDO"] = """# El sonido

Es el motor del cartucho *Family Stadium*, recolocado en 0x9E60 y repetido entero en los bancos de los dos estadios. Toca con el PSG del MSX, con MSX-MUSIC o con MSX-AUDIO, y elige solo.
Las cinco músicas son de este disquete: ninguna está en el cartucho.

Los MP3 salen de ejecutar el motor y sintetizar lo que escribe a cada chip.

## Las músicas

{{MUSICAS}}

## Los efectos

{{EFECTOS}}

- Los sonidos 6 a 31 son el mismo hueco repetido.
- El 47 al 49 solo suenan con el PSG: con un chip de FM puesto se quedan callados.
- La altura de la bola golpeada se pasa al motor en cada cuadro (`pelota_silbido2`, b11:6FE8), y es la nota.
"""
ES["SECRETOS"] = """# Secretos y restos

## Seguir donde perdiste

Mantén **STOP** apretada al elegir el modo. El juego se salta las listas y vuelve al mismo estadio, con el mismo bateador y el mismo lanzador de la última partida perdida
(`modo_elegido`, b11:453E). Solo lo recuerda mientras no se apague la máquina.

## La lanzadora que nadie ha visto

El disquete lleva un banco entero, el 11, que **el programa no lee nunca**: una lanzadora, diestra y zurda, con todas sus posturas y el mismo uniforme que la bateadora.

Lanzando, con la misma secuencia de posturas que usa el juego con los demás:

| Diestra, por arriba | Diestra, de lado | Zurda, por arriba | Zurda, de lado |
|---|---|---|---|
| ![Diestra, por arriba](../imagenes/lanzadora_diestro_arriba.gif) | ![Diestra, de lado](../imagenes/lanzadora_diestro_lado.gif) | ![Zurda, por arriba](../imagenes/lanzadora_zurdo_arriba.gif) | ![Zurda, de lado](../imagenes/lanzadora_zurdo_lado.gif) |

Las dos hojas enteras, ampliadas tres veces:

![La lanzadora diestra](../imagenes/lanzadora_diestro.png)

![La lanzadora zurda](../imagenes/lanzadora_zurdo.png)

El dibujo sale tal cual del disquete. **Los colores son los del equipo HZ**, el de la bateadora: el juego no la carga nunca, así que no hay forma de saber cuáles le tocaban.

En la lista de lanzadores, la penúltima es ひめ (Hime, «princesa»), del equipo HZ, el de あいどる. Pero `sube_lanzador` (b11:5909) solo mira con qué brazo lanza, y le pone el dibujo de hombre.

También hay una bateadora **zurda** dibujada. Es la diestra en espejo, pieza a pieza. Sus posturas están vacías en la tabla (b11:5FC0): si un jugador la usara, no se vería. Aquí está montada con las de la diestra, del revés.

![La bateadora zurda](../imagenes/bateadora_zurda.png)

## Ganas y dice que pierdes

Al vencer a los 30 rivales sale el mensaje especial... y al lado, **まけ, «derrota»**. El programa guarda 0 cuando se gana a uno, 0xFF cuando se pierde y 0x1E al ganarlos a todos, pero para
escribir «victoria» solo mira si es 0 (`textos_nombre`, b11:4E3B).

![Ganas y dice que pierdes](../imagenes/pantallas/resultado_gana_30.png)

## Un regalo para el cartucho

Los sectores 1376 y 1377 no los lee este juego. Llevan la marca `FSDATA-H` y **36 bateadores**: dos más para cada uno de los 18 equipos del cartucho *Family Stadium*, que los busca ahí al encenderse
si el disquete está puesto.

{{REGALO}}

## Las cifras más altas

- **KON2** lanza a 190 km/h, y no tiene ni curvas ni caída.
- **たかぴい** (Takapii), el último bateador, tiene .382 y 60 jonrones.
- Los dos son del equipo NS.

## Restos

- El banco 16 es una versión anterior de los dibujos del bateador: le falta la postura del pelotazo, y en su sitio hay una cuadrícula. El programa tampoco lo lee.
- Siete efectos de sonido que nadie pide: 35, 40, 41, 43, 44, 45 y 47.
- Un trozo de código al que no se llega (b11:43DA): otra versión de la cuenta de VS PLAY.
- El cargador trae la fecha y una firma: `88/09/29-pochi` (b01:C13C). El primero de los 36 bateadores del regalo se llama ぽちむら (Pochimura).
- El sector de arranque lleva el nombre `compile2`.
- Detrás de la segunda tabla de bloques queda un trozo de un programa de arranque para el PC-98, de cuando se formateó el disco.
"""
ES["POR-DENTRO"] = """# Por dentro

Un disquete de 720 KB sin ficheros: el directorio está vacío y todo se lee por número de sector.

- Código: %CODIGO% bytes. Datos: %DATOS%. Sin explicar: 0. El resto del disquete son sectores enteros de un solo byte.
- %INSTRUCCIONES% instrucciones, %COMENTARIOS% comentadas (%DENSIDAD% %), %RUTINAS% rutinas y etiquetas.
- Volcado: sha1 `ebcabafe5936317f19b7db957f448a4952a17011`.

## El disquete

| Sectores | Módulo | Lo que lleva |
|---|---|---|
| 0 | b00 | el arranque, en 0xC000 |
| 1 a 12 | b12 | restos del formateo |
| 13 a 15 | b01 | el cargador: la biblioteca de disco, en 0xC100 |
| 16 a 45 | b11 | el programa, en 0x4000 |
| 256 a 735 | b02 a b10 | quince bancos de 16 KB para 0x8000 |
| 1376 y 1377 | b13 | los 36 bateadores para el cartucho |

El arranque lee el cargador, y el cargador, el programa. Desde ahí `lee_banco` (b11:580A) hace de mapper: **el banco N está en el sector 256 + 32 × (N − 2)**, y se lee entero en 0x8000.

| Banco | Lo que lleva |
|---|---|
| 2 y 3 | el campo de Dome y el de Aozora, cada uno con el motor de sonido y las músicas |
| 4 | las pantallas de los menús |
| 5, 8 y 9 | letras, menús, título, resultado y rótulos |
| 6 y 7 | las casillas de los dos campos |
| 10 | el lanzador |
| 11 | la lanzadora, sin usar |
| 12 y 13 | el bateador y la bateadora |
| 14 y 15 | las figuras y el letrero del jonrón |
| 16 | una versión vieja del bateador, sin usar |

El motor de sonido va dos veces: así, con el campo de un estadio puesto, el sonido también lo está y no hay que leer el disco durante el duelo.

## Dos vistas

`bateo` (b11:410E) prepara la vista de cerca y `vuelo` (b11:4241), la de lejos. En la de cerca corren ocho actores (`actores_cerca`, b11:59FD) y en la de lejos, 21 (`actores_lejos`, b11:5A34).
Cada uno tiene una ficha de 32 bytes desde 0x7D00. En la de lejos sobran diez puestos: en el cartucho son los corredores y los jueces, y aquí llaman a un `ret`.

Tras cada actor se manda al VDP una orden de la cola, si está libre (`cola`, b11:5698).

## MSX2 y MSX2+

El juego mira qué VDP hay (`modo_pantalla`, b11:5435). El mismo golpe:

| MSX2 | MSX2+ |
|---|---|
| ![MSX2](../imagenes/jonron_dome.gif) | ![MSX2+](../imagenes/jonron_msx2mas.gif) |

Con un V9958 la cámara sigue a la bola también de lado y se pinta solo la columna que asoma. En un MSX2, cuando la bola cambia de zona se pinta de golpe otra pantalla (`camara_msx2`, b11:504C).

## Las vallas

`valla` (b11:5BDB) no mira el dibujo sino un bit por casilla: 64 bytes por estadio (b11:5C2C). Con eso sabe si lo que hay debajo es campo, y si no, cuánto mide: 8 o 28.

## El `ei` que pone la BIOS

`calla_todo` (b02:ABF7) quita las interrupciones y no las vuelve a poner. Funciona porque termina escribiendo en el PSG con la rutina de la BIOS, que sale con ellas puestas.

## Rehacer el disquete

El repositorio lleva los 20 listados en `src/`. Con el disquete en la raíz como `homeruncontest.dsk`:

```
make verify     # reensambla los 20 módulos y compara el disquete entero
make sanity     # ni un byte sin explicar
make test       # los tests, contra el juego en marcha
make imagenes gif musica web
```

El emulador es `tools/maquina.c`: Z80, V9938 o V9958, las funciones de disco y el registro de lo que va a los chips de sonido.
"""
