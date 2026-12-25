# Under the hood

## Rebuilding the ROM

The image is not distributed. With yours in the root as `lance.rom` (524,288 bytes, sha1 `ead699582641d103a94775a08121ecc336b99eae`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and the ROM of an MSX2)
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes | 524,288 |
| of them, code | 27,726 |
| and data, with a name | 496,562 |
| unidentified bytes | 0 |
| instructions | 14,211 |
| commented instructions | 7,151 (50.3%) |
| routines and labels | 1,289 |

**Compared with what the cartridge paints:** 86 rooms, 1,407 drawings and 13 screens. 0 differ. Everything is measured on our emulator, not on a real MSX.

## The battery

It keeps **one game**, anywhere but in the lair, and the five records. It is written by `guarda_partida`, 0xCA1D.

It writes it in an unusual place. From reading the openMSX source code, we believe that emulator will not save it with the cartridge type it gives it. We have not tried it.

## Who made it

The MSX2 version, according to the cartridge:

| | |
|---|---|
| Program | Satoru Miki, Hiroyuki Fujiwara, Hirofumi Ino |
| Supervision | Hitoshi Yasuda |
| Music | Seiji Toda |
| Co-ordination | Kazuhiko Arimoto, Masuko Mori |

The original game was made by **U.S. Gold** and **Strategic Simulations**. The rights are **TSR**'s, from 1988 to 1991. It does not say who drew it.

According to [Generation MSX](https://www.generation-msx.nl/software/pony-canyon/heroes-of-the-lance/1643/), it came out in Japan in September 1991, and the port was made by **Opera House**.

## The other copies

- One keeps **the question about the manual**. It changes 22 bytes.
- **Three disks** carry the game in one file, to run it from memory. Two add an introduction by whoever made them.
