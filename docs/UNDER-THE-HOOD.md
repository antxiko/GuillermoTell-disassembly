# Under the hood

## The figures

| | |
|---|---|
| Dump | sha1 `7078d66bee2cd10f2419b4c285b39bfa90a5ccac` |
| Bytes in the listings | 45,825 |
| Code | 12,418 bytes |
| Data, all of it named | 33,407 bytes |
| Instructions | 5,939, commented 5,404: 91.0% |

Reassembled, the two listings give **the tape, byte for byte**.

The names of the routines, the variables and the data are written by hand, and so are some of the comments. The rest is written by a program of ours from those names.

## The tape

- `cargador.asm`: what `BLOAD"CAS:",R` loads. It reads the screen and two blocks, of 16 and 28 KB.
- `juego.asm`: the whole game, from 0x0100 to 0xB000.

## How it is built

The engine is the one in *Corsarios* and *Gonzzalezz*: the background is built in an area of memory, with the characters on top, and copied whole at every step. Here **not a single sprite is used**. Each step takes a little over 14 screen refreshes: three and a half pictures a second.

That suits a gun. Since everyone is made of tiles, **turning them off and on means changing a few bytes in the colour table**, with nothing to draw again.

The 41 kinds of character, signs included, come from a table with eight bytes for each. The title is just another level: the letters, the apples and the brute who crosses it are characters.

The level takes about 5.8 KB, with its pieces and floors.

| In `juego.asm` | |
|---|---|
| `un_cuadro` (0x313A) | the main loop |
| `truco_carles` (0x3232) | the arrows cheat |
| `truco_roman` (0x3241) | the lives cheat |
| `h_anda` (0x326B) | William walks by himself |
| `t_jabali` (0x34AE) | how many arrows the boar takes |
| `t_guillermo` (0x3846) | when the bird comes |
| `letrero_no` (0x3A7E) | the NO! |
| `final` (0x3D36) | the ending |
| `rehen` (0x3E59) | hitting the woman |
| `monta_ventana` (0x40C4) | building the window on the level |
| `lista_de_blancos` (0x4A67) | the list of targets |
| `busca_la_luz` (0x4BE2) | turning them off and on one by one |
| `lee_pistolas` (0x80D7) | reading the guns |
| `toca` (0x8736) | the sound engine |


## Checked

- The level, drawn from the data, against the map the game builds, window by window: **0 different tiles**.
- The address of every drawing of the 41 kinds, the same as the one the game works out.
- **The whole game, from the title to THE END**, played by a program that only shoots: about three minutes.
- Both cheats, both guns, the lamp test and the free dove, by running them.

**Not checked:** we have not tried it on a real MSX with a real gun.

## Rebuilding it

Put your tape in the root as `guillermotell.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
