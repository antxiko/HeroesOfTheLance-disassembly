"""Los nombres de lo que se sabe de la RAM del juego y de los parametros de las rutinas. Lo usa tools/anota.py. Cada
nombre sale de leer el codigo que lo escribe y lo lee; las rutinas estan en src/<modulo>.mano."""

VARIABLES = {
    0xD1C0: "1: hay un FM-PAC", 0xD1C1: "su ranura, para CALSLT", 0xD1C2: "su ranura", 0xD1C3: "el efecto pedido", 0xD1C4: "por que paso va el agua de la cascada",
    0xD1C5: "el efecto que suena; 0, ninguno", 0xD1C6: "cuadros que le quedan a la nota", 0xD1C7: "por donde va la partitura del efecto", 0xD1C9: "1: con ruido",
    0xD1CA: "las tres voces de la musica en el PSG, 13 bytes cada una", 0xD1F1: "vueltas que le quedan a la musica; 0xFF, sin fin", 0xD1F2: "donde empieza la musica",
    0xD1F4: "por que voz va", 0xD1F6: "la voz que se atiende", 0xD1F8: "la nota", 0xD1F9: "voces atendidas en este cuadro", 0xD1FA: "el canal", 0xD1FB: "el registro del PSG",
    0xD1FC: "a cero al empezar un efecto", 0xD1FD: "el tono del efecto", 0xD1FE: "el volumen del efecto", 0xD1FF: "lo que resbala el tono en cada cuadro",
    0xD200: "por donde va el reparto de memoria, de 0xEE00 para abajo", 0xD202: "opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo", 0xD203: "1: sin sonido",
    0xD204: "la musica que toca", 0xD205: "que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000", 0xD206: "la pagina puesta en 0x4000", 0xD207: "la pagina puesta en 0x8000",
    0xD208: "la ranura de la RAM de 0000", 0xD209: "la de la RAM de 4000", 0xD20A: "la de la RAM de 8000", 0xD20B: "la del cartucho", 0xD20D: "un hueco para apuntar: la VRAM, una ficha",
    0xD20E: "el resto de la direccion de VRAM", 0xD210: "el puerto del VDP para leer datos", 0xD211: "el puerto del VDP para escribir... y leer el estado", 0xD212: "la paleta a la que se va",
    0xD213: "su segundo byte", 0xD232: "la paleta de ahora", 0xD233: "su segundo byte", 0xD252: "1: ha pasado un cuadro",
    0xD253: "las banderas de la puerta por la que se entra", 0xD254: "la sala", 0xD255: "su ancho, en trozos de 12 puntos", 0xD256: "su lista de decorado", 0xD258: "su lista de simas",
    0xD25A: "su lista de puertas", 0xD25C: "su ultima lista", 0xD25E: "su brujula", 0xD25F: "la brujula de la sala de antes", 0xD260: "la puerta de arriba a tiro: sala; 0xFF, no hay",
    0xD261: "sus banderas", 0xD262: "donde se llega", 0xD263: "la puerta de abajo a tiro: sala; 0xFF, no hay", 0xD264: "sus banderas", 0xD265: "donde se llega",
    0xD266: "la camara: la primera casilla que se ve", 0xD267: "la casilla a la que se llega", 0xD268: "la casilla del heroe, en la pantalla", 0xD26A: "la tabla de piezas de decorado",
    0xD26C: "flechas de la brujula encendidas", 0xD26E: "por debajo de esta tirada no hay encuentro", 0xD26F: "bufer de 16 bytes: ordenes del VDP y musica", 0xD273: "bufer de las listas de la sala",
    0xD277: "bufer grande", 0xD27B: "bufer de una linea", 0xD27F: "la lista de lo que hay que pintar", 0xD283: "los 102 monstruos: vida, casilla, estado y cuenta",
    0xD287: "los once que se mueven: cinco bytes cada uno", 0xD28B: "los objetos: siete bytes cada uno", 0xD28F: "0: cambiar de pagina; 1: la pagina que se pinta",
    0xD290: "lo que hace cada heroe al disparar: ocho jp", 0xD291: "a donde salta Goldmoon al disparar", 0xD294: "a donde salta Sturm", 0xD297: "a donde salta Caramon", 0xD2A3: "a donde salta Riverwind",
    0xD2A8: "la animacion del disparo de cada heroe", 0xD2AA: "la de Sturm", 0xD2AC: "la de Caramon", 0xD2B4: "la de Riverwind", 0xD2B8: "las clases de objeto: que es, quien lo usa y cuantos usos",
    0xD2B9: "quien lo puede usar", 0xD36C: "como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido", 0xD36F: "como esta Raistlin", 0xD372: "como esta Riverwind", 0xD374: "el orden nuevo",
    0xD37C: "el heroe que va delante, y detras los demas", 0xD37D: "el segundo", 0xD37E: "el tercero", 0xD37F: "el cuarto", 0xD383: "el ultimo", 0xD384: "las fichas de los heroes: 30 bytes cada una",
    0xD39C: "los puntos de golpe del primero, en decimas", 0xD39E: "los que puede tener", 0xD474: "lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado",
    0xD475: "las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar", 0xD476: "ancho del dibujo del heroe", 0xD477: "su alto",
    0xD478: "que golpe; bit 7, en marcha", 0xD479: "por donde va el salto", 0xD47B: "bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra", 0xD47C: "bit 7: la marca del golpe; el resto, su cuenta",
    0xD47D: "el dibujo del golpe", 0xD47E: "la casilla del golpe", 0xD47F: "su altura", 0xD480: "pasos que sigue aturdido", 0xD481: "bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta",
    0xD483: "lo que lleva puesto cada heroe: su ficha", 0xD489: "lo que tiene puesto Raistlin", 0xD48B: "lo que tiene puesto Tanis", 0xD48D: "lo que tiene puesto Tasslehoff", 0xD48F: "lo que tiene puesto Riverwind",
    0xD499: "la clase de lo de Raistlin", 0xD49B: "la clase de lo de Tanis", 0xD49D: "la clase de lo de Tasslehoff", 0xD49F: "la clase de lo de Riverwind",
    0xD4A3: "cargas del baculo de Magius", 0xD4A4: "lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita", 0xD4A5: "cargas del baculo azul", 0xD4A6: "las que puede tener",
    0xD4A7: "quien tiene el baculo azul para lanzarlo, en la guarida", 0xD4A8: "1: el baculo ya esta lanzado", 0xD4AA: "el primer objeto del conjuro del baculo", 0xD4AB: "el segundo",
    0xD4AC: "el primer objeto del conjuro", 0xD4AD: "el segundo", 0xD4AE: "a donde se salta al dar", 0xD4B0: "la rutina del conjuro de Raistlin", 0xD4B2: "la rutina del conjuro del baculo",
    0xD4B6: "el que acaba de morir", 0xD4B7: "casillas por delante a la derecha", 0xD4B8: "a la izquierda", 0xD4B9: "a que altura sale", 0xD4BA: "lo que sube o baja", 0xD4BB: "lo que quita como poco",
    0xD4C0: "el dibujo del heroe", 0xD4C1: "la casilla del heroe", 0xD4C2: "su linea", 0xD4C6: "muertos de cada clase", 0xD4C7: "los Baaz muertos", 0xD4D2: "la experiencia de cada heroe",
    0xD4E2: "pasos entre disparos", 0xD4E3: "la columna del recuadro", 0xD4E4: "su fila", 0xD4E5: "la columna de antes", 0xD4E6: "la fila de antes", 0xD4E7: "el puesto elegido", 0xD4E8: "el de antes",
    0xD4E9: "el primero elegido; 0xFF, ninguno", 0xD4EA: "columna del recuadro, en puntos", 0xD4EB: "su linea", 0xD4EC: "como esta el elegido", 0xD4ED: "1: conjuro de Raistlin al cerrar el menu",
    0xD4EE: "1: conjuro del baculo al cerrar el menu", 0xD4EF: "1: revisar los muertos al cerrar el menu", 0xD4F0: "lo que se puede coger", 0xD50B: "los conjuros de Raistlin", 0xD53D: "los del baculo",
    0xD543: "quita del menu un conjuro, sin Goldmoon", 0xD54F: "quita otro", 0xD555: "quita otro", 0xD55B: "quita otro", 0xD567: "quita otro", 0xD575: "que monstruo se mira", 0xD576: "su clase",
    0xD577: "ficha: el ataque y por donde va", 0xD578: "ficha: a que distancia del heroe; bit 7, a su izquierda", 0xD579: "ficha: el dibujo", 0xD57A: "ficha: donde estan sus datos", 0xD57C: "su vida",
    0xD57D: "su casilla", 0xD57E: "su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm", 0xD57F: "lo que le queda al conjuro",
    0xD580: "la casilla del golpe", 0xD581: "su altura", 0xD582: "el aliento del dragon", 0xD584: "pasos de `Deflect dragon breath`", 0xD585: "lo que queda para el final", 0xD586: "1: Khisanth ha muerto",
    0xD587: "el monstruo de paso: clase, sala y casilla", 0xD58A: "su final de lista", 0xD58B: "que objeto se mira", 0xD58C: "la clase; bit 6, a la izquierda; bit 7, a la vista", 0xD58E: "su sala", 0xD58F: "su casilla o su dueño",
    0xD590: "su altura", 0xD591: "su dibujo", 0xD592: "sus banderas", 0xD593: "nubes de los Bozak que revientan", 0xD594: "la primera", 0xD595: "la segunda", 0xD596: "la tercera", 0xD597: "su casilla",
    0xD598: "la de la segunda", 0xD599: "la de la tercera", 0xD59A: "el destello elegido", 0xD59B: "lo que le queda al primero", 0xD59C: "lo que le queda al segundo", 0xD59F: "lo que sube o baja cada proyectil",
    0xD5A0: "la casilla donde cae", 0xD5E7: "lo que quita cada proyectil", 0xD5E8: "lo que corre y a donde llega", 0xD62F: "como esta cada trampa", 0xD643: "la piedra de las trampas", 0xD650: "las cuatro de los derrumbes",
    0xD686: "que trampa cae", 0xD690: "la casilla de la trampa", 0xD691: "los derrumbes del final", 0xD693: "sus casillas", 0xD6A1: "a donde van", 0xD6A2: "la cuenta de las rocas", 0xD6A3: "cambia los pinchos cada dos pasos",
    0xD6A4: "la lista del menu", 0xD6A6: "cuantas lineas tiene", 0xD6A7: "la linea elegida", 0xD6A8: "la elegida antes", 0xD6A9: "cuantos dibujos hay en la lista", 0xD6AA: "por donde va esa lista",
    0xD6AC: "columna, en bytes", 0xD6AD: "la linea; y en el byte siguiente, la pagina", 0xD6AE: "la pagina", 0xD6AF: "la linea del texto", 0xD6B0: "la columna del texto", 0xD6B1: "la columna del margen", 0xD6B2: "el color del texto",
    0xD6B3: "por donde va la ventana", 0xD6B4: "y su parte alta", 0xD6B5: "donde acaba lo comprimido", 0xD6B6: "y su parte alta", 0xD6B7: "cuantos repite", 0xD6B8: "de cuantos es el grupo", 0xD6B9: "los que faltan del grupo",
    0xD6BA: "la semilla del azar", 0xD6BB: "cuadros que faltan", 0xD6BC: "el numero a pintar, de 32 bits", 0xD6BE: "su parte alta", 0xD6C0: "sus seis cifras", 0xD6C8: "los puntos, de 32 bits", 0xD6CA: "su parte alta",
    0xD6CC: "los del grupo vivo", 0xD6CE: "su parte alta", 0xD6D0: "la experiencia del heroe", 0xD6D2: "lo que valen sus objetos", 0xD6D4: "la linea del nombre nuevo", 0xD6D5: "donde va el nombre nuevo", 0xD6D7: "que caracteristica pregunta",
    0xD6D8: "de que heroe", 0xD6D9: "1: ya se ha pasado la tabla del principio", 0xD6DA: "1: ya ha salido una cifra", 0xD6DB: "1: total resaltado", 0xD6DC: "1: ha cambiado algo de sitio", 0xD6DD: "la tabla de records", 0xD6FB: "sus nombres",
    0xF37E: "la pila que dejo la BIOS", 0xF3DB: "sin chasquido de teclas", 0xF3E0: "copia de R#1", 0xF3E4: "copia de R#5", 0xF3E5: "copia de R#6", 0xFAF5: "la pagina que se ve", 0xFAF6: "la pagina en la que se pinta",
    0xF920: "la letra japonesa de la BIOS", 0xFCC1: "la ranura de la BIOS", 0xFCC5: "las subranuras puestas", 0xFFE7: "copia de R#8", 0xFFE8: "copia de R#9", 0xFFEA: "copia de R#11", 0xFFFF: "las subranuras de la ranura de la pagina 3",
}
VARIABLES[0xD210] = "el puerto del VDP, el de leer"
VARIABLES[0xD211] = "el puerto del VDP, el de escribir"
VARIABLES[0xFCC4] = "si la ranura 3 tiene subranuras"

# (ix+n) e (iy+n): modulo, desde, hasta, campos de ix, campos de iy
_OBJ = {0: "la clase", 1: "que objeto es", 2: "la sala", 3: "la casilla o el dueño", 4: "la altura", 5: "el dibujo", 6: "las banderas"}
_MON = {0: "la vida", 1: "la casilla", 2: "el estado", 3: "la cuenta"}
_HER = {0: "los puntos de golpe", 1: "y su parte alta", 2: "los que puede tener", 3: "y su parte alta", 0x18: "los puntos de golpe", 0x19: "y su parte alta", 0x1A: "los que puede tener", 0x1B: "y su parte alta"}
_CON = {0: "1: quitado del menu", 1: "1: se hace al momento", 2: "su nombre", 3: "", 4: "su rutina", 5: ""}
_PIE = {0: "su objeto", 1: "", 2: "la casilla", 3: "la altura", 4: "lo que se mueve", 5: "lo que cae", 6: "1: es de las que dejan cascotes", 7: "lo que quita", 8: "el ultimo dibujo", 9: "lo ancha que es", 0x0A: "lo alta que es", 0x0C: "el primer dibujo",
        0x0E: "la segunda", 0x0F: "la casilla de la segunda", 0x10: "su altura", 0x1B: "la tercera", 0x1C: "la casilla de la tercera", 0x1D: "su altura", 0x28: "la cuarta", 0x29: "la casilla de la cuarta", 0x2A: "su altura"}
_TRA = {0: "que trampa", 1: "la sala", 2: "la columna"}
_REC = {0x18: "los puntos del ultimo de la tabla", 0x19: "", 0x1A: "su parte alta", 0x1B: "", 0x1C: "que nombre es el suyo", 0x1D: ""}
_PUN = {0: "los puntos", 1: "", 2: "su parte alta", 3: "", 4: "que nombre", 5: "", 6: "los del siguiente", 7: "", 8: "su parte alta", 9: "", 10: "su nombre", 11: ""}
RANGOS = [
    ("b00", 0x555A, 0x5594, None, _MON), ("b00", 0x55C4, 0x55F6, {0: "la clase", 1: "la sala", 2: "la casilla"}, _MON), ("b00", 0x559C, 0x55B8, {0: "la clase", 1: "la sala"}, None),
    ("b00", 0x57BE, 0x5822, _OBJ, {0: "la casilla donde cae"}), ("b00", 0x5827, 0x587B, _OBJ, None), ("b00", 0x5AC3, 0x5AF1, _OBJ, None), ("b00", 0x5EA9, 0x5EDC, {0: "donde empieza la sima", 1: "donde acaba"}, None),
    ("b01", 0x74CA, 0x7515, _MON, None), ("b01", 0x75B2, 0x7671, _OBJ, None), ("b01", 0x7671, 0x7737, None, _OBJ), ("b01", 0x7737, 0x7900, _TRA, _PIE), ("b01", 0x7900, 0x7A33, _OBJ, _PIE), ("b01", 0x7A33, 0x7BE3, None, _MON),
    ("b01", 0x7CAF, 0x7D63, _OBJ, None), ("b01", 0x7D63, 0x7E36, _HER, None), ("b01", 0x7E36, 0x7ECB, _OBJ, None), ("b02", 0x4304, 0x4323, _HER, None),
    ("b3E", 0x8556, 0x85B6, _CON, _OBJ), ("b3E", 0x8646, 0x8780, None, _OBJ), ("b3E", 0x886F, 0x8973, _CON, None), ("b3E", 0x89AF, 0x89E2, _HER, None), ("b3E", 0x89E2, 0x8A7C, _TRA, None), ("b3E", 0x8AA6, 0x8B84, _HER, None),
    ("b3E", 0x8BDF, 0x8E0F, _OBJ, None), ("b3E", 0x8E0F, 0x8E3A, None, _MON), ("b3E", 0x8E3A, 0x8EE8, _OBJ, None), ("b3E", 0x8F1A, 0x8F5D, None, _HER), ("b3E", 0x8F5D, 0x9606, _OBJ, None),
    ("b2F", 0xB279, 0xB366, _REC, None), ("b2F", 0xB366, 0xB3B9, _OBJ, None), ("b2F", 0xB3B9, 0xB40B, _MON, None), ("b2F", 0xB528, 0xB630, _PUN, None), ("b2F", 0xAE16, 0xAEB0, {0: "la que se quiere"}, {0: "la de ahora"}),
    ("b2F", 0xADCC, 0xADE6, {0: "donde esta la paleta", 1: ""}, None), ("b2F", 0xB40B, 0xB4E9, {0: "la potencia de diez", 1: "", 2: "", 3: ""}, {0: "la cifra"}),
]

BIOS = {0x000C: "RDSLT: lee de otra ranura", 0x0014: "WRSLT: escribe en otra ranura", 0x001C: "CALSLT: llama a otra ranura", 0x005F: "CHGMOD: cambia de SCREEN"}
PARAMS_BIOS = {0x005F: (("a", "SCREEN %d"),)}
PARAMS = {"pon_efecto": (("a", "el efecto %d"),), "azar": (("a", "de 0 a eso menos uno: %d"),), "abre_pantalla": (("a", "la pantalla %d"),), "pinta_cuadro": (("a", "el dibujo rectangular %d"),),
          "espera_cuadros": (("a", "%d cuadros"),), "pon_musica": (("a", "la musica %d"), ("b", "vueltas: %d (255, sin fin)")), "musica_de_sala": (("a", "la musica de la fase %d"),),
          "busca_libre": (("a", "el objeto 0x%02X"),), "carga_paleta": (("a", "la paleta %d"),), "aparece": (("a", "%d cuadros por paso"),), "desaparece": (("a", "%d cuadros por paso"),), "fila_teclado": (("a", "la fila %d"),),
          "pon_en_4000": (("a", "la pagina 0x%02X"),), "pon_en_8000": (("a", "la pagina 0x%02X"),), "gasta_magia": (("a", "%d cargas"),), "gasta_cargas": (("a", "%d cargas"),)}

_REG = "R#%d"
_MODISMOS = [
    ([r"exx", r"push hl", r"push de", r"ld de,0([0-9a-f]{4})h", r"ld hl,0([0-9a-f]{4})h", r"exx", r"call (?:lejos|0c039h)", r"exx", r"pop de", r"pop hl", r"exx"],
     ["llamada a otra pagina, sin tocar los registros", "guarda los de repuesto", "", "la pagina de 0x4000 y la de 0x8000", "", "", "", "los de repuesto, como estaban", "", "", ""]),
    ([r"ld a,080h", r"add a,d", r"out \(c\),a"], ["el bit 7 dice que es un registro", "D es el numero", "escrito el registro del VDP"]),
    ([r"ld a,08eh", r"out \(c\),a", r"out \(c\),b", r"out \(c\),l", r"dec c"], ["R#14: los tres bits altos de la direccion", "", "la direccion de VRAM, por abajo", "por arriba, con el bit de escribir", "y al puerto de los datos"]),
    ([r"add hl,hl", r"srl l", r"sla b", r"srl l", r"rr b"], ["la linea, por 128 bytes", "", "la columna", "", "sumadas sin sumar"]),
    ([r"add hl,hl", r"add hl,hl", r"add hl,hl", r"or a", r"sbc hl,de"], ["", "", "por ocho", "", "menos uno: siete bytes por ficha"]),
    ([r"add hl,hl", r"add hl,hl", r"add hl,hl", r"add hl,hl", r"or a", r"sbc hl,(de|bc)"], ["", "", "", "por 32", "", "menos dos: 30 bytes por ficha"]),
    ([r"dec de", r"ld \(hl\),d", r"dec hl", r"ld \(hl\),e", r"ld a,e", r"or d"], ["un uso menos", "", "", "", "se ha acabado?", ""]),
    ([r"ld a,\(0d210h\)", r"inc a", r"ld c,a"], ["", "el puerto de los registros", ""]),
    ([r"ld a,\(0d211h\)", r"inc a", r"ld c,a"], ["", "el puerto del estado", ""]),
    ([r"ld e,h", r"sla h", r"rla", r"sla h", r"rla", r"ld d,a"], ["parte la direccion de VRAM en 3, 6 y 8 bits", "", "", "", "", "D, los tres altos"]),
    ([r"call .*", r"ld hl,.*", r"call c8c2"], ["", "", ""]),
    ([r"cp 0ffh", r"jp nz,.*"], ["0xFF: el final o nada", ""]),
    ([r"cp 0ffh", r"jr z,.*"], ["0xFF: el final o nada", ""]),
    ([r"cp 0ffh", r"jp z,.*"], ["0xFF: el final o nada", ""]),
    ([r"cp 0ffh", r"ret z"], ["0xFF: el final o nada", ""]),
    ([r"inc hl", r"ld d,\(hl\)", r"ex de,hl"], ["", "", "la palabra que habia en la tabla"]),
    ([r"ld a,e", r"and 03fh", r"ld b,l", r"ld l,a", r"ld h,d", r"ld a,l", r"or 040h", r"ld l,a"], ["", "los seis del medio", "B, los ocho de abajo", "", "H, los tres altos", "", "el bit de escribir", ""]),
    ([r"out \(c\),h", r"ld a,08eh", r"out \(c\),a"], ["los tres bits altos de la direccion...", "", "...a R#14"]),
    ([r"and 03fh", r"ld l,a"], ["los seis del medio", ""]),
    ([r"or 040h", r"ld l,a"], ["el bit de escribir", ""]),
    ([r"and 002h", r"rrca", r"inc a"], ["", "", "la pagina 1 o la 2"]),
    ([r"ld hl,\(0d200h\)", r"ld de,.*", r"or a", r"sbc hl,de", r"ld \(0d200h\),hl", r"ld .*", r"ex de,hl", r"ld .*"], ["", "", "", "por debajo de lo ya repartido", "", "", "", "y cuanto mide"]),
    ([r"dec de", r"ld \(hl\),d", r"dec hl"], ["uno menos", "", ""]),
    ([r"ld e,l", r"ld d,h", r"inc de"], ["", "", "el byte siguiente: el truco del LDIR"]),
    ([r"ld a,\(0d28fh\)", r"or 001h"], ["", "que la interrupcion cambie de pagina"]),
    ([r"xor 002h", r"ld .*"], ["la otra pagina", ""]),
    ([r"xor 003h", r"ld .*"], ["1 por 2, y al reves", ""]),
    ([r"ld a,d", r"or e"], ["es cero?", ""]), ([r"ld a,e", r"or d"], ["es cero?", ""]), ([r"ld a,h", r"or l"], ["es cero?", ""]), ([r"ld a,b", r"or c"], ["quedan?", ""]),
    ([r"ld a,l", r"or h"], ["es cero?", ""]), ([r"and \(ix\+001h\)", r"cp 0ffh"], ["los dos a 0xFF: libre", ""]),
    ([r"push hl", r"pop i[xy]"], ["", "su ficha"]), ([r"push i[xy]", r"pop hl"], ["", ""]), ([r"push de", r"pop i[xy]"], ["", "su ficha"]),
    ([r"add a,a", r"add a,a", r"add a,e"], ["", "", "por cinco"]),
    ([r"add a,a", r"ld e,a", r"ld d,000h"], ["dos bytes por entrada", "", ""]),
    ([r"add a,a", r"add a,e"], ["", "por tres"]),
    ([r"and 04", r"jp z,.*"], ["ESC?", ""]),
    ([r"ld a,l", r"sla a", r"ld \(06000h\),a"], ["la pagina que habia", "dos bancos por pagina", "de vuelta a 0x4000"]),
]
MODISMOS = [list(zip(a, b)) for a, b in _MODISMOS]

# ---------------------------------------------------------------- lo que quiere decir cada valor
_HEROES = ["Goldmoon", "Sturm", "Caramon", "Raistlin", "Tanis", "Tasslehoff", "Riverwind", "Flint"]
_CLASES = {1: "Baaz", 2: "Bozak", 3: "Troll", 4: "Wraith", 5: "Spectral minion", 6: "Large Aghar", 7: "Aghar", 8: "Men", 9: "Giant spider", 10: "Hatchling", 11: "Khisanth", 12: "el final: once clases"}
_H = dict(enumerate(_HEROES))
VALORES = {
    0xD37C: _H, 0xD4B6: _H, 0xD576: _CLASES, 0xD4A7: {0: "Goldmoon", 1: "Sturm", 2: "Caramon", 6: "Riverwind", 0xFF: "nadie"},
    0xD474: {0: "quieto", 1: "anda", 2: "corre", 3: "salta", 4: "cae", 5: "dispara", 6: "pega", 7: "agachado"},
    0xD254: {0x28: "la guarida de Khisanth", 0x35: "la sala de los pinchos", 0x18: "la sala 0x18, la de las rocas", 0x09: "la sala 9, la de la cascada", 0x0C: "la sala 0x0C, la de las gotas", 1: "la primera sala"},
    0xD4C0: {0x16: "de pie", 0x24: "aturdido", 0x25: "cayendo", 0x26: "de espaldas", 0x27: "de frente", 0x15: "agachado", 0xFF: "no se le ve", 7: "el ultimo de andar"},
    0xD58B: {0: "el baculo de Magius", 0x5F: "el baculo azul", 0x64: "el baculo azul, contado desde 5", 0x66: "el objeto 0x61, una flecha, contado desde 5", 0x67: "el hacha de Flint", 0x90: "hasta el ultimo", 2: "el arma de Goldmoon", 3: "la honda de Tasslehoff", 4: "la vara de Tasslehoff", 5: "la espada de Sturm", 0x53: "los objetos se acaban aqui", 0x52: "los Discos de Mishakal", 0x13: "el objeto que vale 5.000"},
    0xD4A4: {0: "un conjuro", 1: "un pergamino de misiles", 2: "otro pergamino o la varita"}, 0xD575: {0x65: "el de paso", 0: "desde el primero"}, 0xD586: {0: "Khisanth vive", 1: "Khisanth ha muerto"},
    0xD36F: {0: "vivo"}, 0xD372: {0: "vivo"}, 0xD4E9: {0xFF: "todavia ninguno"}, 0xD584: {0: "sin escudo"}, 0xD4A8: {0: "lo tiene en la mano"}, 0xD1C5: {0: "ninguno"}, 0xD1C0: {0: "no hay FM-PAC"},
    0xD205: {0xF9: "fuera la RAM", 0xFE: "la BIOS", 1: "RAM en 0000", 6: "RAM en 4000 y 8000"}, 0xD6B2: {0: "negro", 7: "verde", 9: "el del fondo del pergamino", 0x0E: "blanco", 0x0F: "blanco", 3: "gris", 0x0B: "rojo"},
    0xD260: {0xFF: "no hay puerta arriba"}, 0xD263: {0xFF: "no hay puerta abajo"},
}
# Los bits de cada variable, para `and` y `bit`
BITS = {
    0xD475: {0x01: "arriba", 0x02: "derecha", 0x04: "abajo", 0x08: "izquierda", 0x10: "el disparo", 0x20: "mira a la izquierda", 0x40: "acaba de empezar", 0x0A: "a un lado", 0x0F: "las direcciones", 0x1F: "direcciones y disparo",
             0xE0: "sin las teclas: a donde mira", 0xDF: "que mire a la derecha", 0x2A: "a donde mira y a donde aprieta", 0xF0: "sin las direcciones"},
    0xD57E: {0x07: "parado?", 0x10: "ya esta cerca", 0x20: "recula", 0x40: "golpeado", 0x47: "parado o golpeado", 0x80: "en marcha", 0xF8: "ya no esta parado", 0xDF: "deja de recular", 0xEF: "ya no esta cerca", 0xBF: "se acabo el golpe"},
    0xD578: {0x7F: "la distancia, sin el lado", 0x80: "a la izquierda del heroe"}, 0xD577: {0x1F: "por donde va", 0x60: "cual de los tres", 0x80: "en pleno ataque", 0xE0: "desde el principio", 0x7F: "acaba el ataque"},
    0xD58C: {0x07: "la clase", 0x40: "a la izquierda", 0x80: "ya se ha visto", 0x7F: "deja de verse"}, 0xD592: {0x20: "escondido", 0x0F: "cuantos dibujos"},
    0xD47B: {0x20: "hay pelea?", 0x40: "golpe sin contar", 0x80: "la piedra ya le dio", 0xBF: "contado", 0xCF: "ni pelea ni golpe"}, 0xD47C: {0x80: "hay marca?", 0x7F: "su cuenta"},
    0xD478: {0x7F: "cual", 0x80: "en marcha", 0x03: "cual de los tres"}, 0xD480: {0x0F: "aturdido?", 0xF0: "y la espera de despues"}, 0xD481: {0x40: "en un pasadizo", 0x80: "sale de un pasadizo", 0x3F: "que dibujo del humo"},
    0xD202: {1: "inmortal?", 2: "en japones?", 8: "con titulo?", 4: "con sonido?", 7: "las tres opciones", 0xFB: "sin sonido"}, 0xD28F: {1: "queda cambio de pagina por hacer?", 2: "la pagina que se pinta"},
    0xD205: {1: "RAM en 0000?", 6: "RAM en 4000 y 8000?"}, 0xD253: {0x40: "pasadizo magico", 0x20: "la cascada", 0x10: "un agujero", 0x08: "la guarida", 0xDF: "sin la cascada"}, 0xD26C: {1: "la de delante", 2: "la de detras", 0xFE: "la de delante, apagada", 0xFD: "la de detras, apagada"},
    0xD582: {0x7F: "que dibujo", 0x80: "echa el aliento?"}, 0xD593: {0x80: "la primera", 0x40: "la segunda", 0x20: "la tercera"},
}
# Donde un registro lleva siempre lo mismo: modulo, desde, hasta, registro, variable
REGISTROS = [("b00", 0x5F1B, 0x6000, "e", 0xD475), ("b01", 0x6000, 0x64CC, "e", 0xD475), ("b01", 0x691E, 0x6941, "e", 0xD475), ("b01", 0x6548, 0x66BF, "b", 0xD576)]
# Los punteros de la RAM a los que se suma un desplazamiento: ancho de la ficha y sus campos
FICHAS = {0xD28B: (7, _OBJ, "objeto"), 0xD283: (4, _MON, "monstruo"), 0xD287: (5, {0: "el ataque", 1: "la distancia", 2: "el dibujo", 3: "su ficha", 4: "su ficha"}, "sitio")}

# Lo que vale una variable despues de un `and`
VALORES_DE = {
    (0xD57E, 0x07): {0: "despierto", 1: "con Web", 2: "dormido", 3: "por la pocion roja", 4: "acaba de morir", 5: "muerto", 6: "hechizado"},
    (0xD58C, 0x07): {1: "sin usar", 2: "volando", 4: "en el suelo", 5: "cayendo o brillando"},
    (0xD475, 0x0F): {1: "solo arriba", 2: "solo a la derecha", 3: "arriba y a la derecha", 4: "solo abajo", 6: "abajo y a la derecha", 8: "solo a la izquierda", 9: "arriba y a la izquierda", 0x0C: "abajo y a la izquierda"},
    (0xD475, 0x1F): {2: "solo a la derecha", 3: "corre a la derecha", 8: "solo a la izquierda", 9: "corre a la izquierda", 0x14: "abajo y disparo"},
    (0xD475, 0x0A): {2: "a la derecha", 8: "a la izquierda"}, (0xD474, 0x07): {0: "quieto", 1: "anda"}, (0xD481, 0x3F): {4: "se acabo el humo"},
    (0xD478, 0x7F): {0: "se prepara", 1: "apunta", 2: "suelta", 3: "recoge"}, (0xD475, 0x2A): {2: "mira a la derecha y aprieta a la derecha", 0x28: "mira a la izquierda y aprieta a la izquierda"},
    (0xD582, 0x7F): {0: "el primero", 1: "el segundo", 2: "el tercero", 3: "el cuarto"},
}
# Tablas que se leen con la clase, que empieza en 1, o por su segunda columna: la direccion que se carga no es la del principio
ALIAS = {0xA177: "el ancho de cada clase", 0xA178: "el alto de cada clase", 0xA190: "el alto de cada dibujo de objeto", 0xA777: "la tirada del golpe de cada heroe", 0xA7A4: "lo que quita cada clase", 0xA76A: "la punteria de cada clase",
         0x9C24: "la ficha del objeto: su dibujo de fabrica", 0x9C26: "la ficha del objeto: su nombre", 0xD5E7: "lo que quita cada proyectil", 0xD59F: "lo que sube o baja cada proyectil", 0xA4A3: "el golpe mas alto que le da a cada clase",
         0xA4AF: "lo que dura el conjuro en cada clase", 0xA4BB: "cuando hiere cada clase al que tiene a tiro", 0xA4F7: "el ruido de cada clase", 0xA50F: "a que distancia ataca cada clase", 0xA503: "el dibujo del golpeado", 0xA4DF: "cuando hiere cada clase al que tiene encima", 0xA74E: "lo dificil que es cada clase",
         0x6000: "", 0x9A16: "los monstruos"}
MAPPER = {0x6000: "el banco de 0x4000", 0x6800: "el de 0x6000", 0x7000: "el de 0x8000", 0x7800: "el de 0xA000", 0x5FFE: "la marca de la partida", 0x5FFF: "la marca de los records", 0xCB55: "el operando del `add a,` de c000:CB54: en que pagina pinta",
          0xCB79: "el limite de abajo, en c000:CB78", 0xCC6F: "y en c000:CC6E", 0xC8FB: "el operando del `call` de c000:C8FA"}
_VOZ = {0: "por donde va la voz", 2: "donde empieza la voz", 4: "lo que le queda a la nota", 6: "el canal", 7: "el volumen de ahora", 8: "el volumen de la voz", 9: "por donde va la envolvente", 0x0B: "donde empieza la envolvente", 0x0D: "la voz siguiente"}
CAMPOS_SUMA = [("b2E", 0x8299, 0x84E3, _VOZ)]
PARAMS["divide"] = (("de", "entre %d"),)
PARAMS["apunta_dibujo"] = (("hl", "la lista de dibujos"),)
PARAMS["pantalla"] = (("a", "la pantalla %d"), ("de", "en la columna %d, linea %d"))
PARAMS["borra"] = (("e", "%d bytes"), ("c", "a %d"))
PARAMS["psg_pon"] = (("a", "el registro %d del PSG"), ("e", "%d"))
PARAMS["psg_registro"] = (("e", "%d"),)
PARAMS["pon_ranura"] = (("e", "la pagina %d"),)
PARAMS["cuadro_ram"] = PARAMS["cuadro_dos_paginas"] = (("a", "el dibujo rectangular 0x%02X"),)
PARAMS["linea_recuadro"] = (("bc", "largo %d; bit 0, de arriba abajo: %d"),)
PARAMS["pide_nombre"] = (("bc", "%d%d letras como mucho"),)
PARAMS["mete_byte"] = (("a", "el codigo 0x%02X"),)
PARAMS["cura_azar"] = (("bc", "%d decimas y una tirada de %d puntos"),)
PARAMS["resta_vida"] = (("e", "%d decimas"),)
PARAMS["junta_los"] = (("c", "los que estan como 0x%02X"),)
PARAMS["pinta_nube"] = ()
