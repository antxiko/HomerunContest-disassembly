"""La prosa de la web en ingles."""
EN = {}
EN["THE-GAME"] = """# The game

[![The title](imagenes/titulo.gif)](imagenes/titulo.gif)

One pitcher against one batter, and nothing else: no runners, no innings, no fielding. It is baseball cut down to one question: does it clear the wall or not?

| Mode | What it is | You win | You lose |
|---|---|---|---|
| **1P BATTER** | you bat against the 30 pitchers, one after another | one home run takes you to the next | five outs without a home run |
| **1P PITCHER** | you pitch to the 30 batters | three outs take you to the next | one home run |
| **VS PLAY** | two people; both players are picked | the batter wins with five home runs | the pitcher wins with ten outs |

Leave it alone for 768 frames (about 13 seconds) and a demonstration starts with random players.

![The demonstration](imagenes/demostracion.gif)

## How it counts

On the scoreboard, **B** is the batter's points and **P** the pitcher's. A home run is worth two and an out is worth one: in VS PLAY the first to ten wins.

- **Anything that is neither a home run nor a foul is an out**, even if the ball hits the wall.
- **Four balls are worth the same as a home run.** So is hitting the batter.
- A foul adds a strike, but never the third. **If it was a bunt, it does strike you out.**
- The O on the scoreboard, for outs, is always empty: the game draws it but never adds to it (`marcador`, b11:4B09).

![Three strikes](imagenes/tres_strikes.gif) ![Base on balls](imagenes/base_por_bolas.gif) ![Hit by pitch](imagenes/pelotazo.gif)

## Controls

| | Joystick | Player 1, keyboard | Player 2, keyboard |
|---|---|---|---|
| directions | directions | cursor keys | W, Z, A and S |
| button 1 | A | space or / | SHIFT |

STOP pauses the game, except once the pitcher has started moving.

![Pause](imagenes/pausa.gif)

## Pitching

Left and right move the pitcher on the mound; button 1 pitches. What counts is the direction held **when the button is pressed**
(`bola_ini`, b11:6ADA):

| | | |
|---|---|---|
| ![Normal](imagenes/bola_normal.gif) | ![Fast](imagenes/bola_rapida.gif) | ![Slow](imagenes/bola_lenta.gif) |
| nothing: 20 km/h below the pitcher's figure | down: 4 below | up: 52 below |

A random 0 to 7 km/h is added. That is the figure shown on screen.

With the ball in the air, **left and right keep curving it**. Pitches that are not slow curve twice as much:

![Curve to the left](imagenes/curva_izquierda.gif) ![Curve to the right](imagenes/curva_derecha.gif)

Only the slow one can **drop** before it gets there: a draw from 1 to 16 against the pitcher's drop figure. If it bounces it is a ball... unless the batter has moved the bat.

![One that drops](imagenes/caida.gif)

![Strike](imagenes/strike.gif) ![Ball](imagenes/bola.gif)

## Batting

The directions move the batter in the box. The bat moves on while button 1 is held; if it is **released halfway**, it stays there and that is a bunt.

![A bunt](imagenes/toque.gif)

The hit is worked out in `pelota_ini` (b11:6CC8):

- **Strength**: take the part of the bat that connects (from 0 at the ends to 120 in the middle) and add the average divided by 32; multiply that by the batter's home runs, divide by 256 and add 192. A bunt always leaves with 48.
- **Height**: decided by the part of the bat. Near the hands the ball goes up; at the tip it stays low.
- **Direction**: how early or late the swing is. There are nine moments, with a little chance inside each.

The player's home runs weigh far more than the average.

| Dome | Aozora |
|---|---|
| ![Home run at Dome](imagenes/jonron_dome.gif) | ![Home run at Aozora](imagenes/jonron_aozora.gif) |

![Out](imagenes/eliminado.gif) ![Off the wall](imagenes/valla.gif) ![Foul](imagenes/falta.gif)

The ball loses half its height on each bounce and rolls until it stops. If it reaches the wall below the top, it comes back off it.

## The fielders are decoration

Whoever is pitching can move the nine of them, all at once. But **there is no code for them to catch the ball** (`corre`, b11:6708): it goes straight through them.

![The fielders](imagenes/defensores.gif)

## The computer

- It bats (`mando_batea`, b11:5CC8) by lining up with the ball, and presses the button as it crosses the zone. On each frame there is one chance in eight that it does not.
- It pitches (`mando_lanzador`, b11:5D2A) after moving about at random for a while, and the ball bends one way for half the trip and then the other.

## The result

![You win](imagenes/pantallas/resultado_gana.png) ![You lose](imagenes/pantallas/resultado_pierde.png)

It is read out by the presenter of **Namcot News**. What she says is in [The texts](THE-TEXTS.html).
"""
EN["THE-PLAYERS"] = """# The players

30 batters and 30 pitchers. Each is 16 bytes: five for the name, the team and the figures (b11:71F1 and b11:73F1).

| | |
|---|---|
| ![The list of batters](imagenes/pantallas/bateadores.png) | ![The list of pitchers](imagenes/pantallas/lanzadores.png) |

Names are given as the game writes them, with their reading. They leave out the small signs: つ and や stand for っ and ゃ.

**The order of the list is the order of your rivals.** When you bat, the first is とうあま and the last KON2; when you pitch, the first is る and the last たかぴい.

## The batters

- **Home runs**: this is what counts most for the strength of the hit.
- A switch hitter would stand on the opposite side to the pitcher's arm; this list has none.

{{BATEADORES}}

## The pitchers

- **Curves** and **drop**: see [The game](THE-GAME.html).
- The ERA is only shown: nothing is worked out from it.

{{LANZADORES}}

## The uniforms

Two colours per team. The batter wears his team's and the pitcher his own.

{{UNIFORMES}}
"""
EN["THE-GRAPHICS"] = """# The graphics

Everything comes from reading the disk. The pictures put together from the data are compared with the video memory of the running game.

## The two ballparks

Click to see them at full size: 768 by 576 pixels.

| Dome | Aozora |
|---|---|
| [![Dome](imagenes/campo_dome_mini.png)](imagenes/campo_dome.png) | [![Aozora](imagenes/campo_aozora_mini.png)](imagenes/campo_aozora.png) |

Each park is 96 by 72 tiles of 8 by 8, in nine screens. The top 24 rows use one half of the tile sheet and the other 48 use the other half:

![Dome tiles](imagenes/casillas_dome.png) ![Aozora tiles](imagenes/casillas_aozora.png)

![Choosing the ballpark](imagenes/pantallas/estadio.png)

![Introducing Dome](imagenes/pantallas/presenta_dome.png) ![Introducing Aozora](imagenes/pantallas/presenta_aozora.png)

## The batter

Seven poses per side: stance, five of the swing and the hit by pitch. Up to 17 sprites each.

![Right-handed batter](imagenes/bateador_derecho.png)

![Left-handed batter](imagenes/bateador_zurdo.png)

あいどる (Idol) has her own drawing:

![Woman batter](imagenes/bateadora_derecha.png)

## The pitcher

Not a sprite: it is copied from a sheet with 32 by 32 pixels per pose. Sidearm uses the first eight, in order; overarm uses the first three, then 9, 10, 11, 7 and 8 (b11:667E). The last five are not used.

![Right-handed pitcher](imagenes/lanzador_diestro.png)

![Left-handed pitcher](imagenes/lanzador_zurdo.png)

There is one more sheet, which the game does not use: see [Secrets](SECRETS.html).

## The far view

80 slots of 16 by 16. They are the figures of the *Family Stadium* cartridge, with runners and umpires who never appear here:

![Figures](imagenes/figuras.png)

The catcher, the pitched ball, its shadow, the bounce, the five sizes of the batted ball, its shadow and the dust:

![The ball](imagenes/bolas.png)

## The home run sign

"ホームラン", *home run*. Sixteen sprites, shown on screen at double size (`letrero_jonron`, b11:4A42):

![The sign](imagenes/letrero.png)

## Calls and screens

![Calls and letters](imagenes/rotulos.png)

![Title tiles](imagenes/casillas_titulo.png) ![Result tiles](imagenes/casillas_resultado.png)

![Menu tiles](imagenes/casillas_menus.png) ![Close view tiles](imagenes/casillas_cerca.png)

![The close view](imagenes/pantallas/cerca_dome.png)
"""
EN["THE-TEXTS"] = """# The texts

Everything in Japanese, translated.

## Drawn

| On screen | Reading | What it says |
|---|---|---|
| プロ野球 ファミリースタジアム | Puro yakyū Famirī Sutajiamu | Professional baseball: Family Stadium |
| ホームラン コンテスト | Hōmuran Kontesuto | Home Run Contest |
| ストライク | sutoraiku | strike |
| ボール | bōru | ball |
| フォアボール | foa bōru | base on balls |
| デッドボール | deddo bōru | hit by pitch |
| アウト | auto | out |
| ホームラン | hōmuran | home run |
| ナムコット ニュース | Namukotto Nyūsu | Namcot News |
| 只今の結果 … 選手 の | tadaima no kekka … senshu no | Latest result: … for the player |
| 提供 namco | teikyō | Sponsored by namco |

The sheet of calls has three this game never shows: ゲームセット (game over), ファール (foul) and a small ホームラン. TIME appears when paused.

## Written

These are in the program as letters (from b11:4C1A on). The letter sheet draws them in hiragana.

| On screen | What it says | When |
|---|---|---|
| BATTER を えらんでください。 | Choose the BATTER | the list of batters |
| PITCHER を えらんでください。 | Choose the PITCHER | the list of pitchers |
| きゅうじょうを えらんでください。 | Choose the ballpark | the ballpark screen; it is in the tiles, not in the program |
| どーむ / あおぞら | Dome / Aozora ("blue sky") | the two ballparks |
| の かち | victory | the result: "victory for …" |
| の まけ | defeat | "defeat for …" |
| つづきます。 | To be continued | another rival is coming |
| おわります。 | That is the end | you have lost, or VS PLAY |
| 'ぺなんとれーす' も かってね。 | Win the 'Pennant Race' too! | after beating all 30 |

The *Pennant Race* is the league in the *Family Stadium* cartridge. The message comes with a [bug](SECRETS.html).

![After beating all 30](imagenes/pantallas/resultado_gana_30.png)

In the lists, 右 is right, 左 is left and 下 "below": a sidearm pitcher.

## If the disk fails

`boot error`, the error number and `set disk & hit any key`, from the boot sector (b00:C0AF).
"""
EN["THE-SOUND"] = """# The sound

It is the engine of the *Family Stadium* cartridge, moved to 0x9E60 and repeated in full in the banks of both ballparks. It plays on the MSX's PSG, on MSX-MUSIC or on MSX-AUDIO, and picks by itself.
The five tunes belong to this disk: none of them is in the cartridge.

The MP3 files come from running the engine and synthesising what it writes to each chip.

## The tunes

{{MUSICAS}}

## The effects

{{EFECTOS}}

- Sounds 6 to 31 are the same empty slot repeated.
- 47 to 49 only play on the PSG: with an FM chip present they stay silent.
- The height of the batted ball is handed to the engine on every frame (`pelota_silbido2`, b11:6FE8), and that is the note.
"""
EN["SECRETS"] = """# Secrets and leftovers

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

{{REGALO}}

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
"""
EN["UNDER-THE-HOOD"] = """# Under the hood

A 720 KB disk without files: the directory is empty and everything is read by sector number.

- Code: %CODIGO% bytes. Data: %DATOS%. Unexplained: 0. The rest of the disk is whole sectors of a single byte.
- %INSTRUCCIONES% instructions, %COMENTARIOS% commented (%DENSIDAD%%), %RUTINAS% routines and labels.
- Dump: sha1 `ebcabafe5936317f19b7db957f448a4952a17011`.

## The disk

| Sectors | Module | What it holds |
|---|---|---|
| 0 | b00 | the boot, at 0xC000 |
| 1 to 12 | b12 | what formatting left |
| 13 to 15 | b01 | the loader: the disk library, at 0xC100 |
| 16 to 45 | b11 | the program, at 0x4000 |
| 256 to 735 | b02 to b10 | fifteen 16 KB banks for 0x8000 |
| 1376 and 1377 | b13 | the 36 batters for the cartridge |

The boot reads the loader and the loader reads the program. From there `lee_banco` (b11:580A) acts as a mapper: **bank N is at sector 256 + 32 × (N − 2)**, and it is read whole into 0x8000.

| Bank | What it holds |
|---|---|
| 2 and 3 | the Dome and Aozora maps, each with the sound engine and the tunes |
| 4 | the menu screens |
| 5, 8 and 9 | letters, menus, title, result and calls |
| 6 and 7 | the tiles of both parks |
| 10 | the pitcher |
| 11 | the woman pitcher, unused |
| 12 and 13 | the batter and the woman batter |
| 14 and 15 | the figures and the home run sign |
| 16 | an old version of the batter, unused |

The sound engine is there twice: with a ballpark's map in place the sound is in place too, and the disk is not needed during the duel.

## Two views

`bateo` (b11:410E) sets up the close view and `vuelo` (b11:4241) the far one. Eight actors run in the close view (`actores_cerca`, b11:59FD) and 21 in the far one (`actores_lejos`, b11:5A34).
Each has a 32-byte record from 0x7D00 on. Ten places are spare in the far view: in the cartridge they are the runners and umpires, and here they call a `ret`.

After each actor, one queued command goes to the VDP if it is free (`cola`, b11:5698).

## MSX2 and MSX2+

The game checks which VDP there is (`modo_pantalla`, b11:5435). The same hit:

| MSX2 | MSX2+ |
|---|---|
| ![MSX2](imagenes/jonron_dome.gif) | ![MSX2+](imagenes/jonron_msx2mas.gif) |

With a V9958 the camera also follows the ball sideways and only the column coming into view is drawn. On an MSX2, when the ball changes zone another screen is drawn all at once (`camara_msx2`, b11:504C).

## The walls

`valla` (b11:5BDB) does not look at the drawing but at one bit per tile: 64 bytes per ballpark (b11:5C2C). That tells it whether what is below is field and, if not, how tall it is: 8 or 28.

## The `ei` the BIOS provides

`calla_todo` (b02:ABF7) turns interrupts off and never turns them back on. It works because it ends by writing to the PSG through the BIOS routine, which leaves them on.

## Rebuilding the disk

The repository holds the 20 listings in `src/`. With the disk image in the root as `homeruncontest.dsk`:

```
make verify     # reassembles the 20 modules and compares the whole disk
make sanity     # not one byte unexplained
make test       # the tests, against the running game
make imagenes gif musica web
```

The emulator is `tools/maquina.c`: Z80, V9938 or V9958, the disk functions and a record of everything sent to the sound chips.
"""
