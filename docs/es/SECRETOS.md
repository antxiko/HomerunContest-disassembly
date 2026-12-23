# Secretos y restos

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

| Equipo | Los dos que gana |
|---|---|
| G | ぽちむら (Pochimura) .300, 15, きんぐ (Kingu) .355, 55 |
| D | げいりん (Geirin) .255, 34, やだわ (Yadawa) .274, 34 |
| C | こうじ (Kouji) .336, 44, きぬ (Kinu) .272, 30 |
| W | やまちた (Yamachita) .272, 10, まちばら (Machibara) .305, 25 |
| S | やえがせ (Yaegase) .250, 12, ほおなな (Hoonana) .342, 46 |
| T | かつちやん (Katsuchiyan) .300, 35, すうば (Suuba) .389, 56 |
| L | でぶち (Debuchi) .283, 45, おうたく (Outaku) .250, 25 |
| Bu | おくりび (Okuribi) .310, 22, でひす (Dehisu) .314, 36 |
| F | だかた (Dakata) .298, 22, もとはり (Motohari) .383, 33 |
| H | あつぷよ (Atsupuyo) .289, 30, すきうら (Sukiura) .289, 16 |
| B | ぶらいん (Burain) .260, 25, ふしもと (Fushimoto) .276, 10 |
| O | まとろて (Matorote) .244, 16, ありかとう (Arikatou) .320, 25 |
| N | なむこと (Namukoto) .333, 33, MSX-T .300, 30 |
| M | へーふるす (Heefurusu) .305, 48, ひとろーす (Hitoroosu) .370, 30 |
| OB | あかた (Akata) .300, 25, おおうえ (Ooue) .310, 35 |
| A | たつち (Tatsuchi) .340, 15, きうさふろ (Kiusafuro) .368, 35 |
| Hz | さゆりさま (Sayurisama) .305, 30, ひはりさま (Hiharisama) .285, 25 |
| Ns | ぷうたろ (Puutaro) .339, 3, かんのすけ (Kannosuke) .326, 10 |

Detrás de cada nombre, su media y sus jonrones.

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
