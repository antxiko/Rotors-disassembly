# Rotors - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Rotors** (ASCII, 1984) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 4,092 bytes of code and 12,292 of named data; not one byte unassigned.
- **40.0 %** of the instructions commented, 191 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- How to clear a level, and the 25 rock patterns: [THE GAME](docs/THE-GAME.md).
- The second player on the TAB key: [SECRETS](docs/SECRETS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/Rotors-disassembly/>
(in Spanish: <https://antxiko.github.io/Rotors-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `rotors.rom` (sha1 `34544106...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
