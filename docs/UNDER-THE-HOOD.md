# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Lines of BASIC | 97, all explained |
| Machine code | 4,092 bytes |
| The rest, BASIC program included | 12,292 bytes |
| Machine code instructions | 2,178 |
| Commented | 872, 40.0% |
| Routines and labels | 191 |
| sha1 of the dump | `34544106fbd29b2a72e1e8c2e0f260b79a0b0883` |

It is half BASIC, half machine code. BASIC handles the title screen, the scoreboards, the lives and the levels. Machine code handles whatever moves. The listing reassembles byte for byte, and the program as text, `src/rotors.bas`, gives back the same bytes. Of the machine code comments, 198 are written by hand; the rest say which variable, which data or which routine each thing is.

## Six doors

BASIC always calls the same place: the machine code begins with **six jumps in a row**, three bytes each.

| | |
|---|---|
| `usr_dibujos` (0x8E00) | loads the pictures |
| `usr_campo` (0x8E03) | sets up the field |
| `usr_juega` (0x8E06) | plays, and comes back when something happens |
| `usr_musica` (0x8E09) | starts the music |
| `usr_logotipo` (0x8E0C) | the ASCII logo curtain |
| `usr_baraja` (0x8E0F) | shuffles in plain sight |

That way the machine code can change without touching the BASIC.

## The pictures

![the sprites](imagenes/figuras.png)

*The two players, each facing four ways, and the ghost.*

![the logo](imagenes/logotipo.gif)

*The first thing it does: it sweeps the previous screen away line by line and leaves the ASCII logo in the middle.*

## Pushing, with a table

There are no sums to find out where each fruit goes. There are **five cases per direction**, written in a table: depending on where you push, which place moves to which. The twelve lines that score are a list too.

## Borrowed music

The sound player is the one in [Ladder Building](https://antxiko.github.io/LadderBuilding-disassembly/) and [MSX Derby](https://antxiko.github.io/MSXDerby-disassembly/), also from ASCII.

## Left over

- A piece of the BASIC program repeated after it, with the names of the jobs.
- The seven header bytes the machine code had when it was on a tape.
- A test routine that drew the fruit, and the tail of another four.

## What has been checked

- One continuous game from the title screen, with the keys only: **the first 5 levels**, in 5.5 minutes and with 45,580 points. We stopped it there.
- Levels 9, 17 and 25, each one complete. To start on them we wrote the number in memory.
- The program looks for the pushes in a copy of the rules made with the cartridge's tables, and dodges the ghosts by trying steps on copies of the machine, which a player cannot do.
- The TAB keys, by walking with them. Two-player games and the joystick we have read, not played.
- It has not been tested on a real MSX.
