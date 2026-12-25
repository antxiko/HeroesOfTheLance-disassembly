; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - lo que corre en RAM (banco 0, 44F9-552D, ejecutado en C000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0c000


; ======================================================================
; CODIGO 0xc000..0xc332  (818 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EN RAM: cambiar de pagina, la interrupcion, pintar salas, dibujos y letras, descomprimir y la RAM de pila =====
; ----------------------------------------------------------------------
r_lejos:
	jp lejos		;c000   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
r_texto_seguido:		; Escribe el texto cuyo numero hay en (HL), con su sitio
	jp texto		;c003   ; Escribe el texto cuyo numero hay en
r_dibujo:
	jp pinta_dibujo		;c006   ; Pinta un dibujo con transparencia
r_pantalla:
	jp pantalla		;c009   ; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
r_musica:
	jp pon_musica_ram		;c00c   ; Orden 2
r_espera_vdp:
	jp espera_vdp		;c00f   ; Espera a que el VDP acabe
r_efecto:
	jp pon_efecto_ram		;c012   ; Orden 3
r_calla:
	jp calla_ram		;c015   ; Orden 4
r_cuadro:
	jp cuadro_dos_paginas		;c018   ; Pinta el dibujo rectangular A en las dos paginas
r_musica_fase:
	jp musica_de_sala		;c01b   ; La musica de la fase A
r_texto:		; Escribe el texto cuyo numero hay en (HL), sin sitio
	jp texto_sin_sitio		;c01e   ; Como C8C2, pero sigue donde estaba
r_letra:
	jp letra_ram		;c021   ; Escribe la letra A
r_clase_monstruo:
	jp clase_monstruo		;c024   ; De que clase es el monstruo A de los 102
r_borra_letra:
	jp borra_letra		;c027   ; Borra el hueco de una letra
r_cuadro_aqui:
	jp cuadro_ram		;c02a   ; Pinta el dibujo rectangular A en la columna y linea de 0xD6AC
r_escribe:
	jp escribe		;c02d   ; Los dos primeros bytes
r_escribe_aqui:
	jp escribe_aqui		;c030   ; Letra a letra
r_copia_texto:
	jp copia_texto		;c033   ; Lo copia al bufer en lugar de escribirlo
r_records:
	jp records_ram		;c036   ; A = 0, guarda los records
lejos:		; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;c039
	ex af,af'			;c03a
	ld bc,(0d206h)		;c03b   ; la pagina puesta en 0x4000
	push bc			;c03f   ; las de antes, a la pila
	ld a,d			;c040   ; D, la pagina para 0x4000
	call pon_en_4000		;c041   ; La pagina de 16 KB A, en 0x4000
	ld a,e			;c044   ; E, la pagina para 0x8000
	call pon_en_8000		;c045   ; La pagina de 16 KB A, en 0x8000
	ld de,le_vuelta		;c048   ; aqui se vuelve
	push de			;c04b
	push hl			;c04c   ; y `ret` salta a la rutina, con sus registros de verdad
	exx			;c04d
	ex af,af'			;c04e
	ret			;c04f
le_vuelta:		; Pone las paginas que habia
	exx			;c050
	ex af,af'			;c051
	pop hl			;c052
	ld a,l			;c053   ; L era 0xD206 y H, 0xD207
	call pon_en_4000		;c054   ; La pagina de 16 KB A, en 0x4000
	ld a,h			;c057
	call pon_en_8000		;c058   ; La pagina de 16 KB A, en 0x8000
	exx			;c05b
	ex af,af'			;c05c
	ret			;c05d
pon_en_4000:		; La pagina de 16 KB A, en 0x4000: dos bancos seguidos
	di			;c05e
	push af			;c05f
	ld (0d206h),a		;c060   ; la pagina puesta en 0x4000
	sla a		;c063   ; pagina x 2: el primer banco de 8 KB
	ld (06000h),a		;c065   ; el banco de 0x4000
	inc a			;c068   ; y el segundo
	ld (06800h),a		;c069   ; el de 0x6000
	pop af			;c06c
	ei			;c06d
	ret			;c06e
pon_en_8000:		; La pagina de 16 KB A, en 0x8000
	di			;c06f
	push af			;c070
	ld (0d207h),a		;c071   ; la pagina puesta en 0x8000
	sla a		;c074
	ld (07000h),a		;c076   ; el de 0x8000
	inc a			;c079   ; el segundo banco
	ld (07800h),a		;c07a   ; el de 0xA000
	pop af			;c07d
	ei			;c07e
	ret			;c07f
pon_ranura:		; Pone la ranura A en la pagina E: ENASLT, pero propio
	ld d,a			;c080
	ld a,e			;c081
	cp 003h		;c082   ; solo las paginas 0, 1 y 2
	ret nc			;c084
	call mascara		;c085   ; Los dos bits de la pagina E y su mascara
	in a,(0a8h)		;c088   ; cambia los dos bits de esa pagina en el puerto de ranuras
	and b			;c08a
	or c			;c08b
	out (0a8h),a		;c08c
	ld a,d			;c08e   ; bit 7 de la ranura: tiene subranuras
	and 080h		;c08f   ; con subranuras?
	ret z			;c091
	rrc d		;c092   ; la subranura, a los bits 0 y 1
	rrc d		;c094
	call mascara		;c096   ; Los dos bits de la pagina E y su mascara
	ld a,(0ffffh)		;c099   ; el registro de subranuras se lee al reves
	xor 0ffh		;c09c
	and b			;c09e
	or c			;c09f   ; y las de las demas paginas, como estaban
	ld (0ffffh),a		;c0a0   ; las subranuras de la ranura de la pagina 3
	ret			;c0a3
mascara:		; Los dos bits de la pagina E y su mascara
	ld a,d			;c0a4
	and 003h		;c0a5   ; la ranura
	ld c,a			;c0a7
	ld a,e			;c0a8
	ld b,0fch		;c0a9   ; mascara de dos bits
L_C0AB:
	or a			;c0ab   ; por cada pagina, dos bits mas arriba
	ret z			;c0ac
	sla c		;c0ad
	sla c		;c0af
	rlc b		;c0b1
	rlc b		;c0b3
	dec a			;c0b5
	jr L_C0AB		;c0b6   ; a: por cada pagina, dos bits mas arriba
ram_dentro:		; RAM en 0x4000-0xBFFF, en lugar del cartucho
	push de			;c0b8   ; guarda los registros que va a usar
	push bc			;c0b9
	push af			;c0ba
	ld a,(0d205h)		;c0bb   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	or 006h		;c0be
	ld (0d205h),a		;c0c0   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	di			;c0c3
	ld a,(0d209h)		;c0c4   ; la de la RAM de 4000
	ld e,001h		;c0c7   ; la pagina 1
	call pon_ranura		;c0c9   ; Pone la ranura A en la pagina E
	ld a,(0d20ah)		;c0cc   ; la de la RAM de 8000
	ld e,002h		;c0cf   ; la pagina 2
	call pon_ranura		;c0d1   ; Pone la ranura A en la pagina E
	ei			;c0d4
	pop af			;c0d5   ; y los deja como estaban
	pop bc			;c0d6
	pop de			;c0d7
	ret			;c0d8
ram_fuera:		; Vuelve el cartucho a 0x4000-0xBFFF
	push de			;c0d9   ; guarda los registros que va a usar
	push bc			;c0da
	push af			;c0db
	ld a,(0d205h)		;c0dc   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	and 0f9h		;c0df
	ld (0d205h),a		;c0e1   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	di			;c0e4
	ld a,(0d20bh)		;c0e5   ; la del cartucho
	ld e,001h		;c0e8   ; la pagina 1
	call pon_ranura		;c0ea   ; Pone la ranura A en la pagina E
	ld a,(0d20bh)		;c0ed   ; la del cartucho
	ld e,002h		;c0f0   ; la pagina 2
	call pon_ranura		;c0f2   ; Pone la ranura A en la pagina E
	ei			;c0f5
	pop af			;c0f6   ; y los deja como estaban
	pop bc			;c0f7
	pop de			;c0f8
	ret			;c0f9
bios_dentro:		; La BIOS en 0x0000
	push de			;c0fa   ; guarda los registros que va a usar
	push bc			;c0fb
	push af			;c0fc
	ld a,(0d205h)		;c0fd   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	and 0feh		;c100   ; el bit 0 fuera
	ld (0d205h),a		;c102   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	di			;c105
	ld a,(0fcc1h)		;c106   ; la ranura de la BIOS
	ld e,000h		;c109   ; la pagina 0
	call pon_ranura		;c10b   ; Pone la ranura A en la pagina E
	ei			;c10e
	pop af			;c10f   ; y los deja como estaban
	pop bc			;c110
	pop de			;c111
	ret			;c112
bios_fuera:		; RAM en 0x0000
	push de			;c113   ; guarda los registros que va a usar
	push bc			;c114
	push af			;c115
	ld a,(0d205h)		;c116   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	or 001h		;c119   ; y dentro otra vez
	ld (0d205h),a		;c11b   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	di			;c11e
	ld a,(0d208h)		;c11f   ; la ranura de la RAM de 0000
	ld e,000h		;c122   ; la pagina 0
	call pon_ranura		;c124   ; Pone la ranura A en la pagina E
	ei			;c127
	pop af			;c128   ; y los deja como estaban
	pop bc			;c129
	pop de			;c12a
	ret			;c12b
pinta_sala:		; Pinta el decorado de la sala en la RAM de 0x0200, y lo pasa a cuatro bits
	call ram_dentro		;c12c   ; RAM en 0x4000-0xBFFF, en lugar del cartucho
	ld hl,00200h		;c12f   ; 44.640 bytes a cero: 120 columnas de 372
	ld de,00201h		;c132   ; el truco del LDIR
	ld bc,0ae5fh		;c135   ; 44639 bytes
	xor a			;c138
	ld (hl),a			;c139
	ldir		;c13a
	call ram_fuera		;c13c   ; Vuelve el cartucho a 0x4000-0xBFFF
	ld a,001h		;c13f   ; la pagina 0x01
	call pon_en_4000		;c141   ; La pagina de 16 KB A, en 0x4000
	inc a			;c144
	call pon_en_8000		;c145   ; las paginas 1 y 2: salas, piezas y listas
	ld a,(0d254h)		;c148   ; la sala
	call 04000h		;c14b
	ld hl,(0d256h)		;c14e   ; su lista de decorado
L_C151:
	ld a,(hl)			;c151   ; cada ficha del decorado: columna y lista de piezas
	cp 0ffh		;c152   ; 0xFF: el final o nada
	jr z,L_C16D		;c154   ; a: la pagina 0
	ld c,a			;c156   ; la columna, en C
	inc hl			;c157
	ld e,(hl)			;c158
	inc hl			;c159
	ld d,(hl)			;c15a   ; una palabra, a DE
	inc hl			;c15b
	push hl			;c15c
	ex de,hl			;c15d
L_C15E:
	ld a,(hl)			;c15e   ; cada pieza de la lista
	or a			;c15f
	jr z,L_C16A		;c160   ; a: la ficha siguiente
	inc hl			;c162
	push bc			;c163   ; la columna vale para toda la lista
	call pieza		;c164   ; Una pieza
	pop bc			;c167
	jr L_C15E		;c168   ; a: cada pieza de la lista
L_C16A:
	pop hl			;c16a   ; la ficha siguiente
	jr L_C151		;c16b   ; a: cada ficha del decorado: columna y lista de piezas
L_C16D:
	xor a			;c16d   ; la pagina 0
	di			;c16e
	ld (0d206h),a		;c16f   ; la pagina puesta en 0x4000
	ld (06000h),a		;c172   ; el banco de 0x4000
	inc a			;c175
	ld (06800h),a		;c176   ; el de 0x6000
	ld a,01fh		;c179   ; y la 0x1F
	ld (0d207h),a		;c17b   ; la pagina puesta en 0x8000
	sla a		;c17e
	ld (07000h),a		;c180   ; el de 0x8000
	inc a			;c183
	ld (07800h),a		;c184   ; el de 0xA000
	ei			;c187
	call 0555ah		;c188   ; y de paso, a ver si hay encuentro
	jp parte_columnas		;c18b   ; Cada columna de 12 puntos se parte en dos de 6
pieza:		; Una pieza: 0xFF, encima de lo que haya; 0xFE, borra un hueco; otra, tal cual
	cp 0feh		;c18e
	jr z,L_C1B4		;c190   ; a: 0xFE: hace de cero un dibujo en blanco
	cp 0ffh		;c192   ; 0xFF: el final o nada
	jr z,L_C1A4		;c194
	ld b,(hl)			;c196   ; la linea
	inc hl			;c197
	push hl			;c198
	call trae_pieza		;c199   ; Trae a la RAM el dibujo de la pieza A
	call sitio_en_sala		;c19c   ; De columna C y linea B a direccion
	call copia_pieza		;c19f   ; Copia D filas de E trozos de tres bytes
	jr L_C1DA		;c1a2
L_C1A4:
	ld a,(hl)			;c1a4
	inc hl			;c1a5   ; la pieza, detras del 0xFF
	ld b,(hl)			;c1a6
	inc hl			;c1a7
	push hl			;c1a8
	call trae_pieza		;c1a9   ; Trae a la RAM el dibujo de la pieza A
	call sitio_en_sala		;c1ac   ; De columna C y linea B a direccion
	call junta_pieza		;c1af   ; Lo mismo, con OR
	jr L_C1DA		;c1b2
L_C1B4:
	ld a,c			;c1b4   ; 0xFE: hace de cero un dibujo en blanco
	ld e,(hl)			;c1b5   ; el ancho, menos uno
	inc e			;c1b6
	inc hl			;c1b7
	ld d,(hl)			;c1b8   ; las filas
	inc hl			;c1b9
	inc hl			;c1ba
	push hl			;c1bb
	exx			;c1bc
	ld b,000h		;c1bd
	ld c,a			;c1bf
	push bc			;c1c0
	xor a			;c1c1
	ld hl,(0d277h)		;c1c2   ; bufer grande
	ld (hl),a			;c1c5
	ld e,l			;c1c6
	ld d,h			;c1c7
	inc de			;c1c8   ; el byte siguiente: el truco del LDIR
	ld bc,00564h		;c1c9   ; 1.380 bytes en blanco
	ldir		;c1cc
	call ram_dentro		;c1ce   ; RAM en 0x4000-0xBFFF, en lugar del cartucho
	pop bc			;c1d1
	call sitio_en_sala		;c1d2   ; De columna C y linea B a direccion
	call copia_pieza		;c1d5   ; Copia D filas de E trozos de tres bytes
	jr L_C1DA		;c1d8
L_C1DA:
	call ram_fuera		;c1da   ; Vuelve el cartucho a 0x4000-0xBFFF
	ld a,001h		;c1dd   ; la pagina 0x01
	call pon_en_4000		;c1df   ; La pagina de 16 KB A, en 0x4000
	inc a			;c1e2
	call pon_en_8000		;c1e3   ; las paginas de las listas, otra vez
	pop hl			;c1e6
	ret			;c1e7
sitio_en_sala:		; De columna C y linea B a direccion: 372 bytes por columna, 3 por linea
	ld e,b			;c1e8
	ld d,000h		;c1e9
	ld l,b			;c1eb
	ld h,d			;c1ec
	add hl,de			;c1ed
	add hl,de			;c1ee   ; linea x 3
	push hl			;c1ef
	ld a,c			;c1f0
	ld l,a			;c1f1
	ld h,000h		;c1f2
	add hl,hl			;c1f4
	add hl,hl			;c1f5   ; por 4
	push hl			;c1f6   ; columna x 4
	add hl,hl			;c1f7
	add hl,hl			;c1f8
	add hl,hl			;c1f9
	add hl,hl			;c1fa
	add hl,hl			;c1fb   ; por 32
	pop de			;c1fc
	or a			;c1fd
	sbc hl,de		;c1fe   ; x 128 - 4 = x 124
	ld e,l			;c200
	ld d,h			;c201
	add hl,de			;c202
	add hl,de			;c203   ; y por 3: 372
	ld de,00200h		;c204
	add hl,de			;c207
	pop de			;c208
	add hl,de			;c209   ; mas la linea
	ex de,hl			;c20a
	ret			;c20b
copia_pieza:		; Copia D filas de E trozos de tres bytes
	exx			;c20c
	ld bc,00000h		;c20d   ; 0 bytes
	exx			;c210
	ld hl,(0d277h)		;c211   ; bufer grande
L_C214:
	push de			;c214
L_C215:
	ld bc,00003h		;c215   ; tres bytes: 12 puntos
	ldir		;c218
	exx			;c21a
	inc c			;c21b
	ld a,c			;c21c
	cp e			;c21d   ; ha hecho todas las columnas?
	jr nc,L_C229		;c21e
	exx			;c220
	ld bc,00171h		;c221   ; 372 - 3: la columna de al lado
	ex de,hl			;c224
	add hl,bc			;c225
	ex de,hl			;c226
	jr L_C215		;c227   ; a: tres bytes: 12 puntos
L_C229:
	ld c,000h		;c229
	exx			;c22b
	pop de			;c22c
	inc de			;c22d   ; la linea siguiente
	inc de			;c22e
	inc de			;c22f
	exx			;c230
	inc b			;c231
	ld a,b			;c232
	cp d			;c233   ; y todas las filas
	exx			;c234
	jr c,L_C214		;c235   ; otra vuelta
	ret			;c237
trae_pieza:		; Trae a la RAM el dibujo de la pieza A
	push bc			;c238
	ld l,a			;c239
	ld h,000h		;c23a
	ld c,a			;c23c
	ld b,h			;c23d
	add hl,hl			;c23e   ; por siete: el ancho de la ficha
	add hl,hl			;c23f
	add hl,hl			;c240   ; por 8
	or a			;c241
	sbc hl,bc		;c242
	ld bc,(0d26ah)		;c244   ; la tabla de piezas de decorado
	add hl,bc			;c248
	ld a,(hl)			;c249   ; la pagina
	inc hl			;c24a
	ex af,af'			;c24b
	ld e,(hl)			;c24c
	inc hl			;c24d
	ld d,(hl)			;c24e   ; la direccion
	inc hl			;c24f
	ld c,(hl)			;c250
	inc hl			;c251
	ld b,(hl)			;c252   ; los bytes
	inc hl			;c253
	ld a,(hl)			;c254   ; el ancho y las filas, a los registros de repuesto
	inc hl			;c255
	ld h,(hl)			;c256
	ld l,a			;c257
	ex de,hl			;c258
	exx			;c259
	ex af,af'			;c25a
	call pon_en_4000		;c25b   ; La pagina de 16 KB A, en 0x4000
	inc a			;c25e   ; la pagina siguiente, por si el dibujo la cruza
	call pon_en_8000		;c25f   ; La pagina de 16 KB A, en 0x8000
	exx			;c262
	push de			;c263
	ld de,(0d277h)		;c264   ; bufer grande
	ldir		;c268
	pop de			;c26a
	exx			;c26b
	call ram_dentro		;c26c   ; el dibujo se trae con el cartucho puesto y se pinta con la RAM
	pop bc			;c26f
	ret			;c270
junta_pieza:		; Lo mismo, con OR
	exx			;c271
	ld bc,00000h		;c272
	exx			;c275
	ld hl,(0d277h)		;c276   ; bufer grande
L_C279:
	push de			;c279
L_C27A:
	ld bc,00003h		;c27a
	ld a,(de)			;c27d
	or (hl)			;c27e   ; se suma a lo que habia
	ld (de),a			;c27f
	inc hl			;c280
	inc de			;c281
	ld a,(de)			;c282
	or (hl)			;c283
	ld (de),a			;c284
	inc hl			;c285
	inc de			;c286
	ld a,(de)			;c287
	or (hl)			;c288
	ld (de),a			;c289
	inc hl			;c28a
	inc de			;c28b
	exx			;c28c
	inc c			;c28d
	ld a,c			;c28e
	cp e			;c28f
	jr nc,L_C29B		;c290
	exx			;c292
	ld bc,00171h		;c293   ; la columna de al lado
	ex de,hl			;c296
	add hl,bc			;c297
	ex de,hl			;c298
	jr L_C27A		;c299   ; otra vuelta
L_C29B:
	ld c,000h		;c29b
	exx			;c29d
	pop de			;c29e
	inc de			;c29f
	inc de			;c2a0
	inc de			;c2a1
	exx			;c2a2
	inc b			;c2a3
	ld a,b			;c2a4
	cp d			;c2a5
	exx			;c2a6
	jr c,L_C279		;c2a7   ; otra vuelta
	ret			;c2a9
parte_columnas:		; Cada columna de 12 puntos se parte en dos de 6: 186 bytes cada una
	call ram_dentro		;c2aa   ; RAM en 0x4000-0xBFFF, en lugar del cartucho
	ld a,(0d255h)		;c2ad   ; su ancho, en trozos de 12 puntos
	ld hl,00200h		;c2b0   ; la primera columna
L_C2B3:
	push hl			;c2b3
	ld de,(0d277h)		;c2b4   ; bufer grande
	ld bc,00174h		;c2b8   ; 372 bytes
	ldir		;c2bb   ; una columna de 12 puntos, al bufer
	ex af,af'			;c2bd
	exx			;c2be
	call mitad_izquierda		;c2bf   ; Tres puntos a la mitad
	call mitad_derecha		;c2c2
	exx			;c2c5
	ex af,af'			;c2c6
	ld hl,(0d277h)		;c2c7   ; bufer grande
	ld de,00174h		;c2ca
	add hl,de			;c2cd
	pop de			;c2ce
	ld bc,00174h		;c2cf   ; 372 bytes
	ldir		;c2d2   ; y vuelve partida en dos
	ex de,hl			;c2d4
	dec a			;c2d5   ; todas las de la sala
	or a			;c2d6
	jr nz,L_C2B3		;c2d7   ; otra vuelta
	call ram_fuera		;c2d9   ; Vuelve el cartucho a 0x4000-0xBFFF
	ret			;c2dc
mitad_izquierda:		; Tres puntos a la mitad: un byte y medio por linea
	ld de,(0d277h)		;c2dd   ; bufer grande
	ld hl,00174h		;c2e1
	add hl,de			;c2e4   ; la mitad izquierda se deja 372 bytes mas alla
	ex de,hl			;c2e5
	ld b,03eh		;c2e6   ; 62 veces
L_C2E8:
	ld a,(hl)			;c2e8   ; cada seis bytes (dos lineas), tres
	ld (de),a			;c2e9
	inc hl			;c2ea
	ld a,(hl)			;c2eb
	inc hl			;c2ec
	inc hl			;c2ed
	rld		;c2ee   ; el RLD mete el medio byte
	inc de			;c2f0
	ld (de),a			;c2f1
	ld a,(hl)			;c2f2
	and 0f0h		;c2f3
	ld c,a			;c2f5
	inc hl			;c2f6
	ld a,(hl)			;c2f7
	rrca			;c2f8
	rrca			;c2f9
	rrca			;c2fa
	rrca			;c2fb   ; 4 bits a la derecha
	and 00fh		;c2fc
	or c			;c2fe
	inc de			;c2ff
	ld (de),a			;c300
	inc de			;c301
	inc hl			;c302
	inc hl			;c303
	djnz L_C2E8		;c304   ; a: cada seis bytes (dos lineas), tres
	ret			;c306
mitad_derecha:
	ld de,(0d277h)		;c307   ; bufer grande
	ld hl,0022eh		;c30b   ; y la derecha, detras
	add hl,de			;c30e
	inc de			;c30f
	ex de,hl			;c310
	ld b,03eh		;c311   ; 62 veces
L_C313:
	ld a,(hl)			;c313
	rlca			;c314
	rlca			;c315
	rlca			;c316
	rlca			;c317
	inc hl			;c318
	rld		;c319
	ld (de),a			;c31b
	ld a,(hl)			;c31c
	and 0f0h		;c31d
	ld c,a			;c31f
	inc hl			;c320
	inc hl			;c321
	ld a,(hl)			;c322
	and 00fh		;c323
	or c			;c325
	inc de			;c326
	ld (de),a			;c327
	inc hl			;c328
	inc de			;c329
	ld a,(hl)			;c32a
	ld (de),a			;c32b
	inc hl			;c32c
	inc hl			;c32d
	inc de			;c32e
	djnz L_C313		;c32f   ; otra vuelta
	ret			;c331

; ----------------------------------------------------------------------
; DATOS una_columna: Pinta una columna suelta; no la llama nadie
;   0xc332..0xc341  (15 bytes)
DATA_una_columna:
	defb 008h,078h,0cdh,0a2h,0c3h,008h,0b7h,0cah,0d8h,0c3h,03eh,027h,0c3h,0d8h,0c3h	; c332  .x........>'...

; ======================================================================
; CODIGO 0xc341..0xc60d  (716 bytes)
; ======================================================================


encuadra:		; La camara, centrada en el heroe sin salirse de la sala, y pinta las 40 columnas
	ld a,(0d255h)		;c341   ; su ancho, en trozos de 12 puntos
	add a,a			;c344
	ld e,a			;c345
	ld a,(0d267h)		;c346   ; la casilla del heroe
	cp 015h		;c349
	jp nc,L_C352		;c34b   ; las 20 primeras: la camara, a la izquierda del todo
	xor a			;c34e
	jp L_C35B		;c34f
L_C352:
	add a,014h		;c352
	cp e			;c354
	jp c,L_C359		;c355   ; ni mas alla del final de la sala
	ld a,e			;c358
L_C359:
	sub 028h		;c359   ; menos las 40 que se ven
L_C35B:
	ld (0d266h),a		;c35b   ; la camara: la primera casilla que se ve
pinta_vista:		; Pinta 40 columnas desde la A en la pagina del fondo limpio
	ex af,af'			;c35e
	xor a			;c35f
	ex af,af'			;c360
	ld b,028h		;c361   ; 40 veces
L_C363:
	push bc			;c363
	push af			;c364
	call a_cuatro_bits		;c365   ; De dos bits por punto a cuatro
	ex af,af'			;c368
	push af			;c369
	call pon_columna_fondo		;c36a   ; Escribe la columna A en la VRAM, 124 lineas
	pop af			;c36d
	inc a			;c36e   ; la columna de pantalla siguiente
	ex af,af'			;c36f
	pop af			;c370
	pop bc			;c371
	inc a			;c372   ; y la de la sala
	djnz L_C363		;c373   ; otra vuelta
	ret			;c375
dir_columna:		; A x 186 + 0x0200
	ld l,a			;c376
	ld h,000h		;c377
	add hl,hl			;c379
	push hl			;c37a
	add hl,hl			;c37b
	add hl,hl			;c37c
	add hl,hl			;c37d
	add hl,hl			;c37e
	add hl,hl			;c37f   ; por 32
	pop de			;c380
	or a			;c381
	sbc hl,de		;c382   ; x 62
	ld e,l			;c384
	ld d,h			;c385
	add hl,de			;c386
	add hl,de			;c387   ; y por 3: 186
	ld de,00200h		;c388
	add hl,de			;c38b   ; desde 0x0200
	ret			;c38c
trae_columna:		; Trae los 186 bytes de la columna
	call dir_columna		;c38d   ; A x 186 + 0x0200
	push hl			;c390
	call ram_dentro		;c391   ; RAM en 0x4000-0xBFFF, en lugar del cartucho
	pop hl			;c394
	ld de,(0d277h)		;c395   ; bufer grande
	ld bc,000bah		;c399   ; 186 bytes
	ldir		;c39c
	call ram_fuera		;c39e   ; Vuelve el cartucho a 0x4000-0xBFFF
	ret			;c3a1
a_cuatro_bits:		; De dos bits por punto a cuatro: 372 bytes
	call trae_columna		;c3a2   ; Trae los 186 bytes de la columna
	ld de,(0d277h)		;c3a5   ; bufer grande
	ld hl,000bah		;c3a9   ; el bufer de salida, detras
	add hl,de			;c3ac
	ex de,hl			;c3ad
	ld bc,000bah		;c3ae
L_C3B1:
	ld a,(hl)			;c3b1
	exx			;c3b2
	ld c,a			;c3b3
	rrca			;c3b4   ; cuatro puntos de dos bits en cada byte
	rrca			;c3b5   ; 2 bits a la derecha
	ld e,a			;c3b6
	and 030h		;c3b7
	ld d,a			;c3b9
	ld a,e			;c3ba
	rrca			;c3bb
	rrca			;c3bc   ; 2 bits a la derecha
	and 003h		;c3bd   ; el segundo punto
	or d			;c3bf   ; los dos primeros, en un byte
	exx			;c3c0
	ld (de),a			;c3c1
	inc de			;c3c2
	exx			;c3c3
	ld a,c			;c3c4
	and 003h		;c3c5   ; y los otros dos
	ld d,a			;c3c7
	ld a,c			;c3c8
	rlca			;c3c9
	rlca			;c3ca
	and 030h		;c3cb
	or d			;c3cd
	exx			;c3ce
	ld (de),a			;c3cf
	inc de			;c3d0
	inc hl			;c3d1
	dec bc			;c3d2
	ld a,c			;c3d3
	or b			;c3d4
	jr nz,L_C3B1		;c3d5   ; otra vuelta
	ret			;c3d7
pon_columna_fondo:		; Escribe la columna A en la VRAM, 124 lineas
	ld e,a			;c3d8
	add a,a			;c3d9   ; columna x 3: 6 puntos son tres bytes
	add a,e			;c3da   ; por tres
	add a,004h		;c3db   ; y cuatro de margen
	ld l,a			;c3dd
	ld h,000h		;c3de
	ld de,00300h		;c3e0   ; linea 6 de la pagina 0
	add hl,de			;c3e3
	ld b,07ch		;c3e4
	push hl			;c3e6
	ld de,(0d277h)		;c3e7   ; bufer grande
	ld hl,000bah		;c3eb   ; el bufer que acaba de llenar a_cuatro_bits
	add hl,de			;c3ee
	ex de,hl			;c3ef
	pop hl			;c3f0
	ld a,(0d210h)		;c3f1   ; el puerto del VDP, el de leer
	inc a			;c3f4   ; el puerto de los registros
	ld c,a			;c3f5
L_C3F6:
	push bc			;c3f6
	push hl			;c3f7
	xor a			;c3f8
	push de			;c3f9
	ld e,h			;c3fa   ; parte la direccion de VRAM en 3, 6 y 8 bits
	sla h		;c3fb
	rla			;c3fd
	sla h		;c3fe
	rla			;c400
	ld d,a			;c401   ; D, los tres altos
	ld a,e			;c402
	and 03fh		;c403   ; los seis del medio
	ld b,l			;c405   ; B, los ocho de abajo
	ld l,a			;c406
	ld h,d			;c407   ; H, los tres altos
	ld a,l			;c408
	or 040h		;c409   ; el bit de escribir
	ld l,a			;c40b
	di			;c40c   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;c40d   ; los tres bits altos de la direccion...
	ld a,08eh		;c40f
	out (c),a		;c411   ; ...a R#14
	out (c),b		;c413
	out (c),l		;c415
	dec c			;c417
	ld b,003h		;c418   ; 3 veces
	pop hl			;c41a
	outi		;c41b
	outi		;c41d
	outi		;c41f
	ei			;c421
	ex de,hl			;c422
	pop hl			;c423
	ld bc,00080h		;c424   ; una linea mas abajo
	add hl,bc			;c427   ; 124 lineas
	pop bc			;c428
	djnz L_C3F6		;c429   ; otra vuelta
	ret			;c42b
cambia_pagina:		; En la interrupcion: enseña la pagina recien pintada
	ld hl,0d28fh		;c42c   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(hl)			;c42f   ; bit 0: hay cambio pendiente
	and 001h		;c430
	ret z			;c432
	ld a,(0d210h)		;c433   ; el puerto del VDP, el de leer
	inc a			;c436   ; el puerto de los registros
	ld c,a			;c437
	ld d,00fh		;c438   ; R#15
	ld e,002h		;c43a   ; el valor: 0x02
	out (c),e		;c43c
	ld a,080h		;c43e   ; el bit 7 dice que es un registro
	add a,d			;c440   ; D es el numero
	out (c),a		;c441   ; escrito el registro del VDP
	ld a,(0d211h)		;c443   ; pero no mientras el VDP copia
	inc a			;c446   ; el puerto del estado
	ld c,a			;c447
	in a,(c)		;c448   ; S#2
	push af			;c44a
	ld a,(0d210h)		;c44b   ; el puerto del VDP, el de leer
	inc a			;c44e   ; el puerto de los registros
	ld c,a			;c44f
	ld e,000h		;c450   ; el valor: 0x00
	out (c),e		;c452
	ld a,080h		;c454   ; el bit 7 dice que es un registro
	add a,d			;c456   ; D es el numero
	out (c),a		;c457   ; escrito el registro del VDP
	pop af			;c459
	and 001h		;c45a   ; el VDP sigue con una orden
	ret nz			;c45c
	ld a,(hl)			;c45d
	xor 001h		;c45e   ; ya no queda cambio por hacer
	ld (hl),a			;c460
	ld a,(hl)			;c461
	and 002h		;c462   ; la pagina que se acaba de pintar
	add a,002h		;c464
	rlca			;c466
	rlca			;c467   ; R#2
	rlca			;c468
	rlca			;c469
	or 01fh		;c46a   ; R#2 = pagina x 32 + 31
	ld e,a			;c46c
	ld d,002h		;c46d   ; R#2
	ld a,(0d210h)		;c46f   ; el puerto del VDP, el de leer
	inc a			;c472   ; el puerto de los registros
	ld c,a			;c473
	out (c),e		;c474
	ld a,080h		;c476   ; el bit 7 dice que es un registro
	add a,d			;c478   ; D es el numero
	out (c),a		;c479   ; escrito el registro del VDP
	ld hl,0d28fh		;c47b   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(hl)			;c47e   ; y a pintar en la otra
	xor 002h		;c47f   ; la otra pagina
	ld (hl),a			;c481
	and 002h		;c482
	rrca			;c484
	inc a			;c485   ; la pagina 1 o la 2
	ld (0faf6h),a		;c486   ; y la BIOS lo sabe
	ret			;c489
estado_vdp:		; Lee S#2
	ld a,(0d210h)		;c48a   ; el puerto del VDP, el de leer
	inc a			;c48d   ; el puerto de los registros
	ld c,a			;c48e
	push de			;c48f
	ld d,00fh		;c490   ; R#15
	ld e,002h		;c492   ; el valor: 0x02
	di			;c494   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),e		;c495
	ld a,080h		;c497   ; el bit 7 dice que es un registro
	add a,d			;c499   ; D es el numero
	out (c),a		;c49a   ; escrito el registro del VDP
	ld a,(0d211h)		;c49c   ; S#2
	inc a			;c49f   ; el puerto del estado
	ld c,a			;c4a0
	in a,(c)		;c4a1
	push af			;c4a3
	ld a,(0d210h)		;c4a4   ; el puerto del VDP, el de leer
	inc a			;c4a7   ; el puerto de los registros
	ld c,a			;c4a8
	ld e,000h		;c4a9   ; el valor: 0x00
	out (c),e		;c4ab
	ld a,080h		;c4ad   ; el bit 7 dice que es un registro
	add a,d			;c4af   ; D es el numero
	out (c),a		;c4b0   ; escrito el registro del VDP
	ei			;c4b2
	pop af			;c4b3
	pop de			;c4b4
	ret			;c4b5
espera_vdp:		; Espera a que el VDP acabe
	call estado_vdp		;c4b6   ; Lee S#2
	and 001h		;c4b9   ; bit 0: ocupado
	jr nz,espera_vdp		;c4bb   ; Espera a que el VDP acabe
	ret			;c4bd
dibujo_de_lista:		; Pagina, direccion y bytes del dibujo A de la lista (HL); el bit 7 le da la vuelta
	push hl			;c4be
	ld hl,(0d277h)		;c4bf   ; bufer grande
	ld (hl),a			;c4c2   ; A, con su bit de darle la vuelta, para CB45
	pop hl			;c4c3
	call ram_fuera		;c4c4   ; Vuelve el cartucho a 0x4000-0xBFFF
	ld c,a			;c4c7
	ld a,001h		;c4c8   ; las listas estan en las paginas 1 y 2
	call pon_en_4000		;c4ca   ; La pagina de 16 KB A, en 0x4000
	inc a			;c4cd
	call pon_en_8000		;c4ce   ; La pagina de 16 KB A, en 0x8000
	ld e,(hl)			;c4d1
	inc hl			;c4d2
	ld d,(hl)			;c4d3   ; una palabra, a DE
	ld hl,00002h		;c4d4   ; los dos primeros bytes de la lista no cuentan
	add hl,de			;c4d7
	ld a,c			;c4d8
	and 07fh		;c4d9   ; sin el bit 7
	ex de,hl			;c4db
	ld l,a			;c4dc
	ld h,000h		;c4dd
	ld c,l			;c4df
	ld b,h			;c4e0
	add hl,hl			;c4e1
	add hl,hl			;c4e2   ; por 4
	add hl,bc			;c4e3   ; cinco bytes por dibujo
	add hl,de			;c4e4
	ld a,(hl)			;c4e5   ; la pagina
	inc hl			;c4e6
	ld e,(hl)			;c4e7
	inc hl			;c4e8
	ld d,(hl)			;c4e9   ; una palabra, a DE
	inc hl			;c4ea
	ld c,(hl)			;c4eb
	inc hl			;c4ec
	ld b,(hl)			;c4ed   ; una palabra, a BC
	ex de,hl			;c4ee
	ld de,04000h		;c4ef   ; los dibujos se leen en 0x4000
	add hl,de			;c4f2
	ret			;c4f3
lista_del_heroe:		; La lista de dibujos del que va delante, y a que altura van sus pies
	ld a,(0d37ch)		;c4f4   ; el heroe que va delante, y detras los demas
	add a,a			;c4f7   ; dos bytes por entrada
	ld e,a			;c4f8
	ld d,000h		;c4f9
	ld hl,0400ch		;c4fb   ; las ocho listas de los heroes
	add hl,de			;c4fe
	call ram_fuera		;c4ff   ; Vuelve el cartucho a 0x4000-0xBFFF
	ld a,001h		;c502   ; la pagina 0x01
	call pon_en_4000		;c504   ; La pagina de 16 KB A, en 0x4000
	inc a			;c507
	call pon_en_8000		;c508   ; La pagina de 16 KB A, en 0x8000
	ld e,(hl)			;c50b
	inc hl			;c50c
	ld d,(hl)			;c50d   ; una palabra, a DE
	ex de,hl			;c50e   ; la palabra que habia en la tabla
	ld a,(hl)			;c50f   ; el ancho, en trozos
	ld (0d476h),a		;c510   ; ancho del dibujo del heroe
	inc hl			;c513
	ld a,073h		;c514
	ld l,(hl)			;c516   ; el alto: los pies, en la linea 0x73
	sub l			;c517
	ld (0d4c2h),a		;c518   ; su linea
	ld a,l			;c51b
	ld (0d477h),a		;c51c   ; su alto
	xor a			;c51f   ; quieto
	ld (0d474h),a		;c520   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld a,(0d475h)		;c523   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 020h		;c526   ; mira a la izquierda
	ld (0d475h),a		;c528   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	xor a			;c52b   ; a cero
	di			;c52c   ; pagina 0
	ld (0d206h),a		;c52d   ; la pagina puesta en 0x4000
	ld (06000h),a		;c530   ; el banco de 0x4000
	inc a			;c533
	ld (06800h),a		;c534   ; el de 0x6000
	ld a,01fh		;c537   ; y pagina 0x1F
	ld (0d207h),a		;c539   ; la pagina puesta en 0x8000
	sla a		;c53c
	ld (07000h),a		;c53e   ; el de 0x8000
	inc a			;c541
	ld (07800h),a		;c542   ; el de 0xA000
	ei			;c545
	ret			;c546
interrupcion:		; El juego atiende asi la interrupcion: sonido, contador, y cambio de pagina
	di			;c547   ; aqui llega desde 0x0038
	push hl			;c548   ; guarda los registros que va a usar
	push de			;c549
	push bc			;c54a
	push af			;c54b
	exx			;c54c   ; y los registros de repuesto
	ex af,af'			;c54d
	push hl			;c54e   ; guarda los registros que va a usar
	push de			;c54f
	push bc			;c550
	push af			;c551
	push ix		;c552
	push iy		;c554
	ld a,(0d205h)		;c556   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	push af			;c559
	ld hl,(0d206h)		;c55a   ; la pagina puesta en 0x4000
	push hl			;c55d
	ld a,(0fcc1h)		;c55e   ; la BIOS, para que CALSLT funcione
	ld e,000h		;c561   ; la pagina 0
	call pon_ranura		;c563   ; Pone la ranura A en la pagina E
	ld a,(0d20bh)		;c566   ; la del cartucho
	ld e,001h		;c569   ; la pagina 1
	call pon_ranura		;c56b   ; Pone la ranura A en la pagina E
	ld a,(0d20bh)		;c56e   ; la del cartucho
	ld e,002h		;c571   ; la pagina 2
	call pon_ranura		;c573   ; Pone la ranura A en la pagina E
	ld a,017h		;c576   ; el banco 0x2E
	sla a		;c578
	ld (07000h),a		;c57a   ; el de 0x8000
	inc a			;c57d
	ld (07800h),a		;c57e   ; el de 0xA000
	ld a,(08000h)		;c581   ; de verdad esta puesto?
	cp 0c3h		;c584   ; 0xC3: el `jp` del principio del banco 0x2E
	jp nz,L_C590		;c586
	ld a,(0d203h)		;c589   ; 1: sin sonido
	or a			;c58c   ; sin sonido, no se llama
	call z,08000h		;c58d
L_C590:
	ld a,(0d208h)		;c590   ; la ranura de la RAM de 0000
	ld e,000h		;c593   ; la pagina 0
	call pon_ranura		;c595   ; Pone la ranura A en la pagina E
	ld a,(0d20bh)		;c598   ; la del cartucho
	ld e,001h		;c59b   ; la pagina 1
	call pon_ranura		;c59d   ; Pone la ranura A en la pagina E
	ld a,(0d20bh)		;c5a0   ; la del cartucho
	ld e,002h		;c5a3   ; la pagina 2
	call pon_ranura		;c5a5   ; Pone la ranura A en la pagina E
	pop hl			;c5a8
	ld a,l			;c5a9   ; las paginas que habia
	ld (0d206h),a		;c5aa   ; la pagina puesta en 0x4000
	sla a		;c5ad
	ld (06000h),a		;c5af   ; el banco de 0x4000
	inc a			;c5b2
	ld (06800h),a		;c5b3   ; el de 0x6000
	ld a,h			;c5b6
	ld (0d207h),a		;c5b7   ; la pagina puesta en 0x8000
	sla a		;c5ba
	ld (07000h),a		;c5bc   ; el de 0x8000
	inc a			;c5bf   ; y la RAM, si estaba
	ld (07800h),a		;c5c0   ; el de 0xA000
	pop af			;c5c3
	and 006h		;c5c4   ; estaba la RAM puesta?
	jp z,L_C5D9		;c5c6   ; a: ha pasado un cuadro
	ld a,(0d209h)		;c5c9   ; la de la RAM de 4000
	ld e,001h		;c5cc   ; la pagina 1
	call pon_ranura		;c5ce   ; Pone la ranura A en la pagina E
	ld a,(0d20ah)		;c5d1   ; la de la RAM de 8000
	ld e,002h		;c5d4   ; la pagina 2
	call pon_ranura		;c5d6   ; Pone la ranura A en la pagina E
L_C5D9:
	ld a,001h		;c5d9   ; ha pasado un cuadro
	ld (0d252h),a		;c5db   ; 1: ha pasado un cuadro
	ld hl,0d6bbh		;c5de   ; cuadros que faltan
	dec (hl)			;c5e1   ; las cuentas atras de `espera_cuadros`
	call cambia_pagina		;c5e2   ; En la interrupcion
	ld a,(0d210h)		;c5e5   ; el puerto del VDP, el de leer
	inc a			;c5e8   ; el puerto de los registros
	ld c,a			;c5e9
	ld d,00fh		;c5ea   ; R#15
	ld e,000h		;c5ec   ; el valor: 0x00
	out (c),e		;c5ee
	ld a,080h		;c5f0   ; el bit 7 dice que es un registro
	add a,d			;c5f2   ; D es el numero
	out (c),a		;c5f3   ; escrito el registro del VDP
	ld a,(0d211h)		;c5f5   ; el puerto del VDP, el de escribir
	inc a			;c5f8   ; el puerto del estado
	ld c,a			;c5f9   ; leer S#0 quita la interrupcion
	in a,(c)		;c5fa   ; y con leerlo baja la interrupcion
	pop iy		;c5fc   ; y los deja como estaban
	pop ix		;c5fe
	pop af			;c600
	pop bc			;c601
	pop de			;c602
	pop hl			;c603
	ex af,af'			;c604
	exx			;c605
	pop af			;c606   ; y los deja como estaban
	pop bc			;c607
	pop de			;c608
	pop hl			;c609
	ei			;c60a
	reti		;c60b

; ----------------------------------------------------------------------
; DATOS musica_fase: La musica de cada fase: 2, 2, 3, 5, 6, 7 y 7
;   0xc60d..0xc614  (7 bytes)
DATA_musica_fase:
	defb 002h,002h,003h,005h,006h,007h,007h	; c60d

; ======================================================================
; CODIGO 0xc614..0xcd64  (1872 bytes)
; ======================================================================


pide_empezar:		; Orden 1: prepara el sonido
	ld hl,(0d26fh)		;c614   ; bufer de 16 bytes: ordenes del VDP y musica
	ld (hl),001h		;c617   ; 1
	jr manda_orden		;c619
musica_de_sala:		; La musica de la fase A
	ld (0d204h),a		;c61b   ; la musica que toca
	ld e,a			;c61e
	ld d,000h		;c61f
	ld hl,0c60dh		;c621   ; la tabla de las fases
	add hl,de			;c624
	ld a,(hl)			;c625
	ld b,0ffh		;c626   ; sin fin
pon_musica_ram:		; Orden 2: la musica A, B vueltas
	ld hl,(0d26fh)		;c628   ; bufer de 16 bytes: ordenes del VDP y musica
	ld (hl),002h		;c62b   ; 2
	inc hl			;c62d
	ld (hl),a			;c62e   ; la musica
	inc hl			;c62f
	ld (hl),b			;c630   ; las vueltas
	jr manda_orden		;c631
pon_efecto_ram:		; Orden 3: el efecto A
	ld hl,(0d26fh)		;c633   ; bufer de 16 bytes: ordenes del VDP y musica
	ld (hl),003h		;c636   ; 3
	inc hl			;c638
	ld (hl),a			;c639   ; el efecto
	jr manda_orden		;c63a
calla_ram:		; Orden 4: calla la musica
	ld hl,(0d26fh)		;c63c   ; bufer de 16 bytes: ordenes del VDP y musica
	ld (hl),004h		;c63f   ; 4
manda_orden:		; Pone el banco del sonido y hace la orden del bufer
	push hl			;c641   ; guarda los registros que va a usar
	push de			;c642
	push bc			;c643
	push ix		;c644
	push iy		;c646
	ld a,(0d205h)		;c648   ; lo que hay puesto, para dejarlo igual
	push af			;c64b
	ld hl,(0d206h)		;c64c   ; la pagina puesta en 0x4000
	push hl			;c64f
	call bios_dentro		;c650   ; La BIOS en 0x0000
	call ram_fuera		;c653   ; Vuelve el cartucho a 0x4000-0xBFFF
	ld a,017h		;c656   ; la pagina 0x17
	call pon_en_8000		;c658   ; La pagina de 16 KB A, en 0x8000
	ld hl,(0d26fh)		;c65b   ; bufer de 16 bytes: ordenes del VDP y musica
	ld a,(hl)			;c65e
	inc hl			;c65f
	di			;c660
	ex af,af'			;c661
	ld a,(08000h)		;c662   ; de verdad esta el banco del sonido?
	cp 0c3h		;c665
	jp nz,L_C69F		;c667
	ld a,(0d203h)		;c66a   ; 1: sin sonido
	or a			;c66d   ; sin sonido
	jp nz,L_C69F		;c66e
	ex af,af'			;c671
	cp 001h		;c672   ; orden 1
	jp nz,L_C67D		;c674   ; a: orden 2
	call 08003h		;c677
	jp L_C69F		;c67a
L_C67D:
	cp 002h		;c67d   ; orden 2
	jp nz,L_C68B		;c67f   ; a: orden 3
	ld a,(hl)			;c682
	inc hl			;c683
	ld b,(hl)			;c684
	call 08006h		;c685
	jp L_C69F		;c688
L_C68B:
	cp 003h		;c68b   ; orden 3
	jp nz,L_C697		;c68d   ; a: orden 4
	ld a,(hl)			;c690
	call 08009h		;c691
	jp L_C69F		;c694
L_C697:
	cp 004h		;c697   ; orden 4
	jp nz,L_C69F		;c699
	call 0800ch		;c69c
L_C69F:
	ei			;c69f
	call ram_fuera		;c6a0   ; Vuelve el cartucho a 0x4000-0xBFFF
	pop hl			;c6a3
	ld a,l			;c6a4
	call pon_en_4000		;c6a5   ; La pagina de 16 KB A, en 0x4000
	ld a,h			;c6a8
	call pon_en_8000		;c6a9   ; La pagina de 16 KB A, en 0x8000
	pop af			;c6ac
	push af			;c6ad
	and 001h		;c6ae   ; la BIOS o la RAM en 0000
	call nz,bios_fuera		;c6b0   ; RAM en 0x0000
	pop af			;c6b3
	and 006h		;c6b4   ; la RAM en 4000 y 8000
	call nz,ram_dentro		;c6b6   ; RAM en 0x4000-0xBFFF, en lugar del cartucho
	pop iy		;c6b9   ; y los deja como estaban
	pop ix		;c6bb
	pop bc			;c6bd
	pop de			;c6be
	pop hl			;c6bf
	ret			;c6c0
borra_letra:		; Borra el hueco de una letra
	ld a,(0d6b2h)		;c6c1   ; el color del texto
	push af			;c6c4
	ld a,009h		;c6c5   ; el del fondo del pergamino
	ld (0d6b2h),a		;c6c7   ; el color del texto
	ld hl,(0d277h)		;c6ca   ; bufer grande
	ld bc,00020h		;c6cd
L_C6D0:
	ld (hl),099h		;c6d0   ; 64 puntos del color del pergamino
	inc hl			;c6d2
	dec bc			;c6d3
	ld a,b			;c6d4   ; quedan?
	or c			;c6d5
	jr nz,L_C6D0		;c6d6   ; a: 64 puntos del color del pergamino
	call le_pinta		;c6d8   ; Mezcla la letra con lo que haya y la escribe
	pop af			;c6db
	ld (0d6b2h),a		;c6dc   ; el color del texto
	ret			;c6df
letra_ram:		; Escribe la letra A: las del cartucho, o las japonesas de la BIOS
	ld hl,(0d206h)		;c6e0   ; la pagina puesta en 0x4000
	push hl			;c6e3
	cp 086h		;c6e4   ; desde 0x86, las de la BIOS
	jp c,L_C70B		;c6e6   ; a: ocho bytes por letra
	ld l,a			;c6e9
	ld h,000h		;c6ea
	add hl,hl			;c6ec   ; ocho bytes por letra
	add hl,hl			;c6ed
	add hl,hl			;c6ee   ; por 8
	ld de,(0f920h)		;c6ef   ; la letra japonesa de la BIOS
	add hl,de			;c6f3
	ld de,(0d27bh)		;c6f4   ; bufer de una linea
	push de			;c6f8
	di			;c6f9
	call bios_dentro		;c6fa   ; La BIOS en 0x0000
	di			;c6fd
	ld bc,00008h		;c6fe   ; 8 bytes
	ldir		;c701
	call bios_fuera		;c703   ; RAM en 0x0000
	pop hl			;c706
	exx			;c707
	jp le_expande		;c708
L_C70B:
	sub 020h		;c70b   ; ocho bytes por letra
	add a,a			;c70d   ; por dos, y luego por cuatro
	ld l,a			;c70e
	ld h,000h		;c70f
	add hl,hl			;c711
	add hl,hl			;c712   ; por 4
	ex de,hl			;c713
	ld a,001h		;c714   ; la pagina 0x01
	call pon_en_4000		;c716   ; La pagina de 16 KB A, en 0x4000
	ld a,002h		;c719   ; la pagina 0x02
	call pon_en_8000		;c71b   ; La pagina de 16 KB A, en 0x8000
	ld hl,(0403ch)		;c71e   ; las letras, en B0F7
	add hl,de			;c721
	exx			;c722
le_expande:
	ld hl,(0d277h)		;c723   ; bufer grande
	ld b,008h		;c726
	ld a,(0d6b2h)		;c728   ; el color del texto
	or a			;c72b   ; negro?
	jp nz,L_C735		;c72c   ; negro: no
	ld de,00ff0h		;c72f   ; negro: aqui, mascara
	jp le_fila		;c732   ; De un bit por punto a cuatro
L_C735:
	ld d,a			;c735   ; el color en los dos medios bytes
	add a,a			;c736
	add a,a			;c737
	add a,a			;c738
	add a,a			;c739   ; por 16
	ld e,a			;c73a
le_fila:		; De un bit por punto a cuatro: ocho puntos
	exx			;c73b
	ld a,(hl)			;c73c
	inc hl			;c73d   ; una linea: un byte, ocho puntos
	exx			;c73e
	ld c,a			;c73f
	xor a			;c740
	bit 7,c		;c741   ; cada bit, un punto: dos en cada byte
	jp z,L_C747		;c743
	ld a,e			;c746
L_C747:
	bit 6,c		;c747
	jp z,L_C74D		;c749
	add a,d			;c74c
L_C74D:
	ld (hl),a			;c74d
	inc hl			;c74e
	xor a			;c74f
	bit 5,c		;c750   ; los dos siguientes
	jp z,L_C756		;c752
	ld a,e			;c755
L_C756:
	bit 4,c		;c756
	jp z,L_C75C		;c758
	add a,d			;c75b
L_C75C:
	ld (hl),a			;c75c
	inc hl			;c75d
	xor a			;c75e
	bit 3,c		;c75f   ; otros dos
	jp z,L_C765		;c761
	ld a,e			;c764
L_C765:
	bit 2,c		;c765
	jp z,L_C76B		;c767
	add a,d			;c76a
L_C76B:
	ld (hl),a			;c76b
	inc hl			;c76c
	xor a			;c76d
	bit 1,c		;c76e   ; y los ultimos
	jp z,L_C774		;c770
	ld a,e			;c773
L_C774:
	bit 0,c		;c774
	jp z,L_C77A		;c776
	add a,d			;c779
L_C77A:
	ld (hl),a			;c77a
	inc hl			;c77b
	djnz le_fila		;c77c
	pop de			;c77e
	ld a,e			;c77f
	call pon_en_4000		;c780   ; La pagina de 16 KB A, en 0x4000
	ld a,d			;c783
	call pon_en_8000		;c784   ; La pagina de 16 KB A, en 0x8000
le_pinta:		; Mezcla la letra con lo que haya y la escribe
	ld a,(0d6b0h)		;c787   ; la columna del texto
	add a,a			;c78a
	add a,a			;c78b   ; por 4
	add a,004h		;c78c   ; columna x 4 + 4
	ld (0d6ach),a		;c78e   ; columna, en bytes
	ld a,(0d6afh)		;c791   ; la linea del texto
	ld l,a			;c794
	ld a,(0d28fh)		;c795   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;c798   ; la pagina que se pinta
	rrca			;c79a   ; la pagina que se pinta
	inc a			;c79b   ; la pagina 1 o la 2
	ld h,a			;c79c
	ld (0d6adh),hl		;c79d   ; la linea; y en el byte siguiente, la pagina
	call espera_vdp		;c7a0   ; Espera a que el VDP acabe
	ld de,(0d277h)		;c7a3   ; bufer grande
	exx			;c7a7
	ld b,008h		;c7a8
le_linea:
	exx			;c7aa
	ld a,(0d6ach)		;c7ab   ; columna, en bytes
	ld b,a			;c7ae
	ld hl,(0d6adh)		;c7af   ; la linea; y en el byte siguiente, la pagina
	add hl,hl			;c7b2   ; la linea, por 128 bytes
	srl l		;c7b3
	sla b		;c7b5   ; la columna
	srl l		;c7b7
	rr b		;c7b9   ; sumadas sin sumar
	ld a,l			;c7bb
	and 03fh		;c7bc   ; los seis del medio
	ld l,a			;c7be
	ld a,b			;c7bf
	ld (0d20dh),a		;c7c0   ; un hueco para apuntar: la VRAM, una ficha
	ld (0d20eh),hl		;c7c3   ; el resto de la direccion de VRAM
	ld a,(0d210h)		;c7c6   ; el puerto del VDP, el de leer
	inc a			;c7c9   ; el puerto de los registros
	ld c,a			;c7ca
	di			;c7cb   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;c7cc   ; los tres bits altos de la direccion...
	ld a,08eh		;c7ce
	out (c),a		;c7d0   ; ...a R#14
	out (c),b		;c7d2
	out (c),l		;c7d4
	dec c			;c7d6
	ld b,004h		;c7d7   ; 4 bytes
	ld hl,(0d27bh)		;c7d9   ; bufer de una linea
	ld a,(0d211h)		;c7dc   ; el puerto del VDP, el de escribir
	inc a			;c7df   ; el puerto del estado
	ld c,a			;c7e0
	dec c			;c7e1
	inir		;c7e2   ; lee los ocho puntos que hay
	ei			;c7e4
	ld hl,(0d27bh)		;c7e5   ; bufer de una linea
	ld a,(0d6b2h)		;c7e8   ; el color del texto
	or a			;c7eb   ; negro?
	jp z,le_en_negro		;c7ec   ; negro: si
	ld a,(de)			;c7ef
	ld c,a			;c7f0
	or a			;c7f1   ; los dos puntos vacios: se queda lo de debajo
	ld a,0ffh		;c7f2
	jp z,L_C808		;c7f4   ; a: lo de debajo donde no hay letra
	ld a,c			;c7f7
	and 00fh		;c7f8   ; el de la derecha, vacio
	ld a,00fh		;c7fa
	jp z,L_C808		;c7fc   ; a: lo de debajo donde no hay letra
	ld a,c			;c7ff
	and 0f0h		;c800   ; el de la izquierda, vacio
	ld a,0f0h		;c802
	jp z,L_C808		;c804   ; a: lo de debajo donde no hay letra
	xor a			;c807
L_C808:
	and (hl)			;c808   ; lo de debajo donde no hay letra
	or c			;c809   ; y la letra encima
	ld (hl),a			;c80a
	inc hl			;c80b
	inc de			;c80c
	ld a,(de)			;c80d
	ld c,a			;c80e
	or a			;c80f   ; los dos siguientes
	ld a,0ffh		;c810
	jp z,L_C826		;c812   ; a: lo mismo
	ld a,c			;c815
	and 00fh		;c816
	ld a,00fh		;c818
	jp z,L_C826		;c81a   ; a: lo mismo
	ld a,c			;c81d
	and 0f0h		;c81e
	ld a,0f0h		;c820
	jp z,L_C826		;c822   ; a: lo mismo
	xor a			;c825
L_C826:
	and (hl)			;c826   ; lo mismo
	or c			;c827
	ld (hl),a			;c828
	inc hl			;c829
	inc de			;c82a
	ld a,(de)			;c82b
	ld c,a			;c82c
	or a			;c82d   ; los dos siguientes
	ld a,0ffh		;c82e
	jp z,L_C844		;c830   ; a: lo mismo
	ld a,c			;c833
	and 00fh		;c834
	ld a,00fh		;c836
	jp z,L_C844		;c838   ; a: lo mismo
	ld a,c			;c83b
	and 0f0h		;c83c
	ld a,0f0h		;c83e
	jp z,L_C844		;c840   ; a: lo mismo
	xor a			;c843
L_C844:
	and (hl)			;c844   ; lo mismo
	or c			;c845
	ld (hl),a			;c846
	inc hl			;c847
	inc de			;c848
	ld a,(de)			;c849
	ld c,a			;c84a
	or a			;c84b   ; y los dos ultimos
	ld a,0ffh		;c84c
	jp z,L_C862		;c84e   ; a: lo mismo
	ld a,c			;c851
	and 00fh		;c852
	ld a,00fh		;c854
	jp z,L_C862		;c856   ; a: lo mismo
	ld a,c			;c859
	and 0f0h		;c85a
	ld a,0f0h		;c85c
	jp z,L_C862		;c85e   ; a: lo mismo
	xor a			;c861
L_C862:
	and (hl)			;c862   ; lo mismo
	or c			;c863
	ld (hl),a			;c864
	inc de			;c865
	jp L_C884		;c866
le_en_negro:
	ld a,(de)			;c869
	xor 0ffh		;c86a   ; en negro: borra donde hay letra
	and (hl)			;c86c
	ld (hl),a			;c86d
	inc hl			;c86e
	inc de			;c86f
	ld a,(de)			;c870
	xor 0ffh		;c871
	and (hl)			;c873
	ld (hl),a			;c874
	inc hl			;c875
	inc de			;c876
	ld a,(de)			;c877
	xor 0ffh		;c878
	and (hl)			;c87a
	ld (hl),a			;c87b
	inc hl			;c87c
	inc de			;c87d
	ld a,(de)			;c87e
	xor 0ffh		;c87f
	and (hl)			;c881
	ld (hl),a			;c882
	inc de			;c883
L_C884:
	ld a,(0d20dh)		;c884   ; un hueco para apuntar: la VRAM, una ficha
	ld b,a			;c887
	ld hl,(0d20eh)		;c888   ; el resto de la direccion de VRAM
	ld a,l			;c88b
	or 040h		;c88c   ; el bit de escribir
	ld l,a			;c88e
	ld a,(0d210h)		;c88f   ; el puerto del VDP, el de leer
	inc a			;c892   ; el puerto de los registros
	ld c,a			;c893
	di			;c894   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;c895   ; los tres bits altos de la direccion...
	ld a,08eh		;c897
	out (c),a		;c899   ; ...a R#14
	out (c),b		;c89b
	out (c),l		;c89d
	dec c			;c89f
	ld b,004h		;c8a0   ; 4 bytes
	ld hl,(0d27bh)		;c8a2   ; bufer de una linea
	otir		;c8a5   ; escribe los ocho puntos
	ei			;c8a7
	ld hl,0d6adh		;c8a8   ; la linea; y en el byte siguiente, la pagina
	inc (hl)			;c8ab   ; uno mas
	exx			;c8ac
	dec b			;c8ad   ; ocho lineas
	jp nz,L_C8B4		;c8ae
	jp L_C8B7		;c8b1
L_C8B4:
	jp le_linea		;c8b4
L_C8B7:
	ret			;c8b7
texto_sin_sitio:		; Como C8C2, pero sigue donde estaba
	push hl			;c8b8
	ld hl,escribe_aqui		;c8b9   ; sin columna ni linea
	ld (0c8fbh),hl		;c8bc
	pop hl			;c8bf
	jr tx_sigue		;c8c0
texto:		; Escribe el texto cuyo numero hay en (HL), en el idioma elegido
	push hl			;c8c2
	ld hl,escribe		;c8c3   ; con columna y linea
	ld (0c8fbh),hl		;c8c6
	pop hl			;c8c9
	jr tx_sigue		;c8ca
copia_texto:		; Lo copia al bufer en lugar de escribirlo
	push hl			;c8cc
	ld hl,ct_copia		;c8cd   ; y a la lista
	ld (0c8fbh),hl		;c8d0
	pop hl			;c8d3
tx_sigue:
	push hl			;c8d4
	ld a,(hl)			;c8d5
	ld hl,(0d206h)		;c8d6   ; la pagina puesta en 0x4000
	push hl			;c8d9
	push af			;c8da
	ld a,01eh		;c8db   ; la pagina 0x1E
	call pon_en_4000		;c8dd   ; La pagina de 16 KB A, en 0x4000
	call espera_vdp		;c8e0   ; Espera a que el VDP acabe
	pop af			;c8e3   ; cuatro bytes por texto
	ld l,a			;c8e4   ; cuatro bytes por texto
	ld h,000h		;c8e5
	add hl,hl			;c8e7
	add hl,hl			;c8e8   ; por 4
	ld de,05000h		;c8e9   ; japones?
	ld a,(0d202h)		;c8ec   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	and 002h		;c8ef   ; en japones?
	jr z,L_C8F5		;c8f1   ; en japones: no
	inc de			;c8f3   ; el segundo puntero: el japones
	inc de			;c8f4
L_C8F5:
	add hl,de			;c8f5
	ld e,(hl)			;c8f6
	inc hl			;c8f7
	ld d,(hl)			;c8f8   ; una palabra, a DE
	ex de,hl			;c8f9   ; la palabra que habia en la tabla
	call escribe		;c8fa   ; el operando de este `call` lo cambian C8B8, C8C2 y C8CC
	pop hl			;c8fd
	ld a,l			;c8fe
	call pon_en_4000		;c8ff   ; La pagina de 16 KB A, en 0x4000
	pop hl			;c902
	inc hl			;c903
	ret			;c904
escribe:		; Los dos primeros bytes: columna y linea
	ld a,(hl)			;c905
	ld (0d6b0h),a		;c906   ; la columna del texto
	ld (0d6b1h),a		;c909   ; el margen, para los saltos de linea
	inc hl			;c90c
	ld a,(hl)			;c90d   ; la linea
	ld (0d6afh),a		;c90e   ; la linea del texto
	inc hl			;c911
escribe_aqui:		; Letra a letra; 0x0D baja nueve lineas; 0, el final
	ld a,(hl)			;c912
	inc hl			;c913
	or a			;c914   ; 0: el final
	ret z			;c915
	cp 00dh		;c916   ; 0x0D: salto de linea
	jr nz,L_C92A		;c918
	ld a,(0d6afh)		;c91a   ; la linea del texto
	add a,009h		;c91d   ; nueve lineas mas abajo
	ld (0d6afh),a		;c91f   ; la linea del texto
	ld a,(0d6b1h)		;c922   ; la columna del margen
	ld (0d6b0h),a		;c925   ; la columna del texto
	jr escribe_aqui		;c928
L_C92A:
	push hl			;c92a
	call letra_ram		;c92b   ; Escribe la letra A
	pop hl			;c92e
	ld a,(0d6b0h)		;c92f   ; la columna del texto
	inc a			;c932   ; ocho puntos a la derecha
	ld (0d6b0h),a		;c933   ; la columna del texto
	jr escribe_aqui		;c936
ct_copia:		; Mete el texto en la lista de un menu
	push hl			;c938
	exx			;c939
	pop hl			;c93a
	push hl			;c93b
	ld e,l			;c93c
	ld d,h			;c93d
	ld bc,00100h		;c93e   ; 256 bytes
	ld a,c			;c941
	cpir		;c942   ; busca el cero
	or a			;c944
	sbc hl,de		;c945   ; cuanto mide
	ld c,l			;c947
	ld b,h			;c948
	ld de,(0d6a4h)		;c949   ; la lista del menu
	pop hl			;c94d
	ldir		;c94e   ; y lo copia entero
	ld (0d6a4h),de		;c950   ; la lista del menu
	exx			;c954
	ret			;c955
cuadro_dos_paginas:		; Pinta el dibujo rectangular A en las dos paginas
	ld d,a			;c956
	ld a,(0d6adh)		;c957   ; la linea; y en el byte siguiente, la pagina
	ld e,a			;c95a
	push de			;c95b
	ld a,001h		;c95c   ; primero en la pagina 1
	ld (0d6aeh),a		;c95e   ; la pagina
	ld a,d			;c961
	call cuadro_ram		;c962   ; Pinta el dibujo rectangular A en la columna y linea de 0xD6AC
	pop de			;c965
	ld l,e			;c966
	ld h,002h		;c967   ; y luego en la 2
	ld (0d6adh),hl		;c969   ; la linea; y en el byte siguiente, la pagina
	ld a,d			;c96c
cuadro_ram:		; Pinta el dibujo rectangular A en la columna y linea de 0xD6AC
	ld hl,(0d206h)		;c96d   ; la pagina puesta en 0x4000
	push hl			;c970
	ld l,a			;c971
	ld h,000h		;c972
	ld e,l			;c974
	ld d,h			;c975
	add hl,hl			;c976   ; siete bytes por dibujo
	add hl,hl			;c977
	add hl,hl			;c978   ; por 8
	or a			;c979
	sbc hl,de		;c97a   ; menos uno: siete bytes por ficha
	call espera_vdp		;c97c   ; Espera a que el VDP acabe
	ld a,001h		;c97f   ; la pagina 0x01
	call pon_en_4000		;c981   ; La pagina de 16 KB A, en 0x4000
	inc a			;c984
	call pon_en_8000		;c985   ; La pagina de 16 KB A, en 0x8000
	ld de,(0403ah)		;c988   ; siete bytes por dibujo
	add hl,de			;c98c
	ld a,(hl)			;c98d   ; la pagina
	inc hl			;c98e
	ld e,(hl)			;c98f
	inc hl			;c990
	ld d,(hl)			;c991   ; la direccion
	inc hl			;c992
	ld c,(hl)			;c993
	inc hl			;c994
	ld b,(hl)			;c995   ; los bytes
	inc hl			;c996
	push hl			;c997
	exx			;c998
	pop hl			;c999
	ld b,(hl)			;c99a   ; el ancho y las filas
	inc hl			;c99b
	ld c,(hl)			;c99c
	exx			;c99d
	call pon_en_4000		;c99e   ; La pagina de 16 KB A, en 0x4000
	ld hl,04000h		;c9a1   ; se leen en 0x4000
	add hl,de			;c9a4
	push hl			;c9a5
	exx			;c9a6
	pop hl			;c9a7
cu_linea:
	exx			;c9a8
	ld a,(0d6ach)		;c9a9   ; columna, en bytes
	ld b,a			;c9ac
	ld hl,(0d6adh)		;c9ad   ; la linea; y en el byte siguiente, la pagina
	add hl,hl			;c9b0   ; la linea, por 128 bytes
	srl l		;c9b1
	sla b		;c9b3   ; la columna
	srl l		;c9b5
	rr b		;c9b7   ; sumadas sin sumar
	ld a,l			;c9b9
	and 03fh		;c9ba   ; los seis del medio
	ld l,a			;c9bc
	ld a,l			;c9bd
	or 040h		;c9be   ; el bit de escribir
	ld l,a			;c9c0
	ld a,(0d210h)		;c9c1   ; el puerto del VDP, el de leer
	inc a			;c9c4   ; el puerto de los registros
	ld c,a			;c9c5
	di			;c9c6   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;c9c7   ; los tres bits altos de la direccion...
	ld a,08eh		;c9c9
	out (c),a		;c9cb   ; ...a R#14
	out (c),b		;c9cd
	out (c),l		;c9cf
	dec c			;c9d1
	exx			;c9d2
	push bc			;c9d3
	ld a,(0d210h)		;c9d4   ; el puerto del VDP, el de leer
	ld c,a			;c9d7
	otir		;c9d8   ; una fila entera
	ei			;c9da
	pop bc			;c9db
	ld a,(0d6adh)		;c9dc   ; la linea; y en el byte siguiente, la pagina
	inc a			;c9df   ; la linea de abajo
	ld (0d6adh),a		;c9e0   ; la linea; y en el byte siguiente, la pagina
	dec c			;c9e3
	jp nz,L_C9EA		;c9e4
	jp L_C9ED		;c9e7
L_C9EA:
	jp cu_linea		;c9ea
L_C9ED:
	pop hl			;c9ed
	ld a,l			;c9ee
	call pon_en_4000		;c9ef   ; La pagina de 16 KB A, en 0x4000
	ld a,h			;c9f2
	call pon_en_8000		;c9f3   ; La pagina de 16 KB A, en 0x8000
	ret			;c9f6
clase_monstruo:		; De que clase es el monstruo A de los 102
	push hl			;c9f7
	push de			;c9f8
	ld hl,(0d206h)		;c9f9   ; la pagina puesta en 0x4000
	push hl			;c9fc
	ld e,a			;c9fd
	xor a			;c9fe   ; las paginas 0 y 0x1F
	call pon_en_4000		;c9ff   ; La pagina de 16 KB A, en 0x4000
	ld a,01fh		;ca02   ; la pagina 0x1F
	call pon_en_8000		;ca04   ; La pagina de 16 KB A, en 0x8000
	ld hl,09a16h		;ca07   ; los monstruos
	ld d,000h		;ca0a
	add hl,de			;ca0c   ; tres bytes por monstruo
	add hl,de			;ca0d
	add hl,de			;ca0e
	ld e,(hl)			;ca0f   ; el primero, la clase
	pop hl			;ca10
	ld a,l			;ca11
	call pon_en_4000		;ca12   ; La pagina de 16 KB A, en 0x4000
	ld a,h			;ca15
	call pon_en_8000		;ca16   ; La pagina de 16 KB A, en 0x8000
	ld a,e			;ca19
	pop de			;ca1a
	pop hl			;ca1b
	ret			;ca1c
guarda_partida:		; Guarda 0x1C01 bytes de RAM, desde 0xD200, en la RAM de pila
	ld hl,(0d206h)		;ca1d   ; la pagina puesta en 0x4000
	push hl			;ca20
	ld a,040h		;ca21   ; el banco 0x40 es la RAM de pila
	di			;ca23
	ld (06000h),a		;ca24   ; el banco de 0x4000
	ld hl,0d200h		;ca27   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,04000h		;ca2a
	ld bc,01c01h		;ca2d   ; 7169 bytes
	ldir		;ca30   ; 7.169 bytes, de 0xD200 a 0xEE00
	ld a,053h		;ca32   ; 0x53: hay partida guardada
	ld (05ffeh),a		;ca34   ; la marca de la partida
	jr pi_sale		;ca37
recupera_partida:		; Si hay partida, la trae
	ld hl,(0d206h)		;ca39   ; la pagina puesta en 0x4000
	push hl			;ca3c
	ld a,040h		;ca3d
	di			;ca3f
	ld (06000h),a		;ca40   ; el banco de 0x4000
	ld a,(05ffeh)		;ca43   ; la marca
	cp 053h		;ca46   ; si no, nada
	jr nz,pi_sale		;ca48
	ld hl,(0d208h)		;ca4a   ; las ranuras no se tocan
	push hl			;ca4d
	ld hl,(0d20ah)		;ca4e   ; la de la RAM de 8000
	push hl			;ca51
	ld hl,0d6ddh		;ca52   ; y la tabla de records de ahora se queda en la RAM de pila
	ld de,044ddh		;ca55
	ld bc,00079h		;ca58   ; 121 bytes
	ldir		;ca5b   ; los records de ahora, a su sitio en la copia
	ld a,056h		;ca5d
	ld (05fffh),a		;ca5f   ; la marca de los records
	ld hl,04000h		;ca62   ; y toda la copia, a la RAM
	ld de,0d200h		;ca65   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld bc,01c01h		;ca68   ; 7169 bytes
	ldir		;ca6b
	pop hl			;ca6d
	ld (0d20ah),hl		;ca6e   ; la de la RAM de 8000
	pop hl			;ca71
	ld (0d208h),hl		;ca72   ; la ranura de la RAM de 0000
pi_sale:
	pop hl			;ca75
	ld a,l			;ca76   ; la pagina que habia
	sla a		;ca77   ; dos bancos por pagina
	ld (06000h),a		;ca79   ; el banco de 0x4000
	ei			;ca7c
	ret			;ca7d
records_ram:		; A = 0, guarda los records; otro, los trae si los hay
	ld hl,(0d206h)		;ca7e   ; la pagina puesta en 0x4000
	push hl			;ca81
	ld hl,0d6ddh		;ca82   ; la tabla de records
	ld de,044ddh		;ca85
	ld bc,00079h		;ca88
	or a			;ca8b
	push af			;ca8c
	ld a,040h		;ca8d
	di			;ca8f
	ld (06000h),a		;ca90   ; el banco de 0x4000
	pop af			;ca93
	jr z,L_CAA0		;ca94   ; A = 0: guardar
	ld a,(05fffh)		;ca96   ; 0x56: hay records
	cp 056h		;ca99
	jr nz,pi_sale		;ca9b
	ex de,hl			;ca9d   ; trae en vez de llevar
	jr L_CAA5		;ca9e
L_CAA0:
	ld a,056h		;caa0
	ld (05fffh),a		;caa2   ; la marca de los records
L_CAA5:
	ldir		;caa5
	jr pi_sale		;caa7
borra_pila:		; Llena de 0xFF los 8 KB de la RAM de pila
	ld hl,(0d206h)		;caa9   ; la pagina puesta en 0x4000
	push hl			;caac
	ld a,040h		;caad
	di			;caaf
	ld (06000h),a		;cab0   ; el banco de 0x4000
	ld hl,04000h		;cab3
	ld de,04001h		;cab6
	ld bc,01fffh		;cab9   ; 8191 bytes
	ld (hl),0ffh		;cabc   ; 0xFF: ni marcas ni nada
	ldir		;cabe
	jr pi_sale		;cac0
apunta_dibujo:		; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
	cp 0ffh		;cac2   ; 0xFF: el final o nada
	ret z			;cac4   ; 0xFF no se pinta
	push hl			;cac5
	ld hl,(0d6aah)		;cac6   ; por donde va esa lista
	pop bc			;cac9
	ld (hl),c			;caca   ; la lista a la que pertenece
	inc hl			;cacb
	ld (hl),b			;cacc
	inc hl			;cacd
	ld (hl),a			;cace   ; que dibujo
	inc hl			;cacf
	ld (hl),d			;cad0   ; la columna
	inc hl			;cad1
	ld (hl),e			;cad2   ; y la linea
	inc hl			;cad3
	ld (0d6aah),hl		;cad4   ; por donde va esa lista
	ld a,(0d6a9h)		;cad7   ; cuantos dibujos hay en la lista
	inc a			;cada
	ld (0d6a9h),a		;cadb   ; cuantos dibujos hay en la lista
	ret			;cade
pinta_lista:		; Pinta todos los dibujos de la lista, del ultimo al primero: el heroe queda encima
	call espera_vdp		;cadf   ; Espera a que el VDP acabe
	ld a,(0d6a9h)		;cae2   ; cuantos dibujos hay en la lista
	dec a			;cae5
	ld e,a			;cae6
	ld d,000h		;cae7
	ld l,e			;cae9   ; cinco bytes por dibujo
	ld h,d			;caea
	add hl,hl			;caeb
	add hl,hl			;caec   ; por 4
	add hl,de			;caed
	ld de,(0d27fh)		;caee   ; la lista de lo que hay que pintar
	add hl,de			;caf2
	inc a			;caf3
L_CAF4:
	or a			;caf4   ; quedan?
	jp z,L_CB44		;caf5
	push af			;caf8
	push hl			;caf9
	ld e,(hl)			;cafa
	inc hl			;cafb
	ld d,(hl)			;cafc   ; una palabra, a DE
	inc hl			;cafd
	ld a,(hl)			;cafe   ; el dibujo
	inc hl			;caff
	ex de,hl			;cb00
	cp 0ffh		;cb01   ; 0xFF: el final o nada
	jp z,L_CB3A		;cb03   ; 0xFF: hueco
	push de			;cb06
	call dibujo_de_lista		;cb07   ; Pagina, direccion y bytes del dibujo A de la lista
	call pon_en_4000		;cb0a   ; La pagina de 16 KB A, en 0x4000
	pop de			;cb0d
	ld a,(de)			;cb0e   ; la casilla
	inc de			;cb0f
	ld c,a			;cb10
	add a,a			;cb11
	add a,c			;cb12   ; seis puntos por casilla
	add a,004h		;cb13
	ld (0d6ach),a		;cb15   ; columna, en bytes
	ld a,(de)			;cb18   ; la linea
	ld (0d6adh),a		;cb19   ; la linea; y en el byte siguiente, la pagina
	call pinta_dibujo		;cb1c   ; Pinta un dibujo con transparencia
	xor a			;cb1f   ; a cero
	di			;cb20   ; el cartucho, como estaba
	ld (0d206h),a		;cb21   ; la pagina puesta en 0x4000
	ld (06000h),a		;cb24   ; el banco de 0x4000
	inc a			;cb27
	ld (06800h),a		;cb28   ; el de 0x6000
	ld a,01fh		;cb2b
	ld (0d207h),a		;cb2d   ; la pagina puesta en 0x8000
	sla a		;cb30
	ld (07000h),a		;cb32   ; el de 0x8000
	inc a			;cb35
	ld (07800h),a		;cb36   ; el de 0xA000
	ei			;cb39
L_CB3A:
	pop hl			;cb3a
	ld bc,0fffbh		;cb3b   ; cinco bytes atras
	add hl,bc			;cb3e
	pop af			;cb3f
	dec a			;cb40
	jp L_CAF4		;cb41   ; a: quedan
L_CB44:
	ret			;cb44
pinta_dibujo:		; Pinta un dibujo con transparencia: cada linea se lee de la VRAM, se mezcla y se escribe
	ld a,(hl)			;cb45   ; los dos primeros bytes: cuanto baja y cuantas lineas
	add a,006h		;cb46   ; seis lineas de margen de arriba
	ld c,a			;cb48
	inc hl			;cb49
	ld a,(hl)			;cb4a   ; cuantas lineas tiene
	inc hl			;cb4b
	ex de,hl			;cb4c
	ex af,af'			;cb4d
	ld a,(0d28fh)		;cb4e   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;cb51   ; la pagina que se pinta
	rrca			;cb53
	add a,001h		;cb54
	ld h,a			;cb56
	ld a,(0d6adh)		;cb57   ; la linea; y en el byte siguiente, la pagina
	add a,c			;cb5a
	ld l,a			;cb5b
	ld (0d6adh),hl		;cb5c   ; la linea; y en el byte siguiente, la pagina
	ex af,af'			;cb5f
	ld b,a			;cb60
	exx			;cb61
	ld de,0cd64h		;cb62   ; la tabla de girar, que luego no usa: gira con `rrca`
	exx			;cb65
	ld hl,(0d277h)		;cb66   ; bit 7: del reves
	ld a,(hl)			;cb69   ; el bit de darle la vuelta
	and 080h		;cb6a
	jp nz,pd_del_reves		;cb6c
L_CB6F:
	push bc			;cb6f
	ld a,(0d6adh)		;cb70   ; fuera de la ventana no pinta: por arriba, menos de 6
	cp 006h		;cb73
	jp c,L_CB7D		;cb75
	cp 0ceh		;cb78   ; por abajo, 0xCE; con el letrero o el heroe, 0x82
	jp c,L_CB88		;cb7a
L_CB7D:
	ex de,hl			;cb7d
	inc hl			;cb7e
	ld e,(hl)			;cb7f   ; salta la linea entera
	ld d,000h		;cb80
	inc hl			;cb82
	add hl,de			;cb83
	ex de,hl			;cb84
	jp L_CC53		;cb85   ; a: la linea siguiente
L_CB88:
	ex de,hl			;cb88
	ld a,(0d6ach)		;cb89   ; columna, en bytes
	add a,(hl)			;cb8c   ; el hueco de la izquierda
	inc hl			;cb8d
	ld b,a			;cb8e
	ex de,hl			;cb8f
	ld a,(de)			;cb90   ; los bytes de la linea
	inc de			;cb91
	ld c,a			;cb92
	push bc			;cb93
	exx			;cb94
	pop bc			;cb95
	exx			;cb96
	or a			;cb97
	jp z,L_CC53		;cb98   ; linea vacia
	ld l,c			;cb9b
	ld h,000h		;cb9c
	add hl,de			;cb9e
	push hl			;cb9f
	ld a,b			;cba0
	sub 004h		;cba1
	cp 078h		;cba3   ; recorta por la izquierda
	jp c,L_CBB6		;cba5
	exx			;cba8
	ld a,b			;cba9
	add a,c			;cbaa
	sub 004h		;cbab
	ld b,a			;cbad
	ld a,c			;cbae
	sub b			;cbaf   ; lo que se queda fuera
	exx			;cbb0
	ld b,004h		;cbb1
	jp L_CBCB		;cbb3
L_CBB6:
	ld a,b			;cbb6
	add a,c			;cbb7   ; y por la derecha
	cp 07ch		;cbb8
	jp c,L_CBC7		;cbba
	exx			;cbbd
	ld a,07ch		;cbbe
	sub b			;cbc0   ; lo que cabe
	ld b,a			;cbc1
	exx			;cbc2
	xor a			;cbc3
	jp L_CBCB		;cbc4
L_CBC7:
	exx			;cbc7
	ld b,c			;cbc8
	exx			;cbc9
	xor a			;cbca
L_CBCB:
	exx			;cbcb
	ex af,af'			;cbcc
	ld a,b			;cbcd
	exx			;cbce
	dec a			;cbcf
	cp 078h		;cbd0
	jp nc,L_CC52		;cbd2   ; nada que pintar
	ex af,af'			;cbd5
	ld l,a			;cbd6
	ld h,000h		;cbd7
	add hl,de			;cbd9
	ex de,hl			;cbda
	ld hl,(0d6adh)		;cbdb   ; la linea; y en el byte siguiente, la pagina
	add hl,hl			;cbde   ; la linea, por 128 bytes
	srl l		;cbdf
	sla b		;cbe1   ; la columna
	srl l		;cbe3
	rr b		;cbe5   ; sumadas sin sumar
	ld a,l			;cbe7
	and 03fh		;cbe8   ; los seis del medio
	ld l,a			;cbea
	ld a,b			;cbeb
	ld (0d20dh),a		;cbec   ; un hueco para apuntar: la VRAM, una ficha
	ld (0d20eh),hl		;cbef   ; el resto de la direccion de VRAM
	ld a,(0d210h)		;cbf2   ; el puerto del VDP, el de leer
	inc a			;cbf5   ; el puerto de los registros
	ld c,a			;cbf6
	di			;cbf7   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;cbf8   ; los tres bits altos de la direccion...
	ld a,08eh		;cbfa
	out (c),a		;cbfc   ; ...a R#14
	out (c),b		;cbfe
	out (c),l		;cc00
	dec c			;cc02   ; lee la linea
	exx			;cc03
	ld a,b			;cc04
	exx			;cc05
	ld b,a			;cc06
	ld hl,(0d27bh)		;cc07   ; bufer de una linea
	ld a,(0d211h)		;cc0a   ; el puerto del VDP, el de escribir
	inc a			;cc0d   ; el puerto del estado
	ld c,a			;cc0e
	dec c			;cc0f
	inir		;cc10
	ei			;cc12
	exx			;cc13
	ld a,b			;cc14
	exx			;cc15
	ld b,a			;cc16
	ld hl,(0d27bh)		;cc17   ; bufer de una linea
L_CC1A:
	ld a,(de)			;cc1a   ; el byte 0 deja ver el fondo; dos puntos a la vez
	or a			;cc1b   ; transparente
	jp z,L_CC20		;cc1c
	ld (hl),a			;cc1f
L_CC20:
	inc hl			;cc20
	inc de			;cc21
	dec b			;cc22
	jp nz,L_CC29		;cc23
	jp L_CC2C		;cc26
L_CC29:
	jp L_CC1A		;cc29   ; a: el byte 0 deja ver el fondo; dos puntos a la vez
L_CC2C:
	ld a,(0d20dh)		;cc2c   ; un hueco para apuntar: la VRAM, una ficha
	ld b,a			;cc2f
	ld hl,(0d20eh)		;cc30   ; el resto de la direccion de VRAM
	ld a,l			;cc33
	or 040h		;cc34   ; el bit de escribir
	ld l,a			;cc36
	ld a,(0d210h)		;cc37   ; el puerto del VDP, el de leer
	inc a			;cc3a   ; el puerto de los registros
	ld c,a			;cc3b
	di			;cc3c   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;cc3d   ; los tres bits altos de la direccion...
	ld a,08eh		;cc3f
	out (c),a		;cc41   ; ...a R#14
	out (c),b		;cc43
	out (c),l		;cc45   ; el bit de escribir
	dec c			;cc47
	exx			;cc48
	ld a,b			;cc49
	exx			;cc4a   ; y la escribe
	ld b,a			;cc4b
	ld hl,(0d27bh)		;cc4c   ; bufer de una linea
	otir		;cc4f
	ei			;cc51
L_CC52:
	pop de			;cc52
L_CC53:
	ld hl,0d6adh		;cc53   ; la linea siguiente
	inc (hl)			;cc56   ; uno mas
	pop bc			;cc57
	dec b			;cc58
	jp nz,L_CC5F		;cc59
	jp L_CC62		;cc5c
L_CC5F:
	jp L_CB6F		;cc5f   ; otra vuelta
L_CC62:
	jp L_CD63		;cc62
pd_del_reves:
	push bc			;cc65
	ld a,(0d6adh)		;cc66   ; la linea; y en el byte siguiente, la pagina
	cp 006h		;cc69
	jp c,L_CC73		;cc6b
	cp 0ceh		;cc6e
	jp c,L_CC7E		;cc70   ; a: la columna, desde el otro lado
L_CC73:
	ex de,hl			;cc73
	inc hl			;cc74
	ld e,(hl)			;cc75
	ld d,000h		;cc76
	inc hl			;cc78
	add hl,de			;cc79
	ex de,hl			;cc7a
	jp L_CD54		;cc7b   ; a: la linea siguiente
L_CC7E:
	ex de,hl			;cc7e   ; la columna, desde el otro lado
	ld a,(0d6ach)		;cc7f   ; columna, en bytes
	sub (hl)			;cc82
	inc hl			;cc83
	ld b,a			;cc84
	ex de,hl			;cc85
	ld a,(de)			;cc86
	inc de			;cc87
	ld c,a			;cc88
	push bc			;cc89
	exx			;cc8a
	pop bc			;cc8b
	ld de,0cd64h		;cc8c
	exx			;cc8f
	or a			;cc90
	jp z,L_CD54		;cc91   ; a: la linea siguiente
	ld a,b			;cc94
	ld l,c			;cc95
	ld h,000h		;cc96
	add hl,de			;cc98
	push hl			;cc99
	ld a,b			;cc9a
	cp 07ch		;cc9b
	jp c,L_CCAC		;cc9d   ; el dibujo se lee de derecha a izquierda
	sub c			;cca0
	ld b,a			;cca1
	ld a,07ch		;cca2
	sub b			;cca4
	exx			;cca5
	ld b,a			;cca6
	ld a,c			;cca7
	exx			;cca8
	jp L_CCC7		;cca9
L_CCAC:
	ld a,b			;ccac
	sub c			;ccad
	sub 004h		;ccae
	cp 078h		;ccb0
	jp c,L_CCC0		;ccb2
	exx			;ccb5
	ld a,b			;ccb6
	sub 004h		;ccb7
	ld b,a			;ccb9
	exx			;ccba
	ld b,004h		;ccbb
	jp L_CCC7		;ccbd
L_CCC0:
	ld a,b			;ccc0
	sub c			;ccc1
	ld b,a			;ccc2
	exx			;ccc3
	ld b,c			;ccc4
	ld a,c			;ccc5
	exx			;ccc6
L_CCC7:
	exx			;ccc7
	ex af,af'			;ccc8
	ld a,b			;ccc9
	exx			;ccca
	dec a			;cccb
	cp 078h		;cccc
	jp nc,L_CD53		;ccce
	ex af,af'			;ccd1
	dec a			;ccd2
	ld l,a			;ccd3
	ld h,000h		;ccd4
	add hl,de			;ccd6
	ex de,hl			;ccd7
	ld hl,(0d6adh)		;ccd8   ; la linea; y en el byte siguiente, la pagina
	add hl,hl			;ccdb   ; la linea, por 128 bytes
	srl l		;ccdc
	sla b		;ccde   ; la columna
	srl l		;cce0
	rr b		;cce2   ; sumadas sin sumar
	ld a,l			;cce4
	and 03fh		;cce5   ; los seis del medio
	ld l,a			;cce7
	ld a,b			;cce8
	ld (0d20dh),a		;cce9   ; un hueco para apuntar: la VRAM, una ficha
	ld (0d20eh),hl		;ccec   ; el resto de la direccion de VRAM
	ld a,(0d210h)		;ccef   ; el puerto del VDP, el de leer
	inc a			;ccf2   ; el puerto de los registros
	ld c,a			;ccf3
	di			;ccf4   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;ccf5   ; los tres bits altos de la direccion...
	ld a,08eh		;ccf7
	out (c),a		;ccf9   ; ...a R#14
	out (c),b		;ccfb
	out (c),l		;ccfd
	dec c			;ccff
	exx			;cd00
	ld a,b			;cd01
	exx			;cd02
	ld b,a			;cd03
	ld hl,(0d27bh)		;cd04   ; bufer de una linea
	ld a,(0d211h)		;cd07   ; el puerto del VDP, el de escribir
	inc a			;cd0a   ; el puerto del estado
	ld c,a			;cd0b
	dec c			;cd0c
	inir		;cd0d
	ei			;cd0f
	exx			;cd10
	ld a,b			;cd11
	exx			;cd12
	ld b,a			;cd13
	ld hl,(0d27bh)		;cd14   ; bufer de una linea
L_CD17:
	ld a,(de)			;cd17
	rrca			;cd18   ; los dos puntos del byte, cambiados
	rrca			;cd19
	rrca			;cd1a
	rrca			;cd1b   ; 4 bits a la derecha
	or a			;cd1c   ; transparente
	jp z,L_CD21		;cd1d
	ld (hl),a			;cd20
L_CD21:
	inc hl			;cd21
	dec de			;cd22
	dec b			;cd23
	jp nz,L_CD2A		;cd24
	jp L_CD2D		;cd27
L_CD2A:
	jp L_CD17		;cd2a   ; otra vuelta
L_CD2D:
	ld a,(0d20dh)		;cd2d   ; un hueco para apuntar: la VRAM, una ficha
	ld b,a			;cd30
	ld hl,(0d20eh)		;cd31   ; el resto de la direccion de VRAM
	ld a,l			;cd34
	or 040h		;cd35   ; el bit de escribir
	ld l,a			;cd37
	ld a,(0d210h)		;cd38   ; el puerto del VDP, el de leer
	inc a			;cd3b   ; el puerto de los registros
	ld c,a			;cd3c
	di			;cd3d   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;cd3e   ; los tres bits altos de la direccion...
	ld a,08eh		;cd40
	out (c),a		;cd42   ; ...a R#14
	out (c),b		;cd44
	out (c),l		;cd46
	dec c			;cd48
	exx			;cd49
	ld a,b			;cd4a
	exx			;cd4b
	ld b,a			;cd4c
	ld hl,(0d27bh)		;cd4d   ; bufer de una linea
	otir		;cd50
	ei			;cd52
L_CD53:
	pop de			;cd53
L_CD54:
	ld hl,0d6adh		;cd54   ; la linea siguiente
	inc (hl)			;cd57   ; uno mas
	pop bc			;cd58
	dec b			;cd59
	jp nz,L_CD60		;cd5a
	jp L_CD63		;cd5d
L_CD60:
	jp pd_del_reves		;cd60
L_CD63:
	ret			;cd63

; ----------------------------------------------------------------------
; DATOS giro_de_puntos: Un byte con sus dos puntos cambiados: aqui, los 256
;   0xcd64..0xce64  (256 bytes)
DATA_giro_de_puntos:
	defb 000h,010h,020h,030h,040h,050h,060h,070h,080h,090h,0a0h,0b0h,0c0h,0d0h,0e0h,0f0h	; cd64  .. 0@P`p........
	defb 001h,011h,021h,031h,041h,051h,061h,071h,081h,091h,0a1h,0b1h,0c1h,0d1h,0e1h,0f1h	; cd74  ..!1AQaq........
	defb 002h,012h,022h,032h,042h,052h,062h,072h,082h,092h,0a2h,0b2h,0c2h,0d2h,0e2h,0f2h	; cd84  .."2BRbr........
	defb 003h,013h,023h,033h,043h,053h,063h,073h,083h,093h,0a3h,0b3h,0c3h,0d3h,0e3h,0f3h	; cd94  ..#3CScs........
	defb 004h,014h,024h,034h,044h,054h,064h,074h,084h,094h,0a4h,0b4h,0c4h,0d4h,0e4h,0f4h	; cda4  ..$4DTdt........
	defb 005h,015h,025h,035h,045h,055h,065h,075h,085h,095h,0a5h,0b5h,0c5h,0d5h,0e5h,0f5h	; cdb4  ..%5EUeu........
	defb 006h,016h,026h,036h,046h,056h,066h,076h,086h,096h,0a6h,0b6h,0c6h,0d6h,0e6h,0f6h	; cdc4  ..&6FVfv........
	defb 007h,017h,027h,037h,047h,057h,067h,077h,087h,097h,0a7h,0b7h,0c7h,0d7h,0e7h,0f7h	; cdd4  ..'7GWgw........
	defb 008h,018h,028h,038h,048h,058h,068h,078h,088h,098h,0a8h,0b8h,0c8h,0d8h,0e8h,0f8h	; cde4  ..(8HXhx........
	defb 009h,019h,029h,039h,049h,059h,069h,079h,089h,099h,0a9h,0b9h,0c9h,0d9h,0e9h,0f9h	; cdf4  ..)9IYiy........
	defb 00ah,01ah,02ah,03ah,04ah,05ah,06ah,07ah,08ah,09ah,0aah,0bah,0cah,0dah,0eah,0fah	; ce04  ..*:JZjz........
	defb 00bh,01bh,02bh,03bh,04bh,05bh,06bh,07bh,08bh,09bh,0abh,0bbh,0cbh,0dbh,0ebh,0fbh	; ce14  ..+.K[k{........
	defb 00ch,01ch,02ch,03ch,04ch,05ch,06ch,07ch,08ch,09ch,0ach,0bch,0cch,0dch,0ech,0fch	; ce24  ..,<L\l|........
	defb 00dh,01dh,02dh,03dh,04dh,05dh,06dh,07dh,08dh,09dh,0adh,0bdh,0cdh,0ddh,0edh,0fdh	; ce34  ..-=M]m}........
	defb 00eh,01eh,02eh,03eh,04eh,05eh,06eh,07eh,08eh,09eh,0aeh,0beh,0ceh,0deh,0eeh,0feh	; ce44  ...>N^n~........
	defb 00fh,01fh,02fh,03fh,04fh,05fh,06fh,07fh,08fh,09fh,0afh,0bfh,0cfh,0dfh,0efh,0ffh	; ce54  ../?O_o.........

; ======================================================================
; CODIGO 0xce64..0xd035  (465 bytes)
; ======================================================================


pantalla:		; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
	push hl			;ce64   ; guarda los registros que va a usar
	push de			;ce65
	push bc			;ce66
	ld hl,(0d206h)		;ce67   ; la pagina puesta en 0x4000
	push hl			;ce6a
	ex af,af'			;ce6b
	ld a,d			;ce6c   ; la columna y la linea
	ld (0d6ach),a		;ce6d   ; columna, en bytes
	ld a,e			;ce70
	ld (0d6adh),a		;ce71   ; la linea; y en el byte siguiente, la pagina
	ld a,001h		;ce74   ; la pagina 0x01
	call pon_en_4000		;ce76   ; La pagina de 16 KB A, en 0x4000
	inc a			;ce79
	call pon_en_8000		;ce7a   ; La pagina de 16 KB A, en 0x8000
	ex af,af'			;ce7d
	ld e,a			;ce7e
	add a,a			;ce7f   ; cinco bytes por pantalla
	add a,a			;ce80   ; por 4
	add a,e			;ce81   ; por cinco
	ld l,a			;ce82
	ld h,000h		;ce83
	ld de,(0403eh)		;ce85
	add hl,de			;ce89
	ld a,(hl)			;ce8a   ; la pagina
	inc hl			;ce8b
	ld e,(hl)			;ce8c
	inc hl			;ce8d
	ld d,(hl)			;ce8e   ; una palabra, a DE
	inc hl			;ce8f
	ld c,(hl)			;ce90
	inc hl			;ce91
	ld b,(hl)			;ce92   ; una palabra, a BC
	ex de,hl			;ce93
	call pon_en_4000		;ce94   ; La pagina de 16 KB A, en 0x4000
	inc a			;ce97
	call pon_en_8000		;ce98   ; La pagina de 16 KB A, en 0x8000
	ld de,00200h		;ce9b
	call baja_a_ram		;ce9e   ; la baja a 0x0200
	push de			;cea1
	call ram_dentro		;cea2   ; RAM en 0x4000-0xBFFF, en lugar del cartucho
	ld hl,00200h		;cea5
	call descomprime		;cea8   ; Repeticiones de lo ya visto, series de grupos y trozos tal cual
	xor a			;ceab
	ld hl,(0d277h)		;ceac   ; del derecho
	ld (hl),a			;ceaf
	pop hl			;ceb0
	call espera_vdp		;ceb1   ; y la pinta como un dibujo mas
	call pinta_dibujo		;ceb4   ; Pinta un dibujo con transparencia
	call ram_fuera		;ceb7   ; Vuelve el cartucho a 0x4000-0xBFFF
	pop hl			;ceba
	ld a,l			;cebb
	call pon_en_4000		;cebc   ; La pagina de 16 KB A, en 0x4000
	ld a,h			;cebf
	call pon_en_8000		;cec0   ; La pagina de 16 KB A, en 0x8000
	pop bc			;cec3   ; y los deja como estaban
	pop de			;cec4
	pop hl			;cec5
	ret			;cec6
baja_a_ram:		; Baja lo comprimido a la RAM de 0x0200, de 2 en 2 KB
	push de			;cec7
	push hl			;cec8
	ld l,c			;cec9
	ld h,b			;ceca
	ld de,00800h		;cecb
	or a			;cece
	sbc hl,de		;cecf   ; quedan mas de 2 KB?
	ld de,(0d277h)		;ced1   ; bufer grande
	jr c,L_CEF8		;ced5
	ld c,l			;ced7
	ld b,h			;ced8
	pop hl			;ced9
	push bc			;ceda
	ld bc,00800h		;cedb
	call copia		;cede
	call ram_dentro		;cee1   ; los trae con el cartucho puesto
	pop bc			;cee4
	pop de			;cee5
	push bc			;cee6
	push hl			;cee7
	ld hl,(0d277h)		;cee8   ; bufer grande
	ld bc,00800h		;ceeb
	call copia		;ceee   ; y los deja con la RAM
	pop hl			;cef1
	pop bc			;cef2
	call ram_fuera		;cef3   ; Vuelve el cartucho a 0x4000-0xBFFF
	jr baja_a_ram		;cef6
L_CEF8:
	pop hl			;cef8
	push bc			;cef9
	call copia		;cefa
	call ram_dentro		;cefd   ; RAM en 0x4000-0xBFFF, en lugar del cartucho
	pop bc			;cf00
	pop de			;cf01
	ld hl,(0d277h)		;cf02   ; bufer grande
	call copia		;cf05
	call ram_fuera		;cf08   ; Vuelve el cartucho a 0x4000-0xBFFF
	ret			;cf0b
copia:
	ldi		;cf0c
	ld a,b			;cf0e   ; quedan?
	or c			;cf0f
	jr nz,copia		;cf10
	ret			;cf12
descomprime:		; Repeticiones de lo ya visto, series de grupos y trozos tal cual
	inc hl			;cf13
	inc hl			;cf14
	ld a,(hl)			;cf15   ; el largo de lo comprimido
	inc hl			;cf16
	ld c,a			;cf17
	ld a,(hl)			;cf18
	inc hl			;cf19
	ld b,a			;cf1a
	jr de_empieza		;cf1b
prepara_ventana:		; 2 KB a cero
	push hl			;cf1d   ; guarda los registros que va a usar
	push de			;cf1e
	push bc			;cf1f
	xor a			;cf20   ; a cero
	ld (0d6b3h),a		;cf21   ; por donde va la ventana
	ld (0d6b4h),a		;cf24   ; y su parte alta
	ld hl,(0d277h)		;cf27   ; bufer grande
	ld de,00800h		;cf2a
	ld c,000h		;cf2d   ; la ventana, a cero
	call llena		;cf2f
	pop bc			;cf32   ; y los deja como estaban
	pop de			;cf33
	pop hl			;cf34
	ret			;cf35
de_empieza:
	call prepara_ventana		;cf36   ; donde acaba
	push hl			;cf39
	add hl,bc			;cf3a
	ld a,l			;cf3b
	ld (0d6b5h),a		;cf3c   ; donde acaba lo comprimido
	ld a,h			;cf3f
	ld (0d6b6h),a		;cf40   ; y su parte alta
	pop hl			;cf43
de_orden:		; Una orden; se para en 0xB800
	ld a,d			;cf44   ; ha llenado la RAM hasta 0xB800?
	cp 0b8h		;cf45
	ret nc			;cf47
	ld a,(0d6b6h)		;cf48   ; se ha acabado lo comprimido?
	cp h			;cf4b
	ret c			;cf4c
	jr nz,L_CF55		;cf4d
	ld a,(0d6b5h)		;cf4f   ; donde acaba lo comprimido
	cp l			;cf52
	ret c			;cf53
	ret z			;cf54
L_CF55:
	ld bc,de_orden		;cf55
	push bc			;cf58
	ld a,(hl)			;cf59
	inc hl			;cf5a   ; que orden es?
	bit 7,a		;cf5b
	jr nz,L_CF62		;cf5d   ; a: 10: de 1 a 64 bytes tal cual
	jp de_atras		;cf5f   ; 0
L_CF62:
	bit 6,a		;cf62   ; 10: de 1 a 64 bytes tal cual
	jr nz,L_CF76		;cf64   ; a: 11: un grupo de 1 a 4 bytes, repetido
	and 03fh		;cf66   ; de 1 a 64
	inc a			;cf68
	ld b,a			;cf69
L_CF6A:
	push bc			;cf6a   ; un byte tal cual
	ld a,(hl)			;cf6b
	ld (de),a			;cf6c
	inc de			;cf6d
	call de_a_ventana		;cf6e   ; Apunta el byte en la ventana
	pop bc			;cf71
	dec b			;cf72
	jr nz,L_CF6A		;cf73   ; a: un byte tal cual
	ret			;cf75
L_CF76:
	push af			;cf76   ; 11: un grupo de 1 a 4 bytes, repetido
	bit 5,a		;cf77   ; bit 5: la cuenta, de 11 bits
	jr z,L_CF83		;cf79   ; a: si no, de 3 bits
	and 007h		;cf7b
	ld b,a			;cf7d
	ld a,(hl)			;cf7e
	inc hl			;cf7f
	ld c,a			;cf80
	jr L_CF88		;cf81
L_CF83:
	and 007h		;cf83   ; si no, de 3 bits
	ld c,a			;cf85
	ld b,000h		;cf86
L_CF88:
	inc bc			;cf88
	inc bc			;cf89
	pop af			;cf8a
	rra			;cf8b
	rra			;cf8c   ; dos veces mas
	rra			;cf8d   ; 3 bits a la derecha
	and 003h		;cf8e
	inc a			;cf90   ; de cuantos es el grupo, menos uno
	ld (0d6b8h),a		;cf91   ; de cuantos es el grupo
L_CF94:
	push hl			;cf94   ; el grupo entero
	push bc			;cf95
	ld a,(0d6b8h)		;cf96   ; de cuantos es el grupo
	ld (0d6b9h),a		;cf99   ; los que faltan del grupo
L_CF9C:
	ld a,(hl)			;cf9c
	ld (de),a			;cf9d
	inc de			;cf9e
	call de_a_ventana		;cf9f   ; Apunta el byte en la ventana
	ld a,(0d6b9h)		;cfa2   ; los que faltan del grupo
	dec a			;cfa5
	ld (0d6b9h),a		;cfa6   ; los que faltan del grupo
	jr nz,L_CF9C		;cfa9   ; otra vuelta
	pop bc			;cfab
	pop hl			;cfac
	dec bc			;cfad   ; las veces
	ld a,b			;cfae   ; quedan?
	or c			;cfaf
	jr nz,L_CF94		;cfb0   ; a: el grupo entero
	ld a,(0d6b8h)		;cfb2   ; de cuantos es el grupo
	ld c,a			;cfb5
	ld b,000h		;cfb6
	add hl,bc			;cfb8
	ret			;cfb9   ; y salta el grupo
de_atras:		; 0: hasta 17 bytes de la ventana de 2 KB
	push hl			;cfba
	ld h,000h		;cfbb
	ld l,a			;cfbd   ; doce bits: cuanto hacia atras
	add hl,hl			;cfbe
	add hl,hl			;cfbf
	add hl,hl			;cfc0
	add hl,hl			;cfc1   ; por 16
	ld c,l			;cfc2
	ld b,h			;cfc3
	pop hl			;cfc4
	ld a,(hl)			;cfc5
	rra			;cfc6
	rra			;cfc7
	rra			;cfc8
	rra			;cfc9   ; 4 bits a la derecha
	and 00fh		;cfca
	or c			;cfcc
	ld c,a			;cfcd
	dec bc			;cfce   ; restarlo es sumar el contrario
	ld a,c			;cfcf
	cpl			;cfd0
	ld c,a			;cfd1
	ld a,b			;cfd2
	cpl			;cfd3
	ld b,a			;cfd4
	push hl			;cfd5
	ld hl,0d6b3h		;cfd6   ; por donde va la ventana
	ld a,(hl)			;cfd9
	inc hl			;cfda
	ld h,(hl)			;cfdb
	ld l,a			;cfdc
	add hl,bc			;cfdd
	ld a,h			;cfde
	and 007h		;cfdf   ; la ventana da la vuelta a los 2 KB
	ld b,a			;cfe1
	ld c,l			;cfe2
	pop hl			;cfe3
	ld a,(hl)			;cfe4
	inc hl			;cfe5
	and 00fh		;cfe6
	add a,002h		;cfe8   ; de 2 a 17
	ld (0d6b7h),a		;cfea   ; cuantos repite
	push hl			;cfed   ; guarda los registros que va a usar
	push af			;cfee
	push de			;cfef
L_CFF0:
	ld hl,(0d277h)		;cff0   ; un byte de la ventana
	add hl,bc			;cff3
	ld a,(hl)			;cff4
	ld (de),a			;cff5
	inc de			;cff6
	inc bc			;cff7
	ld a,b			;cff8
	and 007h		;cff9   ; da la vuelta
	ld b,a			;cffb
	ld hl,0d6b7h		;cffc   ; cuantos repite
	dec (hl)			;cfff   ; uno menos
	jr nz,L_CFF0		;d000   ; a: un byte de la ventana
	pop hl			;d002
	pop af			;d003
L_D004:
	push af			;d004   ; y ahora se apuntan
	call de_a_ventana		;d005   ; Apunta el byte en la ventana
	pop af			;d008
	dec a			;d009
	jr nz,L_D004		;d00a   ; a: y ahora se apuntan
	pop hl			;d00c
	ret			;d00d
de_a_ventana:		; Apunta el byte en la ventana
	ld a,(0d6b3h)		;d00e   ; por donde va la ventana
	ld c,a			;d011
	ld a,(0d6b4h)		;d012   ; y su parte alta
	ld b,a			;d015
	push hl			;d016
	ld hl,(0d277h)		;d017   ; bufer grande
	add hl,bc			;d01a
	inc bc			;d01b
	ld a,c			;d01c
	ld (0d6b3h),a		;d01d   ; da la vuelta
	ld a,b			;d020
	and 007h		;d021
	ld (0d6b4h),a		;d023   ; y su parte alta
	ld c,l			;d026
	ld b,h			;d027
	pop hl			;d028
	ld a,(hl)			;d029
	inc hl			;d02a
	ld (bc),a			;d02b
	ret			;d02c
llena:
	ld (hl),c			;d02d
	inc hl			;d02e
	dec de			;d02f
	ld a,d			;d030   ; es cero?
	or e			;d031
	jr nz,llena		;d032
	ret			;d034
