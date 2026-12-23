# Secrets and leftovers

## Carry on where you lost

Hold **STOP** while choosing the mode. The game skips the lists and goes back to the same ballpark, with the same batter and the same pitcher as in the last duel you lost
(`modo_elegido`, b11:453E). It only remembers until the machine is switched off.

## The pitcher nobody has seen

The disk carries a whole bank, number 11, that **the program never reads**: a woman pitcher, right and left-handed, with all her poses and the same uniform as the woman batter.

Pitching, with the same sequence of poses the game uses for the others:

| Right-handed, overarm | Right-handed, sidearm | Left-handed, overarm | Left-handed, sidearm |
|---|---|---|---|
| ![Right-handed, overarm](imagenes/lanzadora_diestro_arriba.gif) | ![Right-handed, sidearm](imagenes/lanzadora_diestro_lado.gif) | ![Left-handed, overarm](imagenes/lanzadora_zurdo_arriba.gif) | ![Left-handed, sidearm](imagenes/lanzadora_zurdo_lado.gif) |

Both full sheets, enlarged three times:

![The right-handed woman pitcher](imagenes/lanzadora_diestro.png)

![The left-handed woman pitcher](imagenes/lanzadora_zurdo.png)

The drawing comes straight from the disk. **The colours are those of team HZ**, the woman batter's: the game never loads her, so there is no telling which ones were meant for her.

Last but one in the list of pitchers is ひめ (Hime, "princess"), from team HZ, the same as あいどる. But `sube_lanzador` (b11:5909) only checks which arm she throws with, and gives her the man's drawing.

There is also a **left-handed** woman batter. She is the right-handed one mirrored, piece by piece. Her poses are empty in the table (b11:5FC0): a player using them would be invisible. Here she is put together with the right-handed poses, reversed.

![The left-handed woman batter](imagenes/bateadora_zurda.png)

## You win and it says you lose

Beat all 30 rivals and the special message appears... and next to it, **まけ, "defeat"**. The program stores 0 when you beat one, 0xFF when you lose and 0x1E when you have beaten them all, but to
write "victory" it only checks for 0 (`textos_nombre`, b11:4E3B).

![You win and it says you lose](imagenes/pantallas/resultado_gana_30.png)

## A gift for the cartridge

This game does not read sectors 1376 and 1377. They carry the mark `FSDATA-H` and **36 batters**: two more for each of the 18 teams of the *Family Stadium* cartridge, which looks for them there at power-on
if the disk is in the drive.

| Team | The two it gains |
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

After each name, the average and the home runs.

## The highest figures

- **KON2** throws at 190 km/h, with no curves and no drop at all.
- **たかぴい** (Takapii), the last batter, has .382 and 60 home runs.
- Both are from team NS.

## Leftovers

- Bank 16 is an earlier version of the batter drawings: the hit by pitch pose is missing, with a grid in its place. The program does not read it either.
- Seven sound effects nobody asks for: 35, 40, 41, 43, 44, 45 and 47.
- A piece of code that is never reached (b11:43DA): another version of the VS PLAY count.
- The loader carries the date and a signature: `88/09/29-pochi` (b01:C13C). The first of the 36 batters in the gift is called ぽちむら (Pochimura).
- The boot sector is named `compile2`.
- Behind the second allocation table there is a piece of a boot program for the PC-98, from when the disk was formatted.
