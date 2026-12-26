# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `westbank.cas` (65,470 bytes, sha1 `26e4da889c06c27d0127ae1185a556f9e7fa6092`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the listing tests
    make test_juego   # the game tests (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the scenes
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the five listings, puts the tape together from them and compares it whole with the original.

## The figures

| | |
|---|---|
| bytes in the five listings | 65,084 |
| of which, code | 9,924 |
| and data, named | 55,160 |
| unidentified bytes | 0 |
| instructions | 5,112 |
| commented instructions | 2,587 (50.6%) |
| routines and labels | 564 |

It has not been tried on a real MSX.

## The listings

| | What it is |
|---|---|
| `cargador.asm` | puts RAM all over the memory and reads the tape |
| `portada.asm` | the loading screen |
| `arranque.asm` | takes the game up to its place |
| `msx.asm` | what belongs to the MSX: the screen, the keyboard and the joystick |
| `juego.asm` | the game |

| In `juego.asm` | |
|---|---|
| `elige_fase` (0x6380) | choosing the stage |
| `duelo` (0xC3C0) | the duel |
| `vida_extra` (0xC628) | the extra life |
| `estrella` (0xC720) | the star |
| `mas_rapido` (0xC941) | each stage, faster |
| `vuelta` (0xCAE7) | one turn of the game |
| `marca_dinero` (0xCC9B) | noting the money |
| `mata_inocente` (0xCD1B) | killing an innocent |
| `toca_abrir` (0xCE21) | when a door opens |
| `dispara` (0xD307) | a shot |
| `cliente_5` (0xD524) | the customer, hands up |
| `numero_al_azar` (0xD8B0) | chance |
| `escribe_nombre` (0xFB26) | writing the name |
| `truco` (0xFD80) | the 255 lives |
| `menu` (0xFE00) | the menu |

## A Spectrum with a layer of MSX underneath

**The whole game still thinks it is on a Spectrum.** It draws at the addresses of its screen and in its colours, and a separate piece, `msx.asm`, translates it all for the MSX. Even the buzzer is the one in the Spectrum's ROM, at the very same address. In the gaps there are still the variables and the stack of one.

- **It takes up all 64 KB**, end to end, and does not use the BIOS at all once loaded. The tape is read by switching memory at each byte.
- **The doors slide without moving a single drawing**: what changes is the table that says what goes in each square. The floor goes twice as fast as they do.
- **There are 40 figures**, in a single colour. The door is painted on top, with more or fewer columns depending on how open it is.
- There are no sprites.
