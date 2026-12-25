#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Heroes of the Lance'
EDITOR = 'U.S. Gold / SSI / Pony Canyon'
ANIO = 1991
REPOSITORIO = 'https://github.com/antxiko/HeroesOfTheLance-disassembly'
SHA1 = 'ead699582641d103a94775a08121ecc336b99eae'
TAM = 524288
CODIGO = 27726
DATOS = 496562
RUTINAS = 1289
INSTRUCCIONES = 14211
COMENTARIOS = 7151


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Heroes of the Lance</em> es un juego de U.S. Gold y Strategic Simulations, en la versi&oacute;n de Pony Canyon de '
       '1991, para MSX. Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de '
       'preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Heroes of the Lance</em> is a 1991 Pony Canyon game for the MSX. All rights in the game remain with their holders. '
       'This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Heroes of the Lance (MSX2) - desensamblado comentado',
        'claim': 'Ocho h&eacute;roes entran en unas ruinas a buscar unos discos que guarda un drag&oacute;n. Aqu&iacute; '
                 'est&aacute; <b>el mapa entero</b>, qu&eacute; sabe hacer cada uno, las cuentas del combate y la partida ganada '
                 'en <b>8 minutos y 45 segundos</b>. Y sus secretos: <b>un men&uacute; de los autores que te hace inmortal</b>, '
                 'dos conjuros que no hacen nada y una manera de matar al drag&oacute;n sin verlo.',
        'ficha': ['&copy; <b>TSR 1988-1991</b>',
                  '<b>U.S. Gold</b> y <b>SSI</b>',
                  'presenta <b>Pony Canyon</b>',
                  '<b>MSX2</b>, <b>512 KB</b> y RAM con pila',
                  'Volcado <b>ead69958...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. Donde hemos tocado algo para ense&ntilde;arlo, est&aacute; dicho.'},
 'en': {'titulo': 'Heroes of the Lance (MSX2) - commented disassembly',
        'claim': 'Eight heroes walk into some ruins to find some disks guarded by a dragon. Here is <b>the whole map</b>, what '
                 'each of them can do, the sums behind the fighting and the game won in <b>8 minutes 45 seconds</b>. And its '
                 "secrets: <b>an authors' menu that makes you immortal</b>, two spells that do nothing and a way to kill the "
                 'dragon without seeing it.',
        'ficha': ['&copy; <b>TSR 1988-1991</b>',
                  '<b>U.S. Gold</b> and <b>SSI</b>',
                  'presented by <b>Pony Canyon</b>',
                  '<b>MSX2</b>, <b>512 KB</b> and battery RAM',
                  'Dump <b>ead69958...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours. Where we changed something to show it, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is, the controls and how you lose',
   'qu&eacute; es, los controles y c&oacute;mo se pierde'),
  ('THE-HEROES.html',
   'LOS-HEROES.html',
   'The heroes',
   'Los h&eacute;roes',
   'all eight, and what each is good for',
   'los ocho, y para qu&eacute; sirve cada uno'),
  ('THE-MONSTERS.html',
   'LOS-MONSTRUOS.html',
   'The monsters',
   'Los monstruos',
   'the eleven kinds, with their numbers',
   'las once clases, con sus n&uacute;meros'),
  ('SPELLS-AND-OBJECTS.html',
   'CONJUROS-Y-OBJETOS.html',
   'Spells and objects',
   'Conjuros y objetos',
   'what each does, and what does nothing',
   'lo que hace cada uno, y lo que no hace nada'),
  ('THE-MAP.html', 'EL-MAPA.html', 'The map', 'El mapa', 'the three levels, whole', 'los tres niveles, enteros'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'won in 8 minutes 45 seconds',
   'ganado en 8 minutos y 45 segundos'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the screens, the portraits and every drawing',
   'las pantallas, los retratos y todos los dibujos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'eight tunes twice over, and 25 noises',
   'ocho m&uacute;sicas por dos, y 25 ruidos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'in English and in Japanese',
   'en ingl&eacute;s y en japon&eacute;s, traducidos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   "the authors' menu and the dragon you need not see",
   'el men&uacute; de los autores y el drag&oacute;n que no hace falta ver')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the figures, who made it and the other copies',
   'las cifras, qui&eacute;n lo hizo y las otras copias')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_portada.png'
