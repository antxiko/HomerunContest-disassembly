# Under the hood

A 720 KB disk without files: the directory is empty and everything is read by sector number.

- Code: 19,900 bytes. Data: 250,436. Unexplained: 0. The rest of the disk is whole sectors of a single byte.
- 9,817 instructions, 5,201 commented (53.0%), 1,205 routines and labels.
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
