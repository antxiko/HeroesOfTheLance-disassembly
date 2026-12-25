# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `lance.rom` (524.288 bytes, sha1 `ead699582641d103a94775a08121ecc336b99eae`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y la ROM de un MSX2)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes | 524.288 |
| de ellos, código | 27.726 |
| y datos, con nombre | 496.562 |
| bytes sin identificar | 0 |
| instrucciones | 14.211 |
| instrucciones comentadas | 7.151 (50,3 %) |
| rutinas y etiquetas | 1.289 |

**Comparado con lo que pinta el cartucho:** 86 salas, 1.407 dibujos y 13 pantallas. 0 distintos. Todo está medido en nuestro emulador, no en un MSX de verdad.

## La pila

Guarda **una partida**, en cualquier sitio menos en la guarida, y los cinco récords. La escribe `guarda_partida`, 0xCA1D.

La escribe por un sitio poco corriente. Leyendo el código fuente de openMSX, creemos que ese emulador no la guardará con el tipo de cartucho que le pone. No lo hemos probado.

## Quién lo hizo

La versión para MSX2, según el cartucho:

| | |
|---|---|
| Programa | Satoru Miki, Hiroyuki Fujiwara, Hirofumi Ino |
| Supervisión | Hitoshi Yasuda |
| Música | Seiji Toda |
| Coordinación | Kazuhiko Arimoto, Masuko Mori |

El juego original lo hicieron **U.S. Gold** y **Strategic Simulations**. Los derechos son de **TSR**, de 1988 a 1991. No dice quién dibujó.

Según [Generation MSX](https://www.generation-msx.nl/software/pony-canyon/heroes-of-the-lance/1643/), salió en Japón en septiembre de 1991, y la adaptación la hizo **Opera House**.

## Las otras copias

- Una conserva **la pregunta del manual**. Cambia 22 bytes.
- **Tres disquetes** llevan el juego en un fichero, para tocarlo desde la memoria. Dos añaden una presentación de quien los hizo.
