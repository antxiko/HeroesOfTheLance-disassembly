; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x2E
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ======================================================================
; CODIGO 0x8000..0x8057  (87 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 0x2E: el sonido: la musica en FM con el FM-PAC o en el PSG, los efectos y sus partituras =====
; ----------------------------------------------------------------------
t_sonido:		; La llama la interrupcion, 60 veces por segundo
	jp sonido		;8000   ; Cada cuadro
t_empieza_sonido:
	jp empieza_sonido		;8003   ; Busca un FM-PAC y prepara el chip
t_pon_musica:
	jp pon_musica		;8006   ; Empieza la musica A, B vueltas
t_pon_efecto:
	jp pon_efecto		;8009   ; Pide el efecto A
t_calla_musica:
	jp musica_calla		;800c   ; MSTOP
t_pagina_dibujo:		; La pagina en la que se pinta
	jp 0abd2h		;800f
t_pagina_vista:		; La pagina que se ve
	jp 0abd6h		;8012
t_borra_todo:		; Borra las cuatro paginas de VRAM
	jp 0ac45h		;8015   ; Borra las cuatro paginas
t_borra_pagina:		; Borra la pagina que se pinta
	jp 0ac16h		;8018   ; Borra la pagina que se pinta
t_copia_ventana:		; La copia rapida del fondo
	jp 0ac7eh		;801b   ; YMMM o HMMM
t_rellena_o_copia:		; HMMV con los once bytes de HL
	jp 0ac48h		;801e   ; HMMV con los once bytes de HL
t_corre_pantalla:		; HMMM con los trece bytes de HL
	jp 0acc4h		;8021   ; HMMM con los trece bytes de HL
t_rectangulo:		; LMMV con los once bytes de HL
	jp 0acf4h		;8024   ; LMMV
t_linea:		; LINE con los once bytes de HL
	jp 0ad46h		;8027   ; LINE
t_paleta_de_golpe:		; Carga la paleta A y la pone
	jp 0adb7h		;802a   ; Carga la paleta A y la pone
t_carga_paleta:		; Carga la paleta A, sin ponerla
	jp 0adcch		;802d   ; Copia la paleta A a 0xD212
t_un_color:		; Cambia el color A de la paleta cargada
	jp 0adc0h		;8030   ; Cambia el color A de la paleta cargada
t_pon_paleta:		; Pone la paleta: 0, negra; otro, la cargada
	jp 0ade6h		;8033   ; A = 0, negra
t_funde_paleta:		; Pasa poco a poco: 0, a negro; otro, a la cargada
	jp 0adf7h		;8036   ; A = 0, a negro
t_fila_teclado:		; Lee la fila A del teclado
	jp 0aa80h		;8039   ; Lee la fila A del teclado
t_direccion:		; La direccion de los cursores, el teclado numerico o el mando
	jp 0aa93h		;803c   ; 0, nada
t_disparo:		; 0 si se aprieta el espacio o el boton 1
	jp 0ab34h		;803f   ; 0 si se aprieta el espacio o el boton 1 de un mando
t_agua:		; Gira la paleta de la cascada
	jp 0ab96h		;8042   ; Diez colores de la paleta, corridos un puesto cada vez
t_final:		; La cuenta de puntos del final
	jp 0b109h		;8045   ; La cuenta de puntos, el letrero que toque, los records y el nombre
t_cifras:		; Escribe un numero de seis cifras
	jp 0b40bh		;8048   ; Escribe un numero de 32 bits con seis cifras, sin ceros delante
t_letra:		; La letra que se aprieta
	jp 0a9d4h		;804b   ; La tecla que se aprieta, ya con mayusculas
t_records:		; La tabla de records
	jp 0b630h		;804e   ; La tabla al empezar la partida
t_copia_pagina:		; HMMM opaca, de una pagina a otra
	jp 0ad15h		;8051   ; LMMM con TIMP
t_boton_menu:		; 0 si se aprieta RETURN o el boton 2
	jp 0ab50h		;8054   ; 0 si se aprieta RETURN o el boton 2 de un mando

; ----------------------------------------------------------------------
; DATOS tabla_musicas: Las ocho musicas; la 0 y la 1 son del titulo y las
;   fichas
;   0x8057..0x8067  (16 bytes)
DATA_tabla_musicas:
	defw 089f3h,08a4ch,08e08h,09408h,0971bh,0986eh,09acfh,09f1ch	; 8057

; ======================================================================
; CODIGO 0x8067..0x8081  (26 bytes)
; ======================================================================


empieza_sonido:		; Busca un FM-PAC y prepara el chip
	call busca_fm		;8067   ; Busca un FM-PAC en todas las ranuras
	jp calla_todo		;806a   ; Prepara el chip y lo deja callado
pon_musica:		; Empieza la musica A, B vueltas
	add a,a			;806d   ; dos bytes por musica
	ld l,a			;806e
	ld h,000h		;806f
	ld de,08057h		;8071   ; Las ocho musicas
	add hl,de			;8074
	ld e,(hl)			;8075
	inc hl			;8076
	ld d,(hl)			;8077   ; una palabra, a DE
	ex de,hl			;8078   ; la palabra que habia en la tabla
	ld e,b			;8079   ; las vueltas
	jp musica_empieza		;807a   ; En FM, MSTART
pon_efecto:		; Pide el efecto A
	ld (0d1c3h),a		;807d   ; el efecto pedido
	ret			;8080

; ----------------------------------------------------------------------
; DATOS envolventes: Diecisiete formas de volumen del PSG, 16 bytes cada una;
;   0x80, el final. Las piden las ordenes 0x70 a 0x7F de la musica
;   0x8081..0x8191  (272 bytes)
DATA_envolventes:
	defb 001h,001h,001h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 8081  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h	; 8091  ................
	defb 002h,0ffh,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,080h	; 80a1  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,000h,0ffh,000h,000h,000h,000h,080h	; 80b1  ................
	defb 0ffh,001h,001h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 80c1  ................
	defb 000h,002h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 80d1  ................
	defb 000h,001h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 80e1  ................
	defb 000h,001h,001h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 80f1  ................
	defb 001h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 8101  ................
	defb 0ffh,001h,001h,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 8111  ................
	defb 001h,001h,001h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; 8121  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h	; 8131  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h	; 8141  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h	; 8151  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h	; 8161  ................
	defb 001h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,080h	; 8171  ................
	defb 0b5h,000h,0c0h,000h,0cch,000h,0d8h,000h,0e5h,000h,0f2h,000h,001h,001h,010h,001h	; 8181  ................

; ----------------------------------------------------------------------
; DATOS envolvente_ultima: Lo que sigue a la ultima forma
;   0x8191..0x8199  (8 bytes)
DATA_envolvente_ultima:
	defb 020h,001h,031h,001h,043h,001h,057h,001h	; 8191   .1.C.W.

; ----------------------------------------------------------------------
; DATOS tonos: El periodo del PSG de cada nota, desde el do mas grave
;   0x8199..0x8271  (216 bytes)
DATA_tonos:
	defw 006aeh,0064eh,005f4h,0059eh,0054dh,00501h,004b9h,00475h,00435h,003f9h,003c0h,0038ah	; 8199
	defw 00357h,00327h,002fah,002cfh,002a7h,00281h,0025dh,0023bh,0021bh,001fch,001e0h,001c5h	; 81b1
	defw 001ach,00194h,0017dh,00168h,00153h,00140h,0012eh,0011dh,0010dh,000feh,000f0h,000e2h	; 81c9
	defw 000d6h,000cah,000beh,000b4h,000aah,000a0h,00097h,0008fh,00087h,0007fh,00078h,00071h	; 81e1
	defw 0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h,00043h,00040h,0003ch,00039h	; 81f9
	defw 00035h,00001h,00001h,00001h,00001h,00001h,0004ch,00047h,00043h,00040h,0003ch,00039h	; 8211
	defw 00035h,00001h,00001h,00001h,00001h,00001h,0004ch,00047h,00043h,00040h,0003ch,00039h	; 8229
	defw 00035h,00001h,00001h,00001h,00001h,00001h,0004ch,00047h,00043h,00040h,0003ch,00039h	; 8241
	defw 00035h,00001h,00001h,00001h,00001h,00001h,0004ch,00047h,00043h,00040h,0003ch,00039h	; 8259

; ======================================================================
; CODIGO 0x8271..0x84fb  (650 bytes)
; ======================================================================


sonido:		; Cada cuadro: el efecto, si suena o se ha pedido, y un paso de la musica
	ld a,(0d1c3h)		;8271   ; el efecto pedido
	or a			;8274
	jp z,so_efecto		;8275
	ld hl,0d1c5h		;8278   ; el efecto que suena; 0, ninguno
	ld a,(0d1c3h)		;827b   ; el efecto pedido
	cp (hl)			;827e
	jp z,so_efecto		;827f
	ld a,(0d1c3h)		;8282   ; el efecto pedido
	call efecto_empieza		;8285   ; Busca la partitura del efecto A
	jp so_musica		;8288
so_efecto:
	ld a,(0d1c5h)		;828b   ; el efecto que suena; 0, ninguno
	or a			;828e   ; ninguno?
	jp z,so_musica		;828f   ; ninguno: si
	call efecto_paso		;8292   ; Un paso del efecto
so_musica:
	call musica_paso		;8295   ; OPLDRV, o un paso en el PSG
	ret			;8298
psg_empieza:		; Prepara las tres voces del PSG con las tres primeras de la musica en FM
	ld (0d1f2h),hl		;8299   ; donde empieza la musica
	ld d,e			;829c
	push de			;829d   ; la musica trae la direccion de cada voz; se salta la del ritmo
	ld (0d1f4h),hl		;829e   ; por que voz va
	xor a			;82a1
	ld bc,0d1cah		;82a2
L_82A5:
	cp 003h		;82a5   ; tres voces
	jp nc,L_82E9		;82a7
	ld hl,(0d1f4h)		;82aa   ; por que voz va
	inc hl			;82ad   ; dos bytes por voz; la primera es la del ritmo
	inc hl			;82ae
	ld (0d1f4h),hl		;82af   ; por que voz va
	push af			;82b2
	ld a,(hl)			;82b3
	inc hl			;82b4
	ld h,(hl)			;82b5
	ld l,a			;82b6
	ex de,hl			;82b7
	ld hl,(0d1f2h)		;82b8   ; donde empieza la musica
	ex de,hl			;82bb
	add hl,de			;82bc   ; desplazamiento desde el principio de la musica
	ex de,hl			;82bd
	ld hl,00002h		;82be   ; donde empieza la voz
	add hl,bc			;82c1
	ld (hl),e			;82c2
	inc hl			;82c3
	ld (hl),d			;82c4   ; y guardada la palabra
	ld l,c			;82c5
	ld h,b			;82c6
	ld (hl),e			;82c7
	inc hl			;82c8
	ld (hl),d			;82c9   ; y guardada la palabra
	ld hl,00004h		;82ca   ; lo que le queda a la nota
	add hl,bc			;82cd
	ld (hl),000h		;82ce   ; una nota que acaba ya
	inc hl			;82d0
	ld (hl),000h		;82d1
	ld hl,00007h		;82d3   ; el volumen de ahora
	add hl,bc			;82d6   ; volumen 15 y canal
	ld (hl),00fh		;82d7   ; a todo volumen
	ld hl,00006h		;82d9   ; el canal
	add hl,bc			;82dc
	pop af			;82dd
	ld (hl),a			;82de
	inc a			;82df
	ld hl,0000dh		;82e0   ; la voz siguiente
	add hl,bc			;82e3
	ld c,l			;82e4
	ld b,h			;82e5
	jp L_82A5		;82e6   ; a: tres voces
L_82E9:
	pop af			;82e9
	or a			;82ea
	jp nz,L_82F0		;82eb   ; a: 0 vueltas vale por 0xFF: sin fin
	ld a,0ffh		;82ee
L_82F0:
	ld (0d1f1h),a		;82f0   ; 0 vueltas vale por 0xFF: sin fin
	call psg_paso		;82f3   ; Un paso de las tres voces en el PSG
	ret			;82f6
psg_calla:
	ld c,000h		;82f7   ; a 0
	ld e,027h		;82f9   ; 39 bytes
	ld hl,0d1cah		;82fb   ; las tres voces de la musica en el PSG, 13 bytes cada una
	call borra		;82fe   ; E bytes a C desde HL
	xor a			;8301   ; a cero
	ld (0d1f1h),a		;8302   ; vueltas que le quedan a la musica; 0xFF, sin fin
	call psg_prepara		;8305   ; GICINI de la BIOS
	ret			;8308
psg_paso:		; Un paso de las tres voces en el PSG
	ld a,(0d1f1h)		;8309   ; vueltas que le quedan a la musica; 0xFF, sin fin
	or a			;830c
	ret z			;830d
	xor a			;830e   ; a cero
	ld (0d1f9h),a		;830f   ; voces atendidas en este cuadro
	ld bc,0d1cah		;8312
	ld l,c			;8315
	ld h,b			;8316
	ld (0d1f6h),hl		;8317   ; la voz
L_831A:
	cp 003h		;831a   ; tres voces
	ret nc			;831c
	ld hl,00004h		;831d   ; lo que le queda a la nota
	add hl,bc			;8320
	ld e,(hl)			;8321
	ld a,e			;8322
	add a,0ffh		;8323   ; un cuadro menos
	ld (hl),a			;8325
	inc hl			;8326
	ld d,(hl)			;8327
	ld a,d			;8328
	adc a,0ffh		;8329
	ld (hl),a			;832b
	ld a,e			;832c   ; es cero?
	or d			;832d   ; se ha acabado?
	jp z,L_838E		;832e   ; a: la nota siguiente
	ld hl,00009h		;8331   ; el volumen, segun su forma
	add hl,bc			;8334
	ld e,(hl)			;8335
	inc hl			;8336
	ld d,(hl)			;8337   ; una palabra, a DE
	inc de			;8338   ; el paso siguiente de la envolvente
	ld (hl),d			;8339
	dec hl			;833a
	ld (hl),e			;833b
	ld a,(de)			;833c
	cp 080h		;833d   ; 0x80: se queda en el ultimo
	jp nz,L_8352		;833f
	ld hl,00009h		;8342   ; por donde va la envolvente
	add hl,bc			;8345
	ld a,(hl)			;8346
	add a,0ffh		;8347   ; un paso atras
	ld (hl),a			;8349
	inc hl			;834a
	ld a,(hl)			;834b
	adc a,0ffh		;834c
	ld (hl),a			;834e
	jp psg_siguiente		;834f
L_8352:
	ld hl,00007h		;8352   ; el volumen de ahora
	add hl,bc			;8355
	push hl			;8356
	push hl			;8357
	ld hl,00009h		;8358   ; por donde va la envolvente
	add hl,bc			;835b
	push hl			;835c
	ld l,c			;835d
	ld h,b			;835e
	ld (0d1f6h),hl		;835f   ; la voz que se atiende
	pop hl			;8362
	ld c,(hl)			;8363
	inc hl			;8364
	ld b,(hl)			;8365   ; una palabra, a BC
	ld a,(bc)			;8366   ; lo que sube o baja
	pop hl			;8367
	add a,(hl)			;8368
	pop hl			;8369
	ld (hl),a			;836a
	cp 010h		;836b   ; por debajo de cero: se queda en cero
	jp c,L_837A		;836d
	xor a			;8370
	ld hl,(0d1f6h)		;8371   ; la voz que se atiende
	ex de,hl			;8374
	ld hl,00007h		;8375   ; el volumen de ahora
	add hl,de			;8378
	ld (hl),a			;8379
L_837A:
	ld e,a			;837a
	push de			;837b
	ld hl,(0d1f6h)		;837c   ; la voz que se atiende
	ex de,hl			;837f
	ld hl,00006h		;8380   ; el canal
	add hl,de			;8383
	ld a,(hl)			;8384
	add a,008h		;8385   ; R#8, R#9 o R#10 del PSG
	pop de			;8387
	call psg_registro		;8388   ; Escribe el PSG, salvo el canal que tenga ocupado un efecto
	jp psg_siguiente		;838b
L_838E:
	ld hl,(0d1f6h)		;838e   ; la nota siguiente
	ld c,l			;8391
	ld b,h			;8392
	ld l,c			;8393
	ld h,b			;8394
	ld e,(hl)			;8395
	inc hl			;8396
	ld d,(hl)			;8397   ; una palabra, a DE
	inc de			;8398
	ld (hl),d			;8399
	dec hl			;839a
	ld (hl),e			;839b
	dec de			;839c
	ld a,(de)			;839d   ; el byte
	ld l,a			;839e
	ld a,l			;839f
	cp 060h		;83a0   ; menos de 0x60: una nota
	jp nc,L_843C		;83a2   ; a: 0x60 a 0x6F: el volumen
	ld a,l			;83a5
	ld (0d1f8h),a		;83a6   ; la nota
	ld hl,00006h		;83a9   ; el canal
	add hl,bc			;83ac
	push bc			;83ad
	ld a,(hl)			;83ae
	ld (0d1fah),a		;83af   ; el canal
	add a,008h		;83b2   ; el volumen, a cero
	ld e,000h		;83b4   ; 0
	call psg_registro		;83b6   ; Escribe el PSG, salvo el canal que tenga ocupado un efecto
	ld a,(0d1f8h)		;83b9   ; la nota
	or a			;83bc
	jp z,L_840D		;83bd   ; 0: silencio
	cp 019h		;83c0
	jp c,L_83C7		;83c2   ; dos octavas mas abajo que en FM
	sub 018h		;83c5
L_83C7:
	ld l,a			;83c7   ; dos bytes por nota
	ld h,000h		;83c8
	add hl,hl			;83ca
	ld bc,08199h		;83cb   ; El periodo del PSG de cada nota, desde el do mas grave
	add hl,bc			;83ce
	ld e,(hl)			;83cf
	inc hl			;83d0
	ld d,(hl)			;83d1   ; una palabra, a DE
	push de			;83d2
	ld a,(0d1fah)		;83d3   ; el canal
	ld (0d1fah),a		;83d6   ; el canal
	add a,a			;83d9   ; el tono fino: R#0, 2 o 4
	call psg_registro		;83da   ; Escribe el PSG, salvo el canal que tenga ocupado un efecto
	pop de			;83dd
	ld e,d			;83de
	ld a,(0d1fah)		;83df   ; el canal
	push af			;83e2
	add a,a			;83e3   ; y el grueso
	inc a			;83e4
	call psg_registro		;83e5   ; Escribe el PSG, salvo el canal que tenga ocupado un efecto
	ld hl,(0d1f6h)		;83e8   ; la voz que se atiende
	ex de,hl			;83eb
	ld hl,0000bh		;83ec   ; donde empieza la envolvente
	add hl,de			;83ef
	ld c,(hl)			;83f0   ; la envolvente, desde el principio
	inc hl			;83f1
	ld b,(hl)			;83f2   ; una palabra, a BC
	ld hl,00009h		;83f3   ; por donde va la envolvente
	add hl,de			;83f6
	ld (hl),c			;83f7
	inc hl			;83f8
	ld (hl),b			;83f9
	ld a,(bc)			;83fa   ; su primer paso
	ld hl,00008h		;83fb   ; el volumen de la voz
	add hl,de			;83fe
	ld b,(hl)			;83ff
	ld hl,00007h		;8400   ; el volumen de ahora
	add hl,de			;8403
	ld (hl),b			;8404
	add a,b			;8405   ; volumen mas envolvente
	ld e,a			;8406
	pop af			;8407
	add a,008h		;8408
	call psg_registro		;840a   ; Escribe el PSG, salvo el canal que tenga ocupado un efecto
L_840D:
	pop bc			;840d   ; lo que dura: suma mientras lea 0xFF
	ld hl,00004h		;840e   ; lo que le queda a la nota
	add hl,bc			;8411
	ld (hl),0ffh		;8412   ; -1: la suma empieza ahi
	inc hl			;8414
	ld (hl),0ffh		;8415
L_8417:
	ld hl,00004h		;8417   ; lo que le queda a la nota
	add hl,bc			;841a
	ld e,(hl)			;841b
	inc hl			;841c
	ld d,(hl)			;841d   ; una palabra, a DE
	push hl			;841e
	push de			;841f
	ld l,c			;8420
	ld h,b			;8421
	ld e,(hl)			;8422
	inc hl			;8423
	ld d,(hl)			;8424   ; una palabra, a DE
	inc de			;8425
	ld (hl),d			;8426
	dec hl			;8427
	ld (hl),e			;8428
	dec de			;8429
	ld a,(de)			;842a   ; el byte de la duracion
	ld l,a			;842b
	ld h,000h		;842c
	pop de			;842e
	add hl,de			;842f
	ex de,hl			;8430
	pop hl			;8431
	ld (hl),d			;8432
	dec hl			;8433
	ld (hl),e			;8434
	inc a			;8435   ; 0xFF: sigue sumando en el byte siguiente
	jp z,L_8417		;8436   ; otra vuelta
	jp psg_siguiente		;8439
L_843C:
	ld a,l			;843c   ; 0x60 a 0x6F: el volumen
	cp 070h		;843d
	jp nc,L_845D		;843f   ; a: 0x70 a 0x7F: el instrumento; aqui, la forma del volumen
	ld a,06fh		;8442   ; 0x60 es el maximo: 15
	sub l			;8444
	ld hl,00008h		;8445   ; el volumen de la voz
	add hl,bc			;8448
	ld (hl),a			;8449
	ld hl,00007h		;844a   ; el volumen de ahora
	add hl,bc			;844d
	ld (hl),a			;844e
	ld e,a			;844f
	ld hl,00006h		;8450   ; el canal
	add hl,bc			;8453
	ld a,(hl)			;8454
	add a,008h		;8455
	call psg_registro		;8457   ; Escribe el PSG, salvo el canal que tenga ocupado un efecto
	jp L_838E		;845a   ; a: la nota siguiente
L_845D:
	ld a,l			;845d   ; 0x70 a 0x7F: el instrumento; aqui, la forma del volumen
	cp 080h		;845e
	jp nc,L_8488		;8460   ; a: 0xFF: se acabo
	ld a,l			;8463   ; dieciseis bytes por envolvente
	sub 070h		;8464
	ld l,a			;8466
	ld h,000h		;8467
	add hl,hl			;8469
	add hl,hl			;846a
	add hl,hl			;846b
	add hl,hl			;846c   ; por 16
	ld bc,08081h		;846d   ; Diecisiete formas de volumen del PSG, 16 bytes cada una
	add hl,bc			;8470
	ex de,hl			;8471
	ld hl,(0d1f6h)		;8472   ; la voz que se atiende
	push hl			;8475
	ld bc,0000bh		;8476   ; donde empieza la envolvente
	add hl,bc			;8479
	ld (hl),e			;847a
	inc hl			;847b
	ld (hl),d			;847c   ; y guardada la palabra
	pop hl			;847d
	ld bc,00009h		;847e   ; por donde va la envolvente
	add hl,bc			;8481
	ld (hl),e			;8482
	inc hl			;8483
	ld (hl),d			;8484   ; y guardada la palabra
	jp L_838E		;8485   ; a: la nota siguiente
L_8488:
	ld a,l			;8488   ; 0xFF: se acabo
	inc a			;8489
	jp nz,L_838E		;848a   ; a: la nota siguiente
	xor a			;848d
	ld hl,0d1cah		;848e   ; las tres voces de la musica en el PSG, 13 bytes cada una
L_8491:
	cp 003h		;8491   ; las tres voces, calladas
	jp nc,L_84AE		;8493
	push hl			;8496
	ld bc,00006h		;8497   ; el canal
	add hl,bc			;849a
	push af			;849b
	ld a,(hl)			;849c
	add a,008h		;849d
	ld e,000h		;849f   ; 0
	call psg_registro		;84a1   ; Escribe el PSG, salvo el canal que tenga ocupado un efecto
	pop af			;84a4
	inc a			;84a5
	pop hl			;84a6
	ld bc,0000dh		;84a7   ; la voz siguiente
	add hl,bc			;84aa
	jp L_8491		;84ab   ; a: las tres voces, calladas
L_84AE:
	ld a,(0d1f1h)		;84ae   ; vueltas que le quedan a la musica; 0xFF, sin fin
	inc a			;84b1   ; 0xFF: sin contar vueltas
	jp z,L_84B9		;84b2   ; a: vuelve a empezar
	ld hl,0d1f1h		;84b5   ; vueltas que le quedan a la musica; 0xFF, sin fin
	dec (hl)			;84b8   ; uno menos
L_84B9:
	ld a,(0d1f1h)		;84b9   ; vuelve a empezar
	or a			;84bc
	ret z			;84bd   ; se acabaron
	xor a			;84be
	ld de,0d1cah		;84bf   ; las tres voces de la musica en el PSG, 13 bytes cada una
L_84C2:
	cp 003h		;84c2   ; las tres voces
	ret nc			;84c4
	ld hl,00002h		;84c5   ; donde empieza la voz
	add hl,de			;84c8
	ld c,(hl)			;84c9
	inc hl			;84ca
	ld b,(hl)			;84cb   ; una palabra, a BC
	ld l,e			;84cc
	ld h,d			;84cd
	ld (hl),c			;84ce
	inc hl			;84cf
	ld (hl),b			;84d0
	ld hl,00004h		;84d1   ; lo que le queda a la nota
	add hl,de			;84d4
	ld (hl),000h		;84d5   ; sin nota
	inc hl			;84d7
	ld (hl),000h		;84d8
	inc a			;84da
	ld hl,0000dh		;84db   ; la voz siguiente
	add hl,de			;84de
	ex de,hl			;84df
	jp L_84C2		;84e0   ; a: las tres voces
psg_siguiente:
	ld a,(0d1f9h)		;84e3   ; voces atendidas en este cuadro
	inc a			;84e6
	ld (0d1f9h),a		;84e7   ; voces atendidas en este cuadro
	ld hl,(0d1f6h)		;84ea   ; la voz que se atiende
	ld bc,0000dh		;84ed   ; trece bytes por voz
	add hl,bc			;84f0
	ld c,l			;84f1
	ld b,h			;84f2
	ld l,c			;84f3
	ld h,b			;84f4
	ld (0d1f6h),hl		;84f5   ; la voz que se atiende
	jp L_831A		;84f8   ; a: tres voces

; ----------------------------------------------------------------------
; DATOS que_vueltas: `ld a,(D1F1) / ret`, que solo llama otra rutina que no
;   llama nadie
;   0x84fb..0x84ff  (4 bytes)
DATA_que_vueltas:
	defb 03ah,0f1h,0d1h,0c9h	; 84fb

; ======================================================================
; CODIGO 0x84ff..0x8679  (378 bytes)
; ======================================================================


psg_registro:		; Escribe el PSG, salvo el canal que tenga ocupado un efecto
	ld (0d1fbh),a		;84ff   ; el registro del PSG
	cp 002h		;8502   ; el tono del canal A?
	jp c,L_850C		;8504
	cp 008h		;8507   ; o su volumen?
	jp nz,L_8511		;8509
L_850C:
	ld a,(0d1c5h)		;850c   ; el efecto que suena; 0, ninguno
	or a			;850f   ; ninguno?
	ret nz			;8510   ; lo tiene un efecto: la musica no lo toca
L_8511:
	ld a,(0d1fbh)		;8511   ; el registro del PSG
	call psg_pon		;8514   ; WRTPSG de la BIOS
	ret			;8517
efecto_empieza:		; Busca la partitura del efecto A
	ld (0d1c5h),a		;8518   ; el efecto que suena; 0, ninguno
	dec a			;851b   ; dos bytes por efecto
	ld l,a			;851c
	ld h,000h		;851d
	add hl,hl			;851f
	ld bc,08798h		;8520   ; Los 25 efectos
	add hl,bc			;8523
	ld a,(hl)			;8524   ; el dato de esa tabla
	inc hl			;8525
	ld h,(hl)			;8526
	ld l,a			;8527
	ld (0d1c7h),hl		;8528   ; por donde va la partitura del efecto
	xor a			;852b   ; a cero
	ld (0d1c3h),a		;852c   ; el efecto pedido
	ld (0d1c6h),a		;852f   ; cuadros que le quedan a la nota
	ld (0d1ffh),a		;8532   ; lo que resbala el tono en cada cuadro
	ld (0d1fch),a		;8535   ; a cero al empezar un efecto
	ld e,0b8h		;8538   ; 184
	ld a,007h		;853a   ; el registro 7 del PSG
	call psg_pon		;853c   ; WRTPSG de la BIOS
	call efecto_paso		;853f   ; Un paso del efecto
	ret			;8542
efecto_paso:		; Un paso del efecto: espera, o resbala el tono
	ld hl,0d1c6h		;8543   ; cuadros que le quedan a la nota
	dec (hl)			;8546   ; uno menos
	ld a,(hl)			;8547
	inc a			;8548
	jp z,ef_lee		;8549   ; se acabo la espera
	ld a,(0d1ffh)		;854c   ; lo que resbala el tono en cada cuadro
	or a			;854f
	ret z			;8550
	ld hl,0d1ffh		;8551   ; lo que resbala el tono en cada cuadro
	ld a,(0d1fdh)		;8554   ; el tono del efecto
	add a,(hl)			;8557   ; el tono resbala
	ld (0d1fdh),a		;8558   ; el tono del efecto
	ld e,a			;855b
	xor a			;855c
	call psg_pon		;855d   ; WRTPSG de la BIOS
	ret			;8560
ef_lee:		; La orden siguiente: menos de 0x82, una nota y su espera
	ld hl,(0d1c7h)		;8561   ; por donde va la partitura del efecto
	inc hl			;8564
	ld (0d1c7h),hl		;8565   ; por donde va la partitura del efecto
	dec hl			;8568
	ld a,(hl)			;8569
	cp 082h		;856a   ; una nota?
	jp nc,L_85BF		;856c   ; a: 0x8A: el volumen
	ld e,000h		;856f   ; 0
	push af			;8571
	ld a,008h		;8572   ; el registro 8 del PSG
	call psg_pon		;8574   ; WRTPSG de la BIOS
	pop hl			;8577
	ld l,h			;8578
	inc l			;8579
	dec l			;857a
	jp z,L_85B3		;857b   ; la 0 es silencio
	ld h,000h		;857e
	push hl			;8580
	add hl,hl			;8581
	ld bc,08199h		;8582   ; El periodo del PSG de cada nota, desde el do mas grave
	add hl,bc			;8585
	ld a,(hl)			;8586   ; el dato de esa tabla
	ld (0d1fdh),a		;8587   ; el tono del efecto
	ld e,a			;858a
	push af			;858b
	xor a			;858c
	call psg_pon		;858d   ; el tono fino
	pop af			;8590
	xor a			;8591
	ld e,a			;8592
	ld a,001h		;8593   ; el registro 1 del PSG
	call psg_pon		;8595   ; y el grueso, a cero: solo salen notas agudas
	ld a,(0d1feh)		;8598   ; el volumen del efecto
	ld e,a			;859b
	ld a,008h		;859c   ; el registro 8 del PSG
	call psg_pon		;859e   ; el volumen
	ld a,(0d1c9h)		;85a1   ; 1: con ruido
	pop hl			;85a4
	or a			;85a5
	jp z,L_85B3		;85a6
	ld a,l			;85a9
	rrca			;85aa
	and 07fh		;85ab   ; el ruido, la mitad de la nota
	ld e,a			;85ad
	ld a,006h		;85ae   ; el registro 6 del PSG
	call psg_pon		;85b0   ; WRTPSG de la BIOS
L_85B3:
	ld hl,(0d1c7h)		;85b3   ; por donde va la partitura del efecto
	ld a,(hl)			;85b6   ; lo que espera
	inc hl			;85b7
	ld (0d1c7h),hl		;85b8   ; por donde va la partitura del efecto
	ld (0d1c6h),a		;85bb   ; cuadros que le quedan a la nota
	ret			;85be
L_85BF:
	cp 08ah		;85bf   ; 0x8A: el volumen
	jp nz,L_85D8		;85c1   ; a: 0x95: lo que resbala el tono
	ld hl,(0d1c7h)		;85c4   ; por donde va la partitura del efecto
	ld a,(hl)			;85c7
	inc hl			;85c8
	ld (0d1c7h),hl		;85c9   ; por donde va la partitura del efecto
	ld (0d1feh),a		;85cc   ; el volumen del efecto
	ld e,a			;85cf
	ld a,008h		;85d0   ; el registro 8 del PSG
	call psg_pon		;85d2   ; WRTPSG de la BIOS
	jp ef_lee		;85d5   ; La orden siguiente
L_85D8:
	cp 095h		;85d8   ; 0x95: lo que resbala el tono
	jp nz,L_85EB		;85da   ; a: 0x85: tono, ruido o los dos
	ld hl,(0d1c7h)		;85dd   ; por donde va la partitura del efecto
	ld a,(hl)			;85e0
	inc hl			;85e1
	ld (0d1c7h),hl		;85e2   ; por donde va la partitura del efecto
	ld (0d1ffh),a		;85e5   ; lo que resbala el tono en cada cuadro
	jp ef_lee		;85e8   ; La orden siguiente
L_85EB:
	cp 085h		;85eb   ; 0x85: tono, ruido o los dos
	jp nz,L_862B		;85ed   ; a: 0xFF: se acabo
	ld hl,(0d1c7h)		;85f0   ; por donde va la partitura del efecto
	inc hl			;85f3
	ld (0d1c7h),hl		;85f4   ; por donde va la partitura del efecto
	dec hl			;85f7
	ld a,(hl)			;85f8
	cp 018h		;85f9   ; 0x18: nada
	jp z,L_8624		;85fb
	push af			;85fe
	ld a,001h		;85ff
	ld (0d1c9h),a		;8601   ; 1: con ruido
	ld e,00fh		;8604   ; 15
	ld a,006h		;8606   ; el registro 6 del PSG
	call psg_pon		;8608   ; WRTPSG de la BIOS
	pop af			;860b
	dec a			;860c   ; 1: tono y ruido
	jp nz,L_861A		;860d   ; a: 2: solo ruido
	ld e,0b1h		;8610   ; 177
	ld a,007h		;8612   ; el registro 7 del PSG
	call psg_pon		;8614   ; WRTPSG de la BIOS
	jp ef_lee		;8617   ; La orden siguiente
L_861A:
	ld e,0b0h		;861a   ; 2: solo ruido
	ld a,007h		;861c   ; el registro 7 del PSG
	call psg_pon		;861e   ; WRTPSG de la BIOS
	jp ef_lee		;8621   ; La orden siguiente
L_8624:
	xor a			;8624   ; a cero
	ld (0d1c9h),a		;8625   ; 1: con ruido
	jp ef_lee		;8628   ; La orden siguiente
L_862B:
	inc a			;862b   ; 0xFF: se acabo
	jp nz,ef_lee		;862c   ; La orden siguiente
	ld e,0b8h		;862f   ; 184
	ld a,007h		;8631   ; el registro 7 del PSG
	call psg_pon		;8633   ; WRTPSG de la BIOS
	ld e,000h		;8636   ; 0
	ld a,008h		;8638   ; el registro 8 del PSG
	call psg_pon		;863a   ; WRTPSG de la BIOS
	xor a			;863d   ; ninguno
	ld (0d1c5h),a		;863e   ; el efecto que suena; 0, ninguno
	ret			;8641
calla_todo:		; Prepara el chip y lo deja callado
	xor a			;8642   ; ninguno
	ld (0d1c5h),a		;8643   ; el efecto que suena; 0, ninguno
	ld (0d1c3h),a		;8646   ; el efecto pedido
	ld a,(0d1c0h)		;8649   ; 1: hay un FM-PAC
	or a			;864c   ; no hay FM-PAC?
	jp z,L_8656		;864d   ; no hay FM-PAC: si
	ld hl,0d900h		;8650
	call fm_prepara		;8653   ; INIOPL del FM-PAC
L_8656:
	call psg_prepara		;8656   ; GICINI de la BIOS
	ld e,0b8h		;8659   ; 184
	ld a,007h		;865b   ; el registro 7 del PSG
	call psg_pon		;865d   ; WRTPSG de la BIOS
	ld c,000h		;8660   ; a 0
	ld e,027h		;8662   ; 39 bytes
	ld hl,0d1cah		;8664   ; las tres voces de la musica en el PSG, 13 bytes cada una
	call borra		;8667   ; E bytes a C desde HL
	xor a			;866a   ; a cero
	ld (0d1f1h),a		;866b   ; vueltas que le quedan a la musica; 0xFF, sin fin
	ret			;866e
borra:		; E bytes a C desde HL
	dec e			;866f   ; E bytes
	ld a,e			;8670
	inc a			;8671
	ret z			;8672
	ld a,c			;8673
	ld (hl),a			;8674
	inc hl			;8675
	jp borra		;8676   ; E bytes a C desde HL

; ----------------------------------------------------------------------
; DATOS fm_escribe: WRTOPL, que no llama nadie
;   0x8679..0x8685  (12 bytes)
DATA_fm_escribe:
	defb 0fdh,02ah,0c1h,0d1h,0ddh,021h,010h,041h,0cdh,01ch,000h,0c9h	; 8679  .*...!.A....

; ======================================================================
; CODIGO 0x8685..0x86be  (57 bytes)
; ======================================================================


fm_prepara:		; INIOPL del FM-PAC: su RAM, en 0xD900
	ld iy,(0d1c1h)		;8685   ; su ranura, para CALSLT
	ld ix,04113h		;8689   ; INIOPL
	call 0001ch		;868d   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	ret			;8690
musica_empieza:		; En FM, MSTART; en el PSG, su propio programa
	ld a,(0d1c0h)		;8691   ; 1: hay un FM-PAC
	or a			;8694   ; no hay FM-PAC?
	jr nz,L_869B		;8695   ; no hay FM-PAC: no
	call psg_empieza		;8697   ; Prepara las tres voces del PSG con las tres primeras de la musica en FM
	ret			;869a
L_869B:
	ld iy,(0d1c1h)		;869b   ; su ranura, para CALSLT
	ld ix,04116h		;869f   ; MSTART: A, las vueltas
	ld a,e			;86a3
	call 0001ch		;86a4   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	ret			;86a7
musica_calla:		; MSTOP
	ld a,(0d1c0h)		;86a8   ; 1: hay un FM-PAC
	or a			;86ab   ; no hay FM-PAC?
	jr nz,L_86B2		;86ac   ; no hay FM-PAC: no
	call psg_calla		;86ae
	ret			;86b1
L_86B2:
	ld iy,(0d1c1h)		;86b2   ; su ranura, para CALSLT
	ld ix,04119h		;86b6   ; MSTOP
	call 0001ch		;86ba   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	ret			;86bd

; ----------------------------------------------------------------------
; DATOS fm_instrumento: SETINS, que no llama nadie
;   0x86be..0x86cb  (13 bytes)
DATA_fm_instrumento:
	defb 0fdh,02ah,0c1h,0d1h,0ddh,021h,01ch,041h,07bh,0cdh,01ch,000h,0c9h	; 86be  .*...!.A{....

; ======================================================================
; CODIGO 0x86cb..0x86e1  (22 bytes)
; ======================================================================


musica_paso:		; OPLDRV, o un paso en el PSG
	ld a,(0d1c0h)		;86cb   ; 1: hay un FM-PAC
	or a			;86ce   ; no hay FM-PAC?
	jr nz,L_86D5		;86cf   ; no hay FM-PAC: no
	call psg_paso		;86d1   ; Un paso de las tres voces en el PSG
	ret			;86d4
L_86D5:
	ld iy,(0d1c1h)		;86d5   ; su ranura, para CALSLT
	ld ix,0411fh		;86d9   ; OPLDRV
	call 0001ch		;86dd   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	ret			;86e0

; ----------------------------------------------------------------------
; DATOS suena_algo: TSTBGM: si la musica suena todavia. No la llama nadie
;   0x86e1..0x86f7  (22 bytes)
DATA_suena_algo:
	defb 03ah,0c0h,0d1h,0b7h,020h,004h,0cdh,0fbh,084h,0c9h,0fdh,02ah,0c1h,0d1h,0ddh,021h	; 86e1  :... ......*...!
	defb 022h,041h,0cdh,01ch,000h,0c9h	; 86f1

; ======================================================================
; CODIGO 0x86f7..0x8742  (75 bytes)
; ======================================================================


busca_fm:		; Busca un FM-PAC en todas las ranuras
	xor a			;86f7   ; no hay FM-PAC
	ld (0d1c0h),a		;86f8   ; 1: hay un FM-PAC
L_86FB:
	ld e,a			;86fb
	ld hl,0fcc1h		;86fc   ; si la ranura tiene subranuras
	ld c,a			;86ff   ; las ranuras con subranuras, una a una
	ld b,000h		;8700
	add hl,bc			;8702
	ld a,(hl)			;8703
	cp 080h		;8704
	ld a,e			;8706
	jr nz,L_8723		;8707
	set 7,a		;8709
L_870B:
	push af			;870b   ; en 0x4019, la A de «PAC2OPLL». El MSX-MUSIC que va dentro del ordenador dice «APRLOPLL», con una P ahi, y no lo encuentra
	ld hl,04019h		;870c   ; la segunda letra de la marca
	call 0000ch		;870f   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: lee de otra ranura
	cp 041h		;8712
	jr z,L_8735		;8714
	pop af			;8716
	add a,004h		;8717   ; la subranura siguiente
	bit 4,a		;8719
	jr z,L_870B		;871b   ; a: en 0x4019, la A de «PAC2OPLL». El MSX-MUSIC que va dentro del ordenado
	res 7,a		;871d   ; la ranura, limpia
	res 4,a		;871f
	jr L_872F		;8721
L_8723:
	push af			;8723
	ld hl,04019h		;8724
	call 0000ch		;8727   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: lee de otra ranura
	cp 041h		;872a
	jr z,L_8735		;872c
	pop af			;872e
L_872F:
	inc a			;872f
	bit 2,a		;8730   ; las cuatro ranuras
	jr z,L_86FB		;8732   ; otra vuelta
	ret			;8734
L_8735:
	pop af			;8735
	ld hl,0d1c2h		;8736   ; la ranura, para CALSLT
	ld (hl),a			;8739
	xor a			;873a
	dec hl			;873b
	ld (hl),a			;873c
	inc a			;873d   ; hay FM-PAC
	ld (0d1c0h),a		;873e   ; 1: hay un FM-PAC
	ret			;8741

; ----------------------------------------------------------------------
; DATOS bios_sueltas: CHGSND y otra llamada a la BIOS, que no usa nadie
;   0x8742..0x875a  (24 bytes)
DATA_bios_sueltas:
	defb 0ddh,021h,035h,001h,0fdh,021h,000h,000h,0cdh,01ch,000h,0c9h,0ddh,021h,0b7h,000h	; 8742  .!5..!.......!..
	defb 0fdh,021h,000h,000h,0cdh,01ch,000h,0c9h	; 8752  .!......

; ======================================================================
; CODIGO 0x875a..0x8772  (24 bytes)
; ======================================================================


psg_prepara:		; GICINI de la BIOS
	ld ix,00090h		;875a   ; GICINI
	ld iy,00000h		;875e
	call 0001ch		;8762   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	ret			;8765
psg_pon:		; WRTPSG de la BIOS: registro A, valor E
	ld ix,00093h		;8766   ; WRTPSG
	ld iy,00000h		;876a
	call 0001ch		;876e   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	ret			;8771

; ----------------------------------------------------------------------
; DATOS bios_sueltas_2: Tres llamadas mas a RDPSG y WRTPSG que no usa nadie
;   0x8772..0x8798  (38 bytes)
DATA_bios_sueltas_2:
	defb 0ddh,021h,096h,000h,0fdh,021h,000h,000h,0cdh,01ch,000h,0c9h,0c5h,0ddh,021h,093h	; 8772  .!...!........!.
	defb 000h,0fdh,021h,000h,000h,0cdh,01ch,000h,0c1h,079h,0ddh,021h,096h,000h,0fdh,021h	; 8782  ..!......y.!...!
	defb 000h,000h,0cdh,01ch,000h,0c9h	; 8792

; ----------------------------------------------------------------------
; DATOS tabla_efectos: Los 25 efectos; el 1 es el primero
;   0x8798..0x87ca  (50 bytes)
DATA_tabla_efectos:
	defw 087cah,087dbh,087e0h,087f5h,087feh,08809h,08812h,0881bh	; 8798
	defw 0882eh,08841h,0886ch,08873h,08898h,0889fh,088b8h,088ddh	; 87a8
	defw 088e6h,0890bh,0891ah,0892dh,0893ch,08955h,0896ch,0897fh	; 87b8
	defw 089a0h	; 87c8  -> DATA_efecto_25

; ----------------------------------------------------------------------
; DATOS efecto_01: Efecto 1: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x87ca..0x87db  (17 bytes)
DATA_efecto_01:
	defb 08ah,00ch,085h,001h,01fh,009h,08ah,00ah,00fh,009h,08ah,008h,000h,009h,08ah,006h	; 87ca  ................
	defb 0ffh	; 87da

; ----------------------------------------------------------------------
; DATOS efecto_02: Efecto 2: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x87db..0x87e0  (5 bytes)
DATA_efecto_02:
	defb 08ah,00dh,005h,001h,0ffh	; 87db

; ----------------------------------------------------------------------
; DATOS efecto_03: Efecto 3: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x87e0..0x87f5  (21 bytes)
DATA_efecto_03:
	defb 08ah,00ch,085h,001h,000h,009h,00fh,009h,08ah,00ah,01fh,009h,08ah,008h,00fh,009h	; 87e0  ................
	defb 08ah,006h,000h,009h,0ffh	; 87f0

; ----------------------------------------------------------------------
; DATOS efecto_04: Efecto 4: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x87f5..0x87fe  (9 bytes)
DATA_efecto_04:
	defb 08ah,00dh,085h,002h,001h,002h,00fh,002h,0ffh	; 87f5  .........

; ----------------------------------------------------------------------
; DATOS efecto_05: Efecto 5: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x87fe..0x8809  (11 bytes)
DATA_efecto_05:
	defb 08ah,00dh,085h,002h,001h,003h,08ah,009h,001h,003h,0ffh	; 87fe  ...........

; ----------------------------------------------------------------------
; DATOS efecto_06: Efecto 6: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x8809..0x8812  (9 bytes)
DATA_efecto_06:
	defb 08ah,00dh,085h,002h,001h,002h,005h,002h,0ffh	; 8809  .........

; ----------------------------------------------------------------------
; DATOS efecto_07: Efecto 7: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x8812..0x881b  (9 bytes)
DATA_efecto_07:
	defb 08ah,00ch,003h,003h,08ah,009h,003h,003h,0ffh	; 8812  .........

; ----------------------------------------------------------------------
; DATOS efecto_08: Efecto 8: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x881b..0x882e  (19 bytes)
DATA_efecto_08:
	defb 08ah,00ch,095h,00ch,03ah,024h,095h,00ch,03ah,024h,095h,00ch,03ah,024h,095h,00ch	; 881b  ....:$..:$..:$..
	defb 03ah,024h,0ffh	; 882b

; ----------------------------------------------------------------------
; DATOS efecto_09: Efecto 9: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x882e..0x8841  (19 bytes)
DATA_efecto_09:
	defb 08ah,00ch,095h,0f4h,039h,024h,095h,0f4h,039h,024h,095h,0f4h,039h,024h,095h,0f4h	; 882e  ....9$..9$..9$..
	defb 039h,024h,0ffh	; 883e

; ----------------------------------------------------------------------
; DATOS efecto_10: Efecto 10: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x8841..0x886c  (43 bytes)
DATA_efecto_10:
	defb 08ah,00dh,042h,002h,08ah,00ch,042h,002h,08ah,000h,042h,067h,08ah,00dh,041h,001h	; 8841  ..B...B...Bg..A.
	defb 03fh,001h,08ah,00ch,03dh,001h,03bh,001h,08ah,00bh,039h,001h,037h,001h,08ah,00ah	; 8851  ?...=.....9.7...
	defb 035h,001h,033h,001h,08ah,009h,031h,001h,02fh,001h,0ffh	; 8861  5.3...1./..

; ----------------------------------------------------------------------
; DATOS efecto_11: Efecto 11: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x886c..0x8873  (7 bytes)
DATA_efecto_11:
	defb 08ah,00ch,095h,001h,035h,0b4h,0ffh	; 886c

; ----------------------------------------------------------------------
; DATOS efecto_12: Efecto 12: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x8873..0x8898  (37 bytes)
DATA_efecto_12:
	defb 08ah,00ch,085h,001h,000h,012h,008h,012h,010h,012h,018h,012h,01fh,012h,01fh,012h	; 8873  ................
	defb 018h,012h,010h,012h,08ah,00ah,00ch,012h,08ah,008h,008h,012h,08ah,006h,004h,012h	; 8883  ................
	defb 08ah,004h,000h,012h,0ffh	; 8893

; ----------------------------------------------------------------------
; DATOS efecto_13: Efecto 13: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x8898..0x889f  (7 bytes)
DATA_efecto_13:
	defb 08ah,00ch,095h,002h,029h,048h,0ffh	; 8898

; ----------------------------------------------------------------------
; DATOS efecto_14: Efecto 14: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x889f..0x88b8  (25 bytes)
DATA_efecto_14:
	defb 08ah,00ch,04ah,001h,04ch,001h,04eh,001h,050h,001h,051h,001h,04fh,001h,04dh,001h	; 889f  ..J.L.N.P.Q.O.M.
	defb 04ch,001h,04eh,001h,050h,001h,052h,001h,0ffh	; 88af  L.N.P.R..

; ----------------------------------------------------------------------
; DATOS efecto_15: Efecto 15: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x88b8..0x88dd  (37 bytes)
DATA_efecto_15:
	defb 08ah,00dh,085h,001h,000h,003h,004h,003h,008h,003h,00ch,003h,010h,003h,010h,003h	; 88b8  ................
	defb 00ch,003h,008h,003h,08ah,00bh,006h,003h,08ah,009h,004h,003h,08ah,007h,002h,003h	; 88c8  ................
	defb 08ah,005h,000h,003h,0ffh	; 88d8

; ----------------------------------------------------------------------
; DATOS efecto_16: Efecto 16: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x88dd..0x88e6  (9 bytes)
DATA_efecto_16:
	defb 08ah,00ch,046h,009h,08ah,009h,046h,009h,0ffh	; 88dd  ..F...F..

; ----------------------------------------------------------------------
; DATOS efecto_17: Efecto 17: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x88e6..0x890b  (37 bytes)
DATA_efecto_17:
	defb 08ah,00ch,085h,001h,000h,003h,008h,003h,010h,003h,018h,003h,01fh,003h,01fh,003h	; 88e6  ................
	defb 018h,003h,010h,003h,08ah,00ah,00ch,003h,08ah,008h,008h,003h,08ah,006h,004h,003h	; 88f6  ................
	defb 08ah,004h,000h,003h,0ffh	; 8906

; ----------------------------------------------------------------------
; DATOS efecto_18: Efecto 18: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x890b..0x891a  (15 bytes)
DATA_efecto_18:
	defb 085h,002h,08ah,00ch,00fh,001h,08ah,00ah,00eh,001h,08ah,008h,00dh,001h,0ffh	; 890b  ...............

; ----------------------------------------------------------------------
; DATOS efecto_19: Efecto 19: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x891a..0x892d  (19 bytes)
DATA_efecto_19:
	defb 085h,001h,08ah,00ch,000h,009h,00fh,024h,008h,009h,08ah,00ah,01fh,009h,08ah,008h	; 891a  .......$........
	defb 013h,009h,0ffh	; 892a

; ----------------------------------------------------------------------
; DATOS efecto_20: Efecto 20: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x892d..0x893c  (15 bytes)
DATA_efecto_20:
	defb 085h,002h,08ah,00dh,00fh,001h,08ah,00bh,00eh,001h,08ah,009h,00dh,001h,0ffh	; 892d  ...............

; ----------------------------------------------------------------------
; DATOS efecto_21: Efecto 21: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x893c..0x8955  (25 bytes)
DATA_efecto_21:
	defb 08ah,00ch,00fh,00ch,08ah,00bh,00eh,00ch,08ah,00ah,00dh,00ch,08ah,009h,00dh,00ch	; 893c  ................
	defb 08ah,008h,00dh,00ch,08ah,007h,00dh,00ch,0ffh	; 894c  .........

; ----------------------------------------------------------------------
; DATOS efecto_22: Efecto 22: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x8955..0x896c  (23 bytes)
DATA_efecto_22:
	defb 08ah,00ch,052h,001h,053h,001h,052h,001h,053h,001h,052h,001h,050h,001h,04eh,001h	; 8955  ..R.S.R.S.R.P.N.
	defb 051h,001h,04fh,001h,04dh,001h,0ffh	; 8965

; ----------------------------------------------------------------------
; DATOS efecto_23: Efecto 23: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x896c..0x897f  (19 bytes)
DATA_efecto_23:
	defb 08ah,00ch,050h,001h,052h,001h,054h,001h,056h,001h,051h,001h,053h,001h,055h,001h	; 896c  ..P.R.T.V.Q.S.U.
	defb 057h,001h,0ffh	; 897c

; ----------------------------------------------------------------------
; DATOS efecto_24: Efecto 24: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x897f..0x89a0  (33 bytes)
DATA_efecto_24:
	defb 085h,001h,08ah,00ch,000h,003h,00fh,003h,008h,003h,01fh,003h,012h,003h,000h,003h	; 897f  ................
	defb 004h,003h,018h,003h,00eh,003h,08ah,00ah,00eh,003h,08ah,008h,00eh,003h,08ah,006h	; 898f  ................
	defb 0ffh	; 899f

; ----------------------------------------------------------------------
; DATOS efecto_25: Efecto 25: notas con su espera, y 0x8A volumen, 0x95
;   resbala, 0x85 tono o ruido, 0xFF fin
;   0x89a0..0x89f3  (83 bytes)
DATA_efecto_25:
	defb 08ah,00ch,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h	; 89a0  ....<...<...<...
	defb 03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h	; 89b0  <...<...<...<...
	defb 03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h	; 89c0  <...<...<...<...
	defb 03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h	; 89d0  <...<...<...<...
	defb 03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h,03ch,001h,03bh,001h	; 89e0  <...<...<...<...
	defb 03ch,001h,0ffh	; 89f0

; ----------------------------------------------------------------------
; DATOS musica_0: Musica 0: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x89f3..0x8a01  (14 bytes)
DATA_musica_0:
	defw 0000eh,00015h,00026h,00037h,00048h,00000h,00000h	; 89f3

; ----------------------------------------------------------------------
; DATOS musica_0_ritmo: Musica 0, el ritmo, en el formato del FM-PAC
;   0x8a01..0x8a08  (7 bytes)
DATA_musica_0_ritmo:
	defb 0a0h,00ah,028h,009h,000h,0cfh,0ffh	; 8a01

; ----------------------------------------------------------------------
; DATOS musica_0_voz_1: Musica 0, voz 1, en el formato del FM-PAC
;   0x8a08..0x8a19  (17 bytes)
DATA_musica_0_voz_1:
	defb 065h,07ah,040h,012h,000h,024h,040h,012h,040h,012h,000h,012h,040h,012h,000h,05ah	; 8a08  ez@..$@.@...@..Z
	defb 0ffh	; 8a18

; ----------------------------------------------------------------------
; DATOS musica_0_voz_2: Musica 0, voz 2, en el formato del FM-PAC
;   0x8a19..0x8a2a  (17 bytes)
DATA_musica_0_voz_2:
	defb 065h,07ah,03eh,012h,000h,024h,03eh,012h,03eh,012h,000h,012h,03eh,012h,000h,05ah	; 8a19  ez>..$>.>...>..Z
	defb 0ffh	; 8a29

; ----------------------------------------------------------------------
; DATOS musica_0_voz_3: Musica 0, voz 3, en el formato del FM-PAC
;   0x8a2a..0x8a3b  (17 bytes)
DATA_musica_0_voz_3:
	defb 065h,07ah,03bh,012h,000h,024h,03bh,012h,03bh,012h,000h,012h,03bh,012h,000h,05ah	; 8a2a  ez...$.........Z
	defb 0ffh	; 8a3a

; ----------------------------------------------------------------------
; DATOS musica_0_voz_4: Musica 0, voz 4, en el formato del FM-PAC
;   0x8a3b..0x8a4c  (17 bytes)
DATA_musica_0_voz_4:
	defb 065h,07ah,039h,012h,000h,024h,039h,012h,039h,012h,000h,012h,039h,012h,000h,05ah	; 8a3b  ez9..$9.9...9..Z
	defb 0ffh	; 8a4b

; ----------------------------------------------------------------------
; DATOS musica_1: Musica 1: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x8a4c..0x8a5a  (14 bytes)
DATA_musica_1:
	defw 0000eh,00111h,0020eh,00239h,0016ch,001e3h,00000h	; 8a4c

; ----------------------------------------------------------------------
; DATOS musica_1_ritmo: Musica 1, el ritmo, en el formato del FM-PAC
;   0x8a5a..0x8b5d  (259 bytes)
DATA_musica_1_ritmo:
	defb 0a0h,00ah,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h	; 8a5a  ..0.0.(.(.(.0.0.
	defb 028h,012h,028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h	; 8a6a  (.(.(.0.0.(.(.(.
	defb 030h,012h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h,028h,012h	; 8a7a  0.0.(.(.(.0.0.(.
	defb 028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h	; 8a8a  (.(.0.0.(.(.(.0.
	defb 030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h,028h,009h,028h,009h	; 8a9a  0.(.(.(.0.0.(.(.
	defb 028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h	; 8aaa  (.(.0.0.(.(.(.0.
	defb 030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,028h,009h	; 8aba  0.(.(.(.0.0.(.(.
	defb 028h,009h,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h	; 8aca  (.0.0.(.(.(.0.0.
	defb 028h,012h,028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h	; 8ada  (.(.(.0.0.(.(.(.
	defb 030h,012h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h,028h,009h	; 8aea  0.0.(.(.(.0.0.(.
	defb 028h,009h,028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h	; 8afa  (.(.(.0.0.(.(.(.
	defb 000h,009h,030h,009h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h	; 8b0a  ..0.0.(.(.(.0.0.
	defb 028h,012h,028h,009h,028h,009h,000h,009h,030h,009h,030h,012h,028h,009h,028h,009h	; 8b1a  (.(.(...0.0.(.(.
	defb 028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,028h,009h,028h,009h,000h,009h	; 8b2a  (.(.0.0.(.(.(...
	defb 030h,009h,030h,012h,028h,012h,028h,009h,028h,009h,030h,012h,030h,012h,028h,012h	; 8b3a  0.0.(.(.(.0.0.(.
	defb 028h,009h,028h,009h,000h,009h,030h,009h,030h,012h,028h,009h,028h,009h,028h,009h	; 8b4a  (.(...0.0.(.(.(.
	defb 028h,009h,0ffh	; 8b5a

; ----------------------------------------------------------------------
; DATOS musica_1_voz_1: Musica 1, voz 1, en el formato del FM-PAC
;   0x8b5d..0x8bb8  (91 bytes)
DATA_musica_1_voz_1:
	defb 065h,077h,03ch,048h,03eh,048h,040h,024h,03eh,012h,041h,012h,040h,012h,03eh,012h	; 8b5d  ew<H>H@$>.A.@.>.
	defb 03ch,012h,03eh,012h,03ch,048h,03eh,048h,040h,024h,03eh,012h,041h,012h,040h,012h	; 8b6d  <.>.<H>H@$>.A.@.
	defb 03eh,012h,03ch,012h,03eh,012h,03fh,048h,041h,036h,03fh,009h,041h,009h,043h,024h	; 8b7d  >.<.>.?HA6?.A.C$
	defb 041h,012h,044h,012h,043h,012h,041h,012h,03fh,012h,041h,012h,03fh,048h,041h,036h	; 8b8d  A.D.C.A.?.A.?HA6
	defb 03fh,009h,041h,009h,043h,024h,041h,012h,044h,012h,043h,012h,041h,012h,03fh,012h	; 8b9d  ?.A.C$A.D.C.A.?.
	defb 041h,012h,043h,090h,043h,090h,043h,090h,043h,090h,0ffh	; 8bad  A.C.C.C.C..

; ----------------------------------------------------------------------
; DATOS musica_1_voz_4: Musica 1, voz 4, en el formato del FM-PAC
;   0x8bb8..0x8c2f  (119 bytes)
DATA_musica_1_voz_4:
	defb 065h,077h,037h,048h,037h,048h,037h,024h,037h,012h,037h,012h,037h,012h,037h,012h	; 8bb8  ew7H7H7$7.7.7.7.
	defb 037h,012h,037h,012h,037h,048h,037h,048h,037h,024h,037h,012h,037h,012h,037h,012h	; 8bc8  7.7.7H7H7$7.7.7.
	defb 037h,012h,037h,012h,037h,012h,03ah,048h,03ah,048h,03ah,024h,03ah,012h,03ah,012h	; 8bd8  7.7.7.:H:H:$:.:.
	defb 03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,048h,03ah,048h,03ah,024h,03ah,012h	; 8be8  :.:.:.:.:H:H:$:.
	defb 03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,06ch,000h,012h,038h,009h	; 8bf8  :.:.:.:.:.:l..8.
	defb 037h,009h,035h,036h,037h,009h,038h,009h,03ah,036h,038h,009h,037h,009h,035h,036h	; 8c08  7.567.8.:68.7.56
	defb 037h,009h,038h,009h,037h,036h,035h,009h,033h,009h,030h,036h,033h,009h,035h,009h	; 8c18  7.8.765.3.063.5.
	defb 037h,036h,035h,009h,033h,009h,0ffh	; 8c28

; ----------------------------------------------------------------------
; DATOS musica_1_voz_5: Musica 1, voz 5, en el formato del FM-PAC
;   0x8c2f..0x8c5a  (43 bytes)
DATA_musica_1_voz_5:
	defb 065h,071h,024h,048h,024h,048h,026h,048h,028h,048h,024h,048h,024h,048h,026h,048h	; 8c2f  eq$H$H&H(H$H$H&H
	defb 028h,048h,027h,048h,029h,048h,02bh,048h,030h,048h,027h,048h,029h,048h,02bh,048h	; 8c3f  (H'H)H+H0H'H)H+H
	defb 030h,048h,030h,090h,030h,090h,030h,090h,030h,090h,0ffh	; 8c4f  0H0.0.0.0..

; ----------------------------------------------------------------------
; DATOS musica_1_voz_2: Musica 1, voz 2, en el formato del FM-PAC
;   0x8c5a..0x8c85  (43 bytes)
DATA_musica_1_voz_2:
	defb 065h,071h,01ch,048h,01dh,048h,01fh,048h,021h,048h,01ch,048h,01dh,048h,01fh,048h	; 8c5a  eq.H.H.H!H.H.H.H
	defb 021h,048h,01fh,048h,020h,048h,022h,048h,024h,048h,01fh,048h,020h,048h,022h,048h	; 8c6a  !H.H H"H$H.H H"H
	defb 024h,048h,020h,090h,020h,090h,020h,090h,020h,090h,0ffh	; 8c7a  $H . . . ..

; ----------------------------------------------------------------------
; DATOS musica_1_voz_3: Musica 1, voz 3, en el formato del FM-PAC
;   0x8c85..0x8e08  (387 bytes)
DATA_musica_1_voz_3:
	defb 065h,07bh,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8c85  e{M.L.J.H.M.L.J.
	defb 048h,009h,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8c95  H.M.L.J.H.M.L.J.
	defb 048h,009h,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8ca5  H.M.L.J.H.M.L.J.
	defb 048h,009h,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8cb5  H.M.L.J.H.M.L.J.
	defb 048h,009h,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8cc5  H.M.L.J.H.M.L.J.
	defb 048h,009h,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8cd5  H.M.L.J.H.M.L.J.
	defb 048h,009h,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8ce5  H.M.L.J.H.M.L.J.
	defb 048h,009h,04dh,009h,04ch,009h,04ah,009h,048h,009h,04dh,009h,04ch,009h,04ah,009h	; 8cf5  H.M.L.J.H.M.L.J.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8d05  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8d15  M.K.M.K.M.O.M.K.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8d25  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8d35  M.K.M.K.M.O.M.K.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8d45  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8d55  M.K.M.K.M.O.M.K.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8d65  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8d75  M.K.M.K.M.O.M.K.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8d85  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8d95  M.K.M.K.M.O.M.K.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8da5  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8db5  M.K.M.K.M.O.M.K.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8dc5  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8dd5  M.K.M.K.M.O.M.K.
	defb 048h,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04bh,009h	; 8de5  H.K.M.K.M.K.M.K.
	defb 04dh,009h,04bh,009h,04dh,009h,04bh,009h,04dh,009h,04fh,009h,04dh,009h,04bh,009h	; 8df5  M.K.M.K.M.O.M.K.
	defb 048h,009h,0ffh	; 8e05

; ----------------------------------------------------------------------
; DATOS musica_2: Musica 2: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x8e08..0x8e16  (14 bytes)
DATA_musica_2:
	defw 0000eh,00165h,0036fh,0041dh,0026ch,003c6h,00000h	; 8e08

; ----------------------------------------------------------------------
; DATOS musica_2_ritmo: Musica 2, el ritmo, en el formato del FM-PAC
;   0x8e16..0x8f6d  (343 bytes)
DATA_musica_2_ritmo:
	defb 0a0h,00ah,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e16  ..$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e26  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e36  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e46  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e56  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e66  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e76  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e86  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8e96  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8ea6  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8eb6  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h,024h,012h	; 8ec6  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,012h,024h,012h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h	; 8ed6  $.$.$.$.$.$.$.$.
	defb 024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,012h	; 8ee6  $.$.$.$.$.$.$.$.
	defb 024h,012h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h	; 8ef6  $.$.$.$.$.$.$.$.
	defb 024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,012h,024h,012h,024h,009h	; 8f06  $.$.$.$.$.$.$.$.
	defb 024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h	; 8f16  $.$.$.$.$.$.$.$.
	defb 024h,009h,024h,009h,024h,009h,024h,012h,024h,012h,024h,009h,024h,009h,024h,009h	; 8f26  $.$.$.$.$.$.$.$.
	defb 024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h,024h,009h	; 8f36  $.$.$.$.$.$.$.$.
	defb 024h,009h,024h,012h,022h,012h,024h,012h,022h,012h,024h,012h,022h,012h,024h,012h	; 8f46  $.$.".$.".$.".$.
	defb 022h,012h,024h,012h,022h,012h,024h,012h,022h,012h,024h,012h,022h,012h,024h,009h	; 8f56  ".$.".$.".$.".$.
	defb 028h,009h,028h,009h,022h,009h,0ffh	; 8f66

; ----------------------------------------------------------------------
; DATOS musica_2_voz_1: Musica 2, voz 1, en el formato del FM-PAC
;   0x8f6d..0x9074  (263 bytes)
DATA_musica_2_voz_1:
	defb 077h,065h,03bh,024h,03ah,024h,03eh,036h,03eh,009h,000h,01bh,03dh,009h,000h,01bh	; 8f6d  we.$:$>6>...=...
	defb 03dh,009h,000h,01bh,03bh,009h,000h,009h,03ah,024h,03bh,024h,03ah,024h,03eh,036h	; 8f7d  =.......:$.$:$>6
	defb 03eh,009h,000h,01bh,03dh,009h,000h,01bh,03dh,009h,000h,01bh,03bh,009h,000h,009h	; 8f8d  >...=...=.......
	defb 03ah,024h,03bh,024h,03ah,024h,03eh,036h,03eh,009h,000h,01bh,03dh,009h,000h,01bh	; 8f9d  :$.$:$>6>...=...
	defb 03dh,009h,000h,01bh,03bh,009h,000h,009h,03ah,024h,03bh,024h,03ah,024h,03eh,036h	; 8fad  =.......:$.$:$>6
	defb 03eh,009h,000h,01bh,03dh,009h,000h,01bh,03dh,009h,000h,01bh,03bh,009h,000h,009h	; 8fbd  >...=...=.......
	defb 03ah,024h,03bh,024h,03ah,024h,038h,024h,03dh,009h,000h,009h,03dh,009h,000h,009h	; 8fcd  :$.$:$8$=...=...
	defb 000h,012h,03dh,009h,000h,01bh,03bh,009h,000h,01bh,03bh,009h,000h,009h,03ah,024h	; 8fdd  ..=...........:$
	defb 03bh,024h,03ah,024h,038h,024h,03dh,009h,000h,009h,03dh,009h,000h,009h,000h,012h	; 8fed  .$:$8$=...=.....
	defb 03dh,009h,000h,01bh,03bh,009h,000h,01bh,03bh,009h,000h,009h,03ah,024h,03eh,009h	; 8ffd  =...........:$>.
	defb 000h,009h,03dh,009h,000h,01bh,03ah,009h,000h,01bh,03eh,009h,000h,009h,03dh,009h	; 900d  ..=...:...>...=.
	defb 000h,01bh,03ah,009h,000h,01bh,03eh,009h,000h,009h,03dh,009h,000h,01bh,03ah,009h	; 901d  ..:...>...=...:.
	defb 000h,02dh,03eh,009h,000h,009h,03dh,009h,000h,01bh,03ah,009h,000h,01bh,03eh,009h	; 902d  .->...=...:...>.
	defb 000h,009h,03dh,009h,000h,01bh,03ah,009h,000h,01bh,03eh,009h,000h,009h,03dh,009h	; 903d  ..=...:...>...=.
	defb 000h,01bh,03ah,009h,000h,02dh,034h,012h,035h,012h,036h,012h,037h,012h,036h,012h	; 904d  ..:..-4.5.6.7.6.
	defb 037h,012h,038h,012h,039h,012h,038h,012h,039h,012h,03ah,012h,03bh,012h,03ah,012h	; 905d  7.8.9.8.9.:...:.
	defb 03bh,012h,03ch,012h,03dh,012h,0ffh	; 906d

; ----------------------------------------------------------------------
; DATOS musica_2_voz_4: Musica 2, voz 4, en el formato del FM-PAC
;   0x9074..0x9177  (259 bytes)
DATA_musica_2_voz_4:
	defb 077h,065h,02fh,024h,02eh,024h,032h,036h,032h,009h,000h,01bh,031h,009h,000h,01bh	; 9074  we/$.$262...1...
	defb 031h,009h,000h,01bh,02fh,009h,000h,009h,02eh,024h,02fh,024h,02eh,024h,032h,036h	; 9084  1.../....$/$.$26
	defb 032h,009h,000h,01bh,031h,009h,000h,01bh,031h,009h,000h,01bh,02fh,009h,000h,009h	; 9094  2...1...1.../...
	defb 02eh,024h,02fh,024h,02eh,024h,032h,036h,032h,009h,000h,01bh,031h,009h,000h,01bh	; 90a4  .$/$.$262...1...
	defb 031h,009h,000h,01bh,02fh,009h,000h,009h,02eh,024h,02fh,024h,02eh,024h,032h,036h	; 90b4  1.../....$/$.$26
	defb 032h,009h,000h,01bh,031h,009h,000h,01bh,031h,009h,000h,01bh,02fh,009h,000h,009h	; 90c4  2...1...1.../...
	defb 02eh,024h,038h,024h,036h,024h,034h,024h,03ah,009h,000h,009h,03ah,009h,000h,01bh	; 90d4  .$8$6$4$:...:...
	defb 03ah,009h,000h,01bh,038h,009h,000h,01bh,038h,009h,000h,009h,036h,024h,038h,024h	; 90e4  :...8...8...6$8$
	defb 036h,024h,034h,024h,03ah,009h,000h,009h,03ah,009h,000h,01bh,03ah,009h,000h,01bh	; 90f4  6$4$:...:...:...
	defb 038h,009h,000h,01bh,038h,009h,000h,009h,036h,024h,03bh,009h,000h,009h,03ah,009h	; 9104  8...8...6$....:.
	defb 000h,01bh,034h,009h,000h,01bh,03bh,009h,000h,009h,03ah,009h,000h,01bh,034h,009h	; 9114  ..4.......:...4.
	defb 000h,01bh,03bh,009h,000h,009h,03ah,009h,000h,01bh,034h,009h,000h,02dh,03bh,009h	; 9124  ......:...4..-..
	defb 000h,009h,03ah,009h,000h,01bh,034h,009h,000h,01bh,03bh,009h,000h,009h,03ah,009h	; 9134  ..:...4.......:.
	defb 000h,01bh,034h,009h,000h,01bh,03bh,009h,000h,009h,03ah,009h,000h,01bh,034h,009h	; 9144  ..4.......:...4.
	defb 000h,02dh,028h,012h,029h,012h,02ah,012h,02bh,012h,02ah,012h,02bh,012h,02ch,012h	; 9154  .-(.).*.+.*.+.,.
	defb 02dh,012h,02ch,012h,02dh,012h,02eh,012h,02fh,012h,02eh,012h,02fh,012h,030h,012h	; 9164  -.,.-.../.../.0.
	defb 031h,012h,0ffh	; 9174

; ----------------------------------------------------------------------
; DATOS musica_2_voz_2: Musica 2, voz 2, en el formato del FM-PAC
;   0x9177..0x91ce  (87 bytes)
DATA_musica_2_voz_2:
	defb 078h,065h,03bh,090h,047h,090h,03bh,090h,047h,090h,03bh,090h,047h,090h,03bh,090h	; 9177  xe..G...G...G...
	defb 047h,090h,040h,090h,040h,090h,040h,090h,040h,090h,047h,024h,046h,024h,042h,024h	; 9187  G.@.@.@.@.G$F$B$
	defb 040h,048h,042h,024h,046h,024h,047h,024h,047h,024h,046h,024h,042h,024h,040h,048h	; 9197  @HB$F$G$G$F$B$@H
	defb 042h,024h,046h,024h,047h,024h,040h,012h,041h,012h,042h,012h,043h,012h,042h,012h	; 91a7  B$F$G$@.A.B.C.B.
	defb 043h,012h,044h,012h,045h,012h,044h,012h,045h,012h,046h,012h,047h,012h,046h,012h	; 91b7  C.D.E.D.E.F.G.F.
	defb 047h,012h,048h,012h,049h,012h,0ffh	; 91c7

; ----------------------------------------------------------------------
; DATOS musica_2_voz_5: Musica 2, voz 5, en el formato del FM-PAC
;   0x91ce..0x9225  (87 bytes)
DATA_musica_2_voz_5:
	defb 078h,065h,02fh,090h,03bh,090h,02fh,090h,03bh,090h,02fh,090h,03bh,090h,02fh,090h	; 91ce  xe/.../.../.../.
	defb 03bh,090h,038h,090h,038h,090h,038h,090h,038h,090h,03bh,024h,03ah,024h,036h,024h	; 91de  ..8.8.8.8..$:$6$
	defb 034h,048h,036h,024h,03ah,024h,03bh,024h,03bh,024h,03ah,024h,036h,024h,034h,048h	; 91ee  4H6$:$.$.$:$6$4H
	defb 036h,024h,03ah,024h,03bh,024h,034h,012h,035h,012h,036h,012h,037h,012h,036h,012h	; 91fe  6$:$.$4.5.6.7.6.
	defb 037h,012h,038h,012h,039h,012h,038h,012h,039h,012h,03ah,012h,03bh,012h,03ah,012h	; 920e  7.8.9.8.9.:...:.
	defb 03bh,012h,03ch,012h,03dh,012h,0ffh	; 921e

; ----------------------------------------------------------------------
; DATOS musica_2_voz_3: Musica 2, voz 3, en el formato del FM-PAC
;   0x9225..0x9408  (483 bytes)
DATA_musica_2_voz_3:
	defb 07ch,064h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h	; 9225  |d/.../.../.../.
	defb 03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h	; 9235  ../.../.../.../.
	defb 03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h	; 9245  ../.../.../.../.
	defb 000h,012h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h	; 9255  ../.../.../.../.
	defb 03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h	; 9265  ../.../.../.../.
	defb 03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h	; 9275  ../.../.../.../.
	defb 000h,012h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h	; 9285  ../.../.../.../.
	defb 03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h	; 9295  ../.../.../.../.
	defb 03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h	; 92a5  ../.../.../.../.
	defb 000h,012h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h	; 92b5  ../.../.../.../.
	defb 03bh,009h,02fh,009h,03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h	; 92c5  ../.../.../.../.
	defb 03bh,009h,02fh,009h,000h,012h,02fh,012h,03bh,009h,02fh,009h,03bh,009h,02fh,009h	; 92d5  ../.../.../.../.
	defb 000h,012h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 92e5  ..../.4./.../.4.
	defb 02fh,009h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 92f5  /.../.4./.../.4.
	defb 02fh,009h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 9305  /.../.4./.../.4.
	defb 02fh,009h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 9315  /.../.4./.../.4.
	defb 02fh,009h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 9325  /.../.4./.../.4.
	defb 02fh,009h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 9335  /.../.4./.../.4.
	defb 02fh,009h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 9345  /.../.4./.../.4.
	defb 02fh,009h,03bh,009h,02fh,009h,034h,009h,02fh,009h,03bh,009h,02fh,009h,034h,009h	; 9355  /.../.4./.../.4.
	defb 02fh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 9365  /.:...6...:...6.
	defb 02eh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 9375  ..:...6...:...6.
	defb 02eh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 9385  ..:...6...:...6.
	defb 02eh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 9395  ..:...6...:...6.
	defb 02eh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 93a5  ..:...6...:...6.
	defb 02eh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 93b5  ..:...6...:...6.
	defb 02eh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 93c5  ..:...6...:...6.
	defb 02eh,009h,03ah,009h,02eh,009h,036h,009h,02eh,009h,03ah,009h,02eh,009h,036h,009h	; 93d5  ..:...6...:...6.
	defb 02eh,009h,034h,012h,035h,012h,036h,012h,037h,012h,036h,012h,037h,012h,038h,012h	; 93e5  ..4.5.6.7.6.7.8.
	defb 039h,012h,038h,012h,039h,012h,03ah,012h,03bh,012h,03ah,012h,03bh,012h,03ch,012h	; 93f5  9.8.9.:...:...<.
	defb 03dh,012h,0ffh	; 9405

; ----------------------------------------------------------------------
; DATOS musica_3: Musica 3: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x9408..0x9416  (14 bytes)
DATA_musica_3:
	defw 0000eh,002bch,00168h,0022bh,000d7h,002e7h,00000h	; 9408

; ----------------------------------------------------------------------
; DATOS musica_3_ritmo: Musica 3, el ritmo, en el formato del FM-PAC
;   0x9416..0x94df  (201 bytes)
DATA_musica_3_ritmo:
	defb 0a0h,00ah,030h,012h,030h,012h,028h,012h,030h,012h,022h,012h,030h,012h,028h,012h	; 9416  ..0.0.(.0.".0.(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,030h,012h,022h,012h,030h,012h,028h,012h	; 9426  0.0.0.(.0.".0.(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,030h,012h,022h,012h,030h,012h,028h,012h	; 9436  0.0.0.(.0.".0.(.
	defb 030h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,030h,012h,028h,012h	; 9446  0.0.(.0.(.0.0.(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,030h,012h,022h,012h,030h,012h,028h,012h	; 9456  0.0.0.(.0.".0.(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,030h,012h,022h,012h,030h,012h,028h,012h	; 9466  0.0.0.(.0.".0.(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,030h,012h,022h,012h,030h,012h,028h,012h	; 9476  0.0.0.(.0.".0.(.
	defb 030h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,028h,012h	; 9486  0.0.(.0.(.0.(.(.
	defb 028h,012h,030h,012h,030h,012h,028h,012h,028h,012h,030h,012h,022h,012h,028h,012h	; 9496  (.0.0.(.(.0.".(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,028h,012h,030h,012h,022h,012h,028h,012h	; 94a6  0.0.0.(.(.0.".(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,028h,012h,030h,012h,022h,012h,028h,012h	; 94b6  0.0.0.(.(.0.".(.
	defb 030h,012h,030h,012h,030h,012h,028h,012h,028h,012h,028h,012h,028h,009h,028h,009h	; 94c6  0.0.0.(.(.(.(.(.
	defb 028h,009h,028h,009h,028h,009h,030h,009h,0ffh	; 94d6  (.(.(.0..

; ----------------------------------------------------------------------
; DATOS musica_3_voz_4: Musica 3, voz 4, en el formato del FM-PAC
;   0x94df..0x9570  (145 bytes)
DATA_musica_3_voz_4:
	defb 07ah,064h,034h,024h,034h,024h,034h,012h,03bh,009h,000h,01bh,03bh,009h,000h,01bh	; 94df  zd4$4$4.........
	defb 03bh,009h,000h,01bh,03eh,012h,03ch,024h,03bh,024h,034h,024h,034h,024h,034h,012h	; 94ef  ....>.<$.$4$4$4.
	defb 03bh,009h,000h,01bh,03bh,009h,000h,01bh,03eh,009h,000h,01bh,03ch,012h,03bh,024h	; 94ff  ........>...<..$
	defb 000h,024h,034h,024h,034h,024h,034h,012h,03bh,009h,000h,01bh,03bh,009h,000h,01bh	; 950f  .$4$4$4.........
	defb 03bh,009h,000h,01bh,03eh,012h,03ch,024h,03bh,024h,034h,024h,034h,024h,034h,012h	; 951f  ....>.<$.$4$4$4.
	defb 03bh,009h,000h,01bh,03bh,009h,000h,01bh,03eh,009h,000h,01bh,03ch,012h,03bh,024h	; 952f  ........>...<..$
	defb 000h,024h,03ah,024h,03ah,024h,03ah,012h,039h,012h,037h,012h,035h,012h,034h,036h	; 953f  .$:$:$:.9.7.5.46
	defb 034h,012h,034h,012h,035h,012h,037h,012h,039h,012h,03ah,024h,03ah,024h,03ah,012h	; 954f  4.4.5.7.9.:$:$:.
	defb 039h,012h,037h,012h,035h,012h,034h,036h,034h,012h,000h,012h,035h,012h,034h,024h	; 955f  9.7.5.464...5.4$
	defb 0ffh	; 956f

; ----------------------------------------------------------------------
; DATOS musica_3_voz_2: Musica 3, voz 2, en el formato del FM-PAC
;   0x9570..0x9633  (195 bytes)
DATA_musica_3_voz_2:
	defb 07dh,064h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 9570  }d(.(.4.(.).5.+.
	defb 037h,012h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 9580  7.(.(.4.(.).5.+.
	defb 037h,012h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 9590  7.(.(.4.(.).5.+.
	defb 037h,012h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 95a0  7.(.(.4.(.).5.+.
	defb 037h,012h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 95b0  7.(.(.4.(.).5.+.
	defb 037h,012h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 95c0  7.(.(.4.(.).5.+.
	defb 037h,012h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 95d0  7.(.(.4.(.).5.+.
	defb 037h,012h,028h,012h,028h,012h,034h,012h,028h,012h,029h,012h,035h,012h,02bh,012h	; 95e0  7.(.(.4.(.).5.+.
	defb 037h,012h,02eh,012h,02eh,012h,02eh,012h,02eh,012h,02eh,012h,02dh,012h,02bh,012h	; 95f0  7...........-.+.
	defb 029h,012h,028h,012h,028h,012h,028h,012h,028h,012h,034h,012h,028h,012h,034h,012h	; 9600  ).(.(.(.(.4.(.4.
	defb 028h,012h,02eh,012h,02eh,012h,02eh,012h,02eh,012h,02eh,012h,02dh,012h,02bh,012h	; 9610  (...........-.+.
	defb 029h,012h,028h,012h,028h,012h,028h,012h,028h,012h,034h,012h,028h,012h,034h,012h	; 9620  ).(.(.(.(.4.(.4.
	defb 028h,012h,0ffh	; 9630

; ----------------------------------------------------------------------
; DATOS musica_3_voz_3: Musica 3, voz 3, en el formato del FM-PAC
;   0x9633..0x96c4  (145 bytes)
DATA_musica_3_voz_3:
	defb 07ah,064h,040h,024h,040h,024h,040h,012h,047h,009h,000h,01bh,047h,009h,000h,01bh	; 9633  zd@$@$@.G...G...
	defb 047h,009h,000h,01bh,04ah,012h,048h,024h,047h,024h,040h,024h,040h,024h,040h,012h	; 9643  G...J.H$G$@$@$@.
	defb 047h,009h,000h,01bh,047h,009h,000h,01bh,04ah,009h,000h,01bh,048h,012h,047h,024h	; 9653  G...G...J...H.G$
	defb 000h,024h,040h,024h,040h,024h,040h,012h,047h,009h,000h,01bh,047h,009h,000h,01bh	; 9663  .$@$@$@.G...G...
	defb 047h,009h,000h,01bh,04ah,012h,048h,024h,047h,024h,040h,024h,040h,024h,040h,012h	; 9673  G...J.H$G$@$@$@.
	defb 047h,009h,000h,01bh,047h,009h,000h,01bh,04ah,009h,000h,01bh,048h,012h,047h,024h	; 9683  G...G...J...H.G$
	defb 000h,024h,046h,024h,046h,024h,046h,012h,045h,012h,043h,012h,041h,012h,040h,036h	; 9693  .$F$F$F.E.C.A.@6
	defb 040h,012h,040h,012h,041h,012h,043h,012h,045h,012h,046h,024h,046h,024h,046h,012h	; 96a3  @.@.A.C.E.F$F$F.
	defb 045h,012h,043h,012h,041h,012h,040h,036h,040h,012h,000h,012h,041h,012h,040h,024h	; 96b3  E.C.A.@6@...A.@$
	defb 0ffh	; 96c3

; ----------------------------------------------------------------------
; DATOS musica_3_voz_1: Musica 3, voz 1, en el formato del FM-PAC
;   0x96c4..0x96ef  (43 bytes)
DATA_musica_3_voz_1:
	defb 075h,066h,040h,048h,041h,048h,042h,048h,043h,048h,040h,048h,041h,048h,042h,048h	; 96c4  uf@HAHBHCH@HAHBH
	defb 043h,048h,040h,048h,041h,048h,042h,048h,043h,048h,040h,048h,041h,048h,042h,048h	; 96d4  CH@HAHBHCH@HAHBH
	defb 043h,048h,03fh,090h,040h,090h,03fh,090h,040h,090h,0ffh	; 96e4  CH?.@.?.@..

; ----------------------------------------------------------------------
; DATOS musica_3_voz_5: Musica 3, voz 5, en el formato del FM-PAC
;   0x96ef..0x971b  (44 bytes)
DATA_musica_3_voz_5:
	defb 071h,066h,03bh,048h,03ch,048h,03dh,048h,03eh,048h,03bh,048h,03ch,048h,03dh,048h	; 96ef  qf.H<H=H>H.H<H=H
	defb 03eh,048h,03bh,048h,03ch,048h,03dh,048h,03eh,048h,03bh,048h,03ch,048h,03dh,048h	; 96ff  >H.H<H=H>H.H<H=H
	defb 03eh,048h,075h,03ah,090h,03bh,090h,03ah,090h,03bh,090h,0ffh	; 970f  >Hu:...:....

; ----------------------------------------------------------------------
; DATOS musica_4: Musica 4: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x971b..0x9729  (14 bytes)
DATA_musica_4:
	defw 0000eh,00021h,000adh,0009ah,00054h,00087h,00100h	; 971b

; ----------------------------------------------------------------------
; DATOS musica_4_ritmo: Musica 4, el ritmo, en el formato del FM-PAC
;   0x9729..0x973c  (19 bytes)
DATA_musica_4_ritmo:
	defb 0a0h,004h,022h,090h,020h,090h,022h,090h,020h,090h,022h,090h,020h,090h,022h,090h	; 9729  ..". .". .". .".
	defb 020h,090h,0ffh	; 9739

; ----------------------------------------------------------------------
; DATOS musica_4_voz_1: Musica 4, voz 1, en el formato del FM-PAC
;   0x973c..0x976f  (51 bytes)
DATA_musica_4_voz_1:
	defb 074h,065h,043h,024h,041h,024h,040h,024h,041h,024h,040h,048h,037h,048h,03eh,024h	; 973c  teC$A$@$A$@H7H>$
	defb 03ch,024h,03bh,024h,03ch,024h,03eh,06ch,000h,024h,03ch,024h,03bh,024h,03ch,024h	; 974c  <$.$<$>l.$<$.$<$
	defb 03eh,024h,039h,06ch,000h,024h,03fh,024h,03eh,024h,03fh,024h,041h,024h,03ah,06ch	; 975c  >$9l.$?$>$?$A$:l
	defb 000h,024h,0ffh	; 976c

; ----------------------------------------------------------------------
; DATOS musica_4_voz_4: Musica 4, voz 4, en el formato del FM-PAC
;   0x976f..0x97a2  (51 bytes)
DATA_musica_4_voz_4:
	defb 074h,065h,040h,024h,03eh,024h,03ch,024h,03eh,024h,03ch,048h,034h,048h,03bh,024h	; 976f  te@$>$<$>$<H4H.$
	defb 039h,024h,037h,024h,039h,024h,03bh,06ch,000h,024h,039h,024h,037h,024h,039h,024h	; 977f  9$7$9$.l.$9$7$9$
	defb 03bh,024h,035h,06ch,000h,024h,03ch,024h,03ah,024h,03ch,024h,03eh,024h,037h,06ch	; 978f  .$5l.$<$:$<$>$7l
	defb 000h,024h,0ffh	; 979f

; ----------------------------------------------------------------------
; DATOS musica_4_voz_5: Musica 4, voz 5, en el formato del FM-PAC
;   0x97a2..0x97b5  (19 bytes)
DATA_musica_4_voz_5:
	defb 071h,065h,02bh,090h,02bh,090h,026h,090h,026h,090h,028h,090h,024h,090h,027h,090h	; 97a2  qe+.+.&.&.(.$.'.
	defb 026h,090h,0ffh	; 97b2

; ----------------------------------------------------------------------
; DATOS musica_4_voz_3: Musica 4, voz 3, en el formato del FM-PAC
;   0x97b5..0x97c8  (19 bytes)
DATA_musica_4_voz_3:
	defb 071h,065h,024h,090h,024h,090h,01fh,090h,01fh,090h,021h,090h,01dh,090h,01dh,090h	; 97b5  qe$.$.....!.....
	defb 022h,090h,0ffh	; 97c5

; ----------------------------------------------------------------------
; DATOS musica_4_voz_2: Musica 4, voz 2, en el formato del FM-PAC
;   0x97c8..0x981b  (83 bytes)
DATA_musica_4_voz_2:
	defb 07ch,065h,000h,048h,000h,012h,034h,012h,037h,012h,039h,012h,000h,048h,000h,012h	; 97c8  |e.H..4.7.9..H..
	defb 034h,012h,037h,012h,034h,012h,000h,048h,000h,012h,034h,012h,037h,012h,039h,012h	; 97d8  4.7.4..H..4.7.9.
	defb 000h,048h,000h,012h,034h,012h,037h,012h,034h,012h,000h,048h,000h,012h,034h,012h	; 97e8  .H..4.7.4..H..4.
	defb 037h,012h,039h,012h,000h,048h,000h,012h,034h,012h,037h,012h,034h,012h,000h,048h	; 97f8  7.9..H..4.7.4..H
	defb 033h,012h,035h,012h,037h,012h,038h,012h,000h,036h,03eh,012h,03ah,012h,037h,012h	; 9808  3.5.7.8..6>.:.7.
	defb 035h,024h,0ffh	; 9818

; ----------------------------------------------------------------------
; DATOS musica_4_voz_6: Musica 4, voz 6, en el formato del FM-PAC
;   0x981b..0x986e  (83 bytes)
DATA_musica_4_voz_6:
	defb 07ch,068h,000h,05ah,000h,012h,034h,012h,037h,012h,039h,012h,000h,048h,000h,012h	; 981b  |h.Z..4.7.9..H..
	defb 034h,012h,037h,012h,034h,012h,000h,048h,000h,012h,034h,012h,037h,012h,039h,012h	; 982b  4.7.4..H..4.7.9.
	defb 000h,048h,000h,012h,034h,012h,037h,012h,034h,012h,000h,048h,000h,012h,034h,012h	; 983b  .H..4.7.4..H..4.
	defb 037h,012h,039h,012h,000h,048h,000h,012h,034h,012h,037h,012h,034h,012h,000h,048h	; 984b  7.9..H..4.7.4..H
	defb 033h,012h,035h,012h,037h,012h,038h,012h,000h,036h,03eh,012h,03ah,012h,037h,012h	; 985b  3.5.7.8..6>.:.7.
	defb 035h,012h,0ffh	; 986b

; ----------------------------------------------------------------------
; DATOS musica_5: Musica 5: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x986e..0x987c  (14 bytes)
DATA_musica_5:
	defw 0000eh,000e4h,0012ah,001adh,00107h,0008bh,00206h	; 986e

; ----------------------------------------------------------------------
; DATOS musica_5_ritmo: Musica 5, el ritmo, en el formato del FM-PAC
;   0x987c..0x98f9  (125 bytes)
DATA_musica_5_ritmo:
	defb 0a0h,00ah,030h,012h,030h,012h,028h,012h,030h,012h,030h,012h,028h,012h,022h,024h	; 987c  ..0.0.(.0.0.(."$
	defb 030h,012h,030h,012h,028h,012h,030h,012h,030h,012h,028h,012h,022h,024h,030h,012h	; 988c  0.0.(.0.0.(."$0.
	defb 030h,012h,028h,012h,030h,012h,030h,012h,028h,012h,022h,024h,030h,012h,030h,012h	; 989c  0.(.0.0.(."$0.0.
	defb 028h,012h,030h,012h,030h,012h,028h,012h,022h,012h,028h,009h,028h,009h,030h,012h	; 98ac  (.0.0.(.".(.(.0.
	defb 030h,012h,028h,012h,030h,012h,030h,012h,028h,012h,022h,024h,030h,012h,030h,012h	; 98bc  0.(.0.0.(."$0.0.
	defb 028h,012h,030h,012h,030h,012h,028h,012h,022h,024h,030h,012h,030h,012h,028h,012h	; 98cc  (.0.0.(."$0.0.(.
	defb 030h,012h,030h,012h,028h,012h,022h,024h,030h,012h,030h,012h,028h,012h,030h,012h	; 98dc  0.0.(."$0.0.(.0.
	defb 030h,012h,028h,012h,022h,009h,028h,009h,028h,009h,028h,009h,0ffh	; 98ec  0.(.".(.(.(..

; ----------------------------------------------------------------------
; DATOS musica_5_voz_5: Musica 5, voz 5, en el formato del FM-PAC
;   0x98f9..0x9952  (89 bytes)
DATA_musica_5_voz_5:
	defb 07ah,064h,02fh,012h,02eh,012h,02ch,012h,02ch,012h,000h,048h,028h,012h,02ah,012h	; 98f9  zd/...,.,..H(.*.
	defb 02ch,012h,02ch,012h,000h,048h,02fh,012h,02eh,012h,02ch,012h,02ch,012h,000h,048h	; 9909  ,.,..H/...,.,..H
	defb 028h,012h,02ah,012h,02ch,012h,02ch,012h,000h,048h,02fh,012h,02eh,012h,02fh,012h	; 9919  (.*.,.,..H/.../.
	defb 031h,012h,02ch,024h,000h,024h,000h,090h,02fh,012h,02eh,012h,02fh,012h,031h,012h	; 9929  1.,$.$../.../.1.
	defb 02ch,012h,02ch,012h,000h,012h,033h,012h,000h,012h,02ch,012h,02ch,012h,031h,012h	; 9939  ,.,...3...,.,.1.
	defb 000h,012h,02fh,012h,02eh,012h,02ch,012h,0ffh	; 9949  ../...,..

; ----------------------------------------------------------------------
; DATOS musica_5_voz_1: Musica 5, voz 1, en el formato del FM-PAC
;   0x9952..0x9975  (35 bytes)
DATA_musica_5_voz_1:
	defb 075h,067h,040h,048h,03fh,048h,03bh,048h,03dh,048h,040h,048h,03fh,048h,03bh,048h	; 9952  ug@H?H.H=H@H?H.H
	defb 03dh,048h,040h,048h,03fh,048h,03bh,048h,03dh,048h,040h,048h,03fh,048h,03bh,048h	; 9962  =H@H?H.H=H@H?H.H
	defb 03dh,048h,0ffh	; 9972

; ----------------------------------------------------------------------
; DATOS musica_5_voz_4: Musica 5, voz 4, en el formato del FM-PAC
;   0x9975..0x9998  (35 bytes)
DATA_musica_5_voz_4:
	defb 075h,067h,03dh,048h,03bh,048h,038h,048h,03ah,048h,03dh,048h,03bh,048h,038h,048h	; 9975  ug=H.H8H:H=H.H8H
	defb 03ah,048h,03dh,048h,03bh,048h,038h,048h,03ah,048h,03dh,048h,03bh,048h,038h,048h	; 9985  :H=H.H8H:H=H.H8H
	defb 03ah,048h,0ffh	; 9995

; ----------------------------------------------------------------------
; DATOS musica_5_voz_2: Musica 5, voz 2, en el formato del FM-PAC
;   0x9998..0x9a1b  (131 bytes)
DATA_musica_5_voz_2:
	defb 072h,063h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h	; 9998  rc . . . . . . .
	defb 020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h	; 99a8   . . . . . . . .
	defb 020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h	; 99b8   . . . . . . . .
	defb 020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h,020h,012h	; 99c8   . . . . . . . .
	defb 020h,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h	; 99d8   ...............
	defb 01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h	; 99e8  ................
	defb 01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h	; 99f8  ................
	defb 01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h,01ch,012h	; 9a08  ................
	defb 01ch,012h,0ffh	; 9a18

; ----------------------------------------------------------------------
; DATOS musica_5_voz_3: Musica 5, voz 3, en el formato del FM-PAC
;   0x9a1b..0x9a74  (89 bytes)
DATA_musica_5_voz_3:
	defb 07ah,064h,047h,012h,046h,012h,044h,012h,044h,012h,000h,048h,040h,012h,042h,012h	; 9a1b  zdG.F.D.D..H@.B.
	defb 044h,012h,044h,012h,000h,048h,047h,012h,046h,012h,044h,012h,044h,012h,000h,048h	; 9a2b  D.D..HG.F.D.D..H
	defb 040h,012h,042h,012h,044h,012h,044h,012h,000h,048h,047h,012h,046h,012h,047h,012h	; 9a3b  @.B.D.D..HG.F.G.
	defb 049h,012h,044h,024h,000h,024h,000h,090h,047h,012h,046h,012h,047h,012h,049h,012h	; 9a4b  I.D$.$..G.F.G.I.
	defb 044h,012h,044h,012h,000h,012h,04bh,012h,000h,012h,044h,012h,044h,012h,049h,012h	; 9a5b  D.D...K...D.D.I.
	defb 000h,012h,047h,012h,046h,012h,044h,012h,0ffh	; 9a6b  ..G.F.D..

; ----------------------------------------------------------------------
; DATOS musica_5_voz_6: Musica 5, voz 6, en el formato del FM-PAC
;   0x9a74..0x9acf  (91 bytes)
DATA_musica_5_voz_6:
	defb 07ah,067h,000h,009h,047h,012h,046h,012h,044h,012h,044h,012h,000h,048h,040h,012h	; 9a74  zg..G.F.D.D..H@.
	defb 042h,012h,044h,012h,044h,012h,000h,048h,047h,012h,046h,012h,044h,012h,044h,012h	; 9a84  B.D.D..HG.F.D.D.
	defb 000h,048h,040h,012h,042h,012h,044h,012h,044h,012h,000h,048h,047h,012h,046h,012h	; 9a94  .H@.B.D.D..HG.F.
	defb 047h,012h,049h,012h,044h,024h,000h,024h,000h,090h,047h,012h,046h,012h,047h,012h	; 9aa4  G.I.D$.$..G.F.G.
	defb 049h,012h,044h,012h,044h,012h,000h,012h,04bh,012h,000h,012h,044h,012h,044h,012h	; 9ab4  I.D.D...K...D.D.
	defb 049h,012h,000h,012h,047h,012h,046h,012h,044h,009h,0ffh	; 9ac4  I...G.F.D..

; ----------------------------------------------------------------------
; DATOS musica_6: Musica 6: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x9acf..0x9add  (14 bytes)
DATA_musica_6:
	defw 0000eh,002c2h,000d9h,0025fh,0019ch,00385h,003eah	; 9acf

; ----------------------------------------------------------------------
; DATOS musica_6_ritmo: Musica 6, el ritmo, en el formato del FM-PAC
;   0x9add..0x9ba8  (203 bytes)
DATA_musica_6_ritmo:
	defb 0a0h,00ah,030h,012h,030h,012h,028h,012h,022h,012h,030h,012h,030h,012h,028h,012h	; 9add  ..0.0.(.".0.0.(.
	defb 022h,012h,030h,012h,030h,012h,028h,012h,022h,012h,030h,012h,030h,012h,028h,012h	; 9aed  ".0.0.(.".0.0.(.
	defb 022h,012h,030h,012h,030h,012h,028h,012h,022h,012h,030h,012h,030h,012h,028h,012h	; 9afd  ".0.0.(.".0.0.(.
	defb 022h,012h,030h,012h,030h,012h,028h,012h,022h,012h,028h,012h,028h,012h,030h,009h	; 9b0d  ".0.0.(.".(.(.0.
	defb 028h,009h,028h,009h,028h,009h,030h,012h,030h,012h,028h,012h,022h,012h,030h,012h	; 9b1d  (.(.(.0.0.(.".0.
	defb 030h,012h,028h,012h,022h,012h,030h,012h,030h,012h,028h,012h,022h,012h,030h,012h	; 9b2d  0.(.".0.0.(.".0.
	defb 030h,012h,028h,012h,022h,012h,030h,012h,030h,012h,028h,012h,022h,012h,030h,012h	; 9b3d  0.(.".0.0.(.".0.
	defb 030h,012h,028h,012h,022h,012h,030h,012h,030h,012h,028h,012h,022h,012h,028h,012h	; 9b4d  0.(.".0.0.(.".(.
	defb 028h,012h,030h,009h,028h,009h,028h,009h,028h,009h,030h,012h,028h,012h,028h,012h	; 9b5d  (.0.(.(.(.0.(.(.
	defb 030h,012h,022h,012h,030h,012h,028h,012h,030h,012h,030h,012h,028h,012h,028h,012h	; 9b6d  0.".0.(.0.0.(.(.
	defb 030h,012h,022h,012h,030h,012h,028h,012h,030h,012h,030h,012h,028h,012h,028h,012h	; 9b7d  0.".0.(.0.0.(.(.
	defb 030h,012h,022h,012h,030h,012h,028h,012h,030h,012h,030h,012h,028h,012h,028h,012h	; 9b8d  0.".0.(.0.0.(.(.
	defb 030h,012h,022h,012h,030h,012h,028h,012h,030h,012h,0ffh	; 9b9d  0.".0.(.0..

; ----------------------------------------------------------------------
; DATOS musica_6_voz_2: Musica 6, voz 2, en el formato del FM-PAC
;   0x9ba8..0x9c6b  (195 bytes)
DATA_musica_6_voz_2:
	defb 07ah,065h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9ba8  ze2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,03ah,012h,039h,012h,03ah,012h,03ah,012h,039h,012h,000h,012h	; 9bb8  ?...:.9.:.:.9...
	defb 03ah,012h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9bc8  :.2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,03ah,012h,039h,012h,03ah,012h,03ah,012h,039h,012h,000h,012h	; 9bd8  ?...:.9.:.:.9...
	defb 03ah,012h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9be8  :.2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,03ah,012h,039h,012h,03ah,012h,03ah,012h,039h,012h,000h,012h	; 9bf8  ?...:.9.:.:.9...
	defb 03ah,012h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9c08  :.2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,03ah,012h,039h,012h,03ah,012h,03ah,012h,039h,012h,000h,012h	; 9c18  ?...:.9.:.:.9...
	defb 03ah,012h,000h,012h,03fh,012h,03fh,012h,000h,012h,03fh,012h,03fh,012h,000h,012h	; 9c28  :...?.?...?.?...
	defb 03fh,012h,000h,012h,042h,012h,042h,012h,000h,012h,042h,012h,042h,012h,000h,012h	; 9c38  ?...B.B...B.B...
	defb 042h,012h,000h,012h,03fh,012h,03fh,012h,000h,012h,03fh,012h,03fh,012h,000h,012h	; 9c48  B...?.?...?.?...
	defb 03fh,012h,000h,012h,044h,012h,044h,012h,044h,012h,044h,012h,044h,012h,044h,012h	; 9c58  ?...D.D.D.D.D.D.
	defb 000h,012h,0ffh	; 9c68

; ----------------------------------------------------------------------
; DATOS musica_6_voz_4: Musica 6, voz 4, en el formato del FM-PAC
;   0x9c6b..0x9d2e  (195 bytes)
DATA_musica_6_voz_4:
	defb 07ah,065h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9c6b  ze2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,036h,012h,036h,012h,036h,012h,036h,012h,036h,012h,000h,012h	; 9c7b  ?...6.6.6.6.6...
	defb 036h,012h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9c8b  6.2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,036h,012h,036h,012h,036h,012h,036h,012h,036h,012h,000h,012h	; 9c9b  ?...6.6.6.6.6...
	defb 036h,012h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9cab  6.2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,036h,012h,036h,012h,036h,012h,036h,012h,036h,012h,000h,012h	; 9cbb  ?...6.6.6.6.6...
	defb 036h,012h,032h,012h,033h,012h,03eh,012h,03fh,012h,032h,012h,033h,012h,03eh,012h	; 9ccb  6.2.3.>.?.2.3.>.
	defb 03fh,012h,000h,012h,036h,012h,036h,012h,036h,012h,036h,012h,036h,012h,000h,012h	; 9cdb  ?...6.6.6.6.6...
	defb 036h,012h,000h,012h,03ah,012h,03ah,012h,000h,012h,03ah,012h,03ah,012h,000h,012h	; 9ceb  6...:.:...:.:...
	defb 03ah,012h,000h,012h,03dh,012h,03dh,012h,000h,012h,03dh,012h,03dh,012h,000h,012h	; 9cfb  :...=.=...=.=...
	defb 03dh,012h,000h,012h,03ah,012h,03ah,012h,000h,012h,03ah,012h,03ah,012h,000h,012h	; 9d0b  =...:.:...:.:...
	defb 03ah,012h,000h,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h	; 9d1b  :...?.?.?.?.?.?.
	defb 000h,012h,0ffh	; 9d2b

; ----------------------------------------------------------------------
; DATOS musica_6_voz_3: Musica 6, voz 3, en el formato del FM-PAC
;   0x9d2e..0x9d91  (99 bytes)
DATA_musica_6_voz_3:
	defb 07ah,065h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9d2e  ze&$'$($)$/$0$1$
	defb 032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9d3e  2$&$'$($)$/$0$1$
	defb 032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9d4e  2$&$'$($)$/$0$1$
	defb 032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9d5e  2$&$'$($)$/$0$1$
	defb 032h,024h,02eh,024h,02dh,024h,02ch,024h,02bh,024h,027h,024h,026h,024h,025h,024h	; 9d6e  2$.$-$,$+$'$&$%$
	defb 024h,024h,02eh,024h,02dh,024h,02ch,024h,02bh,024h,027h,024h,026h,024h,025h,024h	; 9d7e  $$.$-$,$+$'$&$%$
	defb 024h,024h,0ffh	; 9d8e

; ----------------------------------------------------------------------
; DATOS musica_6_voz_1: Musica 6, voz 1, en el formato del FM-PAC
;   0x9d91..0x9e54  (195 bytes)
DATA_musica_6_voz_1:
	defb 077h,065h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h	; 9d91  we9.9.9.9.9.9.9.
	defb 039h,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h	; 9da1  9.:.:.:.:.:.:.:.
	defb 03ah,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h	; 9db1  :.9.9.9.9.9.9.9.
	defb 039h,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h	; 9dc1  9.:.:.:.:.:.:.:.
	defb 03ah,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h	; 9dd1  :.9.9.9.9.9.9.9.
	defb 039h,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h	; 9de1  9.:.:.:.:.:.:.:.
	defb 03ah,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h,039h,012h	; 9df1  :.9.9.9.9.9.9.9.
	defb 039h,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h,03ah,012h	; 9e01  9.:.:.:.:.:.:.:.
	defb 03ah,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h	; 9e11  :.?.?.?.?.?.?.?.
	defb 03fh,012h,042h,012h,042h,012h,042h,012h,042h,012h,042h,012h,042h,012h,042h,012h	; 9e21  ?.B.B.B.B.B.B.B.
	defb 042h,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h,03fh,012h	; 9e31  B.?.?.?.?.?.?.?.
	defb 03fh,012h,044h,012h,044h,012h,044h,012h,044h,012h,044h,012h,044h,012h,044h,012h	; 9e41  ?.D.D.D.D.D.D.D.
	defb 044h,012h,0ffh	; 9e51

; ----------------------------------------------------------------------
; DATOS musica_6_voz_5: Musica 6, voz 5, en el formato del FM-PAC
;   0x9e54..0x9eb9  (101 bytes)
DATA_musica_6_voz_5:
	defb 071h,068h,000h,012h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h	; 9e54  qh..&$'$($)$/$0$
	defb 031h,024h,032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h	; 9e64  1$2$&$'$($)$/$0$
	defb 031h,024h,032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h	; 9e74  1$2$&$'$($)$/$0$
	defb 031h,024h,032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h	; 9e84  1$2$&$'$($)$/$0$
	defb 031h,024h,032h,024h,02eh,024h,02dh,024h,02ch,024h,02bh,024h,027h,024h,026h,024h	; 9e94  1$2$.$-$,$+$'$&$
	defb 025h,024h,024h,024h,02eh,024h,02dh,024h,02ch,024h,02bh,024h,027h,024h,026h,024h	; 9ea4  %$$$.$-$,$+$'$&$
	defb 025h,024h,024h,012h,0ffh	; 9eb4

; ----------------------------------------------------------------------
; DATOS musica_6_voz_6: Musica 6, voz 6, en el formato del FM-PAC
;   0x9eb9..0x9f1c  (99 bytes)
DATA_musica_6_voz_6:
	defb 07ah,066h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9eb9  zf&$'$($)$/$0$1$
	defb 032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9ec9  2$&$'$($)$/$0$1$
	defb 032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9ed9  2$&$'$($)$/$0$1$
	defb 032h,024h,026h,024h,027h,024h,028h,024h,029h,024h,02fh,024h,030h,024h,031h,024h	; 9ee9  2$&$'$($)$/$0$1$
	defb 032h,024h,02eh,024h,02dh,024h,02ch,024h,02bh,024h,027h,024h,026h,024h,025h,024h	; 9ef9  2$.$-$,$+$'$&$%$
	defb 024h,024h,02eh,024h,02dh,024h,02ch,024h,02bh,024h,027h,024h,026h,024h,025h,024h	; 9f09  $$.$-$,$+$'$&$%$
	defb 024h,024h,0ffh	; 9f19

; ----------------------------------------------------------------------
; DATOS musica_7: Musica 7: donde empiezan el ritmo y sus voces, contando
;   desde aqui
;   0x9f1c..0x9f2a  (14 bytes)
DATA_musica_7:
	defw 0000eh,007c7h,00a6dh,001f9h,004e0h,00a0ah,00000h	; 9f1c

; ----------------------------------------------------------------------
; DATOS musica_7_ritmo: Musica 7, el ritmo, en el formato del FM-PAC
;   0x9f2a..0xa000  (214 bytes)
DATA_musica_7_ritmo:
	defb 0a0h,00ah,020h,090h,020h,090h,020h,090h,020h,090h,020h,090h,020h,090h,020h,090h	; 9f2a  .. . . . . . . .
	defb 020h,090h,020h,090h,020h,090h,020h,090h,020h,090h,030h,012h,028h,012h,030h,012h	; 9f3a   . . . . .0.(.0.
	defb 028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h,028h,012h	; 9f4a  (.0.(.0.0.(.0.(.
	defb 030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h	; 9f5a  0.(.0.(.0.0.(.0.
	defb 028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h	; 9f6a  (.0.(.0.(.0.0.(.
	defb 030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,028h,009h	; 9f7a  0.(.0.(.0.(.0.(.
	defb 028h,009h,028h,009h,030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h	; 9f8a  (.(.0.(.0.(.0.(.
	defb 030h,009h,030h,009h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,012h	; 9f9a  0.0.(.0.(.0.(.0.
	defb 028h,012h,030h,009h,028h,009h,028h,009h,028h,009h,030h,012h,028h,012h,030h,012h	; 9faa  (.0.(.(.(.0.(.0.
	defb 028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h,028h,012h	; 9fba  (.0.(.0.0.(.0.(.
	defb 030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h	; 9fca  0.(.0.(.0.0.(.0.
	defb 028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h	; 9fda  (.0.(.0.(.0.0.(.
	defb 030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,028h,009h	; 9fea  0.(.0.(.0.(.0.(.
	defb 028h,009h,028h,009h,030h,012h	; 9ffa
