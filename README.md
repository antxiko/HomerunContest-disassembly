# Family Stadium - Homerun Contest - commented disassembly

*(También [en castellano](README.es.md).)*

The commented disassembly of **Family Stadium Pro Baseball - Homerun Contest** (Namcot, 1989) for the MSX2: a 720 KB disk without files.

- **100%** of the disk explained: 19,900 bytes of code and 250,436 of named data; the rest is empty sectors.
- **53.0%** of the instructions commented, 1,205 routines and labels.
- The 20 modules give back the dump **byte for byte** (`make verify`).
- The 60 players, with their Japanese names and how they read: [THE PLAYERS](docs/THE-PLAYERS.md). How a hit is worked out: [THE GAME](docs/THE-GAME.md).
- Every picture and sound comes from reading the disk or running it on our own emulator (`make imagenes`, `make gif`, `make musica`).
- A woman pitcher the game never shows, how to carry on a game and a bug when you win, in [SECRETS](docs/SECRETS.md).

The website: <https://antxiko.github.io/HomerunContest-disassembly/>
(in Spanish: <https://antxiko.github.io/HomerunContest-disassembly/es/>).

## Rebuilding it

The disk is not distributed. Put your own in the root as `homeruncontest.dsk` (sha1 `ebcabafe...`) and run `make`. Details in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal notice

The game belongs to Namco (Bandai Namco) and its holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
