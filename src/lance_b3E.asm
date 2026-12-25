; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x3E
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_800C:	equ 0x0800c

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l8039h:	equ 0x08039
l804bh:	equ 0x0804b

; ======================================================================
; CODIGO 0x8000..0x803d  (61 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 0x3E: el menu y sus once opciones, los conjuros, los puntos, guardar y recuperar, y el bucle principal =====
; ----------------------------------------------------------------------
me_lineas:
	call 07f33h		;8000   ; Escribe B textos seguidos desde HL
me_titulos:
	ld hl,0a9c0h		;8003   ; «Elegir héroe»
me_lista:
	ld (0d6a4h),hl		;8006   ; la lista del menu
me_once:
	ld a,00bh		;8009
	ld (0d6a6h),a		;800b   ; cuantas lineas tiene
me_bucle:		; El menu principal: letra, arriba o abajo, espacio o ESC
	ld a,007h		;800e
	exx			;8010
	push hl			;8011
	push de			;8012
	ld de,00017h		;8013   ; la fila 7: ESC
	ld hl,l8039h		;8016
	exx			;8019
	call 0c039h		;801a   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;801d
	pop de			;801e
	pop hl			;801f
	exx			;8020
	and 004h		;8021
	jp z,me_cierra		;8023   ; ESC o «Exit menu»
	call 06b08h		;8026   ; Teclas y mando, a 0xD475
	and 010h		;8029
	jr z,$+20		;802b
	ld hl,07f1dh		;802d   ; la opcion elegida, por la tabla de b01:7F1D
	ld a,(0d6a8h)		;8030   ; la elegida antes
	add a,a			;8033   ; dos bytes por entrada
	ld e,a			;8034
	ld d,000h		;8035
	add hl,de			;8037
	ld e,(hl)			;8038
L_8039:
	inc hl			;8039
	ld d,(hl)			;803a   ; una palabra, a DE
	ex de,hl			;803b   ; la palabra que habia en la tabla
	jp (hl)			;803c

; ----------------------------------------------------------------------
; DATOS salto_muerto_1: Un `jr` al que no llega nadie
;   0x803d..0x803f  (2 bytes)
DATA_salto_muerto_1:
	defb 018h,07fh	; 803d

; ======================================================================
; CODIGO 0x803f..0x807d  (62 bytes)
; ======================================================================


me_mueve:
	call me_letra		;803f   ; Si se aprieta la letra de una opcion, va a ella
	call me_sube_y_baja		;8042   ; Arriba y abajo en el menu principal
	jr $-55		;8045   ; otra vuelta
me_letra:		; Si se aprieta la letra de una opcion, va a ella
	push bc			;8047
	push hl			;8048
	xor a			;8049
	exx			;804a
L_804B:
	push hl			;804b
	push de			;804c
	ld de,00017h		;804d
	ld hl,l804bh		;8050
	exx			;8053
	call 0c039h		;8054   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;8057
	pop de			;8058
	pop hl			;8059
	exx			;805a
	ld b,00bh		;805b   ; 11 veces
	ld hl,0807dh		;805d   ; H, M, C, U, T, G, D, S, R, P y E, y un cero
L_8060:
	cp (hl)			;8060   ; con el de la tabla: h, M, C, U, T, G, D, S, R, P y E, y un cero
	jr nz,L_8077		;8061
	ld a,00bh		;8063
	sub b			;8065
	ld hl,0d6a7h		;8066   ; la linea elegida
	cp (hl)			;8069
	jr z,L_807A		;806a
	ld (0d6a7h),a		;806c   ; la linea elegida
	call me_marca		;806f   ; La linea de antes en negro y la elegida en color
	call 05a94h		;8072   ; Espera a que se suelten las teclas y el mando
	jr L_807A		;8075
L_8077:
	inc hl			;8077
	djnz L_8060		;8078   ; otra vuelta
L_807A:
	pop hl			;807a
	pop bc			;807b
	ret			;807c

; ----------------------------------------------------------------------
; DATOS letras_menu: H, M, C, U, T, G, D, S, R, P y E, y un cero
;   0x807d..0x8089  (12 bytes)
DATA_letras_menu:
	defb 068h,06dh,063h,075h,074h,067h,064h,073h,072h,070h,065h,000h	; 807d  hmcutgdsrpe.

; ======================================================================
; CODIGO 0x8089..0x8448  (959 bytes)
; ======================================================================


me_cifra:		; En las listas, si se aprieta una cifra, va a esa linea
	push de			;8089
	xor a			;808a
	exx			;808b   ; llamada a otra pagina, sin tocar los registros
	push hl			;808c   ; guarda los de repuesto
	push de			;808d
	ld de,00017h		;808e   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0804bh		;8091   ; b2E:804B: La letra que se aprieta
	exx			;8094
	call 0c039h		;8095   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;8098   ; los de repuesto, como estaban
	pop de			;8099
	pop hl			;809a
	exx			;809b
	ld e,a			;809c
	cp 030h		;809d
	jr c,L_80BC		;809f
	ld a,(0d6a6h)		;80a1   ; cuantas lineas tiene
	add a,02fh		;80a4
	cp e			;80a6
	jr c,L_80BC		;80a7
	ld a,(0d6a7h)		;80a9   ; la linea elegida
	ld d,a			;80ac
	ld a,e			;80ad
	sub 030h		;80ae
	cp d			;80b0
	jr z,L_80BC		;80b1
	ld (0d6a7h),a		;80b3   ; la linea elegida
	call ls_marca		;80b6   ; Lo mismo en una lista
	call 05a94h		;80b9   ; Espera a que se suelten las teclas y el mando
L_80BC:
	pop de			;80bc
	ret			;80bd
me_cierra:		; ESC o «Exit menu»: quita el letrero y lanza el conjuro elegido
	call 05745h		;80be   ; Quita el pergamino y vuelve a pintar la sala
	ld a,(0d4efh)		;80c1   ; 1: revisar los muertos al cerrar el menu
	cp 001h		;80c4
	call z,07d63h		;80c6   ; Revisa los muertos y busca los dibujos del que va delante
	ld a,(0d4edh)		;80c9   ; 1: conjuro de Raistlin al cerrar el menu
	or a			;80cc
	jr nz,L_80E6		;80cd   ; a: y la del de Raistlin, si le quedan cargas
	ld a,(0d4eeh)		;80cf   ; 1: conjuro del baculo al cerrar el menu
	or a			;80d2
	ret z			;80d3
	ld a,(0d4a5h)		;80d4   ; cargas del baculo azul
	or a			;80d7
	jr z,L_80DE		;80d8
	ld hl,(0d4b2h)		;80da   ; la rutina del conjuro del baculo
	jp (hl)			;80dd
L_80DE:
	call 056c4h		;80de   ; Abre el pergamino en la pagina que se ve
	ld hl,0a9b4h		;80e1   ; «El bastón de cristal azul / no tiene ningún poder / por ahora»
	jr me_avisa		;80e4
L_80E6:
	ld a,(0d4a3h)		;80e6   ; y la del de Raistlin, si le quedan cargas
	or a			;80e9
	jr nz,me_lanza		;80ea
	call 056c4h		;80ec   ; Abre el pergamino en la pagina que se ve
	ld hl,0a9b3h		;80ef   ; «El bastón de Magius no / tiene ningún poder / por ahora»
me_avisa:
	call 0c8c2h		;80f2   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;80f5   ; Espera el disparo o ESC
	jp 05745h		;80f8   ; Quita el pergamino y vuelve a pintar la sala
me_lanza:
	ld hl,(0d4b0h)		;80fb   ; la rutina del conjuro de Raistlin
	jp (hl)			;80fe
me_sube_y_baja:		; Arriba y abajo en el menu principal
	push hl			;80ff
	ld hl,me_marca		;8100
	call sube_y_baja		;8103   ; Cambia de linea, dando la vuelta, y la pinta con la rutina HL
	pop hl			;8106
	ret			;8107
ls_sube_y_baja:		; Cifras, arriba y abajo en una lista
	push hl			;8108
	call me_cifra		;8109   ; En las listas, si se aprieta una cifra, va a esa linea
	ld hl,ls_marca		;810c
	call sube_y_baja		;810f   ; Cambia de linea, dando la vuelta, y la pinta con la rutina HL
	pop hl			;8112
	ret			;8113
sube_y_baja:		; Cambia de linea, dando la vuelta, y la pinta con la rutina HL
	push hl			;8114
	call 06b08h		;8115   ; Teclas y mando, a 0xD475
	pop hl			;8118
	bit 2,a		;8119
	jr z,L_8137		;811b
	ld a,(0d6a6h)		;811d   ; cuantas lineas tiene
	ld e,a			;8120
	ld a,(0d6a7h)		;8121   ; la linea elegida
	inc a			;8124
	cp e			;8125
	jr nz,sb_pon		;8126
	xor a			;8128   ; a cero
sb_pon:
	ld (0d6a7h),a		;8129   ; la linea elegida
	push de			;812c
	ld de,sb_vuelve		;812d
	push de			;8130
	jp (hl)			;8131
sb_vuelve:
	call 05a94h		;8132   ; Espera a que se suelten las teclas y el mando
	pop de			;8135
	ret			;8136
L_8137:
	bit 0,a		;8137
	ret z			;8139
	ld a,(0d6a7h)		;813a   ; la linea elegida
	dec a			;813d
	jp p,sb_pon		;813e
	ld a,(0d6a6h)		;8141   ; cuantas lineas tiene
	dec a			;8144
	jr sb_pon		;8145
en_verde:		; Escribe el texto en el color 7
	ld a,007h		;8147   ; verde
	ld (0d6b2h),a		;8149   ; el color del texto
	call 0c8c2h		;814c   ; Escribe el texto cuyo numero hay en
	xor a			;814f   ; negro
	ld (0d6b2h),a		;8150   ; el color del texto
	ret			;8153
me_marca:		; La linea de antes en negro y la elegida en color
	xor a			;8154   ; negro
	ld (0d6b2h),a		;8155   ; el color del texto
	ld a,(0d6a8h)		;8158   ; la elegida antes
	call me_escribe		;815b
	ld a,00eh		;815e   ; blanco
	ld (0d6b2h),a		;8160   ; el color del texto
	ld a,(0d6a7h)		;8163   ; la linea elegida
	call me_escribe		;8166
	ld a,(0d6a7h)		;8169   ; la linea elegida
	ld (0d6a8h),a		;816c   ; la elegida antes
	xor a			;816f   ; negro
	ld (0d6b2h),a		;8170   ; el color del texto
	ret			;8173
me_escribe:
	ld hl,(0d6a4h)		;8174   ; la lista del menu
	push de			;8177
	ld e,a			;8178
	ld d,000h		;8179
	add hl,de			;817b
	pop de			;817c
	jp 0c8c2h		;817d   ; Escribe el texto cuyo numero hay en
ls_marca:		; Lo mismo en una lista
	xor a			;8180   ; negro
	ld (0d6b2h),a		;8181   ; el color del texto
	ld a,(0d6a8h)		;8184   ; la elegida antes
	call ls_escribe		;8187
	ld a,00eh		;818a   ; blanco
	ld (0d6b2h),a		;818c   ; el color del texto
	ld a,(0d6a7h)		;818f   ; la linea elegida
	call ls_escribe		;8192
	ld a,(0d6a7h)		;8195   ; la linea elegida
	ld (0d6a8h),a		;8198   ; la elegida antes
	xor a			;819b   ; negro
	ld (0d6b2h),a		;819c   ; el color del texto
	ret			;819f
ls_escribe:
	ld hl,(0d6a4h)		;81a0   ; la lista del menu
	or a			;81a3
	jp z,0c905h		;81a4   ; Los dos primeros bytes
	ld b,a			;81a7
L_81A8:
	push bc			;81a8
	inc hl			;81a9
	inc hl			;81aa
	ld bc,00120h		;81ab   ; 288 bytes
	xor a			;81ae
	cpir		;81af
	pop bc			;81b1
	djnz L_81A8		;81b2   ; otra vuelta
	jp 0c905h		;81b4   ; Los dos primeros bytes
op_heroes:		; Opcion H: cambia de puesto a dos heroes y enseña sus numeros
	call 07f42h		;81b7   ; Pinta el pergamino vacio
	ld a,0ffh		;81ba   ; todavia ninguno
	ld (0d4e9h),a		;81bc   ; el primero elegido; 0xFF, ninguno
L_81BF:
	xor a			;81bf
	ld b,006h		;81c0   ; 6 veces
	ld hl,0d4e3h		;81c2   ; la columna del recuadro
L_81C5:
	ld (hl),a			;81c5
	inc hl			;81c6
	djnz L_81C5		;81c7   ; otra vuelta
	ld de,0d4e3h		;81c9   ; la columna del recuadro
	call sitio_recuadro		;81cc   ; De fila y columna a puntos
	call 05c44h		;81cf   ; Pinta el recuadro del retrato
	call ficha_heroe		;81d2   ; Las seis caracteristicas y los puntos de golpe, en barras, y lo que lleva puesto
	call 05a75h		;81d5   ; Espera a que se suelte el disparo
L_81D8:
	call 06b08h		;81d8   ; los cursores mueven el recuadro
	ld a,007h		;81db
	exx			;81dd   ; llamada a otra pagina, sin tocar los registros
	push hl			;81de   ; guarda los de repuesto
	push de			;81df
	ld de,00017h		;81e0   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;81e3   ; b2E:8039: Lee la fila A del teclado
	exx			;81e6
	call 0c039h		;81e7   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;81ea   ; los de repuesto, como estaban
	pop de			;81eb
	pop hl			;81ec
	exx			;81ed
	and 004h		;81ee
	jp z,L_82C9		;81f0
	ld a,(0d475h)		;81f3   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	bit 4,a		;81f6
	jp nz,L_827E		;81f8   ; a: el espacio: el primero
	and 00fh		;81fb   ; las direcciones
	cp 002h		;81fd   ; solo a la derecha?
	jr nz,L_8207		;81ff   ; solo a la derecha: no
	ld hl,0d4e3h		;8201   ; la columna del recuadro
	inc (hl)			;8204   ; uno mas
	jr L_8223		;8205
L_8207:
	cp 008h		;8207   ; solo a la izquierda?
	jr nz,L_8211		;8209   ; solo a la izquierda: no
	ld hl,0d4e3h		;820b   ; la columna del recuadro
	dec (hl)			;820e   ; uno menos
	jr L_8223		;820f
L_8211:
	cp 004h		;8211   ; solo abajo?
	jr nz,L_821B		;8213   ; solo abajo: no
	ld hl,0d4e4h		;8215   ; su fila
	inc (hl)			;8218   ; uno mas
	jr L_8223		;8219
L_821B:
	cp 001h		;821b   ; solo arriba?
	jr nz,L_81D8		;821d   ; solo arriba: no
	ld hl,0d4e4h		;821f   ; su fila
	dec (hl)			;8222   ; uno menos
L_8223:
	ld a,(0d4e4h)		;8223   ; su fila
	and 001h		;8226
	ld (0d4e4h),a		;8228   ; su fila
	ld a,(0d4e3h)		;822b   ; la columna del recuadro
	and 003h		;822e
	ld (0d4e3h),a		;8230   ; la columna del recuadro
	ld c,a			;8233
	ld a,(0d4e4h)		;8234   ; su fila
	cp 001h		;8237
	ld a,c			;8239
	jr nz,L_823E		;823a
	add a,004h		;823c
L_823E:
	ld (0d4e7h),a		;823e   ; el puesto elegido
	ld a,(0d4e9h)		;8241   ; el primero elegido; 0xFF, ninguno
	ld e,a			;8244
	ld a,(0d4e8h)		;8245   ; el de antes
	cp e			;8248
	jr z,L_8254		;8249
	ld de,0d4e5h		;824b   ; la columna de antes
	call sitio_recuadro		;824e   ; De fila y columna a puntos
	call 05c40h		;8251   ; Borra el recuadro del retrato
L_8254:
	ld de,0d4e3h		;8254   ; la columna del recuadro
	call sitio_recuadro		;8257   ; De fila y columna a puntos
	call 05c44h		;825a   ; Pinta el recuadro del retrato
	ld a,(0d4e3h)		;825d   ; la columna del recuadro
	ld (0d4e5h),a		;8260   ; la columna de antes
	ld a,(0d4e4h)		;8263   ; su fila
	ld (0d4e6h),a		;8266   ; la fila de antes
	ld a,(0d4e7h)		;8269   ; el puesto elegido
	ld (0d4e8h),a		;826c   ; el de antes
	call ficha_heroe		;826f   ; Las seis caracteristicas y los puntos de golpe, en barras, y lo que lleva puesto
	call 05a94h		;8272   ; Espera a que se suelten las teclas y el mando
	jp L_81D8		;8275   ; a: los cursores mueven el recuadro
L_8278:
	call 05b1fh		;8278   ; Pinta los ocho retratos y sus barras
	jp 07fdfh		;827b   ; Vuelve al menu
L_827E:
	ld a,(0d4e9h)		;827e   ; el espacio: el primero...
	cp 0ffh		;8281   ; todavia ninguno?
	jr nz,L_8291		;8283   ; todavia ninguno: no
	ld a,(0d4e7h)		;8285   ; el puesto elegido
	ld (0d4e9h),a		;8288   ; el primero elegido; 0xFF, ninguno
	call 05a75h		;828b   ; Espera a que se suelte el disparo
	jp L_81BF		;828e   ; otra vuelta
L_8291:
	ld hl,0d37ch		;8291   ; y el segundo: se cambian
	ld e,l			;8294
	ld d,h			;8295
	ld a,(0d4e9h)		;8296   ; el primero elegido; 0xFF, ninguno
	ld c,a			;8299
	ld b,000h		;829a
	add hl,bc			;829c
	ex de,hl			;829d
	ld a,(0d4e7h)		;829e   ; el puesto elegido
	ld c,a			;82a1
	add hl,bc			;82a2
	ld a,(de)			;82a3
	ex af,af'			;82a4
	ld a,(hl)			;82a5
	push hl			;82a6
	ld hl,0d36ch		;82a7   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ld c,a			;82aa
	add hl,bc			;82ab
	ld a,(hl)			;82ac
	pop hl			;82ad
	or a			;82ae
	jr nz,L_8278		;82af   ; los muertos no se mueven
	push hl			;82b1
	ld hl,0d36ch		;82b2   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ex af,af'			;82b5
	ld c,a			;82b6
	add hl,bc			;82b7
	ld a,(hl)			;82b8
	pop hl			;82b9
	or a			;82ba
	jr nz,L_8278		;82bb   ; otra vuelta
	ld a,(hl)			;82bd
	ld (hl),c			;82be
	ld (de),a			;82bf
	call 0c4f4h		;82c0   ; los dibujos del que quede delante
	call 05b1fh		;82c3   ; Pinta los ocho retratos y sus barras
	jp 07fdfh		;82c6   ; Vuelve al menu
L_82C9:
	ld a,(0d4e7h)		;82c9   ; el puesto elegido
	ld c,a			;82cc
	call 05b2eh		;82cd   ; Pinta el retrato del puesto A
	ld a,(0d4e9h)		;82d0   ; el primero elegido; 0xFF, ninguno
	cp 0ffh		;82d3   ; todavia ninguno?
	jp z,07fdfh		;82d5   ; Vuelve al menu
	ld a,(0d4e9h)		;82d8   ; el primero elegido; 0xFF, ninguno
	ld c,a			;82db
	call 05b2eh		;82dc   ; Pinta el retrato del puesto A
	jp 07fdfh		;82df   ; Vuelve al menu
sitio_recuadro:		; De fila y columna a puntos
	ld a,(de)			;82e2
	ld hl,0a87ah		;82e3   ; La columna y la fila de los retratos, para el recuadro
	ld c,a			;82e6
	ld b,000h		;82e7
	add hl,bc			;82e9
	ld a,(hl)			;82ea   ; el dato de esa tabla
	ld (0d4eah),a		;82eb   ; columna del recuadro, en puntos
	inc de			;82ee
	ld a,(de)			;82ef
	ld hl,0a87eh		;82f0
	ld c,a			;82f3
	ld b,000h		;82f4
	add hl,bc			;82f6
	ld a,(hl)			;82f7   ; el dato de esa tabla
	ld (0d4ebh),a		;82f8   ; su linea
	ret			;82fb
ficha_heroe:		; Las seis caracteristicas y los puntos de golpe, en barras, y lo que lleva puesto
	call 07f42h		;82fc   ; Pinta el pergamino vacio
	ld a,(0d4e7h)		;82ff   ; el puesto elegido
	ld hl,0d37ch		;8302   ; el heroe que va delante, y detras los demas
	ld c,a			;8305
	ld b,000h		;8306
	add hl,bc			;8308
	ld c,(hl)			;8309
	push bc			;830a
	ld hl,0d36ch		;830b   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	add hl,bc			;830e
	ld a,(hl)			;830f
	ld (0d4ech),a		;8310   ; como esta el elegido
	sla c		;8313
	ld hl,0a97ah		;8315   ; Donde esta el numero de su nombre
	add hl,bc			;8318
	ld e,(hl)			;8319
	inc hl			;831a
	ld d,(hl)			;831b   ; una palabra, a DE
	ex de,hl			;831c   ; la palabra que habia en la tabla
	ld a,(0d4ech)		;831d   ; como esta el elegido
	or a			;8320
	jr z,L_8326		;8321
	ld hl,0a99ah		;8323   ; «El personaje está muerto»
L_8326:
	ld a,007h		;8326   ; verde
	ld (0d6b2h),a		;8328   ; el color del texto
	call 0c8c2h		;832b   ; Escribe el texto cuyo numero hay en
	xor a			;832e   ; esta muerto?
	ld (0d6b2h),a		;832f   ; el color del texto
	ld hl,0a9e5h		;8332   ; «             Mín.   Máx. / Fuerza       { / } / Inteligencia { / } / S»
	call 0c8c2h		;8335   ; Escribe el texto cuyo numero hay en
	pop hl			;8338
	add hl,hl			;8339
	ld c,l			;833a
	ld b,h			;833b
	add hl,hl			;833c
	add hl,hl			;833d
	add hl,hl			;833e
	add hl,hl			;833f   ; por 16
	or a			;8340
	sbc hl,bc		;8341   ; menos dos: 30 bytes por ficha
	ld bc,0d384h		;8343
	add hl,bc			;8346
	ld a,(0d4ech)		;8347   ; como esta el elegido
	or a			;834a
	ret nz			;834b
	ld e,024h		;834c   ; cada barra, en su linea
	call barra_ficha		;834e   ; La barra de una caracteristica
	ld e,02dh		;8351
	call barra_ficha		;8353   ; La barra de una caracteristica
	ld e,036h		;8356
	call barra_ficha		;8358   ; La barra de una caracteristica
	ld e,03fh		;835b
	call barra_ficha		;835d   ; La barra de una caracteristica
	ld e,048h		;8360
	call barra_ficha		;8362   ; La barra de una caracteristica
	ld e,051h		;8365
	call barra_ficha		;8367   ; La barra de una caracteristica
	ld e,063h		;836a
	call barra_ficha		;836c   ; La barra de una caracteristica
	ld a,011h		;836f
	ld (0d6b0h),a		;8371   ; la columna del texto
	ld a,06ah		;8374
	ld (0d6afh),a		;8376   ; la linea del texto
	dec hl			;8379
	dec hl			;837a
	dec hl			;837b
	dec hl			;837c
	push hl			;837d
	ld e,(hl)			;837e
	inc hl			;837f
	ld d,(hl)			;8380   ; una palabra, a DE
	ex de,hl			;8381   ; la palabra que habia en la tabla
	ld de,0000ah		;8382   ; entre 10
	call 05548h		;8385   ; HL / DE
	call 055f6h		;8388   ; Escribe HL en decimal, sin ceros delante
	ld hl,0a9e6h		;838b   ; «/ »
	call 0c8c2h		;838e   ; Escribe el texto cuyo numero hay en
	pop hl			;8391
	inc hl			;8392
	inc hl			;8393
	push hl			;8394
	ld e,(hl)			;8395
	inc hl			;8396
	ld d,(hl)			;8397   ; una palabra, a DE
	ex de,hl			;8398   ; la palabra que habia en la tabla
	ld de,0000ah		;8399   ; entre 10
	call 05548h		;839c   ; HL / DE
	call 055f6h		;839f   ; Escribe HL en decimal, sin ceros delante
	pop hl			;83a2
	inc hl			;83a3
	inc hl			;83a4
	ld e,(hl)			;83a5
	inc hl			;83a6
	ld d,(hl)			;83a7   ; una palabra, a DE
	ld a,e			;83a8   ; es cero?
	or d			;83a9
	ex de,hl			;83aa
	jr nz,L_83B0		;83ab
	ld hl,0a879h		;83ad   ; «No range Weapon»
L_83B0:
	ld a,073h		;83b0
	ld (0d6afh),a		;83b2   ; la linea del texto
	ld a,00ah		;83b5
	ld (0d6b0h),a		;83b7   ; la columna del texto
	call 0c8b8h		;83ba   ; Como C8C2, pero sigue donde estaba
	ret			;83bd
barra_ficha:		; La barra de una caracteristica: valor entre maximo
	push hl			;83be
	push de			;83bf
	ld e,(hl)			;83c0
	inc hl			;83c1
	ld d,(hl)			;83c2   ; una palabra, a DE
	inc hl			;83c3
	ld a,e			;83c4   ; es cero?
	or d			;83c5
	jr z,L_83DE		;83c6
	ld a,(hl)			;83c8
	inc hl			;83c9
	ld h,(hl)			;83ca
	ld l,a			;83cb
	add hl,hl			;83cc
	add hl,hl			;83cd
	add hl,hl			;83ce
	add hl,hl			;83cf   ; por 16
	call 05548h		;83d0   ; HL / DE
	ex de,hl			;83d3
	ld hl,004e0h		;83d4
	call 05548h		;83d7   ; HL / DE
	ld c,l			;83da
	ld a,l			;83db
	ld h,089h		;83dc
L_83DE:
	pop de			;83de
	or a			;83df
	call nz,pinta_barra		;83e0   ; Un rectangulo de E x 4 puntos
	pop hl			;83e3
	inc hl			;83e4
	inc hl			;83e5
	inc hl			;83e6
	inc hl			;83e7
	ret			;83e8
pinta_barra:		; Un rectangulo de E x 4 puntos
	push bc			;83e9
	call 0c4b6h		;83ea   ; Espera a que el VDP acabe
	pop bc			;83ed
	ld b,000h		;83ee
	ld a,h			;83f0
	ld hl,(0d26fh)		;83f1   ; bufer de 16 bytes: ordenes del VDP y musica
	ld (hl),a			;83f4
	inc hl			;83f5
	ld (hl),b			;83f6
	inc hl			;83f7
	ld (hl),e			;83f8
	inc hl			;83f9
	ld a,(0d28fh)		;83fa   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;83fd   ; la pagina que se pinta
	rrca			;83ff
	inc a			;8400   ; la pagina 1 o la 2
	ld (hl),a			;8401
	inc hl			;8402
	ld (hl),c			;8403
	inc hl			;8404
	ld (hl),b			;8405
	inc hl			;8406
	ld (hl),004h		;8407
	inc hl			;8409
	ld (hl),b			;840a
	inc hl			;840b
	ld (hl),007h		;840c
	inc hl			;840e
	ld (hl),b			;840f
	inc hl			;8410
	ld (hl),b			;8411
	ld hl,(0d26fh)		;8412   ; bufer de 16 bytes: ordenes del VDP y musica
	exx			;8415   ; llamada a otra pagina, sin tocar los registros
	push hl			;8416   ; guarda los de repuesto
	push de			;8417
	ld de,00017h		;8418   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08024h		;841b   ; b2E:8024: LMMV con los once bytes de HL
	exx			;841e
	call 0c039h		;841f   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;8422   ; los de repuesto, como estaban
	pop de			;8423
	pop hl			;8424
	exx			;8425
	ret			;8426
cargas_barra:		; Las cargas que quedan
	cp e			;8427
	jr c,L_842B		;8428
	ld e,a			;842a
L_842B:
	ld h,000h		;842b
	ld l,a			;842d
	ld (0d4e3h),hl		;842e   ; la columna del recuadro
	ld l,e			;8431
	ld (0d4e5h),hl		;8432   ; la columna de antes
	ld hl,08448h		;8435   ; «cargas       { / }»
	call 0c8b8h		;8438   ; Como C8C2, pero sigue donde estaba
	ld a,(0d6afh)		;843b   ; la linea del texto
	add a,002h		;843e
	ld e,a			;8440
	ld hl,0d4e3h		;8441   ; la columna del recuadro
	call barra_ficha		;8444   ; La barra de una caracteristica
	ret			;8447

; ----------------------------------------------------------------------
; DATOS texto_cargas: «charges»
;   0x8448..0x8449  (1 bytes)
DATA_texto_cargas:
	defb 088h	; 8448

; ======================================================================
; CODIGO 0x8449..0x974c  (4867 bytes)
; ======================================================================


op_mago:		; Opcion M: los conjuros de Raistlin
	call 07f42h		;8449   ; Pinta el pergamino vacio
	ld a,(0d36fh)		;844c   ; como esta Raistlin
	or a			;844f   ; tiene que estar vivo y entre los cuatro primeros
	jr nz,L_845F		;8450   ; vivo: no
	ld hl,0d37ch		;8452   ; el heroe que va delante, y detras los demas
	ld b,004h		;8455   ; 4 veces
L_8457:
	ld a,(hl)			;8457
	inc hl			;8458
	cp 003h		;8459
	jr z,L_846B		;845b
	djnz L_8457		;845d   ; otra vuelta
L_845F:
	ld hl,0a9b0h		;845f   ; «Raistlin no está entre / los cuatro primeros héroes»
	call 0c8c2h		;8462   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;8465   ; Espera el disparo o ESC
	jp 07fdfh		;8468   ; Vuelve al menu
L_846B:
	ld a,001h		;846b
	ld (0d6a6h),a		;846d   ; cuantas lineas tiene
	ld hl,0a9cch		;8470   ; «CONJUROS DEL MAGO»
	call en_verde		;8473   ; Escribe el texto en el color 7
	call 07f84h		;8476   ; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	ld hl,0d50bh		;8479   ; los conjuros de Raistlin
	xor a			;847c   ; a cero
	ld (0d4e3h),a		;847d   ; la columna del recuadro
L_8480:
	ld a,(hl)			;8480
	inc hl			;8481
	and (hl)			;8482
	cp 0ffh		;8483   ; 0xFF: el final o nada
	jr z,L_84BC		;8485
	push hl			;8487
	call 07f9fh		;8488   ; Mete la columna y la linea
	ld a,(0d4e3h)		;848b   ; la columna del recuadro
	add a,030h		;848e
	call 07f94h		;8490   ; Mete A en la lista
	ld a,020h		;8493   ; el codigo 0x20
	call 07f94h		;8495   ; Mete A en la lista
	inc hl			;8498
	ld e,(hl)			;8499
	inc hl			;849a
	ld d,(hl)			;849b   ; una palabra, a DE
	ex de,hl			;849c   ; la palabra que habia en la tabla
	call 07f91h		;849d   ; Mete el texto en la lista
	ld a,(0d6afh)		;84a0   ; la linea del texto
	add a,009h		;84a3
	ld (0d6afh),a		;84a5   ; la linea del texto
	ld a,003h		;84a8
	ld (0d6b0h),a		;84aa   ; la columna del texto
	ld hl,0d6a6h		;84ad   ; cuantas lineas tiene
	inc (hl)			;84b0   ; uno mas
	ld hl,0d4e3h		;84b1   ; la columna del recuadro
	inc (hl)			;84b4   ; uno mas
	pop hl			;84b5
	ld de,00005h		;84b6
	add hl,de			;84b9
	jr L_8480		;84ba   ; otra vuelta
L_84BC:
	call 07f9fh		;84bc   ; Mete la columna y la linea
	ld hl,0a9cbh		;84bf   ; «Salir del menú»
	call 07f91h		;84c2   ; Mete el texto en la lista
	call 07faah		;84c5   ; Escribe la lista entera
	ld e,064h		;84c8
	ld a,(0d4a3h)		;84ca   ; cargas del baculo de Magius
	call cargas_barra		;84cd   ; Las cargas que quedan
	call ls_marca		;84d0   ; Lo mismo en una lista
	call 05a75h		;84d3   ; Espera a que se suelte el disparo
L_84D6:
	ld a,007h		;84d6
	exx			;84d8   ; llamada a otra pagina, sin tocar los registros
	push hl			;84d9   ; guarda los de repuesto
	push de			;84da
	ld de,00017h		;84db   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;84de   ; b2E:8039: Lee la fila A del teclado
	exx			;84e1
	call 0c039h		;84e2   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;84e5   ; los de repuesto, como estaban
	pop de			;84e6
	pop hl			;84e7
	exx			;84e8
	and 004h		;84e9
	jp z,07fdfh		;84eb   ; Vuelve al menu
	call 06b08h		;84ee   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;84f1   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 010h		;84f4   ; el disparo
	jr nz,L_84FE		;84f6   ; a: la linea elegida
	call ls_sube_y_baja		;84f8   ; Cifras, arriba y abajo en una lista
	jp L_84D6		;84fb   ; otra vuelta
L_84FE:
	ld a,(0d6a6h)		;84fe   ; la linea elegida
	dec a			;8501
	ld c,a			;8502
	ld a,(0d6a8h)		;8503   ; la elegida antes
	cp c			;8506
	jr z,L_8523		;8507
	ld a,(0d6a8h)		;8509   ; `Final strike`: solo si va delante
	cp 006h		;850c
	jr nz,L_8556		;850e   ; a: seis bytes por conjuro
	ld a,(0d37ch)		;8510   ; el heroe que va delante, y detras los demas
	cp 003h		;8513   ; Raistlin?
	jr z,L_8526		;8515   ; Raistlin: si
	call 07f42h		;8517   ; Pinta el pergamino vacio
	ld hl,0a9b2h		;851a   ; «Raistlin tiene que ir el / primero para este conjuro»
	call 0c8c2h		;851d   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;8520   ; Espera el disparo o ESC
L_8523:
	jp 07fdfh		;8523   ; Vuelve al menu
L_8526:
	call 07f42h		;8526   ; y pide confirmacion
	ld hl,0a9aah		;8529   ; «Pulsa ESPACIO para seguir / ESC para dejarlo»
	call 0c8c2h		;852c   ; Escribe el texto cuyo numero hay en
	call 05a75h		;852f   ; Espera a que se suelte el disparo
L_8532:
	ld a,007h		;8532
	exx			;8534   ; llamada a otra pagina, sin tocar los registros
	push hl			;8535   ; guarda los de repuesto
	push de			;8536
	ld de,00017h		;8537   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;853a   ; b2E:8039: Lee la fila A del teclado
	exx			;853d
	call 0c039h		;853e   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;8541   ; los de repuesto, como estaban
	pop de			;8542
	pop hl			;8543
	exx			;8544
	and 004h		;8545
	jp z,07fdfh		;8547   ; Vuelve al menu
	call 06b08h		;854a   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;854d   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 010h		;8550   ; el disparo
	jr z,L_8532		;8552   ; otra vuelta
	ld a,006h		;8554
L_8556:
	add a,a			;8556   ; seis bytes por conjuro
	ld e,a			;8557
	add a,a			;8558
	add a,e			;8559   ; por tres
	ld e,a			;855a
	ld d,000h		;855b
	ld ix,0d50bh		;855d   ; los conjuros de Raistlin
	add ix,de		;8561
	ld e,(ix+004h)		;8563   ; su rutina
	ld d,(ix+005h)		;8566
	ld (0d4b0h),de		;8569   ; la rutina del conjuro de Raistlin
	ld iy,(0d489h)		;856d   ; lo que tiene puesto Raistlin
	ld a,(iy+001h)		;8571   ; deja el pergamino o la varita
	and 07fh		;8574
	ld (iy+001h),a		;8576   ; que objeto es
	xor a			;8579
	ld l,a			;857a
	ld h,a			;857b
	ld (0d489h),hl		;857c   ; lo que tiene puesto Raistlin
	ld (0d4a4h),a		;857f   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
	bit 0,(ix+001h)		;8582   ; de los que se hacen al momento?
	jr z,L_85B1		;8586   ; a: Raistlin delante: lo lanzara con el disparo; si no, sale al cerrar
	xor a			;8588   ; a cero
	ld (0d4edh),a		;8589   ; 1: conjuro de Raistlin al cerrar el menu
	ld hl,0ffffh		;858c   ; las subranuras de la ranura de la pagina 3
	ld (0d4b0h),hl		;858f   ; la rutina del conjuro de Raistlin
	ld a,(0d4a3h)		;8592   ; cargas del baculo de Magius
	or a			;8595
	jr nz,L_85AA		;8596
	call 056c4h		;8598   ; Abre el pergamino en la pagina que se ve
	ld hl,0a9b3h		;859b   ; «El bastón de Magius no / tiene ningún poder / por ahora»
	call 0c8c2h		;859e   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;85a1   ; Espera el disparo o ESC
	call 05745h		;85a4   ; Quita el pergamino y vuelve a pintar la sala
	jp 07fdfh		;85a7   ; Vuelve al menu
L_85AA:
	ld l,(ix+004h)		;85aa   ; su rutina
	ld h,(ix+005h)		;85ad
	jp (hl)			;85b0
L_85B1:
	ld a,(0d37ch)		;85b1   ; Raistlin delante: lo lanzara con el disparo; si no, sale al cerrar
	cp 003h		;85b4   ; Raistlin?
	jp z,07fdfh		;85b6   ; Vuelve al menu
	ld a,001h		;85b9
	ld (0d4edh),a		;85bb   ; 1: conjuro de Raistlin al cerrar el menu
	jp 07fdfh		;85be   ; Vuelve al menu
varita_o_pergamino:		; Raistlin gasta un uso de lo que tiene
	ld a,(0d4a4h)		;85c1   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
	cp 001h		;85c4   ; un pergamino de misiles?
	jr z,L_85D4		;85c6   ; un pergamino de misiles: si
	ld a,078h		;85c8
	ld (0d4ach),a		;85ca   ; el primer objeto del conjuro
	inc a			;85cd
	ld (0d4adh),a		;85ce   ; el segundo
	jp L_85DD		;85d1
L_85D4:
	ld a,07ch		;85d4
	ld (0d4ach),a		;85d6   ; el primer objeto del conjuro
	inc a			;85d9
	ld (0d4adh),a		;85da   ; el segundo
L_85DD:
	ld hl,(0d499h)		;85dd   ; la clase de lo de Raistlin
	inc hl			;85e0
	inc hl			;85e1
	ld e,(hl)			;85e2
	inc hl			;85e3
	ld d,(hl)			;85e4   ; una palabra, a DE
	dec de			;85e5   ; un uso menos
	ld (hl),d			;85e6
	dec hl			;85e7
	ld (hl),e			;85e8
	ld a,e			;85e9   ; se ha acabado?
	or d			;85ea
	jr nz,L_85FF		;85eb
	ld hl,(0d489h)		;85ed   ; lo que tiene puesto Raistlin
	inc hl			;85f0
	xor a			;85f1
	ld (hl),a			;85f2
	ld a,07fh		;85f3
	inc hl			;85f5
	ld (hl),a			;85f6
	inc hl			;85f7
	ld a,0ffh		;85f8
	ld (hl),a			;85fa
	inc a			;85fb
	ld (0d4a4h),a		;85fc   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
L_85FF:
	jp lanza_conjuro		;85ff   ; Suelta el proyectil del conjuro, si queda uno de sus dos libres
cj_charm:		; Charm: una carga
	ld a,001h		;8602   ; 1 cargas
	call gasta_magia		;8604   ; Quita A cargas al baculo de Magius
	ld a,084h		;8607
	ld (0d4ach),a		;8609   ; el primer objeto del conjuro
	inc a			;860c
	ld (0d4adh),a		;860d   ; el segundo
	jp lanza_conjuro		;8610   ; Suelta el proyectil del conjuro, si queda uno de sus dos libres
cj_sleep:		; Sleep: una carga
	ld a,001h		;8613   ; 1 cargas
	call gasta_magia		;8615   ; Quita A cargas al baculo de Magius
	ld a,086h		;8618
	ld (0d4ach),a		;861a   ; el primer objeto del conjuro
	inc a			;861d
	ld (0d4adh),a		;861e   ; el segundo
	jp lanza_conjuro		;8621   ; Suelta el proyectil del conjuro, si queda uno de sus dos libres
cj_misil:		; Magic missile: una carga
	ld a,001h		;8624   ; 1 cargas
	call gasta_magia		;8626   ; Quita A cargas al baculo de Magius
	ld a,078h		;8629
	ld (0d4ach),a		;862b   ; el primer objeto del conjuro
	inc a			;862e
	ld (0d4adh),a		;862f   ; el segundo
	jp lanza_conjuro		;8632   ; Suelta el proyectil del conjuro, si queda uno de sus dos libres
cj_web:		; Web: dos cargas
	ld a,002h		;8635   ; 2 cargas
	call gasta_magia		;8637   ; Quita A cargas al baculo de Magius
	ld a,08ah		;863a
	ld (0d4ach),a		;863c   ; el primer objeto del conjuro
	inc a			;863f
	ld (0d4adh),a		;8640   ; el segundo
	jp lanza_conjuro		;8643   ; Suelta el proyectil del conjuro, si queda uno de sus dos libres
cj_magia:		; Detect magic: una carga; destellos en los objetos magicos de la sala
	ld a,001h		;8646   ; 1 cargas
	call gasta_magia		;8648   ; Quita A cargas al baculo de Magius
	ld iy,(0d28bh)		;864b   ; los objetos: siete bytes cada uno
	xor a			;864f   ; el baculo de Magius
	ld (0d58bh),a		;8650   ; que objeto se mira
L_8653:
	ld a,(iy+000h)		;8653   ; la clase
	cp 0ffh		;8656   ; 0xFF: el final o nada
	ret z			;8658
	ld a,(0d58bh)		;8659   ; que objeto se mira
	cp 090h		;865c   ; hasta el ultimo?
	ret nc			;865e
	jr L_866C		;865f
L_8661:
	ld hl,0d58bh		;8661   ; que objeto se mira
	inc (hl)			;8664   ; uno mas
	ld de,00007h		;8665
	add iy,de		;8668
	jr L_8653		;866a   ; otra vuelta
L_866C:
	ld a,(iy+006h)		;866c   ; las banderas
	and 040h		;866f
	jr z,L_8661		;8671   ; otra vuelta
	ld a,(0d254h)		;8673   ; la sala
	cp (iy+002h)		;8676   ; la sala
	jr nz,L_8661		;8679   ; otra vuelta
	ld a,(0d59bh)		;867b   ; lo que le queda al primero
	or a			;867e
	jr nz,L_868E		;867f
	ld a,078h		;8681
	ld (0d59ah),a		;8683   ; el destello elegido
	ld a,01eh		;8686
	ld (0d59bh),a		;8688   ; lo que le queda al primero
	jp L_869D		;868b
L_868E:
	ld a,(0d59ch)		;868e   ; lo que le queda al segundo
	or a			;8691
	ret nz			;8692
	ld a,079h		;8693
	ld (0d59ah),a		;8695   ; el destello elegido
	ld a,01eh		;8698
	ld (0d59ch),a		;869a   ; lo que le queda al segundo
L_869D:
	ld a,(0d59ah)		;869d   ; el destello elegido
	sub 005h		;86a0
	ld l,a			;86a2
	ld h,000h		;86a3
	ld e,l			;86a5
	ld d,h			;86a6
	add hl,hl			;86a7
	add hl,hl			;86a8
	add hl,hl			;86a9   ; por 8
	or a			;86aa
	sbc hl,de		;86ab   ; menos uno: siete bytes por ficha
	ld de,(0d28bh)		;86ad   ; los objetos: siete bytes cada uno
	add hl,de			;86b1
	ld a,085h		;86b2
	ld (hl),a			;86b4
	inc hl			;86b5
	xor a			;86b6
	ld (hl),a			;86b7
	inc hl			;86b8
	ld a,(0d254h)		;86b9   ; la sala
	ld (hl),a			;86bc
	inc hl			;86bd
	ld a,(iy+003h)		;86be   ; la casilla o el dueño
	ld (hl),a			;86c1
	inc hl			;86c2
	inc hl			;86c3
	ld a,0aeh		;86c4
	ld (hl),a			;86c6
	ld a,(0d59ah)		;86c7   ; el destello elegido
	sub 064h		;86ca
	add a,a			;86cc   ; dos bytes por entrada
	ld e,a			;86cd
	ld d,000h		;86ce
	ld hl,0d5a0h		;86d0   ; la casilla donde cae
	add hl,de			;86d3
	xor a			;86d4
	ld (hl),a			;86d5
	jp L_8661		;86d6   ; otra vuelta
cj_invisible:		; Detect invisible: dos cargas; enseña lo escondido
	ld a,002h		;86d9   ; 2 cargas
	call gasta_magia		;86db   ; Quita A cargas al baculo de Magius
	ld iy,(0d28bh)		;86de   ; los objetos: siete bytes cada uno
	xor a			;86e2   ; el baculo de Magius
	ld (0d58bh),a		;86e3   ; que objeto se mira
L_86E6:
	ld a,(iy+000h)		;86e6   ; la clase
	cp 0ffh		;86e9   ; 0xFF: el final o nada
	ret z			;86eb
	ld a,(0d58bh)		;86ec   ; que objeto se mira
	cp 090h		;86ef   ; hasta el ultimo?
	ret nc			;86f1
	jr L_86FF		;86f2
L_86F4:
	ld hl,0d58bh		;86f4   ; que objeto se mira
	inc (hl)			;86f7   ; uno mas
	ld de,00007h		;86f8
	add iy,de		;86fb
	jr L_86E6		;86fd   ; otra vuelta
L_86FF:
	ld a,(iy+006h)		;86ff   ; las banderas
	and 020h		;8702
	jr z,L_86F4		;8704   ; otra vuelta
	ld a,(0d254h)		;8706   ; la sala
	cp (iy+002h)		;8709   ; la sala
	jr nz,L_86F4		;870c   ; ya se puede coger
	ld a,(iy+006h)		;870e   ; las banderas
	and 0dfh		;8711
	ld (iy+006h),a		;8713   ; las banderas
	ld a,(0d59bh)		;8716   ; lo que le queda al primero
	or a			;8719
	jr nz,L_8729		;871a
	ld a,078h		;871c
	ld (0d59ah),a		;871e   ; el destello elegido
	ld a,01eh		;8721
	ld (0d59bh),a		;8723   ; lo que le queda al primero
	jp L_8738		;8726
L_8729:
	ld a,(0d59ch)		;8729   ; lo que le queda al segundo
	or a			;872c
	ret nz			;872d
	ld a,079h		;872e
	ld (0d59ah),a		;8730   ; el destello elegido
	ld a,01eh		;8733
	ld (0d59ch),a		;8735   ; lo que le queda al segundo
L_8738:
	ld a,(0d59ah)		;8738   ; el destello elegido
	ld l,a			;873b
	ld h,000h		;873c
	ld e,l			;873e
	ld h,d			;873f
	add hl,hl			;8740
	add hl,hl			;8741
	add hl,hl			;8742   ; por 8
	or a			;8743
	sbc hl,de		;8744   ; menos uno: siete bytes por ficha
	ld de,(0d28bh)		;8746   ; los objetos: siete bytes cada uno
	add hl,de			;874a
	ld a,085h		;874b
	ld (hl),a			;874d
	inc hl			;874e
	xor a			;874f
	ld (hl),a			;8750
	inc hl			;8751
	ld a,(0d254h)		;8752   ; la sala
	ld (hl),a			;8755
	inc hl			;8756
	ld a,(iy+003h)		;8757   ; la casilla o el dueño
	ld (hl),a			;875a
	inc hl			;875b
	push hl			;875c
	ld l,(iy+005h)		;875d   ; el dibujo
	ld h,000h		;8760
	add hl,hl			;8762
	ld de,0a190h		;8763   ; el alto de cada dibujo de objeto
	add hl,de			;8766
	ld a,(hl)			;8767   ; el dato de esa tabla
	pop hl			;8768
	ld (hl),a			;8769
	inc hl			;876a
	ld a,0aeh		;876b
	ld (hl),a			;876d
	ld a,(0d59ah)		;876e   ; el destello elegido
	sub 05fh		;8771
	add a,a			;8773   ; dos bytes por entrada
	ld e,a			;8774
	ld d,000h		;8775
	ld hl,0d5a0h		;8777   ; la casilla donde cae
	add hl,de			;877a
	xor a			;877b
	ld (hl),a			;877c
	jp L_86F4		;877d   ; otra vuelta
cj_final:		; Final strike: mueren todos los heroes y se acaba la partida
	ld hl,0d39ch		;8780   ; los ocho, a cero
	xor a			;8783
	ld b,008h		;8784   ; 8 veces
	ld de,0001dh		;8786
L_8789:
	ld (hl),a			;8789
	inc hl			;878a
	ld (hl),a			;878b
	add hl,de			;878c
	djnz L_8789		;878d   ; otra vuelta
	ld b,008h		;878f   ; 8 veces
	ld a,0ffh		;8791
	ld hl,0d36ch		;8793   ; y perdidos
L_8796:
	ld (hl),a			;8796
	inc hl			;8797
	djnz L_8796		;8798   ; otra vuelta
	ld a,0ffh		;879a   ; no se le ve
	ld (0d4c0h),a		;879c   ; el dibujo del heroe
	call 05b1fh		;879f   ; Pinta los ocho retratos y sus barras
	ld b,064h		;87a2   ; 100 veces
	ld a,(0d586h)		;87a4   ; cien pasos de nubes
L_87A7:
	push af			;87a7
	push bc			;87a8
	call lista_vacia		;87a9   ; Vacia la lista de lo que hay que pintar, dejando el primer sitio para el heroe
	ld a,023h		;87ac   ; de 0 a eso menos uno: 35
	call 0564eh		;87ae   ; Un numero al azar de 0 a A - 1
	ld c,a			;87b1
	ld a,(0d266h)		;87b2   ; la camara: la primera casilla que se ve
	add a,c			;87b5
	ld e,a			;87b6
	call 0715eh		;87b7   ; Empieza una de las tres nubes en la casilla E
	ld a,00fh		;87ba
	call 0c633h		;87bc   ; Orden 3
	ld a,001h		;87bf   ; Khisanth ha muerto
	ld (0d586h),a		;87c1   ; 1: Khisanth ha muerto
	call 0742fh		;87c4   ; Las tres nubes, un dibujo mas cada paso
	call 071e7h		;87c7   ; Mueve los proyectiles y mete en la lista los objetos que se ven
	call 06ae2h		;87ca   ; Pinta el heroe solo y espera al cuadro siguiente
	pop bc			;87cd
	pop af			;87ce
	djnz L_87A7		;87cf   ; otra vuelta
	ld (0d586h),a		;87d1   ; 1: Khisanth ha muerto
	ld a,0ceh		;87d4
	ld (0cb79h),a		;87d6   ; el limite de abajo, en c000:CB78
	ld (0cc6fh),a		;87d9   ; y en c000:CC6E
	ld hl,08045h		;87dc   ; y la cuenta del final
	jp llama_17		;87df   ; Llama a la rutina HL de la pagina 0x17
cj_manos:		; Burning hands: una carga
	ld a,001h		;87e2   ; 1 cargas
	call gasta_magia		;87e4   ; Quita A cargas al baculo de Magius
	ld a,082h		;87e7
	ld (0d4ach),a		;87e9   ; el primer objeto del conjuro
	inc a			;87ec
	ld (0d4adh),a		;87ed   ; el segundo
	jp lanza_conjuro		;87f0   ; Suelta el proyectil del conjuro, si queda uno de sus dos libres
gasta_magia:		; Quita A cargas al baculo de Magius
	ld c,a			;87f3
	ld a,(0d4a3h)		;87f4   ; cargas del baculo de Magius
	cp c			;87f7
	jr nc,L_87FB		;87f8
	ld c,a			;87fa
L_87FB:
	sub c			;87fb
	ld (0d4a3h),a		;87fc   ; cargas del baculo de Magius
	ret			;87ff
lanza_conjuro:		; Suelta el proyectil del conjuro, si queda uno de sus dos libres
	ld a,(0d4ach)		;8800   ; el primer objeto del conjuro
	sub 010h		;8803
	call 05a2fh		;8805   ; Z si el objeto A esta en uso
	jr nz,L_8815		;8808
	ld a,(0d4adh)		;880a   ; el segundo
	sub 010h		;880d
	call 05a2fh		;880f   ; Z si el objeto A esta en uso
	jr nz,L_8815		;8812
	ret			;8814
L_8815:
	ex af,af'			;8815
	ld a,002h		;8816
	ld (0d4b7h),a		;8818   ; casillas por delante a la derecha
	xor a			;881b   ; a cero
	ld (0d4b8h),a		;881c   ; a la izquierda
	ld a,026h		;881f
	ld (0d4b9h),a		;8821   ; a que altura sale
	ld a,005h		;8824
	ld (0d4e2h),a		;8826   ; pasos entre disparos
	ex af,af'			;8829
	call 066ebh		;882a   ; Pone en marcha el objeto libre A
	ld a,00eh		;882d
	call 0c633h		;882f   ; Orden 3
	ret			;8832
op_baculo:		; Opcion C: los conjuros del baculo azul
	call 07f42h		;8833   ; Pinta el pergamino vacio
	ld hl,(0d28bh)		;8836   ; los objetos: siete bytes cada uno
	ld de,0029bh		;8839   ; el que lo lleva tiene que ir entre los cuatro primeros
	add hl,de			;883c
	ld a,(hl)			;883d
	or a			;883e
	jr z,L_8845		;883f
	and 080h		;8841
	jr z,L_8853		;8843
L_8845:
	inc hl			;8845
	ld c,(hl)			;8846
	ld de,0d37ch		;8847   ; el heroe que va delante, y detras los demas
	ld b,004h		;884a   ; 4 veces
L_884C:
	ld a,(de)			;884c
	inc de			;884d
	cp c			;884e
	jr z,L_885F		;884f
	djnz L_884C		;8851   ; otra vuelta
L_8853:
	ld hl,0a9b1h		;8853   ; «Ninguno de los héroes 1 a 4 / tiene el bastón de cristal azul»
	call 0c8c2h		;8856   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;8859   ; Espera el disparo o ESC
	jp 07fdfh		;885c   ; Vuelve al menu
L_885F:
	ld a,001h		;885f
	ld (0d6a6h),a		;8861   ; cuantas lineas tiene
	ld hl,0a9d5h		;8864   ; «CONJUROS DEL BASTÓN DE CLÉRIGO»
	call en_verde		;8867   ; Escribe el texto en el color 7
	call 07f84h		;886a   ; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	ld ix,0d53dh		;886d   ; los del baculo
	xor a			;8871   ; a cero
	ld (0d4e3h),a		;8872   ; la columna del recuadro
L_8875:
	ld a,(ix+000h)		;8875   ; 1: quitado del menu
	and (ix+001h)		;8878   ; 1: se hace al momento
	cp 0ffh		;887b
	jr z,L_88C3		;887d   ; los conjuros quitados no salen
	ld a,(0d4e3h)		;887f   ; la columna del recuadro
	cp 00ah		;8882
	jr z,L_88C3		;8884
	ld a,(ix+000h)		;8886   ; 1: quitado del menu
	cp 001h		;8889
	jr z,L_88BB		;888b
	call 07f9fh		;888d   ; Mete la columna y la linea
	ld a,(0d4e3h)		;8890   ; la columna del recuadro
	add a,030h		;8893
	call 07f94h		;8895   ; Mete A en la lista
	ld a,020h		;8898   ; el codigo 0x20
	call 07f94h		;889a   ; Mete A en la lista
	ld l,(ix+002h)		;889d   ; su nombre
	ld h,(ix+003h)		;88a0
	call 07f91h		;88a3   ; Mete el texto en la lista
	ld a,(0d6afh)		;88a6   ; la linea del texto
	add a,009h		;88a9
	ld (0d6afh),a		;88ab   ; la linea del texto
	ld a,003h		;88ae
	ld (0d6b0h),a		;88b0   ; la columna del texto
	ld hl,0d6a6h		;88b3   ; cuantas lineas tiene
	inc (hl)			;88b6   ; uno mas
	ld hl,0d4e3h		;88b7   ; la columna del recuadro
	inc (hl)			;88ba   ; uno mas
L_88BB:
	ld de,00006h		;88bb
	add ix,de		;88be
	jp L_8875		;88c0   ; otra vuelta
L_88C3:
	call 07f9fh		;88c3   ; Mete la columna y la linea
	ld hl,0a9cbh		;88c6   ; «Salir del menú»
	call 07f91h		;88c9   ; Mete el texto en la lista
	call 07faah		;88cc   ; Escribe la lista entera
	ld a,(0d4a6h)		;88cf   ; las que puede tener
	ld e,a			;88d2
	ld a,(0d4a5h)		;88d3   ; cargas del baculo azul
	call cargas_barra		;88d6   ; Las cargas que quedan
	call ls_marca		;88d9   ; Lo mismo en una lista
	call 05a75h		;88dc   ; Espera a que se suelte el disparo
L_88DF:
	ld a,007h		;88df
	exx			;88e1   ; llamada a otra pagina, sin tocar los registros
	push hl			;88e2   ; guarda los de repuesto
	push de			;88e3
	ld de,00017h		;88e4   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;88e7   ; b2E:8039: Lee la fila A del teclado
	exx			;88ea
	call 0c039h		;88eb   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;88ee   ; los de repuesto, como estaban
	pop de			;88ef
	pop hl			;88f0
	exx			;88f1
	and 004h		;88f2
	jp z,07fdfh		;88f4   ; Vuelve al menu
	call 06b08h		;88f7   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;88fa   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 010h		;88fd   ; el disparo
	jr nz,L_8907		;88ff
	call ls_sube_y_baja		;8901   ; Cifras, arriba y abajo en una lista
	jp L_88DF		;8904   ; otra vuelta
L_8907:
	ld a,(0d6a6h)		;8907   ; cuantas lineas tiene
	dec a			;890a
	ld c,a			;890b
	ld a,(0d6a8h)		;890c   ; la elegida antes
	cp c			;890f
	jr z,L_8973		;8910
	ld hl,0d6a8h		;8912   ; la elegida antes
	inc (hl)			;8915   ; uno mas
	ld c,000h		;8916
	ld ix,0d53dh		;8918   ; los del baculo
L_891C:
	ld a,(ix+000h)		;891c   ; 1: quitado del menu
	cp 001h		;891f
	jr z,L_8924		;8921
	inc c			;8923
L_8924:
	ld a,(0d6a8h)		;8924   ; la elegida antes
	cp c			;8927
	jr z,L_8931		;8928   ; a: la rutina del elegido
	ld de,00006h		;892a
	add ix,de		;892d
	jr L_891C		;892f   ; otra vuelta
L_8931:
	ld l,(ix+004h)		;8931   ; la rutina del elegido
	ld h,(ix+005h)		;8934
	ld (0d4b2h),hl		;8937   ; la rutina del conjuro del baculo
	ld a,(ix+001h)		;893a   ; si es de los que se hacen al momento
	and 001h		;893d
	jr z,L_8968		;893f   ; a: Goldmoon delante: lo lanzara con el disparo; si no, sale al cerrar
	xor a			;8941   ; a cero
	ld (0d4eeh),a		;8942   ; 1: conjuro del baculo al cerrar el menu
	dec a			;8945
	ld hl,0d4b2h		;8946   ; la rutina del conjuro del baculo
	ld (hl),a			;8949
	inc hl			;894a
	ld (hl),a			;894b
	ld a,(0d4a5h)		;894c   ; cargas del baculo azul
	or a			;894f
	jr nz,L_8961		;8950
	call 07f42h		;8952   ; Pinta el pergamino vacio
	ld hl,0a9b4h		;8955   ; «El bastón de cristal azul / no tiene ningún poder / por ahora»
	call 0c8c2h		;8958   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;895b   ; Espera el disparo o ESC
	jp 07fdfh		;895e   ; Vuelve al menu
L_8961:
	ld l,(ix+004h)		;8961   ; su rutina
	ld h,(ix+005h)		;8964
	jp (hl)			;8967
L_8968:
	ld a,(0d37ch)		;8968   ; Goldmoon delante: lo lanzara con el disparo; si no, sale al cerrar
	or a			;896b   ; Goldmoon?
	jr z,L_8973		;896c   ; Goldmoon: si
	ld a,001h		;896e
	ld (0d4eeh),a		;8970   ; 1: conjuro del baculo al cerrar el menu
L_8973:
	jp 07fdfh		;8973   ; Vuelve al menu
cb_leves:		; Cure light wounds: una carga, de 2 a 8 puntos
	call elige_retrato		;8976   ; Mueve el recuadro hasta que se aprieta el espacio
	ld a,(0d4e7h)		;8979   ; el puesto elegido
	ld e,a			;897c
	ld d,000h		;897d
	ld hl,0d37ch		;897f   ; el heroe que va delante, y detras los demas
	add hl,de			;8982
	ld e,(hl)			;8983
	ld hl,0d36ch		;8984   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	add hl,de			;8987
	ld a,(hl)			;8988
	or a			;8989
	jr nz,cb_leves_cobra		;898a   ; Una carga, cure o no
	ld l,e			;898c
	ld h,d			;898d
	add hl,hl			;898e
	ld e,l			;898f
	add hl,hl			;8990
	add hl,hl			;8991
	add hl,hl			;8992
	add hl,hl			;8993   ; por 16
	or a			;8994
	sbc hl,de		;8995   ; menos dos: 30 bytes por ficha
	ld de,0d39ch		;8997   ; los puntos de golpe del primero, en decimas
	add hl,de			;899a
	push hl			;899b
	ld a,03dh		;899c   ; de 20 a 80 decimas
	call 0564eh		;899e   ; Un numero al azar de 0 a A - 1
	add a,014h		;89a1
	ld l,a			;89a3
	ld h,000h		;89a4
	ld e,00ah		;89a6
	ld d,h			;89a8
	call 05548h		;89a9   ; HL / DE
	ld h,000h		;89ac
	add hl,hl			;89ae
	ld e,l			;89af
	ld d,h			;89b0
	add hl,hl			;89b1
	add hl,hl			;89b2   ; por 4
	add hl,de			;89b3
	pop ix		;89b4
	ld e,(ix+000h)		;89b6   ; los puntos de golpe
	ld d,(ix+001h)		;89b9   ; y su parte alta
	add hl,de			;89bc
	push hl			;89bd
	ld e,(ix+002h)		;89be   ; los que puede tener
	ld d,(ix+003h)		;89c1   ; y su parte alta
	ex de,hl			;89c4
	or a			;89c5
	sbc hl,de		;89c6
	pop hl			;89c8
	jr nc,L_89D1		;89c9   ; a: sin pasar de lo que puede tener
	ld l,(ix+002h)		;89cb   ; los que puede tener
	ld h,(ix+003h)		;89ce   ; y su parte alta
L_89D1:
	ld (ix+000h),l		;89d1   ; sin pasar de lo que puede tener
	ld (ix+001h),h		;89d4   ; y su parte alta
	call 05b1fh		;89d7   ; Pinta los ocho retratos y sus barras
cb_leves_cobra:		; Una carga, cure o no
	ld a,001h		;89da   ; 1 cargas
	call gasta_cargas		;89dc   ; Quita A cargas al baculo azul
	jp 07fdfh		;89df   ; Vuelve al menu
cb_trampas:		; Find traps: dos cargas; un destello donde haya una trampa sin saltar
	ld a,002h		;89e2   ; 2 cargas
	call gasta_cargas		;89e4   ; Quita A cargas al baculo azul
	ld ix,0a38bh		;89e7
	ld de,0d62fh		;89eb   ; como esta cada trampa
L_89EE:
	ld a,(ix+000h)		;89ee   ; que trampa
	cp 0ffh		;89f1
	jr nz,L_89FE		;89f3
L_89F5:
	ret			;89f5
L_89F6:
	ld bc,00003h		;89f6
	add ix,bc		;89f9
	inc de			;89fb
	jr L_89EE		;89fc   ; otra vuelta
L_89FE:
	ld a,(0d254h)		;89fe   ; la sala
	cp (ix+001h)		;8a01   ; la sala
	jr nz,L_89F6		;8a04   ; otra vuelta
	ld a,(de)			;8a06
	or a			;8a07
	jr nz,L_89F6		;8a08   ; otra vuelta
	ld a,(0d266h)		;8a0a   ; la camara: la primera casilla que se ve
	ld c,a			;8a0d
	ld a,(ix+002h)		;8a0e   ; la columna
	add a,a			;8a11
	cp c			;8a12
	jr c,L_89F6		;8a13   ; otra vuelta
	ld b,a			;8a15
	ld a,c			;8a16
	add a,028h		;8a17
	ld c,a			;8a19
	ld a,b			;8a1a
	cp c			;8a1b
	jr nc,L_89F6		;8a1c   ; otra vuelta
	ld a,(0d59bh)		;8a1e   ; lo que le queda al primero
	or a			;8a21
	jr nz,L_8A30		;8a22
	ld a,078h		;8a24
	ld (0d59ah),a		;8a26   ; el destello elegido
	ld a,01eh		;8a29
	ld (0d59bh),a		;8a2b   ; lo que le queda al primero
	jr L_8A40		;8a2e
L_8A30:
	ld a,(0d59ch)		;8a30   ; lo que le queda al segundo
	or a			;8a33
	jr nz,L_89F5		;8a34   ; otra vuelta
	ld a,079h		;8a36
	ld (0d59ah),a		;8a38   ; el destello elegido
	ld a,01eh		;8a3b
	ld (0d59ch),a		;8a3d   ; lo que le queda al segundo
L_8A40:
	ld a,(0d59ah)		;8a40   ; el destello elegido
	ld l,a			;8a43
	ld h,000h		;8a44
	add hl,hl			;8a46
	add hl,hl			;8a47
	add hl,hl			;8a48   ; por 8
	ld c,a			;8a49
	ld b,000h		;8a4a
	or a			;8a4c
	sbc hl,bc		;8a4d
	ld bc,(0d28bh)		;8a4f   ; los objetos: siete bytes cada uno
	add hl,bc			;8a53
	ld (hl),085h		;8a54
	inc hl			;8a56
	ld (hl),000h		;8a57
	inc hl			;8a59
	ld a,(0d254h)		;8a5a   ; la sala
	ld (hl),a			;8a5d
	inc hl			;8a5e
	ld a,(ix+002h)		;8a5f   ; la columna
	add a,a			;8a62
	ld (hl),a			;8a63
	inc hl			;8a64
	ld (hl),000h		;8a65
	inc hl			;8a67
	ld (hl),0aeh		;8a68
	ld a,(0d59ah)		;8a6a   ; el destello elegido
	sub 05fh		;8a6d
	add a,a			;8a6f
	ld c,a			;8a70
	ld b,000h		;8a71
	ld hl,0d5a0h		;8a73   ; la casilla donde cae
	add hl,bc			;8a76
	ld (hl),000h		;8a77
	jp L_89F6		;8a79   ; otra vuelta
cb_retiene:		; Hold person: dos cargas
	ld a,084h		;8a7c
	ld (0d4aah),a		;8a7e   ; el primer objeto del conjuro del baculo
	inc a			;8a81
	ld (0d4abh),a		;8a82   ; el segundo
	ld a,002h		;8a85   ; 2 cargas
	call gasta_cargas		;8a87   ; Quita A cargas al baculo azul
	jp lanza_del_baculo		;8a8a   ; Suelta el proyectil del conjuro
cb_martillo:		; Spiritual hammer: dos cargas
	ld a,07eh		;8a8d
	ld (0d4aah),a		;8a8f   ; el primer objeto del conjuro del baculo
	inc a			;8a92
	ld (0d4abh),a		;8a93   ; el segundo
	ld a,002h		;8a96   ; 2 cargas
	call gasta_cargas		;8a98   ; Quita A cargas al baculo azul
	jp lanza_del_baculo		;8a9b   ; Suelta el proyectil del conjuro
cb_oracion:		; Prayer: tres cargas, y nada mas
	ld a,003h		;8a9e   ; 3 cargas
	call gasta_cargas		;8aa0   ; Quita A cargas al baculo azul
	jp 07fdfh		;8aa3   ; Vuelve al menu
cb_graves:		; Cure critical wounds: cinco cargas, de 6 a 31 puntos
	call elige_retrato		;8aa6   ; Mueve el recuadro hasta que se aprieta el espacio
	ld a,(0d4e7h)		;8aa9   ; el puesto elegido
	ld e,a			;8aac
	ld d,000h		;8aad
	ld hl,0d37ch		;8aaf   ; el heroe que va delante, y detras los demas
	add hl,de			;8ab2
	ld e,(hl)			;8ab3
	ld hl,0d36ch		;8ab4   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	add hl,de			;8ab7
	ld a,(hl)			;8ab8
	or a			;8ab9
	jr nz,cb_graves_cobra		;8aba
	ex de,hl			;8abc
	add hl,hl			;8abd
	ld e,l			;8abe
	ld d,000h		;8abf
	add hl,hl			;8ac1
	add hl,hl			;8ac2
	add hl,hl			;8ac3
	add hl,hl			;8ac4   ; por 16
	or a			;8ac5
	sbc hl,de		;8ac6   ; menos dos: 30 bytes por ficha
	ld de,0d39ch		;8ac8   ; los puntos de golpe del primero, en decimas
	add hl,de			;8acb
	push hl			;8acc
	pop ix		;8acd   ; su ficha
	ld a,0feh		;8acf   ; de 60 a 313 decimas
	call 0564eh		;8ad1   ; Un numero al azar de 0 a A - 1
	ld l,a			;8ad4
	ld h,000h		;8ad5
	ld e,03ch		;8ad7
	ld d,h			;8ad9
	add hl,de			;8ada
	ld e,(ix+000h)		;8adb   ; los puntos de golpe
	ld d,(ix+001h)		;8ade   ; y su parte alta
	add hl,de			;8ae1
	push hl			;8ae2
	ex de,hl			;8ae3
	ld l,(ix+002h)		;8ae4   ; los que puede tener
	ld h,(ix+003h)		;8ae7   ; y su parte alta
	or a			;8aea
	sbc hl,de		;8aeb
	pop hl			;8aed
	jr nc,L_8AF6		;8aee
	ld l,(ix+002h)		;8af0   ; los que puede tener
	ld h,(ix+003h)		;8af3   ; y su parte alta
L_8AF6:
	ld (ix+000h),l		;8af6   ; los puntos de golpe
	ld (ix+001h),h		;8af9   ; y su parte alta
	call 05b1fh		;8afc   ; Pinta los ocho retratos y sus barras
cb_graves_cobra:
	ld a,005h		;8aff   ; 5 cargas
	call gasta_cargas		;8b01   ; Quita A cargas al baculo azul
	jp 07fdfh		;8b04   ; Vuelve al menu
cb_resucita:		; Raise dead: cinco cargas; vuelve con la decima parte de su vida y un punto
	call elige_retrato		;8b07   ; Mueve el recuadro hasta que se aprieta el espacio
	ld a,(0d4e7h)		;8b0a   ; el puesto elegido
	ld e,a			;8b0d
	ld d,000h		;8b0e
	ld hl,0d37ch		;8b10   ; el heroe que va delante, y detras los demas
	add hl,de			;8b13
	ld e,(hl)			;8b14
	ld a,e			;8b15
	ld (0d4e5h),a		;8b16   ; la columna de antes
	ld hl,0d36ch		;8b19   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	add hl,de			;8b1c
	ld a,(hl)			;8b1d
	cp 080h		;8b1e   ; solo si el cuerpo sigue aqui: 0x80
	jr z,L_8B28		;8b20
	call 05b1fh		;8b22   ; Pinta los ocho retratos y sus barras
	jp 07fdfh		;8b25   ; Vuelve al menu
L_8B28:
	ld (hl),000h		;8b28
	ex de,hl			;8b2a
	add hl,hl			;8b2b
	ld e,l			;8b2c
	ld d,h			;8b2d
	add hl,hl			;8b2e
	add hl,hl			;8b2f
	add hl,hl			;8b30
	add hl,hl			;8b31   ; por 16
	or a			;8b32
	sbc hl,de		;8b33   ; menos dos: 30 bytes por ficha
	ex de,hl			;8b35
	ld ix,0d39ch		;8b36   ; los puntos de golpe del primero, en decimas
	add ix,de		;8b3a
	ld l,(ix+002h)		;8b3c   ; los que puede tener
	ld h,(ix+003h)		;8b3f   ; y su parte alta
	ld de,0000ah		;8b42   ; entre 10
	call 05548h		;8b45   ; HL / DE
	ld h,000h		;8b48   ; la decima parte de lo que puede tener, y un punto
	ld e,00ah		;8b4a
	ld d,h			;8b4c
	add hl,de			;8b4d
	ld (ix+000h),l		;8b4e   ; los puntos de golpe
	ld (ix+001h),h		;8b51   ; y su parte alta
	ld a,(0d4e5h)		;8b54   ; la columna de antes
	ld e,a			;8b57
	add a,a			;8b58
	add a,a			;8b59
	add a,a			;8b5a   ; por 8
	sub e			;8b5b
	ld e,a			;8b5c
	ld d,000h		;8b5d
	ld hl,00245h		;8b5f
	add hl,de			;8b62
	ld de,(0d28bh)		;8b63   ; los objetos: siete bytes cada uno
	add hl,de			;8b67
	ld a,(hl)			;8b68
	and 07fh		;8b69
	ld (hl),a			;8b6b
	inc hl			;8b6c
	inc hl			;8b6d
	ld (hl),000h		;8b6e
	inc hl			;8b70
	ld (hl),0f0h		;8b71
	call 05b1fh		;8b73   ; Pinta los ocho retratos y sus barras
	ld a,005h		;8b76   ; 5 cargas
	call gasta_cargas		;8b78   ; Quita A cargas al baculo azul
	call 07d63h		;8b7b   ; Revisa los muertos y busca los dibujos del que va delante
	call 05b1fh		;8b7e   ; Pinta los ocho retratos y sus barras
	jp 07fdfh		;8b81   ; Vuelve al menu
cb_desvia:		; Deflect dragon breath: diez cargas, 140 pasos
	ld a,08ch		;8b84
	ld (0d584h),a		;8b86   ; pasos de `Deflect dragon breath`
	ld de,003e2h		;8b89
	ld hl,(0d28bh)		;8b8c   ; los objetos: siete bytes cada uno
	add hl,de			;8b8f
	ld (hl),004h		;8b90
	inc hl			;8b92
	inc hl			;8b93
	ld a,(0d254h)		;8b94   ; la sala
	ld (hl),a			;8b97
	ld a,00ah		;8b98   ; 10 cargas
	call gasta_cargas		;8b9a   ; Quita A cargas al baculo azul
	jp 07fdfh		;8b9d   ; Vuelve al menu
lanza_del_baculo:		; Suelta el proyectil del conjuro
	ld a,(0d4aah)		;8ba0   ; el primer objeto del conjuro del baculo
	sub 010h		;8ba3
	call 05a2fh		;8ba5   ; Z si el objeto A esta en uso
	jr nz,L_8BB5		;8ba8
	ld a,(0d4abh)		;8baa   ; el segundo
	sub 010h		;8bad
	call 05a2fh		;8baf   ; Z si el objeto A esta en uso
	jr nz,L_8BB5		;8bb2
	ret			;8bb4
L_8BB5:
	ex af,af'			;8bb5
	ld a,002h		;8bb6
	ld (0d4b7h),a		;8bb8   ; casillas por delante a la derecha
	xor a			;8bbb   ; a cero
	ld (0d4b8h),a		;8bbc   ; a la izquierda
	ld a,029h		;8bbf
	ld (0d4b9h),a		;8bc1   ; a que altura sale
	ld a,005h		;8bc4
	ld (0d4e2h),a		;8bc6   ; pasos entre disparos
	ex af,af'			;8bc9
	call 066ebh		;8bca   ; Pone en marcha el objeto libre A
	ld a,00eh		;8bcd
	call 0c633h		;8bcf   ; Orden 3
	ret			;8bd2
gasta_cargas:		; Quita A cargas al baculo azul
	ld c,a			;8bd3
	ld a,(0d4a5h)		;8bd4   ; cargas del baculo azul
	sub c			;8bd7
	jr nc,L_8BDB		;8bd8
	xor a			;8bda   ; a cero
L_8BDB:
	ld (0d4a5h),a		;8bdb   ; cargas del baculo azul
	ret			;8bde
op_usar:		; Opcion U: usa o se pone un objeto
	call 07f42h		;8bdf   ; Pinta el pergamino vacio
	ld a,001h		;8be2
	ld (0d6a6h),a		;8be4   ; cuantas lineas tiene
	ld hl,0a9dfh		;8be7   ; «USAR»
	call en_verde		;8bea   ; Escribe el texto en el color 7
	call 07f84h		;8bed   ; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	ld ix,(0d28bh)		;8bf0   ; los objetos: siete bytes cada uno
	xor a			;8bf4   ; a cero
	ld (0d4e3h),a		;8bf5   ; la columna del recuadro
	ld (0d4e4h),a		;8bf8   ; los que lleva el que va delante
	ld (0d58bh),a		;8bfb   ; que objeto se mira
	ld (0d6b2h),a		;8bfe   ; el color del texto
L_8C01:
	ld a,(ix+000h)		;8c01   ; la clase
	cp 0ffh		;8c04   ; 0xFF: el final o nada
	jp z,L_8C76		;8c06
	ld a,(0d58bh)		;8c09   ; que objeto se mira
	cp 090h		;8c0c   ; hasta el ultimo?
	jp nc,L_8C76		;8c0e
	ld a,(0d4e4h)		;8c11   ; su fila
	cp 009h		;8c14
	jp z,L_8C76		;8c16
	ld a,(ix+002h)		;8c19   ; la sala
	or a			;8c1c
	jr z,L_8C29		;8c1d
	bit 7,a		;8c1f
	jr z,L_8C6A		;8c21
	and 07fh		;8c23
	cp 064h		;8c25
	jr nc,L_8C6A		;8c27
L_8C29:
	ld a,(0d37ch)		;8c29   ; el heroe que va delante, y detras los demas
	cp (ix+003h)		;8c2c   ; la casilla o el dueño
	jr nz,L_8C6A		;8c2f
	ld a,(ix+001h)		;8c31   ; que objeto es
	or a			;8c34
	jr z,L_8C6A		;8c35
	call 07f9fh		;8c37   ; Mete la columna y la linea
	ld a,(0d4e4h)		;8c3a   ; su fila
	add a,030h		;8c3d
	call 07f94h		;8c3f   ; Mete A en la lista
	ld a,020h		;8c42   ; el codigo 0x20
	call 07f94h		;8c44   ; Mete A en la lista
	call nombre_objeto		;8c47   ; HL = donde esta el numero de texto del objeto que se mira
	ld e,(hl)			;8c4a
	inc hl			;8c4b
	ld d,(hl)			;8c4c   ; una palabra, a DE
	ex de,hl			;8c4d   ; la palabra que habia en la tabla
	call 07f91h		;8c4e   ; Mete el texto en la lista
	ld a,001h		;8c51
	ld (0d4e3h),a		;8c53   ; la columna del recuadro
	ld hl,0d6afh		;8c56   ; la linea del texto
	ld a,009h		;8c59
	add a,(hl)			;8c5b
	ld (hl),a			;8c5c
	ld a,003h		;8c5d
	ld (0d6b0h),a		;8c5f   ; la columna del texto
	ld hl,0d6a6h		;8c62   ; cuantas lineas tiene
	inc (hl)			;8c65   ; uno mas
	ld hl,0d4e4h		;8c66   ; su fila
	inc (hl)			;8c69   ; uno mas
L_8C6A:
	ld de,00007h		;8c6a
	add ix,de		;8c6d
	ld hl,0d58bh		;8c6f   ; que objeto se mira
	inc (hl)			;8c72   ; uno mas
	jp L_8C01		;8c73   ; otra vuelta
L_8C76:
	ld a,(0d4e3h)		;8c76   ; la columna del recuadro
	or a			;8c79
	jp z,L_8D05		;8c7a
	call 07f9fh		;8c7d   ; Mete la columna y la linea
	ld a,(0d4e4h)		;8c80   ; su fila
	add a,030h		;8c83
	call 07f94h		;8c85   ; Mete A en la lista
	ld a,020h		;8c88   ; el codigo 0x20
	call 07f94h		;8c8a   ; Mete A en la lista
	ld hl,0a9cbh		;8c8d   ; «Salir del menú»
	call 07f91h		;8c90   ; Mete el texto en la lista
	call 07faah		;8c93   ; Escribe la lista entera
	call ls_marca		;8c96   ; Lo mismo en una lista
	call 05a75h		;8c99   ; Espera a que se suelte el disparo
L_8C9C:
	ld a,007h		;8c9c
	exx			;8c9e   ; llamada a otra pagina, sin tocar los registros
	push hl			;8c9f   ; guarda los de repuesto
	push de			;8ca0
	ld de,00017h		;8ca1   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;8ca4   ; b2E:8039: Lee la fila A del teclado
	exx			;8ca7
	call 0c039h		;8ca8   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;8cab   ; los de repuesto, como estaban
	pop de			;8cac
	pop hl			;8cad
	exx			;8cae
	and 004h		;8caf
	jp z,07fdfh		;8cb1   ; Vuelve al menu
	call 06b08h		;8cb4   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;8cb7   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 010h		;8cba   ; el disparo
	jr nz,L_8CC4		;8cbc
	call ls_sube_y_baja		;8cbe   ; Cifras, arriba y abajo en una lista
	jp L_8C9C		;8cc1   ; otra vuelta
L_8CC4:
	ld a,(0d6a6h)		;8cc4   ; cuantas lineas tiene
	dec a			;8cc7
	ld hl,0d6a8h		;8cc8   ; la elegida antes
	cp (hl)			;8ccb
	jp z,07fdfh		;8ccc   ; Vuelve al menu
	ld ix,(0d28bh)		;8ccf   ; los objetos: siete bytes cada uno
L_8CD3:
	ld c,(ix+002h)		;8cd3   ; y la ficha del elegido
	ld a,c			;8cd6
	or a			;8cd7
	jr z,L_8CE5		;8cd8
	and 080h		;8cda
	jr z,L_8CFD		;8cdc
	ld a,c			;8cde
	and 07fh		;8cdf
	cp 064h		;8ce1
	jr nc,L_8CFD		;8ce3
L_8CE5:
	ld a,(0d37ch)		;8ce5   ; el heroe que va delante, y detras los demas
	cp (ix+003h)		;8ce8   ; la casilla o el dueño
	jr nz,L_8CFD		;8ceb
	ld a,(ix+001h)		;8ced   ; que objeto es
	or a			;8cf0
	jr z,L_8CFD		;8cf1
	ld a,(0d6a8h)		;8cf3   ; la elegida antes
	or a			;8cf6
	jr z,L_8D11		;8cf7   ; a: su clase
	ld hl,0d6a8h		;8cf9   ; la elegida antes
	dec (hl)			;8cfc   ; uno menos
L_8CFD:
	ld de,00007h		;8cfd
	add ix,de		;8d00
	jp L_8CD3		;8d02   ; a: y la ficha del elegido
L_8D05:
	call 07f42h		;8d05   ; Pinta el pergamino vacio
	ld hl,0a9a4h		;8d08   ; «No hay objetos / disponibles.»
	call 0c8c2h		;8d0b   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;8d0e   ; Espera el disparo o ESC
L_8D11:
	ld a,(ix+001h)		;8d11   ; su clase
	bit 7,a		;8d14
	jp nz,07fdfh		;8d16   ; Vuelve al menu
	dec a			;8d19
	add a,a			;8d1a
	add a,a			;8d1b   ; por 4
	ld hl,0d2b9h		;8d1c   ; quien lo puede usar
	ld e,a			;8d1f
	ld d,000h		;8d20
	add hl,de			;8d22
	ld c,001h		;8d23
	ld a,(0d37ch)		;8d25   ; el heroe que va delante, y detras los demas
	ld b,a			;8d28
	or a			;8d29   ; Goldmoon?
	jr z,L_8D30		;8d2a   ; Goldmoon: si
L_8D2C:
	sla c		;8d2c
	djnz L_8D2C		;8d2e   ; otra vuelta
L_8D30:
	ld a,(hl)			;8d30   ; este heroe puede usarlo?
	dec hl			;8d31
	and c			;8d32
	jr nz,L_8D64		;8d33   ; a: menos de 7: se lo pone; lo de antes, fuera
	call 07f42h		;8d35   ; Pinta el pergamino vacio
	ld hl,0a97ah		;8d38   ; Donde esta el numero de su nombre
	ld a,(0d37ch)		;8d3b   ; el heroe que va delante, y detras los demas
	add a,a			;8d3e   ; dos bytes por entrada
	ld e,a			;8d3f   ; «... cannot use this item»
	ld d,000h		;8d40
	add hl,de			;8d42
	ld e,(hl)			;8d43
	inc hl			;8d44
	ld d,(hl)			;8d45   ; una palabra, a DE
	ex de,hl			;8d46   ; la palabra que habia en la tabla
	inc hl			;8d47
	ld (0d4e5h),hl		;8d48   ; la columna de antes
	ld a,003h		;8d4b
	ld (0d6b0h),a		;8d4d   ; la columna del texto
	ld a,032h		;8d50
	ld (0d6afh),a		;8d52   ; la linea del texto
	call 0c8b8h		;8d55   ; Como C8C2, pero sigue donde estaba
	ld hl,0a9bch		;8d58   ; «no puede usar este objeto»
	call 0c8b8h		;8d5b   ; Como C8C2, pero sigue donde estaba
	call 05a4ah		;8d5e   ; Espera el disparo o ESC
	jp 07fdfh		;8d61   ; Vuelve al menu
L_8D64:
	ld a,(hl)			;8d64   ; menos de 7: se lo pone; lo de antes, fuera
	cp 007h		;8d65
	jr nc,L_8D95		;8d67   ; a: 0x0B: el anillo; no hace nada
	set 7,(ix+001h)		;8d69   ; que objeto es
	push hl			;8d6d
	ld hl,0d483h		;8d6e   ; lo que lleva puesto cada heroe: su ficha
	ld a,(0d37ch)		;8d71   ; el heroe que va delante, y detras los demas
	add a,a			;8d74   ; dos bytes por entrada
	ld e,a			;8d75
	ld d,000h		;8d76
	add hl,de			;8d78
	ld e,(hl)			;8d79
	inc hl			;8d7a
	ld d,(hl)			;8d7b   ; una palabra, a DE
	dec hl			;8d7c
	ld e,a			;8d7d
	or d			;8d7e
	jr z,L_8D86		;8d7f
	inc de			;8d81
	ld a,(de)			;8d82
	and 07fh		;8d83
	ld (de),a			;8d85
L_8D86:
	push ix		;8d86
	pop de			;8d88
	ld (hl),e			;8d89
	inc hl			;8d8a
	ld (hl),d			;8d8b   ; y guardada la palabra
	ld de,0000fh		;8d8c
	add hl,de			;8d8f
	pop de			;8d90
	ld (hl),e			;8d91
	inc hl			;8d92
	ld (hl),d			;8d93   ; y guardada la palabra
	ex de,hl			;8d94
L_8D95:
	ld a,(hl)			;8d95   ; 0x0B: el anillo; no hace nada
	cp 064h		;8d96
	jp z,07fdfh		;8d98   ; Vuelve al menu
	cp 00bh		;8d9b
	jr nz,L_8DC2		;8d9d   ; a: 0x0D: la pocion verde, dos tragos de 4 a 9 puntos
	inc hl			;8d9f
	inc hl			;8da0
	ld e,(hl)			;8da1
	inc hl			;8da2
	ld d,(hl)			;8da3   ; una palabra, a DE
	dec de			;8da4   ; un uso menos
	ld (hl),d			;8da5
	dec hl			;8da6
	ld (hl),e			;8da7
	ld a,e			;8da8   ; se ha acabado?
	or d			;8da9
	jr nz,L_8DB1		;8daa
	ld a,0ffh		;8dac
	ld (ix+003h),a		;8dae   ; la casilla o el dueño
L_8DB1:
	ld hl,0a9bbh		;8db1   ; «Te sientes con más confianza / llevando el anillo»
us_avisa:
	push hl			;8db4
	call 07f42h		;8db5   ; Pinta el pergamino vacio
	pop hl			;8db8
	call 0c8c2h		;8db9   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;8dbc   ; Espera el disparo o ESC
	jp 07fdfh		;8dbf   ; Vuelve al menu
L_8DC2:
	ld a,(hl)			;8dc2   ; 0x0D: la pocion verde, dos tragos de 4 a 9 puntos
	cp 00dh		;8dc3
	jr nz,L_8DDF		;8dc5   ; a: 0x09: la azul, de 10 a 19 puntos
	inc hl			;8dc7
	inc hl			;8dc8
	dec (hl)			;8dc9
	jr nz,L_8DD1		;8dca
	ld a,0ffh		;8dcc
	ld (ix+003h),a		;8dce   ; la casilla o el dueño
L_8DD1:
	ld bc,02806h		;8dd1   ; 40 decimas y una tirada de 6 puntos
us_cura:
	call cura_azar		;8dd4   ; Cura al que va delante una tirada de C puntos y B decimas
	call 05b1fh		;8dd7   ; Pinta los ocho retratos y sus barras
	ld hl,0a9b7h		;8dda   ; «La poción cura algunas / de tus heridas»
	jr us_avisa		;8ddd
L_8DDF:
	ld a,(hl)			;8ddf   ; 0x09: la azul, de 10 a 19 puntos
	cp 009h		;8de0
	jr nz,L_8DF4		;8de2   ; a: 0x07: la marron, solo un mensaje
	inc hl			;8de4
	inc hl			;8de5
	dec (hl)			;8de6
	jp nz,L_8DEF		;8de7
	ld a,0ffh		;8dea
	ld (ix+003h),a		;8dec   ; la casilla o el dueño
L_8DEF:
	ld bc,0640ah		;8def
	jr us_cura		;8df2
L_8DF4:
	ld a,(hl)			;8df4   ; 0x07: la marron, solo un mensaje
	cp 007h		;8df5
	jr nz,L_8E09		;8df7   ; a: 0x08: la roja para a los monstruos despiertos
	inc hl			;8df9
	inc hl			;8dfa
	dec (hl)			;8dfb
	jr nz,L_8E03		;8dfc
	ld a,0ffh		;8dfe
	ld (ix+003h),a		;8e00   ; la casilla o el dueño
L_8E03:
	ld hl,0a9b8h		;8e03   ; «Ahora te sientes más fuerte»
	jp us_avisa		;8e06
L_8E09:
	ld a,(hl)			;8e09   ; 0x08: la roja para a los monstruos despiertos
	cp 008h		;8e0a
	jr nz,L_8E4A		;8e0c   ; a: 0x0A: la amarilla, solo un mensaje
	ld iy,(0d283h)		;8e0e   ; los 102 monstruos: vida, casilla, estado y cuenta
L_8E12:
	ld a,(iy+000h)		;8e12   ; la vida
	cp 0ffh		;8e15   ; 0xFF: el final o nada
	jr z,L_8E3A		;8e17
	ld c,(iy+002h)		;8e19   ; el estado
	ld a,c			;8e1c
	bit 7,a		;8e1d
	jr z,L_8E32		;8e1f
	and 007h		;8e21
	jr nz,L_8E3A		;8e23
	ld a,c			;8e25
	and 0f8h		;8e26
	or 003h		;8e28
	ld (iy+002h),a		;8e2a   ; el estado
	ld a,064h		;8e2d
	ld (iy+003h),a		;8e2f   ; la cuenta
L_8E32:
	ld de,00004h		;8e32
	add iy,de		;8e35
	jp L_8E12		;8e37   ; otra vuelta
L_8E3A:
	inc hl			;8e3a
	inc hl			;8e3b
	dec (hl)			;8e3c
	jr nz,L_8E44		;8e3d
	ld a,0ffh		;8e3f
	ld (ix+003h),a		;8e41   ; la casilla o el dueño
L_8E44:
	ld hl,0a9b9h		;8e44   ; «Los monstruos parecen / ir más despacio»
	jp us_avisa		;8e47
L_8E4A:
	ld a,(hl)			;8e4a   ; 0x0A: la amarilla, solo un mensaje
	cp 00ah		;8e4b
	jr nz,L_8E5F		;8e4d   ; a: 0x14: el baculo azul, y solo en la guarida
	inc hl			;8e4f
	inc hl			;8e50
	dec (hl)			;8e51
	jr nz,L_8E59		;8e52
	ld a,0ffh		;8e54
	ld (ix+003h),a		;8e56   ; la casilla o el dueño
L_8E59:
	ld hl,0a9bah		;8e59   ; «Te sientes con más confianza»
	jp us_avisa		;8e5c
L_8E5F:
	ld a,(hl)			;8e5f   ; 0x14: el baculo azul, y solo en la guarida
	cp 014h		;8e60
	jr nz,L_8EBB		;8e62   ; a: 0x04: un pergamino de misiles
	ld a,(0d254h)		;8e64   ; la sala
	cp 028h		;8e67   ; la guarida de Khisanth?
	jr nz,L_8EBB		;8e69   ; la guarida de Khisanth: no
	ld a,(0d37ch)		;8e6b   ; el heroe que va delante, y detras los demas
	cp 001h		;8e6e   ; Sturm?
	jr nz,L_8E83		;8e70   ; Sturm
	call baculo_de_goldmoon		;8e72   ; Nadie mas tiene el baculo para lanzarlo
	ld a,001h		;8e75   ; Sturm
	ld (0d4a7h),a		;8e77   ; quien tiene el baculo azul para lanzarlo, en la guarida
	ld hl,06952h		;8e7a
	ld (0d294h),hl		;8e7d   ; a donde salta Sturm
	jp 07fdfh		;8e80   ; Vuelve al menu
L_8E83:
	ld a,(0d37ch)		;8e83   ; Caramon
	cp 002h		;8e86   ; Caramon?
	jr nz,L_8EA1		;8e88   ; Caramon: no
	call baculo_de_goldmoon		;8e8a   ; Nadie mas tiene el baculo para lanzarlo
	ld a,002h		;8e8d   ; Caramon
	ld (0d4a7h),a		;8e8f   ; quien tiene el baculo azul para lanzarlo, en la guarida
	ld hl,06952h		;8e92
	ld (0d297h),hl		;8e95   ; a donde salta Caramon
	ld hl,0a802h		;8e98
	ld (0d2ach),hl		;8e9b   ; la de Caramon
	jp 07fdfh		;8e9e   ; Vuelve al menu
L_8EA1:
	cp 006h		;8ea1   ; Riverwind
	jr nz,L_8EBB		;8ea3   ; a: 0x04: un pergamino de misiles
	push hl			;8ea5
	call baculo_de_goldmoon		;8ea6   ; Nadie mas tiene el baculo para lanzarlo
	ld a,006h		;8ea9   ; Riverwind
	ld (0d4a7h),a		;8eab   ; quien tiene el baculo azul para lanzarlo, en la guarida
	ld hl,06952h		;8eae
	ld (0d2a3h),hl		;8eb1   ; a donde salta Riverwind
	ld hl,0a82dh		;8eb4
	ld (0d2b4h),hl		;8eb7   ; la de Riverwind
	pop hl			;8eba
L_8EBB:
	ld a,(hl)			;8ebb   ; 0x04: un pergamino de misiles
	cp 004h		;8ebc
	jr nz,L_8ECB		;8ebe   ; a: 0x05: un pergamino de manos ardientes
	ld a,001h		;8ec0   ; un pergamino de misiles
	ld (0d4a4h),a		;8ec2   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
	ld hl,0a9beh		;8ec5   ; «Raistlin se prepara para / usar este conjuro»
	jp us_avisa		;8ec8
L_8ECB:
	ld a,(hl)			;8ecb   ; 0x05: un pergamino de manos ardientes
	cp 005h		;8ecc
	jr nz,L_8EDB		;8ece   ; a: 0x06: la varita
	ld a,002h		;8ed0   ; otro pergamino o la varita
	ld (0d4a4h),a		;8ed2   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
	ld hl,0a9beh		;8ed5   ; «Raistlin se prepara para / usar este conjuro»
	jp us_avisa		;8ed8
L_8EDB:
	ld a,(hl)			;8edb   ; 0x06: la varita
	cp 006h		;8edc
	jr nz,L_8EE5		;8ede
	ld a,002h		;8ee0   ; otro pergamino o la varita
	ld (0d4a4h),a		;8ee2   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
L_8EE5:
	jp 07fdfh		;8ee5   ; Vuelve al menu
baculo_de_goldmoon:		; Nadie mas tiene el baculo para lanzarlo: todo como al principio
	push hl			;8ee8
	ld a,0ffh		;8ee9   ; nadie
	ld (0d4a7h),a		;8eeb   ; quien tiene el baculo azul para lanzarlo, en la guarida
	ld hl,0a7e4h		;8eee   ; Los dibujos
	ld (0d2a8h),hl		;8ef1   ; la animacion del disparo de cada heroe
	ld hl,06941h		;8ef4
	ld (0d291h),hl		;8ef7   ; a donde salta Goldmoon al disparar
	ld hl,0a7f5h		;8efa
	ld (0d2aah),hl		;8efd   ; la de Sturm
	ld (0d2ach),hl		;8f00   ; la de Caramon
	ld (0d2b4h),hl		;8f03   ; la de Riverwind
	ld hl,06952h		;8f06
	ld (0d294h),hl		;8f09   ; a donde salta Sturm
	ld hl,0694ah		;8f0c
	ld (0d297h),hl		;8f0f   ; a donde salta Caramon
	ld hl,06a27h		;8f12
	ld (0d2a3h),hl		;8f15   ; a donde salta Riverwind
	pop hl			;8f18
	ret			;8f19
cura_azar:		; Cura al que va delante una tirada de C puntos y B decimas
	push hl			;8f1a
	ld a,(0d37ch)		;8f1b   ; el heroe que va delante, y detras los demas
	add a,a			;8f1e
	ld e,a			;8f1f
	add a,a			;8f20
	add a,a			;8f21
	add a,a			;8f22
	add a,a			;8f23   ; por 16
	sub e			;8f24
	ld e,a			;8f25
	ld d,000h		;8f26
	ld iy,0d39ch		;8f28   ; los puntos de golpe del primero, en decimas
	add iy,de		;8f2c
	ld a,c			;8f2e
	ld c,b			;8f2f
	ld b,000h		;8f30
	call 0564eh		;8f32   ; Un numero al azar de 0 a A - 1
	ld l,a			;8f35
	ld h,000h		;8f36
	add hl,hl			;8f38
	ld e,l			;8f39
	ld d,h			;8f3a
	add hl,hl			;8f3b
	add hl,hl			;8f3c   ; por 4
	add hl,de			;8f3d
	add hl,bc			;8f3e
	ld e,(iy+000h)		;8f3f   ; los puntos de golpe
	ld d,(iy+001h)		;8f42   ; y su parte alta
	add hl,de			;8f45
	ld e,(iy+002h)		;8f46   ; los que puede tener
	ld d,(iy+003h)		;8f49   ; y su parte alta
	push hl			;8f4c
	or a			;8f4d
	sbc hl,de		;8f4e
	pop hl			;8f50
	jr c,L_8F55		;8f51
	ld l,e			;8f53
	ld h,d			;8f54
L_8F55:
	ld (iy+000h),l		;8f55   ; los puntos de golpe
	ld (iy+001h),h		;8f58   ; y su parte alta
	pop hl			;8f5b
	ret			;8f5c
op_coger:		; Opcion T: lo que hay a menos de cuatro casillas
	call 07f42h		;8f5d   ; Pinta el pergamino vacio
	ld a,001h		;8f60
	ld (0d6a6h),a		;8f62   ; cuantas lineas tiene
	ld hl,0a9e1h		;8f65   ; «COGER»
	call en_verde		;8f68   ; Escribe el texto en el color 7
	call 07f84h		;8f6b   ; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	ld ix,(0d28bh)		;8f6e   ; los objetos: siete bytes cada uno
	ld de,003e9h		;8f72   ; objeto 0x8F: la clase
	add ix,de		;8f75
	ld hl,0d4f0h		;8f77   ; lo que se puede coger
	ld (0d4e3h),hl		;8f7a   ; la columna del recuadro
	xor a			;8f7d   ; a cero
	ld (0d4e5h),a		;8f7e   ; la columna de antes
	ld (0d4e6h),a		;8f81   ; la fila de antes
	ld (0d6b2h),a		;8f84   ; el color del texto
	ld a,08fh		;8f87
	ld (0d58bh),a		;8f89   ; que objeto se mira
L_8F8C:
	ld a,(0d58bh)		;8f8c   ; que objeto se mira
	or a			;8f8f   ; el baculo de Magius?
	jp z,L_9019		;8f90   ; el baculo de Magius: si
	ld a,(0d4e5h)		;8f93   ; la columna de antes
	cp 009h		;8f96
	jp z,L_9019		;8f98
	ld e,(ix+002h)		;8f9b   ; la sala
	ld a,(0d254h)		;8f9e   ; la sala
	cp e			;8fa1
	jr nz,L_9006		;8fa2
	call nombre_objeto		;8fa4   ; HL = donde esta el numero de texto del objeto que se mira
	ld a,(hl)			;8fa7
	or a			;8fa8
	jr z,L_9006		;8fa9
	ld a,(0d4c1h)		;8fab   ; ni invisible ni mas lejos
	ld c,a			;8fae
	ld a,(ix+003h)		;8faf   ; la casilla o el dueño
	cp c			;8fb2
	jr nc,L_8FB8		;8fb3
	ld e,a			;8fb5
	ld a,c			;8fb6
	ld c,e			;8fb7
L_8FB8:
	sub c			;8fb8
	cp 004h		;8fb9
	jr nc,L_9006		;8fbb
	ld hl,(0d4e3h)		;8fbd   ; la columna del recuadro
	push ix		;8fc0
	pop de			;8fc2
	ld a,(0d58bh)		;8fc3   ; que objeto se mira
	ld (hl),a			;8fc6
	inc hl			;8fc7
	ld (hl),e			;8fc8
	inc hl			;8fc9
	ld (hl),d			;8fca   ; y guardada la palabra
	inc hl			;8fcb
	ld (0d4e3h),hl		;8fcc   ; la columna del recuadro
	call 07f9fh		;8fcf   ; Mete la columna y la linea
	ld a,(0d4e5h)		;8fd2   ; la columna de antes
	add a,030h		;8fd5
	call 07f94h		;8fd7   ; Mete A en la lista
	ld a,020h		;8fda   ; el codigo 0x20
	call 07f94h		;8fdc   ; Mete A en la lista
	ld a,(0d58bh)		;8fdf   ; que objeto se mira
	call nombre_objeto		;8fe2   ; HL = donde esta el numero de texto del objeto que se mira
	ld e,(hl)			;8fe5
	inc hl			;8fe6
	ld d,(hl)			;8fe7   ; una palabra, a DE
	ex de,hl			;8fe8   ; la palabra que habia en la tabla
	call 07f91h		;8fe9   ; Mete el texto en la lista
	ld a,001h		;8fec
	ld (0d4e6h),a		;8fee   ; la fila de antes
	ld a,(0d6afh)		;8ff1   ; la linea del texto
	add a,009h		;8ff4
	ld (0d6afh),a		;8ff6   ; la linea del texto
	ld a,003h		;8ff9
	ld (0d6b0h),a		;8ffb   ; la columna del texto
	ld hl,0d6a6h		;8ffe   ; cuantas lineas tiene
	inc (hl)			;9001   ; uno mas
	ld hl,0d4e5h		;9002   ; la columna de antes
	inc (hl)			;9005   ; uno mas
L_9006:
	push ix		;9006
	pop hl			;9008
	ld de,00007h		;9009
	or a			;900c
	sbc hl,de		;900d
	push hl			;900f
	pop ix		;9010   ; su ficha
	ld hl,0d58bh		;9012   ; que objeto se mira
	dec (hl)			;9015   ; uno menos
	jp L_8F8C		;9016   ; otra vuelta
L_9019:
	ld a,(0d4e6h)		;9019   ; la fila de antes
	or a			;901c
	jp z,L_90B8		;901d
	call 07f9fh		;9020   ; Mete la columna y la linea
	ld a,(0d4e5h)		;9023   ; la columna de antes
	add a,030h		;9026
	call 07f94h		;9028   ; Mete A en la lista
	ld a,020h		;902b   ; el codigo 0x20
	call 07f94h		;902d   ; Mete A en la lista
	ld hl,0a9cbh		;9030   ; «Salir del menú»
	call 07f91h		;9033   ; nueve como mucho
	call 07faah		;9036   ; Escribe la lista entera
	ld e,a			;9039
	call cuantos_lleva		;903a   ; Cuantas cosas lleva el heroe E
	cp 009h		;903d
	jp nc,co_demasiado		;903f
	call ls_marca		;9042   ; Lo mismo en una lista
	call 05a75h		;9045   ; Espera a que se suelte el disparo
L_9048:
	ld a,007h		;9048
	exx			;904a   ; llamada a otra pagina, sin tocar los registros
	push hl			;904b   ; guarda los de repuesto
	push de			;904c
	ld de,00017h		;904d   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;9050   ; b2E:8039: Lee la fila A del teclado
	exx			;9053
	call 0c039h		;9054   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;9057   ; los de repuesto, como estaban
	pop de			;9058
	pop hl			;9059
	exx			;905a
	and 004h		;905b
	jp z,L_90B2		;905d
	call 06b08h		;9060   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;9063   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 010h		;9066   ; el disparo
	jr nz,L_9070		;9068
	call ls_sube_y_baja		;906a   ; Cifras, arriba y abajo en una lista
	jp L_9048		;906d   ; otra vuelta
L_9070:
	ld a,(0d6a8h)		;9070   ; la elegida antes
	ld c,a			;9073
	ld a,(0d6a6h)		;9074   ; cuantas lineas tiene
	dec a			;9077
	cp c			;9078
	jr z,L_90B2		;9079
	ld a,(0d6a8h)		;907b   ; la elegida antes
	ld e,a			;907e
	add a,a			;907f
	add a,e			;9080   ; por tres
	ld e,a			;9081
	ld d,000h		;9082
	ld hl,0d4f0h		;9084   ; lo que se puede coger
	add hl,de			;9087
	ld a,(hl)			;9088
	inc hl			;9089
	ld e,(hl)			;908a
	inc hl			;908b
	ld d,(hl)			;908c   ; una palabra, a DE
	push de			;908d
	pop ix		;908e   ; su ficha
	cp 064h		;9090
	jr z,co_baculo		;9092
	or a			;9094   ; el 0x64 es el baculo azul: solo Goldmoon, Sturm, Caramon y Riverwind
	jr z,L_90C7		;9095   ; a: el baculo de Magius quema: un punto menos
L_9097:
	ld a,080h		;9097   ; cogido
	ld (ix+002h),a		;9099   ; la sala
	ld a,(0d37ch)		;909c   ; el heroe que va delante, y detras los demas
	ld (ix+003h),a		;909f   ; la casilla o el dueño
	ld a,(ix+006h)		;90a2   ; las banderas
	bit 5,a		;90a5
	jr z,L_90B2		;90a7
	and 0dfh		;90a9
	ld (ix+006h),a		;90ab   ; las banderas
	xor a			;90ae
	ld (ix+002h),a		;90af   ; la sala
L_90B2:
	call 05b1fh		;90b2   ; Pinta los ocho retratos y sus barras
	jp 07fdfh		;90b5   ; Vuelve al menu
L_90B8:
	call 07f42h		;90b8   ; Pinta el pergamino vacio
	ld hl,0a9a6h		;90bb   ; «No hay objetos / disponibles.»
L_90BE:
	call 0c8c2h		;90be   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;90c1   ; Espera el disparo o ESC
	jp 07fdfh		;90c4   ; Vuelve al menu
L_90C7:
	call 07f42h		;90c7   ; el baculo de Magius quema: un punto menos
	ld hl,0a9abh		;90ca   ; «El bastón de Magius / te quema las manos / al tocarlo»
L_90CD:
	call 0c8c2h		;90cd   ; Escribe el texto cuyo numero hay en
	ld a,(0d37ch)		;90d0   ; el heroe que va delante, y detras los demas
	add a,a			;90d3
	ld e,a			;90d4
	add a,a			;90d5
	add a,a			;90d6
	add a,a			;90d7
	add a,a			;90d8   ; por 16
	sub e			;90d9
	ld e,a			;90da
	ld d,000h		;90db
	ld hl,0d39eh		;90dd   ; los que puede tener
	add hl,de			;90e0
	ld e,(hl)			;90e1
	inc hl			;90e2
	ld d,(hl)			;90e3   ; una palabra, a DE
	dec hl			;90e4
	ld a,e			;90e5   ; es cero?
	or d			;90e6
	jr z,L_90FC		;90e7
	ex de,hl			;90e9
	ld bc,0000ah		;90ea
	or a			;90ed
	sbc hl,bc		;90ee
	ex de,hl			;90f0
	ld (hl),e			;90f1
	inc hl			;90f2
	ld (hl),d			;90f3   ; y guardada la palabra
	call 05b1fh		;90f4   ; Pinta los ocho retratos y sus barras
	ld a,001h		;90f7
	ld (0d4efh),a		;90f9   ; 1: revisar los muertos al cerrar el menu
L_90FC:
	call 05a4ah		;90fc   ; Espera el disparo o ESC
	jp 07fdfh		;90ff   ; Vuelve al menu
co_baculo:
	ld a,(0d37ch)		;9102   ; el heroe que va delante, y detras los demas
	cp 001h		;9105   ; Sturm?
	jr z,L_9097		;9107   ; Sturm: si
	cp 002h		;9109   ; Caramon?
	jr z,L_9097		;910b   ; Caramon: si
	cp 006h		;910d   ; Riverwind?
	jr z,L_9097		;910f   ; Riverwind: si
	call 07f42h		;9111   ; Pinta el pergamino vacio
co_quema:
	ld hl,0a9ach		;9114   ; «Una breve llamarada azul / del bastón te quema / el brazo»
	jr L_90CD		;9117   ; otra vuelta
co_demasiado:
	call 07f42h		;9119   ; Pinta el pergamino vacio
	ld hl,0a9aeh		;911c   ; «No puede llevarlo: va cargado de más»
	jr L_90BE		;911f   ; otra vuelta
cuantos_lleva:		; Cuantas cosas lleva el heroe E
	push ix		;9121
	xor a			;9123   ; a cero
	ld c,a			;9124
	ld (0d20dh),a		;9125   ; un hueco para apuntar: la VRAM, una ficha
	ld ix,(0d28bh)		;9128   ; los objetos: siete bytes cada uno
L_912C:
	ld a,(ix+000h)		;912c   ; la clase
	cp 0ffh		;912f   ; 0xFF: el final o nada
	jr z,L_915C		;9131
	ld a,(0d20dh)		;9133   ; un hueco para apuntar: la VRAM, una ficha
	cp 090h		;9136
	jr nc,L_915C		;9138
	ld a,(ix+002h)		;913a   ; la sala
	or a			;913d
	jr z,L_9147		;913e
	ld a,(ix+002h)		;9140   ; la sala
	and 080h		;9143
	jr z,L_914E		;9145
L_9147:
	ld a,(ix+003h)		;9147   ; la casilla o el dueño
	cp e			;914a
	jr nz,L_914E		;914b
	inc c			;914d
L_914E:
	ld a,(0d20dh)		;914e   ; un hueco para apuntar: la VRAM, una ficha
	inc a			;9151
	ld (0d20dh),a		;9152   ; un hueco para apuntar: la VRAM, una ficha
	ld de,00007h		;9155
	add ix,de		;9158
	jr L_912C		;915a   ; otra vuelta
L_915C:
	pop ix		;915c
	ld a,c			;915e
	ret			;915f
op_dar:		; Opcion G: da algo a otro
	call 07f42h		;9160   ; Pinta el pergamino vacio
	ld a,001h		;9163
	ld (0d6a6h),a		;9165   ; cuantas lineas tiene
	ld hl,0a9e2h		;9168   ; «DAR»
	call en_verde		;916b   ; Escribe el texto en el color 7
	call 07f84h		;916e   ; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	ld ix,(0d28bh)		;9171   ; los objetos: siete bytes cada uno
	xor a			;9175   ; a cero
	ld (0d4e3h),a		;9176   ; la columna del recuadro
	ld (0d4e4h),a		;9179   ; su fila
	ld (0d58bh),a		;917c   ; que objeto se mira
	ld (0d6b2h),a		;917f   ; el color del texto
L_9182:
	ld a,(ix+000h)		;9182   ; la clase
	cp 0ffh		;9185   ; 0xFF: el final o nada
	jr z,L_91EE		;9187
	ld a,(0d58bh)		;9189   ; que objeto se mira
	cp 090h		;918c   ; hasta el ultimo?
	jr nc,L_91EE		;918e
	ld a,(0d4e4h)		;9190   ; su fila
	cp 009h		;9193
	jr z,L_91EE		;9195
	ld a,(ix+002h)		;9197   ; la sala
	or a			;919a
	jr z,L_91A1		;919b
	bit 7,a		;919d
	jr z,L_91E2		;919f
L_91A1:
	ld c,(ix+003h)		;91a1   ; la casilla o el dueño
	ld a,(0d37ch)		;91a4   ; el heroe que va delante, y detras los demas
	cp c			;91a7
	jr nz,L_91E2		;91a8
	call nombre_objeto		;91aa   ; HL = donde esta el numero de texto del objeto que se mira
	ld a,(hl)			;91ad
	or a			;91ae
	jr z,L_91E2		;91af
	call 07f9fh		;91b1   ; Mete la columna y la linea
	ld a,(0d4e4h)		;91b4   ; su fila
	add a,030h		;91b7
	call 07f94h		;91b9   ; Mete A en la lista
	ld a,020h		;91bc   ; el codigo 0x20
	call 07f94h		;91be   ; Mete A en la lista
	ld e,(hl)			;91c1
	inc hl			;91c2
	ld d,(hl)			;91c3   ; una palabra, a DE
	ex de,hl			;91c4   ; la palabra que habia en la tabla
	call 07f91h		;91c5   ; Mete el texto en la lista
	ld a,001h		;91c8
	ld (0d4e3h),a		;91ca   ; la columna del recuadro
	ld a,(0d6afh)		;91cd   ; la linea del texto
	add a,009h		;91d0
	ld (0d6afh),a		;91d2   ; la linea del texto
	ld a,003h		;91d5
	ld (0d6b0h),a		;91d7   ; la columna del texto
	ld hl,0d6a6h		;91da   ; cuantas lineas tiene
	inc (hl)			;91dd   ; uno mas
	ld hl,0d4e4h		;91de   ; su fila
	inc (hl)			;91e1   ; uno mas
L_91E2:
	ld hl,0d58bh		;91e2   ; que objeto se mira
	inc (hl)			;91e5   ; uno mas
	ld de,00007h		;91e6
	add ix,de		;91e9
	jp L_9182		;91eb   ; otra vuelta
L_91EE:
	ld a,(0d4e3h)		;91ee   ; la columna del recuadro
	or a			;91f1
	jr nz,L_91F7		;91f2
	jp L_942C		;91f4
L_91F7:
	call 07f9fh		;91f7   ; Mete la columna y la linea
	ld a,(0d4e4h)		;91fa   ; su fila
	add a,030h		;91fd
	call 07f94h		;91ff   ; Mete A en la lista
	ld a,020h		;9202   ; el codigo 0x20
	call 07f94h		;9204   ; Mete A en la lista
	ld hl,0a9cbh		;9207   ; «Salir del menú»
	call 07f91h		;920a   ; Mete el texto en la lista
	call 07faah		;920d   ; Escribe la lista entera
	call ls_marca		;9210   ; Lo mismo en una lista
	call 05a75h		;9213   ; Espera a que se suelte el disparo
L_9216:
	ld a,007h		;9216
	exx			;9218   ; llamada a otra pagina, sin tocar los registros
	push hl			;9219   ; guarda los de repuesto
	push de			;921a
	ld de,00017h		;921b   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;921e   ; b2E:8039: Lee la fila A del teclado
	exx			;9221
	call 0c039h		;9222   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;9225   ; los de repuesto, como estaban
	pop de			;9226
	pop hl			;9227
	exx			;9228
	and 004h		;9229
	jp z,07fdfh		;922b   ; Vuelve al menu
	call 06b08h		;922e   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;9231   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 010h		;9234   ; el disparo
	jr nz,L_923E		;9236
	call ls_sube_y_baja		;9238   ; Cifras, arriba y abajo en una lista
	jp L_9216		;923b   ; otra vuelta
L_923E:
	ld a,(0d6a6h)		;923e   ; cuantas lineas tiene
	dec a			;9241
	ld c,a			;9242
	ld a,(0d6a8h)		;9243   ; la elegida antes
	cp c			;9246
	jp z,07fdfh		;9247   ; Vuelve al menu
	ld ix,(0d28bh)		;924a   ; los objetos: siete bytes cada uno
	xor a			;924e   ; el baculo de Magius
	ld (0d58bh),a		;924f   ; que objeto se mira
L_9252:
	ld a,(ix+002h)		;9252   ; la sala
	or a			;9255
	jr z,L_925F		;9256
	ld a,(ix+002h)		;9258   ; la sala
	and 080h		;925b
	jr z,L_9272		;925d
L_925F:
	ld c,(ix+003h)		;925f   ; la casilla o el dueño
	ld a,(0d37ch)		;9262   ; el heroe que va delante, y detras los demas
	cp c			;9265
	jr nz,L_9272		;9266
	ld a,(0d6a8h)		;9268   ; la elegida antes
	or a			;926b
	jr z,L_927E		;926c   ; a: lo que nadie suelta: el baculo de Goldmoon, su arma, el baculo de Magi
	ld hl,0d6a8h		;926e   ; la elegida antes
	dec (hl)			;9271   ; uno menos
L_9272:
	ld hl,0d58bh		;9272   ; que objeto se mira
	inc (hl)			;9275   ; uno mas
	ld de,00007h		;9276
	add ix,de		;9279
	jp L_9252		;927b   ; otra vuelta
L_927E:
	ld a,(0d58bh)		;927e   ; lo que nadie suelta: el baculo de Goldmoon, su arma, el baculo de Magius, la espada de Sturm y las dos armas de Tasslehoff
	cp 05fh		;9281   ; el baculo azul?
	jr nz,L_9291		;9283   ; el baculo azul: no
	ld a,(0d37ch)		;9285   ; el heroe que va delante, y detras los demas
	or a			;9288   ; Goldmoon?
	jr nz,L_9291		;9289   ; Goldmoon: no
	ld hl,0a99ch		;928b   ; «Solo la muerte obligará / a Goldmoon a entregar / el bastón»
	jp da_no		;928e
L_9291:
	ld a,(0d58bh)		;9291   ; que objeto se mira
	cp 002h		;9294   ; el arma de Goldmoon?
	jr nz,L_92A4		;9296   ; el arma de Goldmoon: no
	ld a,(0d37ch)		;9298   ; el heroe que va delante, y detras los demas
	or a			;929b   ; Goldmoon?
	jr nz,L_92A4		;929c   ; Goldmoon: no
	ld hl,0a99dh		;929e   ; «Goldmoon conserva / su arma»
	jp da_no		;92a1
L_92A4:
	ld a,(0d58bh)		;92a4   ; que objeto se mira
	or a			;92a7   ; el baculo de Magius?
	jr nz,L_92B7		;92a8   ; el baculo de Magius: no
	ld a,(0d37ch)		;92aa   ; el heroe que va delante, y detras los demas
	cp 003h		;92ad   ; Raistlin?
	jr nz,L_92B7		;92af   ; Raistlin: no
	ld hl,0a99eh		;92b1   ; «Raistlin no se separa / de su bastón»
	jp da_no		;92b4
L_92B7:
	ld a,(0d58bh)		;92b7   ; que objeto se mira
	cp 005h		;92ba   ; la espada de Sturm?
	jr nz,L_92CB		;92bc   ; la espada de Sturm: no
	ld a,(0d37ch)		;92be   ; el heroe que va delante, y detras los demas
	cp 001h		;92c1   ; Sturm?
	jr nz,L_92CB		;92c3   ; Sturm: no
	ld hl,0a99fh		;92c5   ; «Sturm no entregará / su espada»
	jp da_no		;92c8
L_92CB:
	ld a,(0d58bh)		;92cb   ; que objeto se mira
	cp 003h		;92ce   ; la honda de Tasslehoff?
	jr nz,L_92DF		;92d0   ; la honda de Tasslehoff: no
	ld a,(0d37ch)		;92d2   ; el heroe que va delante, y detras los demas
	cp 005h		;92d5   ; Tasslehoff?
	jr nz,L_92DF		;92d7   ; Tasslehoff: no
	ld hl,0a9a1h		;92d9   ; «Tasslehoff conserva su / honda»
	jp da_no		;92dc
L_92DF:
	ld a,(0d58bh)		;92df   ; que objeto se mira
	cp 004h		;92e2   ; la vara de Tasslehoff?
	jr nz,L_92F3		;92e4   ; la vara de Tasslehoff: no
	ld a,(0d37ch)		;92e6   ; el heroe que va delante, y detras los demas
	cp 005h		;92e9   ; Tasslehoff?
	jr nz,L_92F3		;92eb   ; Tasslehoff: no
	ld hl,0a9a0h		;92ed   ; «Tasslehoff conserva su / jo-stick (vara)»
	jp da_no		;92f0
L_92F3:
	call a_quien		;92f3   ; a quien
	ld b,a			;92f6
	ld e,a			;92f7
	call cuantos_lleva		;92f8   ; Cuantas cosas lleva el heroe E
	cp 009h		;92fb
	jp nc,L_936E		;92fd
	ld a,b			;9300
	cp 003h		;9301
	jr nz,L_9311		;9303   ; Raistlin no puede... ni nadie coger el baculo de Magius
	ld a,(0d58bh)		;9305   ; que objeto se mira
	or a			;9308   ; el baculo de Magius?
	jr nz,L_9311		;9309   ; el baculo de Magius: no
	ld hl,0a9a2h		;930b   ; «El bastón llamea cuando / intentas dárselo a / este personaje»
	jp da_no		;930e
L_9311:
	ld a,(0d58bh)		;9311   ; el baculo azul solo quiere a cuatro
	cp 05fh		;9314   ; el baculo azul?
	ld a,b			;9316
	jr nz,L_932B		;9317   ; a: los muertos no aceptan nada
	cp 001h		;9319
	jr z,L_932B		;931b   ; a: los muertos no aceptan nada
	cp 002h		;931d
	jr z,L_932B		;931f   ; a: los muertos no aceptan nada
	cp 006h		;9321
	jr z,L_932B		;9323   ; a: los muertos no aceptan nada
	ld hl,0a9a2h		;9325   ; «El bastón llamea cuando / intentas dárselo a / este personaje»
	jp da_no		;9328
L_932B:
	ld hl,0d36ch		;932b   ; los muertos no aceptan nada
	ld e,a			;932e
	ld d,000h		;932f
	add hl,de			;9331
	ld a,(hl)			;9332
	or a			;9333
	jr z,L_9348		;9334
	call 07f42h		;9336   ; Pinta el pergamino vacio
	ld hl,0a9adh		;9339   ; «La persona muerta no / aceptará el objeto»
L_933C:
	call 0c8c2h		;933c   ; Escribe el texto cuyo numero hay en
	call 05b1fh		;933f   ; Pinta los ocho retratos y sus barras
	call 05a4ah		;9342   ; Espera el disparo o ESC
	jp 07fdfh		;9345   ; Vuelve al menu
L_9348:
	ld a,(0d58bh)		;9348   ; que objeto se mira
	cp 05fh		;934b   ; el baculo azul?
	jr nz,L_9354		;934d   ; el baculo azul: no
	push bc			;934f
	call baculo_de_goldmoon		;9350   ; Nadie mas tiene el baculo para lanzarlo
	pop bc			;9353
L_9354:
	ld (ix+003h),b		;9354   ; la casilla o el dueño
	call 05ac3h		;9357   ; Si lo que se va era lo que llevaba puesto, se queda sin nada
	call 05b1fh		;935a   ; Pinta los ocho retratos y sus barras
	jp 07fdfh		;935d   ; Vuelve al menu
da_no:
	push hl			;9360
	call 07f42h		;9361   ; Pinta el pergamino vacio
	pop hl			;9364
	call 0c8c2h		;9365   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;9368   ; Espera el disparo o ESC
	jp op_dar		;936b   ; Opcion G
L_936E:
	call 07f42h		;936e   ; Pinta el pergamino vacio
	ld hl,0a9aeh		;9371   ; «No puede llevarlo: va cargado de más»
	jp L_933C		;9374   ; otra vuelta
a_quien:		; Elige un retrato: A = que heroe es
	call elige_retrato		;9377   ; Mueve el recuadro hasta que se aprieta el espacio
	push hl			;937a
	push de			;937b
	ld a,(0d4e7h)		;937c   ; el puesto elegido
	ld e,a			;937f
	ld d,000h		;9380
	ld hl,0d37ch		;9382   ; el heroe que va delante, y detras los demas
	add hl,de			;9385
	ld a,(hl)			;9386
	pop de			;9387
	pop hl			;9388
	ret			;9389
elige_retrato:		; Mueve el recuadro hasta que se aprieta el espacio
	push hl			;938a
	push de			;938b
	ld hl,(0d4e3h)		;938c   ; la columna del recuadro
	push hl			;938f
	ld hl,(0d4e5h)		;9390   ; la columna de antes
	push hl			;9393
	xor a			;9394
	ld l,a			;9395
	ld h,a			;9396
	ld (0d4e7h),hl		;9397   ; el puesto elegido
	ld (0d4e3h),hl		;939a   ; la columna del recuadro
	ld (0d4e5h),hl		;939d   ; la columna de antes
	ld de,0d4e3h		;93a0   ; la columna del recuadro
	call sitio_recuadro		;93a3   ; De fila y columna a puntos
	call 05c44h		;93a6   ; Pinta el recuadro del retrato
	call 05a75h		;93a9   ; Espera a que se suelte el disparo
L_93AC:
	call 06b08h		;93ac   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;93af   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	bit 4,a		;93b2
	jr nz,L_9421		;93b4
	bit 1,a		;93b6
	jr z,L_93C0		;93b8
	ld hl,0d4e3h		;93ba   ; la columna del recuadro
	inc (hl)			;93bd   ; uno mas
	jr L_93DC		;93be
L_93C0:
	bit 3,a		;93c0
	jr z,L_93CA		;93c2
	ld hl,0d4e3h		;93c4   ; la columna del recuadro
	dec (hl)			;93c7   ; uno menos
	jr L_93DC		;93c8
L_93CA:
	bit 2,a		;93ca
	jr z,L_93D4		;93cc
	ld hl,0d4e4h		;93ce   ; su fila
	inc (hl)			;93d1   ; uno mas
	jr L_93DC		;93d2
L_93D4:
	bit 0,a		;93d4
	jr z,L_93AC		;93d6   ; otra vuelta
	ld hl,0d4e4h		;93d8   ; su fila
	dec (hl)			;93db   ; uno menos
L_93DC:
	ld a,(0d4e3h)		;93dc   ; la columna del recuadro
	and 003h		;93df
	ld (0d4e3h),a		;93e1   ; la columna del recuadro
	ld e,a			;93e4
	ld a,(0d4e4h)		;93e5   ; su fila
	and 001h		;93e8
	ld (0d4e4h),a		;93ea   ; su fila
	cp 001h		;93ed
	ld a,e			;93ef
	jr nz,L_93F4		;93f0
	add a,004h		;93f2
L_93F4:
	ld (0d4e7h),a		;93f4   ; el puesto elegido
	ld de,0d4e5h		;93f7   ; la columna de antes
	call sitio_recuadro		;93fa   ; De fila y columna a puntos
	call 05c40h		;93fd   ; Borra el recuadro del retrato
	ld de,0d4e3h		;9400   ; la columna del recuadro
	call sitio_recuadro		;9403   ; De fila y columna a puntos
	call 05c44h		;9406   ; Pinta el recuadro del retrato
	ld a,(0d4e3h)		;9409   ; la columna del recuadro
	ld (0d4e5h),a		;940c   ; la columna de antes
	ld a,(0d4e4h)		;940f   ; su fila
	ld (0d4e6h),a		;9412   ; la fila de antes
	ld a,(0d4e7h)		;9415   ; el puesto elegido
	ld (0d4e8h),a		;9418   ; el de antes
	call 05a94h		;941b   ; Espera a que se suelten las teclas y el mando
	jp L_93AC		;941e   ; otra vuelta
L_9421:
	pop hl			;9421
	ld (0d4e5h),hl		;9422   ; la columna de antes
	pop hl			;9425
	ld (0d4e3h),hl		;9426   ; la columna del recuadro
	pop de			;9429
	pop hl			;942a
	ret			;942b
L_942C:
	call 07f42h		;942c   ; Pinta el pergamino vacio
	ld hl,0a9a5h		;942f   ; «No hay nada que / dar a nadie.»
	call 0c8c2h		;9432   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;9435   ; Espera el disparo o ESC
	jp 07fdfh		;9438   ; Vuelve al menu
op_soltar:		; Opcion D: deja algo en el suelo
	call 07f42h		;943b   ; Pinta el pergamino vacio
	ld a,001h		;943e
	ld (0d6a6h),a		;9440   ; cuantas lineas tiene
	ld hl,0a9e0h		;9443   ; «SOLTAR»
	call en_verde		;9446   ; Escribe el texto en el color 7
	call 07f84h		;9449   ; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	ld ix,(0d28bh)		;944c   ; los objetos: siete bytes cada uno
	xor a			;9450   ; a cero
	ld (0d4e3h),a		;9451   ; la columna del recuadro
	ld (0d4e4h),a		;9454   ; su fila
	ld (0d58bh),a		;9457   ; que objeto se mira
	ld (0d6b2h),a		;945a   ; el color del texto
L_945D:
	ld a,(ix+000h)		;945d   ; la clase
	cp 0ffh		;9460   ; 0xFF: el final o nada
	jr z,L_94C8		;9462
	ld a,(0d58bh)		;9464   ; que objeto se mira
	cp 090h		;9467   ; hasta el ultimo?
	jr nc,L_94C8		;9469
	ld a,(0d4e4h)		;946b   ; su fila
	cp 009h		;946e
	jr z,L_94C8		;9470
	ld a,(ix+002h)		;9472   ; la sala
	or a			;9475
	jr z,L_947C		;9476
	bit 7,a		;9478
	jr z,L_94BD		;947a
L_947C:
	ld c,(ix+003h)		;947c   ; la casilla o el dueño
	ld a,(0d37ch)		;947f   ; el heroe que va delante, y detras los demas
	cp c			;9482
	jr nz,L_94BD		;9483
	call nombre_objeto		;9485   ; HL = donde esta el numero de texto del objeto que se mira
	ld a,(hl)			;9488
	or a			;9489
	jr z,L_94BD		;948a
	call 07f9fh		;948c   ; Mete la columna y la linea
	ld a,(0d4e4h)		;948f   ; su fila
	add a,030h		;9492
	call 07f94h		;9494   ; Mete A en la lista
	ld a,020h		;9497   ; el codigo 0x20
	call 07f94h		;9499   ; Mete A en la lista
	ld e,(hl)			;949c
	inc hl			;949d
	ld d,(hl)			;949e   ; una palabra, a DE
	ex de,hl			;949f   ; la palabra que habia en la tabla
	call 07f91h		;94a0   ; Mete el texto en la lista
	ld a,001h		;94a3
	ld (0d4e3h),a		;94a5   ; la columna del recuadro
	ld a,(0d6afh)		;94a8   ; la linea del texto
	add a,009h		;94ab
	ld (0d6afh),a		;94ad   ; la linea del texto
	ld a,003h		;94b0
	ld (0d6b0h),a		;94b2   ; la columna del texto
	ld hl,0d6a6h		;94b5   ; cuantas lineas tiene
	inc (hl)			;94b8   ; uno mas
	ld hl,0d4e4h		;94b9   ; su fila
	inc (hl)			;94bc   ; uno mas
L_94BD:
	ld hl,0d58bh		;94bd   ; que objeto se mira
	inc (hl)			;94c0   ; uno mas
	ld de,00007h		;94c1
	add ix,de		;94c4
	jr L_945D		;94c6   ; otra vuelta
L_94C8:
	ld a,(0d4e3h)		;94c8   ; la columna del recuadro
	or a			;94cb
	jp z,L_95E9		;94cc
	call 07f9fh		;94cf   ; Mete la columna y la linea
	ld a,(0d4e4h)		;94d2   ; su fila
	add a,030h		;94d5
	call 07f94h		;94d7   ; Mete A en la lista
	ld a,020h		;94da   ; el codigo 0x20
	call 07f94h		;94dc   ; Mete A en la lista
	ld hl,0a9cbh		;94df   ; «Salir del menú»
	call 07f91h		;94e2   ; Mete el texto en la lista
	call 07faah		;94e5   ; Escribe la lista entera
	call ls_marca		;94e8   ; Lo mismo en una lista
	call 05a75h		;94eb   ; Espera a que se suelte el disparo
L_94EE:
	ld a,007h		;94ee
	exx			;94f0   ; llamada a otra pagina, sin tocar los registros
	push hl			;94f1   ; guarda los de repuesto
	push de			;94f2
	ld de,00017h		;94f3   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;94f6   ; b2E:8039: Lee la fila A del teclado
	exx			;94f9
	call 0c039h		;94fa   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;94fd   ; los de repuesto, como estaban
	pop de			;94fe
	pop hl			;94ff
	exx			;9500
	and 004h		;9501
	jp z,07fdfh		;9503   ; Vuelve al menu
	call 06b08h		;9506   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;9509   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 010h		;950c   ; el disparo
	jr nz,L_9516		;950e
	call ls_sube_y_baja		;9510   ; Cifras, arriba y abajo en una lista
	jp L_94EE		;9513   ; otra vuelta
L_9516:
	ld a,(0d6a6h)		;9516   ; cuantas lineas tiene
	dec a			;9519
	ld c,a			;951a
	ld a,(0d6a8h)		;951b   ; la elegida antes
	cp c			;951e
	jp z,07fdfh		;951f   ; Vuelve al menu
	ld ix,(0d28bh)		;9522   ; los objetos: siete bytes cada uno
	xor a			;9526   ; el baculo de Magius
	ld (0d58bh),a		;9527   ; que objeto se mira
L_952A:
	ld a,(ix+002h)		;952a   ; la sala
	or a			;952d
	jr z,L_9534		;952e
	bit 7,a		;9530
	jr z,L_9548		;9532
L_9534:
	ld c,(ix+003h)		;9534   ; la casilla o el dueño
	ld a,(0d37ch)		;9537   ; el heroe que va delante, y detras los demas
	cp c			;953a
	jr nz,L_9548		;953b
	ld a,(0d6a8h)		;953d   ; la elegida antes
	or a			;9540
	jp z,L_9554		;9541
	ld hl,0d6a8h		;9544   ; la elegida antes
	dec (hl)			;9547   ; uno menos
L_9548:
	ld hl,0d58bh		;9548   ; que objeto se mira
	inc (hl)			;954b   ; uno mas
	ld de,00007h		;954c
	add ix,de		;954f
	jp L_952A		;9551   ; otra vuelta
L_9554:
	ld a,(0d58bh)		;9554   ; que objeto se mira
	cp 05fh		;9557   ; el baculo azul?
	jr nz,L_9567		;9559   ; el baculo azul: no
	ld a,(0d37ch)		;955b   ; el heroe que va delante, y detras los demas
	or a			;955e   ; Goldmoon?
	jr nz,L_9567		;955f   ; Goldmoon: no
	ld hl,0a99ch		;9561   ; «Solo la muerte obligará / a Goldmoon a entregar / el bastón»
	jp so_no		;9564
L_9567:
	ld a,(0d58bh)		;9567   ; que objeto se mira
	cp 002h		;956a   ; el arma de Goldmoon?
	jr nz,L_957A		;956c   ; el arma de Goldmoon: no
	ld a,(0d37ch)		;956e   ; el heroe que va delante, y detras los demas
	or a			;9571   ; Goldmoon?
	jr nz,L_957A		;9572   ; Goldmoon: no
	ld hl,0a99dh		;9574   ; «Goldmoon conserva / su arma»
	jp so_no		;9577
L_957A:
	ld a,(0d58bh)		;957a   ; que objeto se mira
	or a			;957d   ; el baculo de Magius?
	jr nz,L_958D		;957e   ; el baculo de Magius: no
	ld a,(0d37ch)		;9580   ; el heroe que va delante, y detras los demas
	cp 003h		;9583   ; Raistlin?
	jr nz,L_958D		;9585   ; Raistlin: no
	ld hl,0a99eh		;9587   ; «Raistlin no se separa / de su bastón»
	jp so_no		;958a
L_958D:
	ld a,(0d58bh)		;958d   ; que objeto se mira
	cp 005h		;9590   ; la espada de Sturm?
	jr nz,L_95A1		;9592   ; la espada de Sturm: no
	ld a,(0d37ch)		;9594   ; el heroe que va delante, y detras los demas
	cp 001h		;9597   ; Sturm?
	jr nz,L_95A1		;9599   ; Sturm: no
	ld hl,0a99fh		;959b   ; «Sturm no entregará / su espada»
	jp so_no		;959e
L_95A1:
	ld a,(0d58bh)		;95a1   ; que objeto se mira
	cp 003h		;95a4   ; la honda de Tasslehoff?
	jr nz,L_95B5		;95a6   ; la honda de Tasslehoff: no
	ld a,(0d37ch)		;95a8   ; el heroe que va delante, y detras los demas
	cp 005h		;95ab   ; Tasslehoff?
	jr nz,L_95B5		;95ad   ; Tasslehoff: no
	ld hl,0a9a1h		;95af   ; «Tasslehoff conserva su / honda»
	jp so_no		;95b2
L_95B5:
	ld a,(0d58bh)		;95b5   ; que objeto se mira
	cp 004h		;95b8   ; la vara de Tasslehoff?
	jr nz,L_95C9		;95ba   ; la vara de Tasslehoff: no
	ld a,(0d37ch)		;95bc   ; el heroe que va delante, y detras los demas
	cp 005h		;95bf   ; Tasslehoff?
	jr nz,L_95C9		;95c1   ; Tasslehoff: no
	ld hl,0a9a0h		;95c3   ; «Tasslehoff conserva su / jo-stick (vara)»
	jp so_no		;95c6
L_95C9:
	ld a,(0d254h)		;95c9   ; en esta sala, a sus pies
	ld (ix+002h),a		;95cc   ; la sala
	ld a,(0d4c1h)		;95cf   ; la casilla del heroe
	ld (ix+003h),a		;95d2   ; la casilla o el dueño
	xor a			;95d5
	ld (ix+004h),a		;95d6   ; la altura
	ld a,(0d58bh)		;95d9   ; que objeto se mira
	cp 05fh		;95dc   ; el baculo azul?
	jr nz,L_95E3		;95de   ; el baculo azul: no
	call baculo_de_goldmoon		;95e0   ; Nadie mas tiene el baculo para lanzarlo
L_95E3:
	call 05ac3h		;95e3   ; Si lo que se va era lo que llevaba puesto, se queda sin nada
	jp 07fdfh		;95e6   ; Vuelve al menu
L_95E9:
	call 07f42h		;95e9   ; Pinta el pergamino vacio
	ld hl,0a9a3h		;95ec   ; «No hay nada que / se pueda soltar.»
	call 0c8c2h		;95ef   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;95f2   ; Espera el disparo o ESC
	jp 07fdfh		;95f5   ; Vuelve al menu
so_no:
	push hl			;95f8
	call 07f42h		;95f9   ; Pinta el pergamino vacio
	pop hl			;95fc
	call 0c8c2h		;95fd   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;9600   ; Espera el disparo o ESC
	jp op_soltar		;9603   ; Opcion D
op_puntos:		; Opcion P: los monstruos de paso que ha matado cada clase, y la experiencia
	call 07f42h		;9606   ; Pinta el pergamino vacio
	ld a,007h		;9609   ; verde
	ld (0d6b2h),a		;960b   ; el color del texto
	ld hl,0a9e3h		;960e   ; «        PUNTOS»
	call 0c8c2h		;9611   ; Escribe el texto cuyo numero hay en
	xor a			;9614   ; negro
	ld (0d6b2h),a		;9615   ; el color del texto
	ld hl,0a9e4h		;9618   ; «     Monstruos muertos: / Baaz        Bozak / Trol        Espectro / E»
	call 0c8b8h		;961b   ; Como C8C2, pero sigue donde estaba
	ld iy,0a48fh		;961e
	ld ix,0d4c7h		;9622   ; los Baaz muertos
	ld hl,0a4c7h		;9626   ; La experiencia que da cada clase
	inc hl			;9629
	inc hl			;962a
	ld de,00000h		;962b
	ld (0d4e3h),de		;962e   ; la columna del recuadro
	ld b,00ah		;9632
L_9634:
	push bc			;9634
	ld a,(iy+000h)		;9635
	ld (0d6b0h),a		;9638   ; la columna del texto
	ld a,(iy+001h)		;963b
	ld (0d6afh),a		;963e   ; la linea del texto
	ld a,(ix+000h)		;9641
	cp 00ah		;9644
	push hl			;9646
	jr c,L_964D		;9647
	ld hl,0d6b0h		;9649   ; la columna del texto
	dec (hl)			;964c   ; uno menos
L_964D:
	ld l,a			;964d
	ld h,000h		;964e
	call 055f6h		;9650   ; Escribe HL en decimal, sin ceros delante
	pop hl			;9653
	or a			;9654
	jr z,L_966A		;9655
	ld e,a			;9657
	ld b,(hl)			;9658
	push hl			;9659
	ld hl,00000h		;965a
	ld d,l			;965d
L_965E:
	add hl,de			;965e   ; muertos por lo que da cada uno
	djnz L_965E		;965f   ; a: muertos por lo que da cada uno
	ld de,(0d4e3h)		;9661   ; la columna del recuadro
	add hl,de			;9665
	ld (0d4e3h),hl		;9666   ; la columna del recuadro
	pop hl			;9669
L_966A:
	inc hl			;966a
	inc hl			;966b
	inc ix		;966c
	inc iy		;966e
	inc iy		;9670
	pop bc			;9672
	djnz L_9634		;9673   ; otra vuelta
	ld a,00bh		;9675
	ld (0d6b0h),a		;9677   ; la columna del texto
	ld a,06ah		;967a
	ld (0d6afh),a		;967c   ; la linea del texto
	ld hl,(0d4e3h)		;967f   ; la columna del recuadro
	call 055f6h		;9682   ; Escribe HL en decimal, sin ceros delante
	call 05a4ah		;9685   ; Espera el disparo o ESC
	jp 07fdfh		;9688   ; Vuelve al menu
nombre_objeto:		; HL = donde esta el numero de texto del objeto que se mira
	push de			;968b
	ld a,(0d58bh)		;968c   ; que objeto se mira
	ld l,a			;968f
	ld h,000h		;9690
	ld e,l			;9692
	ld d,h			;9693
	add hl,hl			;9694
	add hl,hl			;9695
	add hl,hl			;9696   ; por 8
	add hl,de			;9697
	ld de,09c26h		;9698   ; la ficha del objeto: su nombre
	add hl,de			;969b
	pop de			;969c
	ret			;969d
op_guardar:		; Opcion S: guarda la partida en la RAM de pila
	call en_guarida		;969e   ; Z si es la guarida del dragon
	jp z,07fdfh		;96a1   ; Vuelve al menu
	ld hl,0974ch		;96a4   ; «Pulsa ESPACIO para guardar / ESC para dejarlo»
	call 0c8c2h		;96a7   ; Escribe el texto cuyo numero hay en
	call 05a75h		;96aa   ; Espera a que se suelte el disparo
L_96AD:
	ld a,007h		;96ad
	exx			;96af   ; llamada a otra pagina, sin tocar los registros
	push hl			;96b0   ; guarda los de repuesto
	push de			;96b1
	ld de,00017h		;96b2   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;96b5   ; b2E:8039: Lee la fila A del teclado
	exx			;96b8
	call 0c039h		;96b9   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;96bc   ; los de repuesto, como estaban
	pop de			;96bd
	pop hl			;96be
	exx			;96bf
	and 004h		;96c0
	jp z,07fdfh		;96c2   ; Vuelve al menu
	call 06b08h		;96c5   ; Teclas y mando, a 0xD475
	and 010h		;96c8
	jr z,L_96AD		;96ca   ; otra vuelta
	call 0ca1dh		;96cc   ; Guarda 0x1C01 bytes de RAM, desde 0xD200, en la RAM de pila
	jp 07fdfh		;96cf   ; Vuelve al menu
op_recuperar:		; Opcion R: la recupera
	call en_guarida		;96d2   ; Z si es la guarida del dragon
	jp z,07fdfh		;96d5   ; Vuelve al menu
	ld hl,0974dh		;96d8   ; «Pulsa ESPACIO para recuperar / ESC para dejarlo»
	call 0c8c2h		;96db   ; Escribe el texto cuyo numero hay en
	call 05a75h		;96de   ; Espera a que se suelte el disparo
L_96E1:
	ld a,007h		;96e1
	exx			;96e3   ; llamada a otra pagina, sin tocar los registros
	push hl			;96e4   ; guarda los de repuesto
	push de			;96e5
	ld de,00017h		;96e6   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;96e9   ; b2E:8039: Lee la fila A del teclado
	exx			;96ec
	call 0c039h		;96ed   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;96f0   ; los de repuesto, como estaban
	pop de			;96f1
	pop hl			;96f2
	exx			;96f3
	and 004h		;96f4
	jp z,07fdfh		;96f6   ; Vuelve al menu
	call 06b08h		;96f9   ; Teclas y mando, a 0xD475
	and 010h		;96fc
	jr z,L_96E1		;96fe   ; otra vuelta
	ld a,(0d28fh)		;9700   ; la pagina que se ve no se toca
	ld l,a			;9703
	ld a,(0faf6h)		;9704   ; la pagina en la que se pinta
	ld h,a			;9707
	push hl			;9708
	ld a,(0faf5h)		;9709   ; la pagina que se ve
	push af			;970c
	call 0ca39h		;970d   ; Si hay partida, la trae
	ld a,(0d204h)		;9710   ; la musica que toca
	call 0c61bh		;9713   ; La musica de la fase A
	pop af			;9716
	ld (0faf5h),a		;9717   ; la pagina que se ve
	pop hl			;971a
	ld a,h			;971b
	ld (0faf6h),a		;971c   ; la pagina en la que se pinta
	ld a,l			;971f   ; y pinta la sala
	ld (0d28fh),a		;9720   ; 0: cambiar de pagina; 1: la pagina que se pinta
	call 0c12ch		;9723   ; Pinta el decorado de la sala en la RAM de 0x0200, y lo pasa a cuatro bits
	ld a,(0d266h)		;9726   ; la camara: la primera casilla que se ve
	call 0c35eh		;9729   ; Pinta 40 columnas desde la A en la pagina del fondo limpio
	call 05b1fh		;972c   ; Pinta los ocho retratos y sus barras
	call 05db3h		;972f   ; Pinta la brujula girada como la sala
	call 05e7ah		;9732   ; Hacia donde mira al salir de una puerta, segun gira la brujula
	jp 07fdfh		;9735   ; Vuelve al menu
en_guarida:		; Z si es la guarida del dragon: alli no se guarda
	call 07f42h		;9738   ; Pinta el pergamino vacio
	ld a,(0d254h)		;973b   ; la sala
	cp 028h		;973e   ; la guarida de Khisanth?
	ret nz			;9740   ; la guarida de Khisanth: no
	ld hl,0a9bdh		;9741   ; «Guarida del dragón... / No se puede guardar la partida»
	call 0c8c2h		;9744   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;9747   ; Espera el disparo o ESC
	xor a			;974a
	ret			;974b

; ----------------------------------------------------------------------
; DATOS textos_guardar: «Press SPACE to save» y «Press SPACE to restore»
;   0x974c..0x974e  (2 bytes)
DATA_textos_guardar:
	defb 0b1h,0b2h	; 974c

; ======================================================================
; CODIGO 0x974e..0x9a0d  (703 bytes)
; ======================================================================


programa:		; El juego: aqui salta el arranque
	ld a,007h		;974e
	ld hl,08039h		;9750   ; b2E:8039: Lee la fila A del teclado
	call llama_17		;9753   ; Llama a la rutina HL de la pagina 0x17
	and 048h		;9756   ; TAB y SELECT apretadas al encender: borra la RAM de pila
	call z,0caa9h		;9758   ; Llena de 0xFF los 8 KB de la RAM de pila
	ld a,00eh		;975b
	ld (0d202h),a		;975d   ; japones, con sonido y con titulo
	ld a,002h		;9760
	ld (0d28fh),a		;9762   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,00eh		;9765   ; blanco
	ld (0d6b2h),a		;9767   ; el color del texto
	ld a,001h		;976a   ; la primera sala
	ld (0d254h),a		;976c   ; la sala
	ei			;976f
	ld a,0ceh		;9770
	ld (0cb79h),a		;9772   ; el limite de abajo, en c000:CB78
	ld (0cc6fh),a		;9775   ; y en c000:CC6E
	ld de,00102h		;9778   ; la presentacion, en la pagina 1
	ld hl,04003h		;977b   ; b02:4003: La pantalla de opciones y, si se pide, el titulo y las fichas de los ocho heroes
	exx			;977e
	call 0c039h		;977f   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	ld a,082h		;9782
	ld (0cb79h),a		;9784   ; el limite de abajo, en c000:CB78
	ld (0cc6fh),a		;9787   ; y en c000:CC6E
	call 071c9h		;978a   ; Copia las fichas de los objetos
	call 06b5fh		;978d   ; Pone los 102 monstruos en su sitio, con la vida al azar
	call 05979h		;9790   ; Deja como al principio los conjuros, los heroes, los objetos, las trampas y los records
	ld a,001h		;9793
	call 0ca7eh		;9795   ; A = 0, guarda los records
	ld a,004h		;9798
	ld (0d6ach),a		;979a   ; y los records de la RAM de pila, si los hay
	ld a,084h		;979d   ; el dibujo rectangular 0x84
	ld (0d6adh),a		;979f   ; la linea; y en el byte siguiente, la pagina
	xor a			;97a2
	call 0c956h		;97a3   ; Pinta el dibujo rectangular A en las dos paginas
	call 0c4f4h		;97a6   ; La lista de dibujos del que va delante, y a que altura van sus pies
	ld a,001h		;97a9   ; la primera sala
	ld (0d254h),a		;97ab   ; sala 1, casilla 2
	ld a,002h		;97ae
	ld (0d267h),a		;97b0   ; la casilla a la que se llega
	ld (0d4c1h),a		;97b3   ; la casilla del heroe
	ld a,016h		;97b6   ; de pie
	ld (0d4c0h),a		;97b8   ; el dibujo del heroe
	call 05b1fh		;97bb   ; Pinta los ocho retratos y sus barras
	ld a,002h		;97be
	ld b,0ffh		;97c0   ; la musica 2, sin fin
	call 0c628h		;97c2   ; Orden 2
	xor a			;97c5
	ld hl,0802dh		;97c6   ; b2E:802D: Carga la paleta A, sin ponerla
	call llama_17		;97c9   ; Llama a la rutina HL de la pagina 0x17
	ld a,001h		;97cc
	ld hl,08036h		;97ce   ; b2E:8036: Pasa poco a poco
	call llama_17		;97d1   ; Llama a la rutina HL de la pagina 0x17
pr_sala:		; Pinta la sala y entra en ella
	call 0c12ch		;97d4   ; Pinta el decorado de la sala en la RAM de 0x0200, y lo pasa a cuatro bits
	call 0c341h		;97d7   ; La camara, centrada en el heroe sin salirse de la sala, y pinta las 40 columnas
	call 05db3h		;97da   ; Pinta la brujula girada como la sala
	call 05e7ah		;97dd   ; Hacia donde mira al salir de una puerta, segun gira la brujula
	call lista_vacia		;97e0   ; Vacia la lista de lo que hay que pintar, dejando el primer sitio para el heroe
	ld a,(0d475h)		;97e3   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 020h		;97e6   ; mira a la izquierda
	ld (0d475h),a		;97e8   ; por un pasadizo magico?
	ld a,(0d481h)		;97eb   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	bit 7,a		;97ee
	jp z,L_9825		;97f0
	push af			;97f3
	ld a,009h		;97f4
	call 0c633h		;97f6   ; Orden 3
	ld a,(0d204h)		;97f9   ; la musica que toca
	xor 003h		;97fc
	call 0c61bh		;97fe   ; La musica de la fase A
	ld a,0ffh		;9801   ; no se le ve
	ld (0d4c0h),a		;9803   ; el dibujo del heroe
	pop af			;9806
	and 03fh		;9807
pr_sale_de_humo:		; Aparece de la nube: cuatro dibujos
	cp 004h		;9809
	jp z,L_981E		;980b
	call pinta_humo		;980e   ; Mete en la lista un dibujo de la nube, encima del heroe
	call 06ae2h		;9811   ; Pinta el heroe solo y espera al cuadro siguiente
	ld hl,0d481h		;9814   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	inc (hl)			;9817   ; uno mas
	ld a,(hl)			;9818
	and 03fh		;9819
	jp pr_sale_de_humo		;981b   ; Aparece de la nube
L_981E:
	ld a,026h		;981e   ; de espaldas
	ld (0d4c0h),a		;9820   ; el dibujo del heroe
	ld (hl),000h		;9823
L_9825:
	call 06ae2h		;9825   ; Pinta el heroe solo y espera al cuadro siguiente
	xor a			;9828
	ld hl,0802ah		;9829   ; b2E:802A: Carga la paleta A y la pone
	call llama_17		;982c   ; Llama a la rutina HL de la pagina 0x17
	ld a,(0d6d9h)		;982f   ; 1: ya se ha pasado la tabla del principio
	or a			;9832
	jp nz,pr_espera_suelta		;9833   ; Que se suelte arriba o abajo, para no volver a entrar
	ld hl,0804eh		;9836   ; b2E:804E: La tabla de records
	call llama_17		;9839   ; Llama a la rutina HL de la pagina 0x17
	ld a,(0d254h)		;983c   ; la sala
	cp 001h		;983f   ; la primera sala?
	jp z,pr_espera_suelta		;9841   ; Que se suelte arriba o abajo, para no volver a entrar
	call 0c12ch		;9844   ; Pinta el decorado de la sala en la RAM de 0x0200, y lo pasa a cuatro bits
	call 0c341h		;9847   ; La camara, centrada en el heroe sin salirse de la sala, y pinta las 40 columnas
	call 05db3h		;984a   ; Pinta la brujula girada como la sala
	call 05e7ah		;984d   ; Hacia donde mira al salir de una puerta, segun gira la brujula
pr_espera_suelta:		; Que se suelte arriba o abajo, para no volver a entrar
	call 06b08h		;9850   ; Teclas y mando, a 0xD475
	and 00fh		;9853
	cp 001h		;9855
	jp z,L_9862		;9857
	cp 004h		;985a
	jp z,L_9862		;985c
	jp bucle		;985f   ; El bucle principal
L_9862:
	jp pr_espera_suelta		;9862   ; Que se suelte arriba o abajo, para no volver a entrar
bucle:		; El bucle principal: una vuelta, un paso de todo
	ld hl,08054h		;9865   ; b2E:8054: 0 si se aprieta RETURN o el boton 2
	call llama_17		;9868   ; Llama a la rutina HL de la pagina 0x17
	or a			;986b
	call nz,07fc3h		;986c   ; Abre el menu principal
	ld a,(0d6bah)		;986f   ; la semilla del azar baja en cada vuelta
	dec a			;9872
	ld (0d6bah),a		;9873   ; que puertas tiene a tiro
	call 05cc5h		;9876   ; pisa una sima?
	call 05e9dh		;9879   ; el heroe
	call 05edch		;987c   ; fondo y camara
	call 043a6h		;987f   ; Espera el cambio de pagina, mueve la camara y copia el fondo a la pagina que se va a pinta
	call 06aa9h		;9882   ; Mete al heroe en la lista de lo que hay que pintar
	call lista_vacia		;9885   ; Vacia la lista de lo que hay que pintar, dejando el primer sitio para el heroe
	call 0742fh		;9888   ; las nubes
	call 06b9fh		;988b   ; los monstruos
	call 074cah		;988e   ; Las estrellas de los que estan parados por un conjuro
	call 07cafh		;9891   ; El aliento de Khisanth
	call 07737h		;9894   ; el aliento del dragon
	call 075b2h		;9897   ; las trampas
	call 07515h		;989a   ; La marca del ultimo golpe
	call 0754eh		;989d   ; la marca del golpe
	call 07ef4h		;98a0   ; El escudo de `Deflect dragon breath`, que parpadea delante del heroe
	call 071e7h		;98a3   ; el escudo contra el aliento
	call 07581h		;98a6   ; objetos y proyectiles
	call mira_final		;98a9   ; Con Khisanth muerto, cien pasos y se acaba
	call 0cadfh		;98ac   ; lo del final, si Khisanth ha muerto
	call 07a33h		;98af   ; y a pintarlo todo
	call 07ecbh		;98b2   ; a quien le ha dado que
	jp z,L_98C6		;98b5   ; queda alguien?
	ld a,0ceh		;98b8
	ld (0cb79h),a		;98ba   ; el limite de abajo, en c000:CB78
	ld (0cc6fh),a		;98bd   ; y en c000:CC6E
	ld hl,08045h		;98c0   ; b2E:8045: La cuenta de puntos del final
	call llama_17		;98c3   ; Llama a la rutina HL de la pagina 0x17
L_98C6:
	ld a,(0d28fh)		;98c6   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;98c9   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;98cb   ; pasadizo magico: se cruza sin apretar nada
	ld a,(0d481h)		;98ce   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	and 040h		;98d1   ; en un pasadizo
	jp z,L_98DA		;98d3   ; a: cruza una puerta
	ld a,(0d4c1h)		;98d6   ; la casilla del heroe
	ld e,a			;98d9
L_98DA:
	call 05defh		;98da   ; cruza una puerta
	or a			;98dd
	jp z,L_98E4		;98de
	jp L_98E7		;98e1   ; a: fuera de esta sala
L_98E4:
	jp bucle		;98e4   ; El bucle principal
L_98E7:
	push de			;98e7   ; fuera de esta sala
	call 05827h		;98e8   ; El que ha muerto en esta sala se queda atras
	pop de			;98eb
	ld a,(0d253h)		;98ec   ; bit 6: pasadizo magico, con humo
	bit 6,a		;98ef
	jp z,L_9936		;98f1   ; a: bit 5: la cascada
	ex af,af'			;98f4
	ld a,(0d4c1h)		;98f5   ; la casilla del heroe
	push af			;98f8
	ld a,e			;98f9
	ld (0d4c1h),a		;98fa   ; la casilla del heroe
	ex af,af'			;98fd
	ld a,008h		;98fe
	call 0c633h		;9900   ; Orden 3
	ld a,027h		;9903   ; de frente
	ld (0d4c0h),a		;9905   ; el dibujo del heroe
	ld a,(0d481h)		;9908   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	and 03fh		;990b   ; que dibujo del humo
L_990D:
	cp 004h		;990d   ; se acabo el humo?
	jp z,L_9922		;990f   ; se acabo el humo: si
	call pinta_humo		;9912   ; Mete en la lista un dibujo de la nube, encima del heroe
	call 06ae2h		;9915   ; Pinta el heroe solo y espera al cuadro siguiente
	ld hl,0d481h		;9918   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	inc (hl)			;991b   ; uno mas
	ld a,(hl)			;991c
	and 03fh		;991d
	jp L_990D		;991f   ; otra vuelta
L_9922:
	pop af			;9922
	ld (0d4c1h),a		;9923   ; la casilla del heroe
	ld a,0ffh		;9926   ; no se le ve
	ld (0d4c0h),a		;9928   ; el dibujo del heroe
	ld (hl),080h		;992b
	call lista_vacia		;992d   ; Vacia la lista de lo que hay que pintar, dejando el primer sitio para el heroe
	call 06ae2h		;9930   ; Pinta el heroe solo y espera al cuadro siguiente
	jp pr_otra_sala		;9933
L_9936:
	bit 5,a		;9936   ; bit 5: la cascada
	jp z,L_995C		;9938   ; a: bit 4: un agujero; hay 20 menos de suerte con los encuentros
	ei			;993b
	ld a,0ceh		;993c
	ld (0cb79h),a		;993e   ; el limite de abajo, en c000:CB78
	ld (0cc6fh),a		;9941   ; y en c000:CC6E
	ld de,00102h		;9944
	ld hl,04006h		;9947   ; b02:4006: La cascada de la sala 9
	exx			;994a
	call 0c039h		;994b   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	ld a,082h		;994e
	ld (0cb79h),a		;9950   ; el limite de abajo, en c000:CB78
	ld (0cc6fh),a		;9953   ; y en c000:CC6E
	call 05b1fh		;9956   ; Pinta los ocho retratos y sus barras
	jp pr_otra_sala		;9959
L_995C:
	bit 4,a		;995c   ; bit 4: un agujero; hay 20 menos de suerte con los encuentros
	jp z,L_9976		;995e   ; a: bit 3: la guarida; suena la musica 4 y Goldmoon ya lanza el baculo
	ld de,00102h		;9961
	ld hl,04009h		;9964   ; b02:4009: Por el agujero
	exx			;9967
	call 0c039h		;9968   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	ld a,(0d26eh)		;996b   ; por debajo de esta tirada no hay encuentro
	sub 014h		;996e
	ld (0d26eh),a		;9970   ; por debajo de esta tirada no hay encuentro
	jp pr_otra_sala		;9973
L_9976:
	bit 3,a		;9976   ; bit 3: la guarida; suena la musica 4 y Goldmoon ya lanza el baculo
	jp z,pr_otra_sala		;9978
	ld a,004h		;997b   ; la musica de la fase 4
	ld (0d204h),a		;997d   ; la musica que toca
	call 0c61bh		;9980   ; La musica de la fase A
	ld hl,(0d28bh)		;9983   ; los objetos: siete bytes cada uno
	ld de,0029ch		;9986   ; objeto 0x5F: la casilla o el dueño
	add hl,de			;9989
	ld a,(hl)			;998a
	or a			;998b
	jp nz,pr_otra_sala		;998c
	ld (0d4a7h),a		;998f   ; quien tiene el baculo azul para lanzarlo, en la guarida
	ld hl,0a7ech		;9992
	ld (0d2a8h),hl		;9995   ; la animacion del disparo de cada heroe
	ld hl,06952h		;9998
	ld (0d291h),hl		;999b   ; a donde salta Goldmoon al disparar
pr_otra_sala:
	or a			;999e
	jp nc,L_99A5		;999f
	jp L_99A8		;99a2
L_99A5:
	jp pr_sala		;99a5   ; Pinta la sala y entra en ella
L_99A8:
	ret			;99a8
lista_vacia:		; Vacia la lista de lo que hay que pintar, dejando el primer sitio para el heroe
	ld a,001h		;99a9
	ld (0d6a9h),a		;99ab   ; cuantos dibujos hay en la lista
	ld hl,(0d27fh)		;99ae   ; la lista de lo que hay que pintar
	ld de,00005h		;99b1
	add hl,de			;99b4
	ld (0d6aah),hl		;99b5   ; por donde va esa lista
	ret			;99b8
pinta_humo:		; Mete en la lista un dibujo de la nube, encima del heroe
	push af			;99b9
	call lista_vacia		;99ba   ; Vacia la lista de lo que hay que pintar, dejando el primer sitio para el heroe
	pop af			;99bd
	add a,056h		;99be
	ld b,a			;99c0
	ld a,(0d266h)		;99c1   ; la camara: la primera casilla que se ve
	ld c,a			;99c4
	ld a,(0d4c1h)		;99c5   ; la casilla del heroe
	sub c			;99c8
	ld d,a			;99c9
	ld e,044h		;99ca
	ld hl,04038h		;99cc   ; la lista de dibujos
	ld a,b			;99cf
	call 0cac2h		;99d0   ; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
	ret			;99d3
llama_17:		; Llama a la rutina HL de la pagina 0x17
	push hl			;99d4
	exx			;99d5
	pop hl			;99d6
	ld de,00017h		;99d7
	exx			;99da
	jp 0c039h		;99db   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
mira_final:		; Con Khisanth muerto, cien pasos y se acaba
	ld a,(0d586h)		;99de   ; 1: Khisanth ha muerto
	or a			;99e1   ; Khisanth vive?
	ret z			;99e2   ; Khisanth vive: si
	ld hl,0d481h		;99e3   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	bit 6,(hl)		;99e6   ; en un pasadizo
	jr nz,L_99F6		;99e8   ; Khisanth vive: si
	ld de,0d585h		;99ea   ; lo que queda para el final
	ld a,(de)			;99ed
	dec a			;99ee
	ld (de),a			;99ef
	ret nz			;99f0
	ld (hl),040h		;99f1
	xor a			;99f3
	jr pinta_humo		;99f4
L_99F6:
	inc (hl)			;99f6
	ld a,(hl)			;99f7
	and 03fh		;99f8
	cp 004h		;99fa
	jr nz,pinta_humo		;99fc   ; Mete en la lista un dibujo de la nube, encima del heroe
	ld a,0ceh		;99fe
	ld (0cb79h),a		;9a00   ; el limite de abajo, en c000:CB78
	ld (0cc6fh),a		;9a03   ; y en c000:CC6E
	ld hl,08045h		;9a06   ; b2E:8045: La cuenta de puntos del final
	call llama_17		;9a09   ; Llama a la rutina HL de la pagina 0x17
	ret			;9a0c

; ----------------------------------------------------------------------
; DATOS teclas_de_direccion: De 0 a 8 a bits: arriba 1, derecha 2, abajo 4,
;   izquierda 8
;   0x9a0d..0x9a16  (9 bytes)
DATA_teclas_de_direccion:
	defb 000h,001h,003h,002h,006h,004h,00ch,008h,009h	; 9a0d  .........

; ----------------------------------------------------------------------
; DATOS monstruos: Los 102 monstruos: clase, sala y casilla
;   0x9a16..0x9b49  (307 bytes)
DATA_monstruos:
	defb 001h,001h,032h	; 9a16
	defb 002h,001h,064h	; 9a19
	defb 008h,001h,07dh	; 9a1c
	defb 008h,002h,014h	; 9a1f
	defb 002h,002h,019h	; 9a22
	defb 006h,002h,023h	; 9a25
	defb 007h,003h,025h	; 9a28
	defb 001h,003h,04bh	; 9a2b
	defb 008h,003h,064h	; 9a2e
	defb 008h,004h,008h	; 9a31
	defb 001h,004h,04bh	; 9a34
	defb 007h,005h,014h	; 9a37
	defb 008h,005h,025h	; 9a3a
	defb 007h,006h,019h	; 9a3d
	defb 006h,006h,025h	; 9a40
	defb 001h,007h,04bh	; 9a43
	defb 008h,007h,019h	; 9a46
	defb 002h,008h,016h	; 9a49
	defb 001h,009h,060h	; 9a4c
	defb 008h,009h,0c8h	; 9a4f
	defb 001h,00bh,00ah	; 9a52
	defb 006h,00bh,032h	; 9a55
	defb 00ah,00ch,00ah	; 9a58
	defb 005h,00ch,01ah	; 9a5b
	defb 009h,00ch,02ah	; 9a5e
	defb 004h,00dh,006h	; 9a61
	defb 005h,00dh,00ch	; 9a64
	defb 00ah,00dh,08ch	; 9a67
	defb 005h,00eh,025h	; 9a6a
	defb 009h,00eh,03eh	; 9a6d
	defb 00ah,00eh,057h	; 9a70
	defb 003h,00eh,070h	; 9a73
	defb 004h,00eh,089h	; 9a76
	defb 007h,00fh,006h	; 9a79
	defb 006h,00fh,014h	; 9a7c
	defb 001h,010h,028h	; 9a7f
	defb 002h,012h,014h	; 9a82
	defb 001h,012h,010h	; 9a85
	defb 008h,012h,07bh	; 9a88
	defb 001h,015h,014h	; 9a8b
	defb 008h,016h,018h	; 9a8e
	defb 00ah,018h,013h	; 9a91
	defb 006h,019h,007h	; 9a94
	defb 007h,019h,007h	; 9a97
	defb 009h,01ah,024h	; 9a9a
	defb 003h,01ch,008h	; 9a9d
	defb 009h,01eh,064h	; 9aa0
	defb 003h,023h,028h	; 9aa3
	defb 009h,024h,03ch	; 9aa6
	defb 001h,026h,014h	; 9aa9
	defb 002h,026h,028h	; 9aac
	defb 008h,026h,03ch	; 9aaf
	defb 00bh,028h,054h	; 9ab2
	defb 009h,029h,014h	; 9ab5
	defb 009h,02bh,028h	; 9ab8
	defb 003h,02dh,014h	; 9abb
	defb 009h,02fh,050h	; 9abe
	defb 003h,032h,028h	; 9ac1
	defb 007h,033h,00ch	; 9ac4
	defb 006h,033h,00eh	; 9ac7
	defb 001h,034h,014h	; 9aca
	defb 007h,034h,032h	; 9acd
	defb 008h,036h,064h	; 9ad0
	defb 001h,036h,028h	; 9ad3
	defb 009h,037h,050h	; 9ad6
	defb 004h,037h,0a0h	; 9ad9
	defb 005h,037h,0c8h	; 9adc
	defb 009h,038h,03ch	; 9adf
	defb 005h,038h,098h	; 9ae2
	defb 005h,039h,088h	; 9ae5
	defb 003h,039h,0d8h	; 9ae8
	defb 009h,03ah,020h	; 9aeb
	defb 00ah,03ah,064h	; 9aee
	defb 004h,03ah,090h	; 9af1
	defb 005h,03ah,0c8h	; 9af4
	defb 009h,03bh,020h	; 9af7
	defb 005h,03bh,058h	; 9afa
	defb 003h,03bh,0c8h	; 9afd
	defb 003h,03ch,028h	; 9b00
	defb 004h,03dh,028h	; 9b03
	defb 003h,03dh,03ch	; 9b06
	defb 009h,03dh,050h	; 9b09
	defb 00ah,03dh,064h	; 9b0c
	defb 005h,03dh,08ch	; 9b0f
	defb 003h,03eh,088h	; 9b12
	defb 009h,03fh,030h	; 9b15
	defb 005h,03fh,088h	; 9b18
	defb 004h,040h,028h	; 9b1b
	defb 003h,040h,080h	; 9b1e
	defb 005h,041h,018h	; 9b21
	defb 003h,041h,0a8h	; 9b24
	defb 009h,044h,098h	; 9b27
	defb 00ah,045h,038h	; 9b2a
	defb 009h,045h,058h	; 9b2d
	defb 004h,045h,088h	; 9b30
	defb 005h,045h,0b8h	; 9b33
	defb 005h,048h,0d0h	; 9b36
	defb 009h,04bh,0b0h	; 9b39
	defb 009h,04ch,0b0h	; 9b3c
	defb 005h,051h,060h	; 9b3f
	defb 004h,052h,0c0h	; 9b42
	defb 003h,064h,014h	; 9b45
	defb 0ffh	; 9b48

; ----------------------------------------------------------------------
; DATOS clases_objeto: Las 44 clases de objeto: que es, quien lo usa (un bit
;   por heroe) y cuantos usos
;   0x9b49..0x9bf9  (176 bytes)
DATA_clases_objeto:
	defb 002h,050h,014h,000h	; 9b49
	defb 002h,050h,014h,000h	; 9b4d
	defb 002h,050h,014h,000h	; 9b51
	defb 003h,050h,00ch,000h	; 9b55
	defb 003h,050h,00ch,000h	; 9b59
	defb 003h,050h,00ch,000h	; 9b5d
	defb 001h,020h,014h,000h	; 9b61
	defb 001h,020h,014h,000h	; 9b65
	defb 001h,020h,014h,000h	; 9b69
	defb 001h,020h,001h,000h	; 9b6d
	defb 064h,0ffh,0ffh,0ffh	; 9b71
	defb 004h,008h,001h,000h	; 9b75
	defb 004h,008h,001h,000h	; 9b79
	defb 004h,008h,001h,000h	; 9b7d
	defb 005h,008h,001h,000h	; 9b81
	defb 005h,008h,001h,000h	; 9b85
	defb 005h,008h,001h,000h	; 9b89
	defb 005h,008h,001h,000h	; 9b8d
	defb 00dh,0ffh,002h,000h	; 9b91
	defb 00dh,0ffh,002h,000h	; 9b95
	defb 00dh,0ffh,002h,000h	; 9b99
	defb 00dh,0ffh,002h,000h	; 9b9d
	defb 00dh,0ffh,002h,000h	; 9ba1
	defb 007h,0ffh,001h,000h	; 9ba5
	defb 007h,0ffh,001h,000h	; 9ba9
	defb 007h,0ffh,001h,000h	; 9bad
	defb 008h,0ffh,001h,000h	; 9bb1
	defb 008h,0ffh,001h,000h	; 9bb5
	defb 008h,0ffh,001h,000h	; 9bb9
	defb 009h,0ffh,001h,000h	; 9bbd
	defb 009h,0ffh,001h,000h	; 9bc1
	defb 009h,0ffh,001h,000h	; 9bc5
	defb 009h,0ffh,001h,000h	; 9bc9
	defb 00ah,0ffh,001h,000h	; 9bcd
	defb 00ah,0ffh,001h,000h	; 9bd1
	defb 00ah,0ffh,001h,000h	; 9bd5
	defb 00ah,0ffh,001h,000h	; 9bd9
	defb 00bh,0ffh,001h,000h	; 9bdd
	defb 00ch,0ffh,001h,000h	; 9be1
	defb 00ch,0ffh,001h,000h	; 9be5
	defb 00ch,0ffh,001h,000h	; 9be9
	defb 006h,008h,004h,000h	; 9bed
	defb 006h,008h,004h,000h	; 9bf1
	defb 014h,0ffh,001h,000h	; 9bf5

; ----------------------------------------------------------------------
; DATOS nombres_objeto: El numero de texto de cada nombre
;   0x9bf9..0x9c1f  (38 bytes)
DATA_nombres_objeto:
	defb 08ah,08bh,08ch,08dh,08eh,08fh,090h,091h,092h,093h,094h,095h,096h,097h,098h,099h	; 9bf9  ................
	defb 09ah,09bh,09ch,09dh,09eh,09fh,0a0h,0a1h,0a2h,0a3h,0a4h,0a5h,0a6h,0a7h,0a8h,000h	; 9c09  ................
	defb 000h,000h,000h,000h,000h,000h	; 9c19

; ----------------------------------------------------------------------
; DATOS objetos: Los objetos, los cuerpos y los proyectiles: clase, que es,
;   sala, casilla o dueño, altura, dibujo, banderas y donde esta el nombre
;   0x9c1f..0xa000  (993 bytes)
DATA_objetos:
	defb 004h,000h,000h,003h,000h,000h,001h,0f9h,09bh	; 9c1f  .........
	defb 004h,000h,007h,052h,01fh,001h,001h,0fah,09bh	; 9c28  ...R.....
	defb 004h,000h,000h,000h,000h,002h,001h,0fbh,09bh	; 9c31  .........
	defb 004h,000h,000h,005h,000h,003h,001h,0fch,09bh	; 9c3a  .........
	defb 004h,000h,000h,005h,000h,004h,001h,0fdh,09bh	; 9c43  .........
	defb 004h,000h,000h,001h,000h,005h,001h,0feh,09bh	; 9c4c  .........
	defb 004h,000h,000h,007h,000h,006h,001h,0ffh,09bh	; 9c55  .........
	defb 004h,000h,007h,05ah,01fh,007h,001h,0fah,09bh	; 9c5e  ...Z.....
	defb 004h,000h,007h,062h,01fh,008h,001h,0fah,09bh	; 9c67  ...b.....
	defb 004h,001h,000h,004h,000h,009h,001h,001h,09ch	; 9c70  .........
	defb 004h,002h,024h,004h,000h,00ah,001h,001h,09ch	; 9c79  ..$......
	defb 004h,003h,018h,028h,000h,00bh,001h,001h,09ch	; 9c82  ...(.....
	defb 004h,004h,000h,006h,000h,00ch,001h,000h,09ch	; 9c8b  .........
	defb 004h,005h,037h,08ch,000h,00dh,001h,000h,09ch	; 9c94  ..7......
	defb 004h,006h,018h,050h,000h,00eh,001h,000h,09ch	; 9c9d  ...P.....
	defb 004h,007h,000h,005h,000h,00fh,001h,002h,09ch	; 9ca6  .........
	defb 004h,008h,002h,012h,000h,010h,001h,002h,09ch	; 9caf  .........
	defb 004h,009h,014h,004h,000h,011h,001h,002h,09ch	; 9cb8  .........
	defb 004h,00ah,01eh,078h,000h,012h,001h,002h,09ch	; 9cc1  ...x.....
	defb 004h,00bh,044h,040h,000h,013h,021h,003h,09ch	; 9cca  ..D@..!..
	defb 004h,00bh,00dh,014h,01ch,014h,001h,004h,09ch	; 9cd3  .........
	defb 004h,00bh,00dh,018h,017h,015h,001h,004h,09ch	; 9cdc  .........
	defb 004h,00bh,00bh,008h,000h,016h,001h,004h,09ch	; 9ce5  .........
	defb 004h,00bh,00dh,01ch,017h,017h,001h,004h,09ch	; 9cee  .........
	defb 004h,00bh,00dh,05ch,019h,018h,001h,004h,09ch	; 9cf7  ...\.....
	defb 004h,00bh,00dh,058h,014h,019h,001h,004h,09ch	; 9d00  ...X.....
	defb 004h,00bh,001h,02eh,000h,01ah,001h,005h,09ch	; 9d09  .........
	defb 004h,00bh,001h,078h,000h,01bh,001h,005h,09ch	; 9d12  ...x.....
	defb 004h,00bh,01ah,004h,01eh,01ch,001h,005h,09ch	; 9d1b  .........
	defb 004h,00bh,00bh,036h,035h,01dh,001h,005h,09ch	; 9d24  ...65....
	defb 004h,00bh,012h,00eh,000h,01eh,001h,005h,09ch	; 9d2d  .........
	defb 004h,00bh,020h,024h,014h,01fh,001h,005h,09ch	; 9d36  .. $.....
	defb 004h,00bh,005h,03ch,000h,020h,001h,005h,09ch	; 9d3f  ...<. ...
	defb 004h,00bh,00bh,03ch,046h,021h,001h,005h,09ch	; 9d48  ...<F!...
	defb 004h,00bh,021h,024h,014h,022h,001h,005h,09ch	; 9d51  ..!$."...
	defb 004h,00bh,012h,010h,000h,023h,001h,005h,09ch	; 9d5a  .....#...
	defb 004h,00bh,002h,06eh,000h,024h,001h,006h,09ch	; 9d63  ...n.$...
	defb 004h,00bh,012h,002h,014h,025h,001h,006h,09ch	; 9d6c  .....%...
	defb 004h,00bh,012h,008h,016h,026h,001h,007h,09ch	; 9d75  .....&...
	defb 004h,00bh,009h,042h,01bh,027h,001h,008h,09ch	; 9d7e  ...B.'...
	defb 004h,00bh,00fh,018h,016h,028h,001h,008h,09ch	; 9d87  .....(...
	defb 004h,00bh,03ch,010h,000h,029h,001h,008h,09ch	; 9d90  ..<..)...
	defb 004h,00bh,00fh,01ch,014h,02ah,001h,009h,09ch	; 9d99  .....*...
	defb 004h,00bh,03fh,008h,000h,02bh,001h,009h,09ch	; 9da2  ..?..+...
	defb 004h,00bh,006h,068h,000h,02ch,001h,00ah,09ch	; 9dab  ...h.,...
	defb 004h,00bh,012h,00ah,000h,02dh,001h,00ah,09ch	; 9db4  .....-...
	defb 004h,00bh,01ch,014h,000h,02eh,001h,00ah,09ch	; 9dbd  .........
	defb 004h,00bh,038h,060h,000h,02fh,001h,00ah,09ch	; 9dc6  ..8`./...
	defb 004h,00bh,02fh,028h,000h,030h,001h,00ah,09ch	; 9dcf  ../(.0...
	defb 004h,00bh,004h,024h,000h,031h,021h,00bh,09ch	; 9dd8  ...$.1!..
	defb 004h,00ch,004h,002h,000h,032h,041h,00ch,09ch	; 9de1  .....2A..
	defb 004h,00dh,008h,018h,000h,033h,001h,00ch,09ch	; 9dea  .....3...
	defb 004h,00eh,03ch,060h,000h,034h,001h,00ch,09ch	; 9df3  ..<`.4...
	defb 004h,00fh,00fh,004h,000h,035h,001h,00ch,09ch	; 9dfc  .....5...
	defb 004h,010h,015h,006h,000h,036h,001h,00ch,09ch	; 9e05  .....6...
	defb 004h,011h,040h,0a4h,000h,037h,001h,00ch,09ch	; 9e0e  ..@..7...
	defb 004h,012h,041h,0dch,000h,038h,001h,00ch,09ch	; 9e17  ..A..8...
	defb 004h,013h,003h,064h,000h,039h,001h,00dh,09ch	; 9e20  ...d.9...
	defb 004h,014h,03ah,008h,000h,03ah,001h,00dh,09ch	; 9e29  ..:..:...
	defb 004h,015h,03eh,02ch,000h,03bh,001h,00dh,09ch	; 9e32  ..>,.....
	defb 004h,016h,03eh,030h,000h,03ch,001h,00dh,09ch	; 9e3b  ..>0.<...
	defb 004h,017h,03eh,034h,000h,03dh,001h,00dh,09ch	; 9e44  ..>4.=...
	defb 004h,018h,00ch,004h,000h,03eh,001h,00eh,09ch	; 9e4d  .....>...
	defb 004h,019h,038h,0ech,000h,03fh,001h,00eh,09ch	; 9e56  ..8..?...
	defb 004h,01ah,03ch,078h,000h,040h,001h,00eh,09ch	; 9e5f  ..<x.@...
	defb 004h,01bh,01eh,05ch,000h,041h,001h,00fh,09ch	; 9e68  ...\.A...
	defb 004h,01ch,03ch,0a8h,000h,042h,001h,00fh,09ch	; 9e71  ..<..B...
	defb 004h,01dh,004h,04ch,000h,043h,061h,00fh,09ch	; 9e7a  ...L.Ca..
	defb 004h,01eh,00bh,038h,01bh,044h,001h,010h,09ch	; 9e83  ...8.D...
	defb 004h,01fh,00eh,004h,000h,045h,001h,010h,09ch	; 9e8c  .....E...
	defb 004h,020h,00fh,00ch,000h,046h,001h,010h,09ch	; 9e95  . ...F...
	defb 004h,021h,00fh,010h,000h,047h,001h,010h,09ch	; 9e9e  .!...G...
	defb 004h,022h,00bh,032h,01bh,048h,001h,011h,09ch	; 9ea7  .".2.H...
	defb 004h,023h,02bh,010h,000h,049h,001h,011h,09ch	; 9eb0  .#+..I...
	defb 004h,024h,00fh,020h,000h,04ah,001h,011h,09ch	; 9eb9  .$. .J...
	defb 004h,025h,00fh,024h,000h,04bh,001h,011h,09ch	; 9ec2  .%.$.K...
	defb 004h,026h,017h,064h,000h,04ch,041h,012h,09ch	; 9ecb  .&.d.LA..
	defb 004h,027h,019h,006h,000h,04dh,001h,013h,09ch	; 9ed4  .'...M...
	defb 004h,028h,019h,00ah,000h,04eh,001h,013h,09ch	; 9edd  .(...N...
	defb 004h,029h,019h,00ah,000h,04fh,001h,013h,09ch	; 9ee6  .)...O...
	defb 004h,02ah,01fh,060h,000h,050h,001h,014h,09ch	; 9eef  .*.`.P...
	defb 004h,02bh,026h,008h,000h,051h,001h,014h,09ch	; 9ef8  .+&..Q...
	defb 004h,00bh,028h,078h,000h,052h,001h,015h,09ch	; 9f01  ..(x.R...
	defb 004h,000h,07fh,000h,000h,053h,001h,000h,000h	; 9f0a  .....S...
	defb 004h,000h,07fh,000h,000h,054h,001h,000h,000h	; 9f13  .....T...
	defb 004h,000h,07fh,000h,000h,055h,001h,000h,000h	; 9f1c  .....U...
	defb 004h,000h,07fh,000h,000h,056h,001h,000h,000h	; 9f25  .....V...
	defb 004h,000h,07fh,000h,000h,057h,001h,000h,000h	; 9f2e  .....W...
	defb 004h,000h,07fh,000h,000h,058h,001h,000h,000h	; 9f37  .....X...
	defb 004h,000h,07fh,000h,000h,059h,001h,000h,000h	; 9f40  .....Y...
	defb 004h,000h,07fh,000h,000h,05ah,001h,000h,000h	; 9f49  .....Z...
	defb 004h,000h,035h,01ch,000h,0f5h,001h,000h,000h	; 9f52  ..5......
	defb 004h,000h,035h,024h,000h,0f6h,001h,000h,000h	; 9f5b  ..5$.....
	defb 004h,000h,035h,02ch,000h,0f7h,001h,000h,000h	; 9f64  ..5,.....
	defb 004h,000h,035h,034h,000h,0f8h,001h,000h,000h	; 9f6d  ..54.....
	defb 004h,02ch,000h,000h,000h,05bh,001h,016h,09ch	; 9f76  .,...[...
	defb 004h,00bh,000h,002h,000h,05ch,001h,017h,09ch	; 9f7f  .....\...
	defb 002h,000h,07fh,0ffh,000h,05dh,001h,000h,000h	; 9f88  .....]...
	defb 002h,000h,07fh,0ffh,000h,05eh,001h,000h,000h	; 9f91  .....^...
	defb 002h,000h,07fh,0ffh,000h,05fh,001h,000h,000h	; 9f9a  ....._...
	defb 002h,000h,07fh,0ffh,000h,060h,001h,000h,000h	; 9fa3  .....`...
	defb 002h,000h,07fh,0ffh,000h,061h,001h,000h,000h	; 9fac  .....a...
	defb 002h,000h,07fh,0ffh,000h,062h,004h,000h,000h	; 9fb5  .....b...
	defb 004h,000h,000h,007h,000h,066h,008h,000h,000h	; 9fbe  .....f...
	defb 005h,000h,07fh,0ffh,000h,06eh,004h,000h,000h	; 9fc7  .....n...
	defb 005h,000h,07fh,0ffh,000h,072h,004h,000h,000h	; 9fd0  .....r...
	defb 005h,000h,07fh,0ffh,000h,076h,004h,000h,000h	; 9fd9  .....v...
	defb 004h,000h,07fh,0ffh,000h,07ah,004h,000h,000h	; 9fe2  .....z...
	defb 005h,000h,07fh,0ffh,000h,07eh,004h,000h,000h	; 9feb  .....~...
	defb 005h,000h,07fh,0ffh,000h,082h,004h,000h,000h	; 9ff4  .........
	defb 005h,000h,07fh	; 9ffd
