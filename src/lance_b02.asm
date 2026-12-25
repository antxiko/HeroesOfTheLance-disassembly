; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x02
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x400c  (12 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 2: cargar una sala, la presentacion, la pantalla de opciones, la cascada y la caida; y detras, las salas =====
; ----------------------------------------------------------------------
t_carga_sala:
	jp carga_sala		;4000   ; Copia a la RAM las listas de la sala A, que estan en las paginas 1 y 2
t_presentacion:
	jp presentacion		;4003   ; La pantalla de opciones y, si se pide, el titulo y las fichas de los ocho heroes
t_cascada:
	jp cascada		;4006   ; La cascada de la sala 9
t_caida:
	jp caida		;4009   ; Por el agujero

; ----------------------------------------------------------------------
; DATOS listas_heroes: Donde esta la lista de dibujos de cada heroe
;   0x400c..0x401c  (16 bytes)
DATA_listas_heroes:
	defw 0a0c6h,0a190h,0a25ah,0a324h,0a3eeh,0a4b8h,0a582h,0a65bh	; 400c

; ----------------------------------------------------------------------
; DATOS listas_monstruos: Y la de cada clase de monstruo; la 0 no existe
;   0x401c..0x4034  (24 bytes)
DATA_listas_monstruos:
	defw 00000h,0a725h,0a79fh,0a814h,0a86bh,0a8c7h,0a91eh,0a970h,0a9c2h,0aa19h,0aa70h,0aac2h	; 401c

; ----------------------------------------------------------------------
; DATOS listas_cosas: Un dibujo suelto, y las dos mitades de la de objetos y
;   efectos
;   0x4034..0x403a  (6 bytes)
DATA_listas_cosas:
	defw 0afd0h,0aaech,0ad6ch	; 4034

; ----------------------------------------------------------------------
; DATOS tablas_dibujo: Los dibujos rectangulares, las letras y las pantallas
;   comprimidas
;   0x403a..0x4040  (6 bytes)
DATA_tablas_dibujo:
	defw 0afe4h,0b0f7h,0b0b6h	; 403a

; ======================================================================
; CODIGO 0x4040..0x4224  (484 bytes)
; ======================================================================


carga_sala:		; Copia a la RAM las listas de la sala A, que estan en las paginas 1 y 2
	add a,a			;4040   ; dos bytes por sala
	ld e,a			;4041
	ld d,000h		;4042
	ld hl,045c1h		;4044   ; Donde esta cada sala, de la 1 a la 0x56
	add hl,de			;4047
	ld e,(hl)			;4048
	inc hl			;4049
	ld d,(hl)			;404a   ; una palabra, a DE
	ex de,hl			;404b   ; la palabra que habia en la tabla
	ld de,0d255h		;404c   ; su ancho, en trozos de 12 puntos
	ld bc,0000ah		;404f   ; los diez bytes de la sala
	ldir		;4052
	ld hl,(0d256h)		;4054   ; su lista de decorado
	ld de,(0d273h)		;4057   ; bufer de las listas de la sala
	ld (0d256h),de		;405b   ; su lista de decorado
L_405F:
	ld a,(hl)			;405f   ; su decorado, hasta el 0xFF
	ld bc,00003h		;4060   ; 3 bytes
	ldir		;4063
	cp 0ffh		;4065
	jr nz,L_405F		;4067   ; a: su decorado, hasta el 0xFF
	dec de			;4069
	dec de			;406a
	ld hl,(0d258h)		;406b   ; su lista de simas
	ld (0d258h),de		;406e   ; su lista de simas
L_4072:
	ld a,(hl)			;4072   ; sus simas, hasta el 0
	ld bc,00002h		;4073   ; 2 bytes
	ldir		;4076
	or a			;4078
	jr nz,L_4072		;4079   ; a: sus simas, hasta el 0
	dec de			;407b
	ld hl,(0d25ah)		;407c   ; su lista de puertas
	ld (0d25ah),de		;407f   ; su lista de puertas
L_4083:
	ld a,(hl)			;4083   ; sus puertas, hasta el 0
	ld bc,00005h		;4084   ; 5 bytes
	ldir		;4087
	or a			;4089
	jr nz,L_4083		;408a   ; a: sus puertas, hasta el 0
	dec de			;408c
	dec de			;408d
	dec de			;408e
	dec de			;408f
	ld hl,(0d25ch)		;4090   ; su ultima lista
	ld (0d25ch),de		;4093   ; su ultima lista
	ld a,(hl)			;4097   ; el dato de esa tabla
	ld (de),a			;4098
	inc de			;4099
	ld hl,09cebh		;409a   ; las piezas de decorado, en 9CEB
	ld (0d26ah),hl		;409d   ; la tabla de piezas de decorado
	ret			;40a0
presentacion:		; La pantalla de opciones y, si se pide, el titulo y las fichas de los ocho heroes
	ei			;40a1
	call opciones		;40a2   ; La pantalla del principio
	ld a,(0d202h)		;40a5   ; lo que se eligio
	and 008h		;40a8   ; un segundo
	ret z			;40aa   ; con titulo: no
	ld a,03ch		;40ab
	call pr_espera		;40ad   ; Espera A cuadros
	ld a,00fh		;40b0   ; blanco
	ld (0d6b2h),a		;40b2   ; la musica del titulo, dos vueltas
	xor a			;40b5
	ld b,002h		;40b6
	call 0c00ch		;40b8   ; la paleta, a negro de golpe
	xor a			;40bb
	ld ix,08033h		;40bc   ; b2E:8033: Pone la paleta
	call pr_llama17		;40c0   ; Llama a la rutina IX de la pagina 0x17
	ld a,002h		;40c3
	ld ix,0802dh		;40c5   ; b2E:802D: Carga la paleta A, sin ponerla
	call pr_llama17		;40c9   ; Llama a la rutina IX de la pagina 0x17
	ld de,00400h		;40cc   ; la portada
	xor a			;40cf
	call 0c009h		;40d0   ; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
	ld a,(0d28fh)		;40d3   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;40d6   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;40d8   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,0b4h		;40db   ; tres segundos
	call pr_espera		;40dd   ; Espera A cuadros
	ld a,001h		;40e0   ; la musica de los heroes, sin fin
	ld b,0ffh		;40e2
	call 0c00ch		;40e4   ; Orden 2
	call pr_aparece		;40e7   ; Aparece desde el negro, y medio segundo
	ld ix,04010h		;40ea   ; b00:4010: Espera el disparo o ESC
	call pr_llama0		;40ee   ; Llama a la rutina IX del banco 0
	xor a			;40f1
	exx			;40f2
	push hl			;40f3
	push de			;40f4
	ld de,00017h		;40f5
	ld hl,08036h		;40f8   ; b2E:8036: Pasa poco a poco
	exx			;40fb
	call 0c000h		;40fc   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;40ff
	pop de			;4100
	pop hl			;4101
	exx			;4102
	ld hl,0422ch		;4103   ; los creditos, dos paginas
	ld b,002h		;4106   ; 2 veces
L_4108:
	push bc			;4108
	push hl			;4109
	call 0c003h		;410a   ; Escribe el texto cuyo numero hay en
	ld a,(0d28fh)		;410d   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;4110   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;4112   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,002h		;4115
	ld ix,0802dh		;4117   ; b2E:802D: Carga la paleta A, sin ponerla
	call pr_llama17		;411b   ; Llama a la rutina IX de la pagina 0x17
	call pr_aparece		;411e   ; Aparece desde el negro, y medio segundo
	ld ix,04010h		;4121   ; b00:4010: Espera el disparo o ESC
	call pr_llama0		;4125   ; Llama a la rutina IX del banco 0
	xor a			;4128
	exx			;4129
	push hl			;412a
	push de			;412b
	ld de,00017h		;412c
	ld hl,08036h		;412f   ; b2E:8036: Pasa poco a poco
	exx			;4132
	call 0c000h		;4133   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;4136
	pop de			;4137
	pop hl			;4138
	exx			;4139
	pop hl			;413a
	inc hl			;413b
	pop bc			;413c
	djnz L_4108		;413d   ; otra vuelta
	ld c,001h		;413f   ; los ocho heroes: su dibujo y su ficha
	ld b,008h		;4141   ; 8 veces
L_4143:
	push bc			;4143
	push hl			;4144
	ld a,c			;4145
	call pinta_heroe		;4146   ; el heroe siguiente
	pop hl			;4149
	inc hl			;414a
	pop bc			;414b
	inc c			;414c
	djnz L_4143		;414d   ; otra vuelta
	ld a,009h		;414f   ; la puerta de las ruinas
	ld de,00400h		;4151
	call 0c009h		;4154   ; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
	ld a,00eh		;4157   ; blanco
	ld (0d6b2h),a		;4159   ; el color del texto
	ld hl,0422bh		;415c   ; «Prepare to enter Xak Tsaroth», las dos paginas de creditos y las ocho fichas, por orden
	call 0c003h		;415f   ; Escribe el texto cuyo numero hay en
	ld a,(0d28fh)		;4162   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;4165   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;4167   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,00bh		;416a
	ld ix,0802dh		;416c   ; b2E:802D: Carga la paleta A, sin ponerla
	call pr_llama17		;4170   ; Llama a la rutina IX de la pagina 0x17
	call pr_aparece		;4173   ; Aparece desde el negro, y medio segundo
	ld ix,08018h		;4176   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;417a   ; Llama a la rutina IX de la pagina 0x17
	ld de,(0d26fh)		;417d   ; la copia que descubre la puerta
	ld bc,00007h		;4181
	ld hl,04224h		;4184   ; La copia de una pagina a la otra, para abrir la puerta
	push de			;4187
	ldi		;4188
	ld a,(0faf6h)		;418a   ; la pagina en la que se pinta
	xor 003h		;418d   ; 1 por 2, y al reves
	ld (de),a			;418f
	inc de			;4190
	ldi		;4191
	ldi		;4193
	ldi		;4195
	ld a,(0faf6h)		;4197   ; la pagina en la que se pinta
	ld (de),a			;419a
	inc de			;419b
	ldi		;419c
	ldi		;419e
	ldi		;41a0
	pop hl			;41a2
	ld ix,0801bh		;41a3   ; b2E:801B: La copia rapida del fondo
	call pr_llama17		;41a7   ; Llama a la rutina IX de la pagina 0x17
	ld a,004h		;41aa   ; la puerta se abre: dos dibujos
	ld (0d6ach),a		;41ac   ; columna, en bytes
	ld l,063h		;41af
	ld a,(0faf6h)		;41b1   ; columna 4, linea 0x63
	ld h,a			;41b4
	ld (0d6adh),hl		;41b5   ; la linea; y en el byte siguiente, la pagina
	ld a,01ch		;41b8
	call 0c02ah		;41ba   ; Pinta el dibujo rectangular A en la columna y linea de 0xD6AC
	ld a,(0d28fh)		;41bd   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;41c0   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;41c2   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,00fh		;41c5
	call pr_espera		;41c7   ; Espera A cuadros
	ld a,004h		;41ca
	ld (0d6ach),a		;41cc   ; columna, en bytes
	ld l,063h		;41cf
	ld a,(0faf6h)		;41d1   ; la pagina en la que se pinta
	ld h,a			;41d4
	ld (0d6adh),hl		;41d5   ; la linea; y en el byte siguiente, la pagina
	ld a,01dh		;41d8
	call 0c02ah		;41da   ; Pinta el dibujo rectangular A en la columna y linea de 0xD6AC
	ld a,(0d28fh)		;41dd   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;41e0   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;41e2   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,014h		;41e5
	call pr_espera		;41e7   ; Espera A cuadros
	ld ix,04010h		;41ea   ; b00:4010: Espera el disparo o ESC
	call pr_llama0		;41ee   ; Llama a la rutina IX del banco 0
	xor a			;41f1
	exx			;41f2
	push hl			;41f3
	push de			;41f4
	ld de,00017h		;41f5
	ld hl,08036h		;41f8   ; b2E:8036: Pasa poco a poco
	exx			;41fb
	call 0c000h		;41fc   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;41ff
	pop de			;4200   ; y se acabo
	pop hl			;4201
	exx			;4202
	ld a,01eh		;4203
	call pr_espera		;4205   ; Espera A cuadros
	ld ix,08018h		;4208   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;420c   ; Llama a la rutina IX de la pagina 0x17
	ld a,(0d28fh)		;420f   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;4212   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;4214   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,00ah		;4217
	call pr_espera		;4219   ; Espera A cuadros
	ld ix,08018h		;421c   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;4220   ; Llama a la rutina IX de la pagina 0x17
	ret			;4223

; ----------------------------------------------------------------------
; DATOS orden_puerta: La copia de una pagina a la otra, para abrir la puerta
;   0x4224..0x422b  (7 bytes)
DATA_orden_puerta:
	defb 006h,000h,000h,006h,0c8h,000h,000h	; 4224

; ----------------------------------------------------------------------
; DATOS textos_presentacion: «Prepare to enter Xak Tsaroth», las dos paginas
;   de creditos y las ocho fichas, por orden
;   0x422b..0x4236  (11 bytes)
DATA_textos_presentacion:
	defb 084h	; 422b
	defb 008h,009h,000h,001h,002h,003h,004h,005h,006h,007h	; 422c  ..........

; ======================================================================
; CODIGO 0x4236..0x436d  (311 bytes)
; ======================================================================


pinta_heroe:		; La ficha del heroe A: dibujo grande, texto y su paleta
	push af			;4236
	push hl			;4237
	ld de,00400h		;4238
	call 0c009h		;423b   ; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
	pop hl			;423e
	call 0c003h		;423f   ; Escribe el texto cuyo numero hay en
	ld a,(0d28fh)		;4242   ; la musica no se para
	or 001h		;4245   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;4247   ; 0: cambiar de pagina; 1: la pagina que se pinta
	pop af			;424a
	inc a			;424b
	inc a			;424c
	ld ix,0802dh		;424d   ; b2E:802D: Carga la paleta A, sin ponerla
	call pr_llama17		;4251   ; Llama a la rutina IX de la pagina 0x17
	call pr_aparece		;4254   ; Aparece desde el negro, y medio segundo
	ld ix,04010h		;4257   ; b00:4010: Espera el disparo o ESC
	call pr_llama0		;425b   ; Llama a la rutina IX del banco 0
	xor a			;425e
	exx			;425f
	push hl			;4260
	push de			;4261
	ld de,00017h		;4262
	ld hl,08036h		;4265   ; b2E:8036: Pasa poco a poco
	exx			;4268
	call 0c000h		;4269   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;426c
	pop de			;426d
	pop hl			;426e
	exx			;426f
	ret			;4270
cascada:		; La cascada de la sala 9: cura a todos los vivos
	ld ix,04016h		;4271   ; b00:4016: Abre el pergamino en la pagina que se ve
	call pr_llama0		;4275   ; Llama a la rutina IX del banco 0
	ld hl,0436dh		;4278   ; «Estás ante la cascada»
	call 0c003h		;427b   ; Escribe el texto cuyo numero hay en
	ld ix,04010h		;427e   ; b00:4010: Espera el disparo o ESC
	call pr_llama0		;4282   ; Llama a la rutina IX del banco 0
	xor a			;4285
	exx			;4286
	push hl			;4287
	push de			;4288
	ld de,00017h		;4289
	ld hl,08036h		;428c   ; b2E:8036: Pasa poco a poco
	exx			;428f
	call 0c000h		;4290   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;4293
	pop de			;4294
	pop hl			;4295
	exx			;4296
	ld ix,08018h		;4297   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;429b   ; Llama a la rutina IX de la pagina 0x17
	ld a,00ah		;429e
	ld de,00400h		;42a0
	call 0c009h		;42a3   ; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
	ld a,00ch		;42a6
	ld ix,0802dh		;42a8   ; b2E:802D: Carga la paleta A, sin ponerla
	call pr_llama17		;42ac   ; Llama a la rutina IX de la pagina 0x17
	ld a,001h		;42af
	ld ix,08036h		;42b1   ; b2E:8036: Pasa poco a poco
	call pr_llama17		;42b5   ; Llama a la rutina IX de la pagina 0x17
	ld a,004h		;42b8
	ld b,0ffh		;42ba
	call 0c00ch		;42bc   ; Orden 2
	ld ix,0402eh		;42bf   ; b00:402E: Espera a que se suelten las teclas
	call pr_llama0		;42c3   ; Llama a la rutina IX del banco 0
L_42C6:
	ld ix,08042h		;42c6   ; hace correr el agua girando la paleta
	call pr_llama17		;42ca   ; Llama a la rutina IX de la pagina 0x17
	ld a,003h		;42cd
	call pr_espera		;42cf   ; Espera A cuadros
	ld ix,0402bh		;42d2   ; b00:402B: Teclas y mando, a 0xD475
	call pr_llama0		;42d6   ; Llama a la rutina IX del banco 0
	ld a,(0d475h)		;42d9   ; el disparo o ESC
	bit 4,a		;42dc
	jr nz,L_42F6		;42de
	ld a,007h		;42e0
	ld ix,08039h		;42e2   ; b2E:8039: Lee la fila A del teclado
	call pr_llama17		;42e6   ; Llama a la rutina IX de la pagina 0x17
	and 004h		;42e9
	jr z,L_42F6		;42eb
	ld a,(0d6bah)		;42ed   ; gasta azar mientras espera
	dec a			;42f0
	ld (0d6bah),a		;42f1   ; la semilla del azar
	jr L_42C6		;42f4   ; a: hace correr el agua girando la paleta
L_42F6:
	xor a			;42f6
	exx			;42f7
	push hl			;42f8
	push de			;42f9
	ld de,00017h		;42fa
	ld hl,08036h		;42fd   ; b2E:8036: Pasa poco a poco
	exx			;4300
	call 0c000h		;4301   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;4304
	pop de			;4305
	pop hl			;4306
	exx			;4307
	ld ix,0d384h		;4308   ; cada heroe, con todos los puntos de golpe que puede tener
	ld b,008h		;430c   ; 8 veces
	ld de,0001eh		;430e
L_4311:
	ld l,(ix+01ah)		;4311   ; los que puede tener
	ld h,(ix+01bh)		;4314   ; y su parte alta
	ld a,l			;4317   ; es cero?
	or h			;4318
	jr z,L_4323		;4319
	ld (ix+018h),l		;431b   ; el que puede tener cero... no se cura
	ld (ix+019h),h		;431e   ; y su parte alta
	add ix,de		;4321
L_4323:
	djnz L_4311		;4323   ; otra vuelta
	ld a,(0d253h)		;4325   ; las banderas de la puerta por la que se entra
	and 0dfh		;4328   ; la bandera de la cascada, fuera
	ld (0d253h),a		;432a   ; las banderas de la puerta por la que se entra
	ld a,01eh		;432d
	call pr_espera		;432f   ; Espera A cuadros
	ld ix,08018h		;4332   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;4336   ; Llama a la rutina IX de la pagina 0x17
	call pr_marco		;4339   ; Pinta el marco y los retratos con todo apagado
	ld a,(0d28fh)		;433c   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;433f   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;4341   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld ix,04016h		;4344
	call pr_llama17		;4348   ; Llama a la rutina IX de la pagina 0x17
	ld hl,0436eh		;434b   ; «La cascada ha curado / algunas de tus heridas»
	call 0c003h		;434e   ; Escribe el texto cuyo numero hay en
	ld ix,04010h		;4351   ; b00:4010: Espera el disparo o ESC
	call pr_llama0		;4355   ; Llama a la rutina IX del banco 0
	ld hl,0d28fh		;4358   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(hl)			;435b
	xor 002h		;435c   ; la otra pagina
	ld (hl),a			;435e
	ld hl,0faf6h		;435f   ; la pagina en la que se pinta
	ld a,(hl)			;4362
	xor 003h		;4363   ; 1 por 2, y al reves
	ld (hl),a			;4365
	ld a,(0d204h)		;4366   ; la musica que toca
	call 0c01bh		;4369   ; La musica de la fase A
	ret			;436c

; ----------------------------------------------------------------------
; DATOS textos_cascada: «You are at the waterfall» y «The Waterfall has cured
;   some of your wounds»
;   0x436d..0x436f  (2 bytes)
DATA_textos_cascada:
	defb 085h,086h	; 436d

; ======================================================================
; CODIGO 0x436f..0x443f  (208 bytes)
; ======================================================================


caida:		; Por el agujero: la escalera y dos heroes que caen; y se baja de fase
	ld a,(0d28fh)		;436f   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 001h		;4372   ; queda cambio de pagina por hacer?
	jr nz,caida		;4374   ; Por el agujero
	ld ix,08018h		;4376   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;437a   ; Llama a la rutina IX de la pagina 0x17
	call pr_marco		;437d   ; Pinta el marco y los retratos con todo apagado
	ld a,00bh		;4380
	ld de,00400h		;4382
	call 0c009h		;4385   ; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
	ld hl,0443fh		;4388   ; La copia de la pantalla de la escalera
	ld de,(0d26fh)		;438b   ; bufer de 16 bytes: ordenes del VDP y musica
	ld a,(hl)			;438f   ; el dato de esa tabla
	ld (de),a			;4390
	inc hl			;4391
	inc de			;4392
	ld a,(0d28fh)		;4393   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;4396   ; la pagina que se pinta
	rrca			;4398
	inc a			;4399   ; la pagina 1 o la 2
	ld (de),a			;439a
	inc de			;439b
	ld bc,00007h		;439c   ; 7 bytes
	ldir		;439f
	ld hl,(0d26fh)		;43a1   ; bufer de 16 bytes: ordenes del VDP y musica
	ld ix,0801bh		;43a4   ; b2E:801B: La copia rapida del fondo
	call pr_llama17		;43a8   ; Llama a la rutina IX de la pagina 0x17
	ld a,(0d28fh)		;43ab   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;43ae   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;43b0   ; 0: cambiar de pagina; 1: la pagina que se pinta
	call 0c015h		;43b3   ; Orden 4
	ld hl,(0d4c1h)		;43b6   ; la casilla del heroe
	push hl			;43b9   ; dos heroes, uno detras de otro
	call cae_uno		;43ba   ; Un heroe cae por la pantalla
	call cae_uno		;43bd   ; Un heroe cae por la pantalla
	pop hl			;43c0
	ld (0d4c1h),hl		;43c1   ; la casilla del heroe
	ld a,019h		;43c4
	call 0c012h		;43c6   ; Orden 3
	ld ix,04016h		;43c9   ; b00:4016: Abre el pergamino en la pagina que se ve
	call pr_llama0		;43cd   ; Llama a la rutina IX del banco 0
	ld hl,04447h		;43d0   ; suenan campanas a lo lejos
	call 0c003h		;43d3   ; Escribe el texto cuyo numero hay en
	ld ix,04010h		;43d6   ; b00:4010: Espera el disparo o ESC
	call pr_llama0		;43da   ; Llama a la rutina IX del banco 0
	ld a,(0d204h)		;43dd   ; la musica de la fase siguiente
	inc a			;43e0
	call 0c01bh		;43e1   ; La musica de la fase A
	ld a,016h		;43e4   ; de pie
	ld (0d4c0h),a		;43e6   ; el dibujo del heroe
	ret			;43e9
cae_uno:		; Un heroe cae por la pantalla
	ld a,001h		;43ea
	ld (0d6a9h),a		;43ec   ; cuantos dibujos hay en la lista
	ld hl,(0d27fh)		;43ef   ; la lista de lo que hay que pintar
	ld de,00005h		;43f2
	add hl,de			;43f5
	ld (0d6aah),hl		;43f6   ; por donde va esa lista
	ld a,025h		;43f9   ; cayendo
	ld (0d4c0h),a		;43fb   ; el dibujo del heroe
	ld a,00bh		;43fe   ; la casilla 11, arriba
	ld (0d4c1h),a		;4400   ; la casilla del heroe
	xor a			;4403   ; a cero
	ld (0d266h),a		;4404   ; la camara: la primera casilla que se ve
	ld (0d4c2h),a		;4407   ; su linea
	ld (0d475h),a		;440a   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld a,00bh		;440d
	call 0c012h		;440f   ; Orden 3
L_4412:
	ld a,(0d4c2h)		;4412   ; hasta la linea 0x7C
	cp 07ch		;4415
	jr nc,L_4432		;4417
	ld ix,0401ch		;4419   ; b00:401C: Pinta el heroe solo y espera al cuadro siguiente
	call pr_llama0		;441d   ; Llama a la rutina IX del banco 0
	ld hl,0d4c2h		;4420   ; su linea
	ld a,(hl)			;4423
	add a,007h		;4424   ; siete lineas y una casilla por paso
	ld (hl),a			;4426
	ld hl,0d4c1h		;4427   ; la casilla del heroe
	inc (hl)			;442a   ; uno mas
	ld a,004h		;442b
	call pr_espera		;442d   ; Espera A cuadros
	jr L_4412		;4430   ; a: hasta la linea 0x7C
L_4432:
	ld a,0ffh		;4432   ; no se le ve
	ld (0d4c0h),a		;4434   ; el dibujo del heroe
	ld ix,0401ch		;4437   ; y se va
	call pr_llama0		;443b   ; Llama a la rutina IX del banco 0
	ret			;443e

; ----------------------------------------------------------------------
; DATOS orden_caida: La copia de la pantalla de la escalera
;   0x443f..0x4447  (8 bytes)
DATA_orden_caida:
	defb 006h,000h,000h,006h,000h,07ch,000h,000h	; 443f  .....|..

; ----------------------------------------------------------------------
; DATOS texto_caida: «You hear the sound of distant alarm bells»
;   0x4447..0x4448  (1 bytes)
DATA_texto_caida:
	defb 087h	; 4447

; ======================================================================
; CODIGO 0x4448..0x458a  (322 bytes)
; ======================================================================


pr_espera:		; Espera A cuadros
	ld ix,04013h		;4448   ; b00:4013: Espera A cuadros
	call pr_llama0		;444c   ; Llama a la rutina IX del banco 0
	ret			;444f
pr_aparece:		; Aparece desde el negro, y medio segundo
	ld a,001h		;4450
	ld ix,08036h		;4452   ; b2E:8036: Pasa poco a poco
	call pr_llama17		;4456   ; Llama a la rutina IX de la pagina 0x17
	ld ix,08018h		;4459   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;445d   ; Llama a la rutina IX de la pagina 0x17
	ld a,01eh		;4460
	call pr_espera		;4462   ; Espera A cuadros
	ret			;4465
pr_llama17:		; Llama a la rutina IX de la pagina 0x17
	push ix		;4466
	exx			;4468
	pop hl			;4469
	ld de,00017h		;446a
	exx			;446d
	jp 0c000h		;446e   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
pr_llama0:		; Llama a la rutina IX del banco 0
	push ix		;4471
	exx			;4473
	pop hl			;4474
	ld de,0001fh		;4475
	exx			;4478
	jp 0c000h		;4479   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
pr_marco:		; Pinta el marco y los retratos con todo apagado
	ld ix,08018h		;447c   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;4480   ; Llama a la rutina IX de la pagina 0x17
	ld a,004h		;4483
	ld (0d6ach),a		;4485   ; columna, en bytes
	ld a,084h		;4488
	ld (0d6adh),a		;448a   ; la linea; y en el byte siguiente, la pagina
	xor a			;448d
	ld ix,0c018h		;448e
	call pr_llama0		;4492   ; Llama a la rutina IX del banco 0
	ld ix,0401fh		;4495   ; b00:401F: Pinta los ocho retratos y sus barras
	call pr_llama0		;4499   ; Llama a la rutina IX del banco 0
	ret			;449c
opciones:		; La pantalla del principio: idioma, sonido y ver o no el titulo
	ld ix,04016h		;449d   ; b00:4016: Abre el pergamino en la pagina que se ve
	call pr_llama0		;44a1   ; Llama a la rutina IX del banco 0
	ld b,002h		;44a4   ; 2 veces
	ld a,(0d202h)		;44a6   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	rrca			;44a9
	and 007h		;44aa
	ld c,a			;44ac   ; 0xD202: 1, japones; 2, con sonido; 3, ver el titulo
	ld hl,0458ah		;44ad   ; «Japonés / (JAPANESE)»
	ld e,00eh		;44b0   ; las tres parejas
	call dos_opciones		;44b2   ; Las dos opciones de una linea
	srl c		;44b5
L_44B7:
	ld e,007h		;44b7
	call dos_opciones		;44b9   ; el color de las elegidas
	srl c		;44bc
	djnz L_44B7		;44be   ; otra vuelta
	ld a,00eh		;44c0   ; blanco
	ld (0d6b2h),a		;44c2   ; el color del texto
	call 0c003h		;44c5   ; Escribe el texto cuyo numero hay en
	ld a,(0d202h)		;44c8   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	rrca			;44cb
	and 007h		;44cc
	ld e,a			;44ce
	ld d,000h		;44cf
	ld hl,0458ah		;44d1   ; «Japonés / (JAPANESE)»
L_44D4:
	push de			;44d4
	push hl			;44d5
	ld ix,0402bh		;44d6   ; las teclas
	call pr_llama0		;44da   ; Llama a la rutina IX del banco 0
	pop hl			;44dd   ; arriba?
	ld a,(0d475h)		;44de   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	pop de			;44e1
	bit 0,a		;44e2
	jr z,L_4500		;44e4   ; a: abajo
	ld a,007h		;44e6   ; la linea de antes; antes de la primera, la tercera
	call escribe_pareja		;44e8   ; Vuelve a escribir la linea, con el color de la elegida
	rlc e		;44eb
	dec hl			;44ed
	dec hl			;44ee
	dec d			;44ef
	jp p,L_4547		;44f0
	ld d,002h		;44f3
	rrc e		;44f5
	rrc e		;44f7
	rrc e		;44f9
	ld hl,0458eh		;44fb   ; «Ver la pantalla del título»
	jr L_4547		;44fe
L_4500:
	bit 2,a		;4500   ; abajo?
	jr z,L_4520		;4502   ; a: a los lados: cambia la opcion
	ld a,007h		;4504
	call escribe_pareja		;4506   ; Vuelve a escribir la linea, con el color de la elegida
	rrc e		;4509
	inc hl			;450b
	inc hl			;450c
	inc d			;450d
	ld a,d			;450e
	cp 003h		;450f
	jr c,L_4547		;4511
	ld d,000h		;4513
	rlc e		;4515
	rlc e		;4517
	rlc e		;4519
	ld hl,0458ah		;451b   ; «Japonés / (JAPANESE)»
	jr L_4547		;451e
L_4520:
	and 00ah		;4520   ; a los lados: cambia la opcion
	jr z,L_452A		;4522   ; a: el espacio
	ld a,e			;4524
	xor 001h		;4525
	ld e,a			;4527
	jr L_4547		;4528
L_452A:
	ld a,(0d475h)		;452a   ; el espacio
	and 010h		;452d   ; el disparo
	jr z,L_44D4		;452f   ; otra vuelta
	ld a,d			;4531
L_4532:
	or a			;4532   ; las tres opciones, a su sitio
	jr z,L_453A		;4533
	dec a			;4535
	rlc e		;4536
	jr L_4532		;4538   ; a: las tres opciones, a su sitio
L_453A:
	rlc e		;453a
	ld a,(0d202h)		;453c   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	and 001h		;453f   ; inmortal?
	or e			;4541
	ld (0d202h),a		;4542   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	jr L_454E		;4545
L_4547:
	ld a,00eh		;4547
	call escribe_pareja		;4549   ; Vuelve a escribir la linea, con el color de la elegida
	jr L_44D4		;454c   ; otra vuelta
L_454E:
	ld hl,0d202h		;454e   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	bit 2,(hl)		;4551   ; con sonido?
	jr nz,L_455A		;4553   ; sin sonido
	ld a,001h		;4555
	ld (0d203h),a		;4557   ; 1: sin sonido
L_455A:
	xor a			;455a
	exx			;455b
	push hl			;455c
	push de			;455d
	ld de,00017h		;455e
	ld hl,08036h		;4561   ; b2E:8036: Pasa poco a poco
	exx			;4564
	call 0c000h		;4565   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;4568
	pop de			;4569
	pop hl			;456a
	exx			;456b
	ld a,01eh		;456c
	call pr_espera		;456e   ; Espera A cuadros
	ld ix,08018h		;4571   ; b2E:8018: Borra la pagina que se pinta
	call pr_llama17		;4575   ; Llama a la rutina IX de la pagina 0x17
	ld a,(0faf6h)		;4578   ; la pagina en la que se pinta
	xor 003h		;457b   ; 1 por 2, y al reves
	ld (0faf6h),a		;457d   ; la pagina en la que se pinta
	ld hl,0d28fh		;4580   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(hl)			;4583
	xor 002h		;4584
	or 001h		;4586
	ld (hl),a			;4588
	ret			;4589

; ----------------------------------------------------------------------
; DATOS textos_opciones: Las tres parejas de opciones y «Hit space»
;   0x458a..0x4591  (7 bytes)
DATA_textos_opciones:
	defb 0aah,0abh,0ach,0adh,0aeh,0afh,0b0h	; 458a

; ======================================================================
; CODIGO 0x4591..0x45c1  (48 bytes)
; ======================================================================


escribe_pareja:		; Vuelve a escribir la linea, con el color de la elegida
	push de			;4591
	push hl			;4592
	ld c,e			;4593
	ld e,a			;4594
	call dos_opciones		;4595   ; Las dos opciones de una linea
	push bc			;4598
	ld ix,0402eh		;4599   ; b00:402E: Espera a que se suelten las teclas
	call pr_llama0		;459d   ; Llama a la rutina IX del banco 0
	pop bc			;45a0   ; y los deja como estaban
	pop hl			;45a1
	pop de			;45a2
	ret			;45a3
dos_opciones:		; Las dos opciones de una linea: la elegida, en color E
	push bc			;45a4
	ld d,000h		;45a5
	ld a,c			;45a7
	and 001h		;45a8   ; bit 0: la primera; si no, la segunda
	jr z,L_45AF		;45aa
	ld d,e			;45ac
	ld e,000h		;45ad
L_45AF:
	ld a,d			;45af
	ld (0d6b2h),a		;45b0   ; el color del texto
	push de			;45b3
	call 0c003h		;45b4   ; Escribe el texto cuyo numero hay en
	pop de			;45b7
	ld a,e			;45b8
	ld (0d6b2h),a		;45b9   ; el color del texto
	call 0c003h		;45bc   ; Escribe el texto cuyo numero hay en
	pop bc			;45bf
	ret			;45c0

; ----------------------------------------------------------------------
; DATOS tabla_salas: Donde esta cada sala, de la 1 a la 0x56; la 0 no existe
;   0x45c1..0x466f  (174 bytes)
DATA_tabla_salas:
	defw 00000h,0466fh,04679h,04683h,0468dh,04697h,046a1h,046abh	; 45c1
	defw 046b5h,046bfh,046c9h,046d3h,046ddh,046e7h,046f1h,046fbh	; 45d1
	defw 04705h,0470fh,04719h,04723h,0472dh,04737h,04741h,0474bh	; 45e1
	defw 04755h,0475fh,04769h,04773h,0477dh,04787h,04791h,0479bh	; 45f1
	defw 047a5h,047afh,047b9h,047c3h,047cdh,047d7h,047e1h,047ebh	; 4601
	defw 047f5h,047ffh,04809h,04813h,0481dh,04827h,04831h,0483bh	; 4611
	defw 04845h,0484fh,04859h,04863h,0486dh,04877h,04881h,0488bh	; 4621
	defw 04895h,0489fh,048a9h,048b3h,048bdh,048c7h,048d1h,048dbh	; 4631
	defw 048e5h,048efh,048f9h,04903h,0490dh,04917h,04921h,0492bh	; 4641
	defw 04935h,0493fh,04949h,04953h,0495dh,04967h,04971h,0497bh	; 4651
	defw 04985h,0498fh,04999h,049a3h,049adh,049b7h,049c1h	; 4661

; ----------------------------------------------------------------------
; DATOS sala_01: Sala 0x01: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x466f..0x4679  (10 bytes)
DATA_sala_01:
	defb 050h	; 466f
	defw 049cbh,08526h,08707h,08706h	; 4670  -> DATA_decorado_01 0x8526 0x8707 0x8706
	defb 000h	; 4678

; ----------------------------------------------------------------------
; DATOS sala_02: Sala 0x02: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4679..0x4683  (10 bytes)
DATA_sala_02:
	defb 050h	; 4679
	defw 04a23h,08529h,08730h,08706h	; 467a  -> DATA_decorado_02 0x8529 0x8730 0x8706
	defb 000h	; 4682

; ----------------------------------------------------------------------
; DATOS sala_03: Sala 0x03: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4683..0x468d  (10 bytes)
DATA_sala_03:
	defb 03ch	; 4683
	defw 04a6fh,0852ch,08745h,08706h	; 4684  -> DATA_decorado_03 0x852c 0x8745 0x8706
	defb 000h	; 468c

; ----------------------------------------------------------------------
; DATOS sala_04: Sala 0x04: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x468d..0x4697  (10 bytes)
DATA_sala_04:
	defb 030h	; 468d
	defw 04aach,0852dh,08755h,08706h	; 468e  -> DATA_decorado_04 0x852d 0x8755 0x8706
	defb 003h	; 4696

; ----------------------------------------------------------------------
; DATOS sala_05: Sala 0x05: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4697..0x46a1  (10 bytes)
DATA_sala_05:
	defb 034h	; 4697
	defw 04aech,0852eh,08765h,08706h	; 4698  -> DATA_decorado_05 0x852e 0x8765 0x8706
	defb 003h	; 46a0

; ----------------------------------------------------------------------
; DATOS sala_06: Sala 0x06: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46a1..0x46ab  (10 bytes)
DATA_sala_06:
	defb 03ch	; 46a1
	defw 04b35h,0852fh,08784h,08706h	; 46a2  -> DATA_decorado_06 0x852f 0x8784 0x8706
	defb 003h	; 46aa

; ----------------------------------------------------------------------
; DATOS sala_07: Sala 0x07: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46ab..0x46b5  (10 bytes)
DATA_sala_07:
	defb 03ch	; 46ab
	defw 04b90h,08534h,08799h,08706h	; 46ac  -> DATA_decorado_07 0x8534 0x8799 0x8706
	defb 003h	; 46b4

; ----------------------------------------------------------------------
; DATOS sala_08: Sala 0x08: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46b5..0x46bf  (10 bytes)
DATA_sala_08:
	defb 014h	; 46b5
	defw 04c03h,08535h,087aeh,08706h	; 46b6  -> DATA_decorado_08 0x8535 0x87ae 0x8706
	defb 002h	; 46be

; ----------------------------------------------------------------------
; DATOS sala_09: Sala 0x09: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46bf..0x46c9  (10 bytes)
DATA_sala_09:
	defb 075h	; 46bf
	defw 04c25h,08536h,087b9h,08706h	; 46c0  -> DATA_decorado_09 0x8536 0x87b9 0x8706
	defb 003h	; 46c8

; ----------------------------------------------------------------------
; DATOS sala_0A: Sala 0x0A: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46c9..0x46d3  (10 bytes)
DATA_sala_0A:
	defb 014h	; 46c9
	defw 04d0ah,08539h,087d3h,08706h	; 46ca  -> DATA_decorado_0A 0x8539 0x87d3 0x8706
	defb 000h	; 46d2

; ----------------------------------------------------------------------
; DATOS sala_0B: Sala 0x0B: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46d3..0x46dd  (10 bytes)
DATA_sala_0B:
	defb 028h	; 46d3
	defw 04d38h,0853ah,087d9h,08706h	; 46d4  -> DATA_decorado_0B 0x853a 0x87d9 0x8706
	defb 003h	; 46dc

; ----------------------------------------------------------------------
; DATOS sala_0C: Sala 0x0C: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46dd..0x46e7  (10 bytes)
DATA_sala_0C:
	defb 05ch	; 46dd
	defw 04d90h,0853bh,087dfh,08706h	; 46de  -> DATA_decorado_0C 0x853b 0x87df 0x8706
	defb 003h	; 46e6

; ----------------------------------------------------------------------
; DATOS sala_0D: Sala 0x0D: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46e7..0x46f1  (10 bytes)
DATA_sala_0D:
	defb 04ch	; 46e7
	defw 04e2ah,0853ch,087f4h,08706h	; 46e8  -> DATA_decorado_0D 0x853c 0x87f4 0x8706
	defb 003h	; 46f0

; ----------------------------------------------------------------------
; DATOS sala_0E: Sala 0x0E: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46f1..0x46fb  (10 bytes)
DATA_sala_0E:
	defb 058h	; 46f1
	defw 04ef1h,0853dh,08804h,08706h	; 46f2  -> DATA_decorado_0E 0x853d 0x8804 0x8706
	defb 003h	; 46fa

; ----------------------------------------------------------------------
; DATOS sala_0F: Sala 0x0F: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x46fb..0x4705  (10 bytes)
DATA_sala_0F:
	defb 03ch	; 46fb
	defw 04f91h,0853eh,0880fh,08706h	; 46fc  -> DATA_decorado_0F 0x853e 0x880f 0x8706
	defb 003h	; 4704

; ----------------------------------------------------------------------
; DATOS sala_10: Sala 0x10: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4705..0x470f  (10 bytes)
DATA_sala_10:
	defb 054h	; 4705
	defw 0505bh,0853fh,0881ah,08706h	; 4706  -> DATA_decorado_10 0x853f 0x881a 0x8706
	defb 003h	; 470e

; ----------------------------------------------------------------------
; DATOS sala_11: Sala 0x11: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x470f..0x4719  (10 bytes)
DATA_sala_11:
	defb 028h	; 470f
	defw 0511fh,08542h,0882ah,08706h	; 4710  -> DATA_decorado_11 0x8542 0x882a 0x8706
	defb 003h	; 4718

; ----------------------------------------------------------------------
; DATOS sala_12: Sala 0x12: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4719..0x4723  (10 bytes)
DATA_sala_12:
	defb 054h	; 4719
	defw 05120h,08543h,0882bh,08706h	; 471a  -> DATA_decorado_12 0x8543 0x882b 0x8706
	defb 000h	; 4722

; ----------------------------------------------------------------------
; DATOS sala_13: Sala 0x13: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4723..0x472d  (10 bytes)
DATA_sala_13:
	defb 034h	; 4723
	defw 051e1h,08544h,08836h,08706h	; 4724  -> DATA_decorado_13 0x8544 0x8836 0x8706
	defb 001h	; 472c

; ----------------------------------------------------------------------
; DATOS sala_14: Sala 0x14: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x472d..0x4737  (10 bytes)
DATA_sala_14:
	defb 048h	; 472d
	defw 05260h,08545h,08846h,08706h	; 472e  -> DATA_decorado_14 0x8545 0x8846 0x8706
	defb 002h	; 4736

; ----------------------------------------------------------------------
; DATOS sala_15: Sala 0x15: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4737..0x4741  (10 bytes)
DATA_sala_15:
	defb 040h	; 4737
	defw 052f7h,08546h,08851h,08706h	; 4738  -> DATA_decorado_15 0x8546 0x8851 0x8706
	defb 002h	; 4740

; ----------------------------------------------------------------------
; DATOS sala_16: Sala 0x16: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4741..0x474b  (10 bytes)
DATA_sala_16:
	defb 018h	; 4741
	defw 0536dh,08547h,08861h,08706h	; 4742  -> DATA_decorado_16 0x8547 0x8861 0x8706
	defb 001h	; 474a

; ----------------------------------------------------------------------
; DATOS sala_17: Sala 0x17: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x474b..0x4755  (10 bytes)
DATA_sala_17:
	defb 038h	; 474b
	defw 053b9h,08548h,08871h,08706h	; 474c  -> DATA_decorado_17 0x8548 0x8871 0x8706
	defb 003h	; 4754

; ----------------------------------------------------------------------
; DATOS sala_18: Sala 0x18: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4755..0x475f  (10 bytes)
DATA_sala_18:
	defb 03ch	; 4755
	defw 0544dh,08549h,08881h,08706h	; 4756  -> DATA_decorado_18 0x8549 0x8881 0x8706
	defb 003h	; 475e

; ----------------------------------------------------------------------
; DATOS sala_19: Sala 0x19: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x475f..0x4769  (10 bytes)
DATA_sala_19:
	defb 018h	; 475f
	defw 054b7h,0854ch,0888ch,08706h	; 4760  -> DATA_decorado_19 0x854c 0x888c 0x8706
	defb 000h	; 4768

; ----------------------------------------------------------------------
; DATOS sala_1A: Sala 0x1A: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4769..0x4773  (10 bytes)
DATA_sala_1A:
	defb 014h	; 4769
	defw 054fdh,0854dh,08892h,08706h	; 476a  -> DATA_decorado_1A 0x854d 0x8892 0x8706
	defb 000h	; 4772

; ----------------------------------------------------------------------
; DATOS sala_1B: Sala 0x1B: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4773..0x477d  (10 bytes)
DATA_sala_1B:
	defb 030h	; 4773
	defw 05516h,0854eh,0889dh,08706h	; 4774  -> DATA_decorado_1B 0x854e 0x889d 0x8706
	defb 001h	; 477c

; ----------------------------------------------------------------------
; DATOS sala_1C: Sala 0x1C: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x477d..0x4787  (10 bytes)
DATA_sala_1C:
	defb 014h	; 477d
	defw 05547h,0854fh,088adh,08706h	; 477e  -> DATA_decorado_1C 0x854f 0x88ad 0x8706
	defb 000h	; 4786

; ----------------------------------------------------------------------
; DATOS sala_1D: Sala 0x1D: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4787..0x4791  (10 bytes)
DATA_sala_1D:
	defb 024h	; 4787
	defw 05566h,08550h,088bdh,08706h	; 4788  -> DATA_decorado_1D 0x8550 0x88bd 0x8706
	defb 001h	; 4790

; ----------------------------------------------------------------------
; DATOS sala_1E: Sala 0x1E: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4791..0x479b  (10 bytes)
DATA_sala_1E:
	defb 070h	; 4791
	defw 05591h,08551h,088cdh,08706h	; 4792  -> DATA_decorado_1E 0x8551 0x88cd 0x8706
	defb 000h	; 479a

; ----------------------------------------------------------------------
; DATOS sala_1F: Sala 0x1F: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x479b..0x47a5  (10 bytes)
DATA_sala_1F:
	defb 034h	; 479b
	defw 055f2h,08552h,088ddh,08706h	; 479c  -> DATA_decorado_1F 0x8552 0x88dd 0x8706
	defb 001h	; 47a4

; ----------------------------------------------------------------------
; DATOS sala_20: Sala 0x20: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47a5..0x47af  (10 bytes)
DATA_sala_20:
	defb 014h	; 47a5
	defw 0562fh,08553h,088fch,08706h	; 47a6  -> DATA_decorado_20 0x8553 0x88fc 0x8706
	defb 000h	; 47ae

; ----------------------------------------------------------------------
; DATOS sala_21: Sala 0x21: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47af..0x47b9  (10 bytes)
DATA_sala_21:
	defb 014h	; 47af
	defw 05648h,08554h,08907h,08706h	; 47b0  -> DATA_decorado_21 0x8554 0x8907 0x8706
	defb 000h	; 47b8

; ----------------------------------------------------------------------
; DATOS sala_22: Sala 0x22: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47b9..0x47c3  (10 bytes)
DATA_sala_22:
	defb 014h	; 47b9
	defw 05661h,08555h,08912h,08706h	; 47ba  -> DATA_decorado_22 0x8555 0x8912 0x8706
	defb 000h	; 47c2

; ----------------------------------------------------------------------
; DATOS sala_23: Sala 0x23: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47c3..0x47cd  (10 bytes)
DATA_sala_23:
	defb 01ch	; 47c3
	defw 0567ah,08556h,0891dh,08706h	; 47c4  -> DATA_decorado_23 0x8556 0x891d 0x8706
	defb 000h	; 47cc

; ----------------------------------------------------------------------
; DATOS sala_24: Sala 0x24: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47cd..0x47d7  (10 bytes)
DATA_sala_24:
	defb 030h	; 47cd
	defw 0569ch,08557h,08932h,08706h	; 47ce  -> DATA_decorado_24 0x8557 0x8932 0x8706
	defb 001h	; 47d6

; ----------------------------------------------------------------------
; DATOS sala_25: Sala 0x25: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47d7..0x47e1  (10 bytes)
DATA_sala_25:
	defb 014h	; 47d7
	defw 056cah,08558h,0893dh,08706h	; 47d8  -> DATA_decorado_25 0x8558 0x893d 0x8706
	defb 001h	; 47e0

; ----------------------------------------------------------------------
; DATOS sala_26: Sala 0x26: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47e1..0x47eb  (10 bytes)
DATA_sala_26:
	defb 028h	; 47e1
	defw 0571ch,08559h,0893eh,08706h	; 47e2  -> DATA_decorado_26 0x8559 0x893e 0x8706
	defb 003h	; 47ea

; ----------------------------------------------------------------------
; DATOS sala_27: Sala 0x27: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47eb..0x47f5  (10 bytes)
DATA_sala_27:
	defb 024h	; 47eb
	defw 0576eh,0855ah,08944h,08706h	; 47ec  -> DATA_decorado_27 0x855a 0x8944 0x8706
	defb 001h	; 47f4

; ----------------------------------------------------------------------
; DATOS sala_28: Sala 0x28: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47f5..0x47ff  (10 bytes)
DATA_sala_28:
	defb 044h	; 47f5
	defw 057c3h,08563h,0894fh,08706h	; 47f6  -> DATA_decorado_28 0x8563 0x894f 0x8706
	defb 000h	; 47fe

; ----------------------------------------------------------------------
; DATOS sala_29: Sala 0x29: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x47ff..0x4809  (10 bytes)
DATA_sala_29:
	defb 018h	; 47ff
	defw 0586fh,08564h,08950h,08706h	; 4800  -> DATA_decorado_29 0x8564 0x8950 0x8706
	defb 000h	; 4808

; ----------------------------------------------------------------------
; DATOS sala_2A: Sala 0x2A: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4809..0x4813  (10 bytes)
DATA_sala_2A:
	defb 014h	; 4809
	defw 0588eh,08565h,08960h,08706h	; 480a  -> DATA_decorado_2A 0x8565 0x8960 0x8706
	defb 001h	; 4812

; ----------------------------------------------------------------------
; DATOS sala_2B: Sala 0x2B: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4813..0x481d  (10 bytes)
DATA_sala_2B:
	defb 034h	; 4813
	defw 058a7h,08566h,08970h,08706h	; 4814  -> DATA_decorado_2B 0x8566 0x8970 0x8706
	defb 000h	; 481c

; ----------------------------------------------------------------------
; DATOS sala_2C: Sala 0x2C: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x481d..0x4827  (10 bytes)
DATA_sala_2C:
	defb 020h	; 481d
	defw 058dbh,08567h,08980h,08706h	; 481e  -> DATA_decorado_2C 0x8567 0x8980 0x8706
	defb 001h	; 4826

; ----------------------------------------------------------------------
; DATOS sala_2D: Sala 0x2D: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4827..0x4831  (10 bytes)
DATA_sala_2D:
	defb 014h	; 4827
	defw 058fdh,08568h,08990h,08706h	; 4828  -> DATA_decorado_2D 0x8568 0x8990 0x8706
	defb 001h	; 4830

; ----------------------------------------------------------------------
; DATOS sala_2E: Sala 0x2E: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4831..0x483b  (10 bytes)
DATA_sala_2E:
	defb 018h	; 4831
	defw 05916h,08569h,089a0h,08706h	; 4832  -> DATA_decorado_2E 0x8569 0x89a0 0x8706
	defb 000h	; 483a

; ----------------------------------------------------------------------
; DATOS sala_2F: Sala 0x2F: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x483b..0x4845  (10 bytes)
DATA_sala_2F:
	defb 040h	; 483b
	defw 05932h,0856ah,089abh,08706h	; 483c  -> DATA_decorado_2F 0x856a 0x89ab 0x8706
	defb 000h	; 4844

; ----------------------------------------------------------------------
; DATOS sala_30: Sala 0x30: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4845..0x484f  (10 bytes)
DATA_sala_30:
	defb 020h	; 4845
	defw 05975h,0856bh,089c5h,08706h	; 4846  -> DATA_decorado_30 0x856b 0x89c5 0x8706
	defb 001h	; 484e

; ----------------------------------------------------------------------
; DATOS sala_31: Sala 0x31: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x484f..0x4859  (10 bytes)
DATA_sala_31:
	defb 020h	; 484f
	defw 05994h,0856ch,089d0h,08706h	; 4850  -> DATA_decorado_31 0x856c 0x89d0 0x8706
	defb 001h	; 4858

; ----------------------------------------------------------------------
; DATOS sala_32: Sala 0x32: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4859..0x4863  (10 bytes)
DATA_sala_32:
	defb 020h	; 4859
	defw 059b3h,0856dh,089dbh,08706h	; 485a  -> DATA_decorado_32 0x856d 0x89db 0x8706
	defb 001h	; 4862

; ----------------------------------------------------------------------
; DATOS sala_33: Sala 0x33: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4863..0x486d  (10 bytes)
DATA_sala_33:
	defb 024h	; 4863
	defw 059d8h,0856eh,089ebh,08706h	; 4864  -> DATA_decorado_33 0x856e 0x89eb 0x8706
	defb 003h	; 486c

; ----------------------------------------------------------------------
; DATOS sala_34: Sala 0x34: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x486d..0x4877  (10 bytes)
DATA_sala_34:
	defb 01ch	; 486d
	defw 05a0fh,0856fh,089f6h,08706h	; 486e  -> DATA_decorado_34 0x856f 0x89f6 0x8706
	defb 000h	; 4876

; ----------------------------------------------------------------------
; DATOS sala_35: Sala 0x35: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4877..0x4881  (10 bytes)
DATA_sala_35:
	defb 028h	; 4877
	defw 05a40h,08570h,08a06h,08706h	; 4878  -> DATA_decorado_35 0x8570 0x8a06 0x8706
	defb 002h	; 4880

; ----------------------------------------------------------------------
; DATOS sala_36: Sala 0x36: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4881..0x488b  (10 bytes)
DATA_sala_36:
	defb 060h	; 4881
	defw 05a83h,08571h,08a11h,08706h	; 4882  -> DATA_decorado_36 0x8571 0x8a11 0x8706
	defb 002h	; 488a

; ----------------------------------------------------------------------
; DATOS sala_37: Sala 0x37: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x488b..0x4895  (10 bytes)
DATA_sala_37:
	defb 078h	; 488b
	defw 05ad8h,08574h,08a1ch,08706h	; 488c  -> DATA_decorado_37 0x8574 0x8a1c 0x8706
	defb 000h	; 4894

; ----------------------------------------------------------------------
; DATOS sala_38: Sala 0x38: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4895..0x489f  (10 bytes)
DATA_sala_38:
	defb 078h	; 4895
	defw 05c41h,08577h,08a6dh,08706h	; 4896  -> DATA_decorado_38 0x8577 0x8a6d 0x8706
	defb 000h	; 489e

; ----------------------------------------------------------------------
; DATOS sala_39: Sala 0x39: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x489f..0x48a9  (10 bytes)
DATA_sala_39:
	defb 078h	; 489f
	defw 05daah,0857ch,08b04h,08706h	; 48a0  -> DATA_decorado_39 0x857c 0x8b04 0x8706
	defb 000h	; 48a8

; ----------------------------------------------------------------------
; DATOS sala_3A: Sala 0x3A: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48a9..0x48b3  (10 bytes)
DATA_sala_3A:
	defb 078h	; 48a9
	defw 05f13h,08581h,08b9bh,08706h	; 48aa  -> DATA_decorado_3A 0x8581 0x8b9b 0x8706
	defb 000h	; 48b2

; ----------------------------------------------------------------------
; DATOS sala_3B: Sala 0x3B: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48b3..0x48bd  (10 bytes)
DATA_sala_3B:
	defb 078h	; 48b3
	defw 0607ch,08584h,08c32h,08706h	; 48b4
	defb 000h	; 48bc

; ----------------------------------------------------------------------
; DATOS sala_3C: Sala 0x3C: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48bd..0x48c7  (10 bytes)
DATA_sala_3C:
	defb 078h	; 48bd
	defw 061e5h,0858dh,08cc9h,08706h	; 48be
	defb 000h	; 48c6

; ----------------------------------------------------------------------
; DATOS sala_3D: Sala 0x3D: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48c7..0x48d1  (10 bytes)
DATA_sala_3D:
	defb 078h	; 48c7
	defw 0634eh,08598h,08d60h,08706h	; 48c8
	defb 000h	; 48d0

; ----------------------------------------------------------------------
; DATOS sala_3E: Sala 0x3E: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48d1..0x48db  (10 bytes)
DATA_sala_3E:
	defb 078h	; 48d1
	defw 064b7h,085a1h,08df7h,08706h	; 48d2
	defb 000h	; 48da

; ----------------------------------------------------------------------
; DATOS sala_3F: Sala 0x3F: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48db..0x48e5  (10 bytes)
DATA_sala_3F:
	defb 078h	; 48db
	defw 06620h,085ach,08e8eh,08706h	; 48dc
	defb 000h	; 48e4

; ----------------------------------------------------------------------
; DATOS sala_40: Sala 0x40: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48e5..0x48ef  (10 bytes)
DATA_sala_40:
	defb 078h	; 48e5
	defw 06789h,085b3h,08f25h,08706h	; 48e6
	defb 000h	; 48ee

; ----------------------------------------------------------------------
; DATOS sala_41: Sala 0x41: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48ef..0x48f9  (10 bytes)
DATA_sala_41:
	defb 078h	; 48ef
	defw 068f2h,085bch,08fbch,08706h	; 48f0
	defb 000h	; 48f8

; ----------------------------------------------------------------------
; DATOS sala_42: Sala 0x42: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x48f9..0x4903  (10 bytes)
DATA_sala_42:
	defb 078h	; 48f9
	defw 06a5bh,085cbh,09053h,08706h	; 48fa
	defb 000h	; 4902

; ----------------------------------------------------------------------
; DATOS sala_43: Sala 0x43: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4903..0x490d  (10 bytes)
DATA_sala_43:
	defb 078h	; 4903
	defw 06bc4h,085e4h,090eah,08706h	; 4904
	defb 000h	; 490c

; ----------------------------------------------------------------------
; DATOS sala_44: Sala 0x44: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x490d..0x4917  (10 bytes)
DATA_sala_44:
	defb 078h	; 490d
	defw 06d2dh,085fdh,09181h,08706h	; 490e
	defb 000h	; 4916

; ----------------------------------------------------------------------
; DATOS sala_45: Sala 0x45: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4917..0x4921  (10 bytes)
DATA_sala_45:
	defb 078h	; 4917
	defw 06e96h,08608h,09218h,08706h	; 4918
	defb 000h	; 4920

; ----------------------------------------------------------------------
; DATOS sala_46: Sala 0x46: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4921..0x492b  (10 bytes)
DATA_sala_46:
	defb 078h	; 4921
	defw 06fffh,08609h,09269h,08706h	; 4922
	defb 001h	; 492a

; ----------------------------------------------------------------------
; DATOS sala_47: Sala 0x47: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x492b..0x4935  (10 bytes)
DATA_sala_47:
	defb 078h	; 492b
	defw 07168h,08614h,092b5h,08706h	; 492c
	defb 001h	; 4934

; ----------------------------------------------------------------------
; DATOS sala_48: Sala 0x48: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4935..0x493f  (10 bytes)
DATA_sala_48:
	defb 078h	; 4935
	defw 072d1h,08627h,0934ch,08706h	; 4936
	defb 001h	; 493e

; ----------------------------------------------------------------------
; DATOS sala_49: Sala 0x49: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x493f..0x4949  (10 bytes)
DATA_sala_49:
	defb 078h	; 493f
	defw 0743ah,0863ch,093e3h,08706h	; 4940
	defb 001h	; 4948

; ----------------------------------------------------------------------
; DATOS sala_4A: Sala 0x4A: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4949..0x4953  (10 bytes)
DATA_sala_4A:
	defb 078h	; 4949
	defw 075a3h,0864fh,0947ah,08706h	; 494a
	defb 001h	; 4952

; ----------------------------------------------------------------------
; DATOS sala_4B: Sala 0x4B: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4953..0x495d  (10 bytes)
DATA_sala_4B:
	defb 078h	; 4953
	defw 0770ch,08660h,09511h,08706h	; 4954
	defb 001h	; 495c

; ----------------------------------------------------------------------
; DATOS sala_4C: Sala 0x4C: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x495d..0x4967  (10 bytes)
DATA_sala_4C:
	defb 078h	; 495d
	defw 07875h,0866fh,095a8h,08706h	; 495e
	defb 001h	; 4966

; ----------------------------------------------------------------------
; DATOS sala_4D: Sala 0x4D: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4967..0x4971  (10 bytes)
DATA_sala_4D:
	defb 078h	; 4967
	defw 079deh,0867ch,0963fh,08706h	; 4968
	defb 001h	; 4970

; ----------------------------------------------------------------------
; DATOS sala_4E: Sala 0x4E: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4971..0x497b  (10 bytes)
DATA_sala_4E:
	defb 078h	; 4971
	defw 07b47h,0868bh,096d1h,08706h	; 4972
	defb 001h	; 497a

; ----------------------------------------------------------------------
; DATOS sala_4F: Sala 0x4F: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x497b..0x4985  (10 bytes)
DATA_sala_4F:
	defb 078h	; 497b
	defw 07cb0h,0869ch,09768h,08706h	; 497c
	defb 001h	; 4984

; ----------------------------------------------------------------------
; DATOS sala_50: Sala 0x50: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4985..0x498f  (10 bytes)
DATA_sala_50:
	defb 078h	; 4985
	defw 07e19h,086b3h,097ffh,08706h	; 4986
	defb 001h	; 498e

; ----------------------------------------------------------------------
; DATOS sala_51: Sala 0x51: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x498f..0x4999  (10 bytes)
DATA_sala_51:
	defb 078h	; 498f
	defw 07f82h,086c6h,09891h,08706h	; 4990
	defb 001h	; 4998

; ----------------------------------------------------------------------
; DATOS sala_52: Sala 0x52: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x4999..0x49a3  (10 bytes)
DATA_sala_52:
	defb 078h	; 4999
	defw 080ebh,086d7h,09928h,08706h	; 499a
	defb 001h	; 49a2

; ----------------------------------------------------------------------
; DATOS sala_53: Sala 0x53: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x49a3..0x49ad  (10 bytes)
DATA_sala_53:
	defb 078h	; 49a3
	defw 08254h,086e6h,099bfh,08706h	; 49a4
	defb 001h	; 49ac

; ----------------------------------------------------------------------
; DATOS sala_54: Sala 0x54: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x49ad..0x49b7  (10 bytes)
DATA_sala_54:
	defb 078h	; 49ad
	defw 083bdh,086f7h,09a56h,08706h	; 49ae
	defb 001h	; 49b6

; ----------------------------------------------------------------------
; DATOS sala_55: Sala 0x55: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x49b7..0x49c1  (10 bytes)
DATA_sala_55:
	defb 026h	; 49b7
	defw 049cbh,08526h,08707h,08706h	; 49b8  -> DATA_decorado_01 0x8526 0x8707 0x8706
	defb 003h	; 49c0

; ----------------------------------------------------------------------
; DATOS sala_56: Sala 0x56: ancho, decorado, simas, puertas, la ultima lista y
;   la brujula
;   0x49c1..0x49cb  (10 bytes)
DATA_sala_56:
	defb 026h	; 49c1
	defw 04a23h,08529h,08730h,08706h	; 49c2  -> DATA_decorado_02 0x8529 0x8730 0x8706
	defb 003h	; 49ca

; ----------------------------------------------------------------------
; DATOS decorado_01: Decorado de la sala 0x01: columna y lista de piezas
;   0x49cb..0x4a23  (88 bytes)
DATA_decorado_01:
	defb 000h,0a9h,09ah	; 49cb
	defb 004h,0b0h,09ah	; 49ce
	defb 004h,062h,09ch	; 49d1
	defb 008h,0b9h,09ah	; 49d4
	defb 00ch,0beh,09ah	; 49d7
	defb 00ch,0ech,09ah	; 49da
	defb 010h,032h,09bh	; 49dd
	defb 010h,0e5h,09bh	; 49e0
	defb 014h,0c8h,09ah	; 49e3
	defb 014h,0e2h,09bh	; 49e6
	defb 018h,0b9h,09ah	; 49e9
	defb 01ch,0b0h,09ah	; 49ec
	defb 01ch,062h,09ch	; 49ef
	defb 020h,0b9h,09ah	; 49f2
	defb 024h,0beh,09ah	; 49f5
	defb 028h,0c3h,09ah	; 49f8
	defb 02ch,0c8h,09ah	; 49fb
	defb 030h,0b9h,09ah	; 49fe
	defb 034h,0b0h,09ah	; 4a01
	defb 034h,062h,09ch	; 4a04
	defb 038h,0b9h,09ah	; 4a07
	defb 03ch,0beh,09ah	; 4a0a
	defb 040h,0c3h,09ah	; 4a0d
	defb 044h,0c8h,09ah	; 4a10
	defb 048h,0b9h,09ah	; 4a13
	defb 048h,0c4h,09bh	; 4a16
	defb 048h,062h,09ch	; 4a19
	defb 04ch,0beh,09ah	; 4a1c
	defb 04fh,0d9h,09bh	; 4a1f
	defb 0ffh	; 4a22

; ----------------------------------------------------------------------
; DATOS decorado_02: Decorado de la sala 0x02: columna y lista de piezas
;   0x4a23..0x4a6f  (76 bytes)
DATA_decorado_02:
	defb 000h,0a9h,09ah	; 4a23
	defb 000h,062h,09ch	; 4a26
	defb 004h,0b9h,09ah	; 4a29
	defb 008h,0cdh,09ah	; 4a2c
	defb 00ch,0b9h,09ah	; 4a2f
	defb 010h,0cdh,09ah	; 4a32
	defb 014h,0b9h,09ah	; 4a35
	defb 018h,0cdh,09ah	; 4a38
	defb 018h,062h,09ch	; 4a3b
	defb 01ch,0b9h,09ah	; 4a3e
	defb 020h,0cdh,09ah	; 4a41
	defb 024h,0b9h,09ah	; 4a44
	defb 028h,0b9h,09ah	; 4a47
	defb 02ch,0d4h,09ah	; 4a4a
	defb 030h,032h,09bh	; 4a4d
	defb 030h,0dbh,09ah	; 4a50
	defb 034h,0e0h,09ah	; 4a53
	defb 038h,0b9h,09ah	; 4a56
	defb 03ch,0b9h,09ah	; 4a59
	defb 040h,0b9h,09ah	; 4a5c
	defb 044h,0b9h,09ah	; 4a5f
	defb 048h,0b9h,09ah	; 4a62
	defb 048h,0c4h,09bh	; 4a65
	defb 048h,062h,09ch	; 4a68
	defb 04ch,0b9h,09ah	; 4a6b
	defb 0ffh	; 4a6e

; ----------------------------------------------------------------------
; DATOS decorado_03: Decorado de la sala 0x03: columna y lista de piezas
;   0x4a6f..0x4aac  (61 bytes)
DATA_decorado_03:
	defb 000h,032h,09bh	; 4a6f
	defb 000h,0e7h,09ah	; 4a72
	defb 004h,0f9h,09ah	; 4a75
	defb 008h,0cdh,09ah	; 4a78
	defb 00ch,0b9h,09ah	; 4a7b
	defb 010h,0cdh,09ah	; 4a7e
	defb 014h,0b9h,09ah	; 4a81
	defb 018h,0b0h,09ah	; 4a84
	defb 01ch,0b9h,09ah	; 4a87
	defb 020h,0cdh,09ah	; 4a8a
	defb 024h,0b9h,09ah	; 4a8d
	defb 028h,0cdh,09ah	; 4a90
	defb 02ch,0b9h,09ah	; 4a93
	defb 02fh,0f2h,09ah	; 4a96
	defb 030h,032h,09bh	; 4a99
	defb 030h,0e7h,09ah	; 4a9c
	defb 034h,032h,09bh	; 4a9f
	defb 034h,0efh,09ah	; 4aa2
	defb 038h,0f9h,09ah	; 4aa5
	defb 039h,0f2h,09ah	; 4aa8
	defb 0ffh	; 4aab

; ----------------------------------------------------------------------
; DATOS decorado_04: Decorado de la sala 0x04: columna y lista de piezas
;   0x4aac..0x4aec  (64 bytes)
DATA_decorado_04:
	defb 000h,000h,09bh	; 4aac
	defb 000h,062h,09ch	; 4aaf
	defb 004h,005h,09bh	; 4ab2
	defb 008h,005h,09bh	; 4ab5
	defb 008h,0efh,09ah	; 4ab8
	defb 00ch,005h,09bh	; 4abb
	defb 010h,005h,09bh	; 4abe
	defb 010h,0efh,09ah	; 4ac1
	defb 014h,00ah,09bh	; 4ac4
	defb 014h,0e3h,09ch	; 4ac7
	defb 018h,00fh,09bh	; 4aca
	defb 018h,0e7h,09ch	; 4acd
	defb 01ch,005h,09bh	; 4ad0
	defb 020h,005h,09bh	; 4ad3
	defb 020h,0efh,09ah	; 4ad6
	defb 024h,005h,09bh	; 4ad9
	defb 028h,005h,09bh	; 4adc
	defb 028h,0efh,09ah	; 4adf
	defb 02ch,005h,09bh	; 4ae2
	defb 02ch,062h,09ch	; 4ae5
	defb 02fh,014h,09bh	; 4ae8
	defb 0ffh	; 4aeb

; ----------------------------------------------------------------------
; DATOS decorado_05: Decorado de la sala 0x05: columna y lista de piezas
;   0x4aec..0x4b35  (73 bytes)
DATA_decorado_05:
	defb 000h,0a9h,09ah	; 4aec
	defb 004h,017h,09bh	; 4aef
	defb 004h,062h,09ch	; 4af2
	defb 008h,0b9h,09ah	; 4af5
	defb 00ch,0b9h,09ah	; 4af8
	defb 00ch,0f6h,09ah	; 4afb
	defb 010h,032h,09bh	; 4afe
	defb 010h,0e7h,09ah	; 4b01
	defb 010h,0c1h,09ch	; 4b04
	defb 014h,032h,09bh	; 4b07
	defb 014h,0efh,09ah	; 4b0a
	defb 014h,0c5h,09ch	; 4b0d
	defb 018h,032h,09bh	; 4b10
	defb 018h,0f6h,09ah	; 4b13
	defb 018h,0c8h,09ch	; 4b16
	defb 01bh,050h,09bh	; 4b19
	defb 01ch,0b9h,09ah	; 4b1c
	defb 020h,0beh,09ah	; 4b1f
	defb 024h,0c3h,09ah	; 4b22
	defb 028h,0c8h,09ah	; 4b25
	defb 02ch,017h,09bh	; 4b28
	defb 02ch,062h,09ch	; 4b2b
	defb 030h,0b9h,09ah	; 4b2e
	defb 033h,0f2h,09ah	; 4b31
	defb 0ffh	; 4b34

; ----------------------------------------------------------------------
; DATOS decorado_06: Decorado de la sala 0x06: columna y lista de piezas
;   0x4b35..0x4b90  (91 bytes)
DATA_decorado_06:
	defb 000h,0d4h,09ah	; 4b35
	defb 000h,020h,09bh	; 4b38
	defb 004h,0e0h,09ah	; 4b3b
	defb 004h,02ah,09bh	; 4b3e
	defb 004h,02eh,09bh	; 4b41
	defb 008h,0b0h,09ah	; 4b44
	defb 00ch,0b9h,09ah	; 4b47
	defb 010h,0b9h,09ah	; 4b4a
	defb 014h,032h,09bh	; 4b4d
	defb 014h,0e7h,09ah	; 4b50
	defb 014h,0c1h,09ch	; 4b53
	defb 018h,032h,09bh	; 4b56
	defb 018h,0efh,09ah	; 4b59
	defb 018h,0c5h,09ch	; 4b5c
	defb 01ch,032h,09bh	; 4b5f
	defb 01ch,0f6h,09ah	; 4b62
	defb 01ch,0c8h,09ch	; 4b65
	defb 01fh,050h,09bh	; 4b68
	defb 020h,0dbh,09ah	; 4b6b
	defb 020h,0f6h,09ah	; 4b6e
	defb 024h,0b9h,09ah	; 4b71
	defb 028h,032h,09bh	; 4b74
	defb 028h,0e7h,09ah	; 4b77
	defb 028h,0ech,09ah	; 4b7a
	defb 02ch,032h,09bh	; 4b7d
	defb 030h,0f9h,09ah	; 4b80
	defb 030h,0e2h,09bh	; 4b83
	defb 034h,0b9h,09ah	; 4b86
	defb 038h,0b9h,09ah	; 4b89
	defb 038h,062h,09ch	; 4b8c
	defb 0ffh	; 4b8f

; ----------------------------------------------------------------------
; DATOS decorado_07: Decorado de la sala 0x07: columna y lista de piezas
;   0x4b90..0x4c03  (115 bytes)
DATA_decorado_07:
	defb 000h,032h,09bh	; 4b90
	defb 000h,049h,09bh	; 4b93
	defb 000h,082h,09ch	; 4b96
	defb 000h,0efh,09ah	; 4b99
	defb 001h,08eh,09bh	; 4b9c
	defb 004h,032h,09bh	; 4b9f
	defb 004h,049h,09bh	; 4ba2
	defb 004h,082h,09ch	; 4ba5
	defb 004h,0f6h,09ah	; 4ba8
	defb 005h,08eh,09bh	; 4bab
	defb 008h,032h,09bh	; 4bae
	defb 008h,049h,09bh	; 4bb1
	defb 008h,082h,09ch	; 4bb4
	defb 008h,0efh,09ah	; 4bb7
	defb 009h,08eh,09bh	; 4bba
	defb 00ch,0c8h,09ah	; 4bbd
	defb 010h,0cdh,09ah	; 4bc0
	defb 014h,0beh,09ah	; 4bc3
	defb 018h,0dbh,09ah	; 4bc6
	defb 018h,0efh,09ah	; 4bc9
	defb 018h,0bdh,09ch	; 4bcc
	defb 01ch,0dbh,09ah	; 4bcf
	defb 01ch,0f6h,09ah	; 4bd2
	defb 020h,032h,09bh	; 4bd5
	defb 020h,0e7h,09ah	; 4bd8
	defb 021h,0adh,09bh	; 4bdb
	defb 024h,0f9h,09ah	; 4bde
	defb 028h,0b9h,09ah	; 4be1
	defb 028h,0dch,09bh	; 4be4
	defb 02ch,0b9h,09ah	; 4be7
	defb 02ch,0dch,09bh	; 4bea
	defb 030h,0b9h,09ah	; 4bed
	defb 030h,0dch,09bh	; 4bf0
	defb 034h,032h,09bh	; 4bf3
	defb 034h,0e7h,09ah	; 4bf6
	defb 035h,0adh,09bh	; 4bf9
	defb 038h,0f9h,09ah	; 4bfc
	defb 03bh,0f2h,09ah	; 4bff
	defb 0ffh	; 4c02

; ----------------------------------------------------------------------
; DATOS decorado_08: Decorado de la sala 0x08: columna y lista de piezas
;   0x4c03..0x4c25  (34 bytes)
DATA_decorado_08:
	defb 000h,032h,09bh	; 4c03
	defb 000h,0e7h,09ah	; 4c06
	defb 001h,0dfh,09bh	; 4c09
	defb 004h,032h,09bh	; 4c0c
	defb 004h,0efh,09ah	; 4c0f
	defb 006h,0dfh,09bh	; 4c12
	defb 008h,0f9h,09ah	; 4c15
	defb 00ch,032h,09bh	; 4c18
	defb 00ch,0e7h,09ah	; 4c1b
	defb 010h,032h,09bh	; 4c1e
	defb 010h,0efh,09ah	; 4c21
	defb 0ffh	; 4c24

; ----------------------------------------------------------------------
; DATOS decorado_09: Decorado de la sala 0x09: columna y lista de piezas
;   0x4c25..0x4d0a  (229 bytes)
DATA_decorado_09:
	defb 000h,03ch,09bh	; 4c25
	defb 000h,0f2h,09ah	; 4c28
	defb 001h,046h,09bh	; 4c2b
	defb 004h,032h,09bh	; 4c2e
	defb 004h,049h,09bh	; 4c31
	defb 008h,0c9h,09bh	; 4c34
	defb 008h,043h,09bh	; 4c37
	defb 00ch,032h,09bh	; 4c3a
	defb 00ch,049h,09bh	; 4c3d
	defb 010h,0c9h,09bh	; 4c40
	defb 010h,057h,09bh	; 4c43
	defb 012h,050h,09bh	; 4c46
	defb 013h,054h,09bh	; 4c49
	defb 014h,03ch,09bh	; 4c4c
	defb 014h,054h,09bh	; 4c4f
	defb 015h,05ah,09bh	; 4c52
	defb 018h,0c9h,09bh	; 4c55
	defb 018h,05eh,09bh	; 4c58
	defb 01ah,061h,09bh	; 4c5b
	defb 01ch,0c9h,09bh	; 4c5e
	defb 020h,0c9h,09bh	; 4c61
	defb 020h,064h,09bh	; 4c64
	defb 024h,0c9h,09bh	; 4c67
	defb 024h,064h,09bh	; 4c6a
	defb 028h,0c9h,09bh	; 4c6d
	defb 028h,057h,09bh	; 4c70
	defb 02ah,050h,09bh	; 4c73
	defb 02bh,054h,09bh	; 4c76
	defb 02ch,032h,09bh	; 4c79
	defb 02ch,054h,09bh	; 4c7c
	defb 02ch,0b0h,09bh	; 4c7f
	defb 030h,032h,09bh	; 4c82
	defb 030h,0a4h,09bh	; 4c85
	defb 034h,032h,09bh	; 4c88
	defb 034h,0b0h,09bh	; 4c8b
	defb 034h,057h,09bh	; 4c8e
	defb 034h,0a7h,09bh	; 4c91
	defb 036h,050h,09bh	; 4c94
	defb 037h,054h,09bh	; 4c97
	defb 038h,03ch,09bh	; 4c9a
	defb 038h,0b0h,09bh	; 4c9d
	defb 039h,0adh,09bh	; 4ca0
	defb 039h,0aah,09bh	; 4ca3
	defb 039h,057h,09bh	; 4ca6
	defb 03bh,050h,09bh	; 4ca9
	defb 03ch,077h,09bh	; 4cac
	defb 040h,06eh,09bh	; 4caf
	defb 044h,077h,09bh	; 4cb2
	defb 048h,06eh,09bh	; 4cb5
	defb 04ch,067h,09bh	; 4cb8
	defb 04dh,08eh,09bh	; 4cbb
	defb 050h,06eh,09bh	; 4cbe
	defb 054h,067h,09bh	; 4cc1
	defb 058h,077h,09bh	; 4cc4
	defb 05ch,03ch,09bh	; 4cc7
	defb 05ch,0f2h,09ah	; 4cca
	defb 05dh,082h,09bh	; 4ccd
	defb 060h,03ch,09bh	; 4cd0
	defb 060h,091h,09bh	; 4cd3
	defb 060h,08ch,09ch	; 4cd6
	defb 064h,03ch,09bh	; 4cd9
	defb 064h,08ah,09bh	; 4cdc
	defb 064h,091h,09bh	; 4cdf
	defb 064h,062h,09ch	; 4ce2
	defb 067h,0f2h,09ah	; 4ce5
	defb 068h,077h,09bh	; 4ce8
	defb 069h,02ch,09ch	; 4ceb
	defb 06ch,06eh,09bh	; 4cee
	defb 06dh,095h,09bh	; 4cf1
	defb 06dh,09bh,09bh	; 4cf4
	defb 06fh,098h,09bh	; 4cf7
	defb 070h,067h,09bh	; 4cfa
	defb 070h,07ch,09bh	; 4cfd
	defb 072h,07fh,09bh	; 4d00
	defb 074h,0d3h,09bh	; 4d03
	defb 071h,0b0h,09bh	; 4d06
	defb 0ffh	; 4d09

; ----------------------------------------------------------------------
; DATOS decorado_0A: Decorado de la sala 0x0A: columna y lista de piezas
;   0x4d0a..0x4d38  (46 bytes)
DATA_decorado_0A:
	defb 000h,03ch,09bh	; 4d0a
	defb 000h,054h,09bh	; 4d0d
	defb 001h,05ah,09bh	; 4d10
	defb 004h,0c9h,09bh	; 4d13
	defb 004h,08ch,09ch	; 4d16
	defb 005h,05ah,09bh	; 4d19
	defb 008h,0c9h,09bh	; 4d1c
	defb 008h,05ah,09bh	; 4d1f
	defb 00ch,0c9h,09bh	; 4d22
	defb 00ch,091h,09bh	; 4d25
	defb 00ch,043h,09bh	; 4d28
	defb 00fh,054h,09bh	; 4d2b
	defb 010h,032h,09bh	; 4d2e
	defb 010h,0b3h,09bh	; 4d31
	defb 010h,062h,09ch	; 4d34
	defb 0ffh	; 4d37

; ----------------------------------------------------------------------
; DATOS decorado_0B: Decorado de la sala 0x0B: columna y lista de piezas
;   0x4d38..0x4d90  (88 bytes)
DATA_decorado_0B:
	defb 000h,03ch,09bh	; 4d38
	defb 000h,054h,09bh	; 4d3b
	defb 004h,0c9h,09bh	; 4d3e
	defb 008h,0c9h,09bh	; 4d41
	defb 00ch,0c9h,09bh	; 4d44
	defb 010h,0c9h,09bh	; 4d47
	defb 013h,054h,09bh	; 4d4a
	defb 014h,03ch,09bh	; 4d4d
	defb 014h,054h,09bh	; 4d50
	defb 018h,032h,09bh	; 4d53
	defb 018h,0c9h,09bh	; 4d56
	defb 018h,064h,09bh	; 4d59
	defb 018h,0beh,09bh	; 4d5c
	defb 018h,0b0h,09bh	; 4d5f
	defb 01ch,032h,09bh	; 4d62
	defb 01ch,0c9h,09bh	; 4d65
	defb 01ch,0b0h,09bh	; 4d68
	defb 01ch,064h,09bh	; 4d6b
	defb 01ch,0c1h,09bh	; 4d6e
	defb 01dh,0c1h,09bh	; 4d71
	defb 01eh,0c1h,09bh	; 4d74
	defb 020h,032h,09bh	; 4d77
	defb 020h,0c9h,09bh	; 4d7a
	defb 020h,0c4h,09bh	; 4d7d
	defb 020h,0b0h,09bh	; 4d80
	defb 024h,0b0h,09bh	; 4d83
	defb 024h,091h,09bh	; 4d86
	defb 026h,054h,09bh	; 4d89
	defb 027h,054h,09bh	; 4d8c
	defb 0ffh	; 4d8f

; ----------------------------------------------------------------------
; DATOS decorado_0C: Decorado de la sala 0x0C: columna y lista de piezas
;   0x4d90..0x4e2a  (154 bytes)
DATA_decorado_0C:
	defb 000h,0fdh,09bh	; 4d90
	defb 004h,0fdh,09bh	; 4d93
	defb 004h,0f4h,09bh	; 4d96
	defb 008h,0fdh,09bh	; 4d99
	defb 00ch,0fdh,09bh	; 4d9c
	defb 00ch,0f4h,09bh	; 4d9f
	defb 010h,0fdh,09bh	; 4da2
	defb 014h,0fdh,09bh	; 4da5
	defb 014h,0f4h,09bh	; 4da8
	defb 018h,0fdh,09bh	; 4dab
	defb 01ch,0fdh,09bh	; 4dae
	defb 01ch,0f4h,09bh	; 4db1
	defb 020h,0fdh,09bh	; 4db4
	defb 023h,054h,09bh	; 4db7
	defb 024h,0fdh,09bh	; 4dba
	defb 024h,0b0h,09bh	; 4dbd
	defb 028h,0fdh,09bh	; 4dc0
	defb 028h,0f1h,09bh	; 4dc3
	defb 028h,017h,09ch	; 4dc6
	defb 028h,0b0h,09bh	; 4dc9
	defb 02ch,032h,09bh	; 4dcc
	defb 02ch,020h,09ch	; 4dcf
	defb 02ch,0b0h,09bh	; 4dd2
	defb 02ch,062h,09ch	; 4dd5
	defb 030h,0fdh,09bh	; 4dd8
	defb 030h,0fah,09bh	; 4ddb
	defb 030h,029h,09ch	; 4dde
	defb 030h,0b0h,09bh	; 4de1
	defb 034h,0fdh,09bh	; 4de4
	defb 038h,077h,09bh	; 4de7
	defb 03ch,077h,09bh	; 4dea
	defb 040h,0fdh,09bh	; 4ded
	defb 044h,032h,09bh	; 4df0
	defb 044h,0e8h,09bh	; 4df3
	defb 044h,0b0h,09bh	; 4df6
	defb 044h,02fh,09ch	; 4df9
	defb 048h,014h,09ch	; 4dfc
	defb 048h,0b0h,09bh	; 4dff
	defb 04ch,032h,09bh	; 4e02
	defb 04ch,0ebh,09bh	; 4e05
	defb 04ch,0b0h,09bh	; 4e08
	defb 050h,032h,09bh	; 4e0b
	defb 050h,01dh,09ch	; 4e0e
	defb 050h,0b0h,09bh	; 4e11
	defb 050h,086h,09bh	; 4e14
	defb 054h,032h,09bh	; 4e17
	defb 054h,01dh,09ch	; 4e1a
	defb 054h,0b0h,09bh	; 4e1d
	defb 054h,09bh,09bh	; 4e20
	defb 058h,00eh,09ch	; 4e23
	defb 058h,0b0h,09bh	; 4e26
	defb 0ffh	; 4e29

; ----------------------------------------------------------------------
; DATOS decorado_0D: Decorado de la sala 0x0D: columna y lista de piezas
;   0x4e2a..0x4ef1  (199 bytes)
DATA_decorado_0D:
	defb 000h,032h,09bh	; 4e2a
	defb 000h,0b0h,09bh	; 4e2d
	defb 000h,054h,09bh	; 4e30
	defb 002h,05eh,09bh	; 4e33
	defb 004h,032h,09bh	; 4e36
	defb 004h,0c4h,09bh	; 4e39
	defb 004h,0b0h,09bh	; 4e3c
	defb 008h,03ch,09bh	; 4e3f
	defb 008h,0b0h,09bh	; 4e42
	defb 008h,05ah,09bh	; 4e45
	defb 00ch,0c9h,09bh	; 4e48
	defb 00ch,0b0h,09bh	; 4e4b
	defb 00ch,0eeh,09bh	; 4e4e
	defb 010h,0c9h,09bh	; 4e51
	defb 010h,0b0h,09bh	; 4e54
	defb 012h,050h,09bh	; 4e57
	defb 013h,054h,09bh	; 4e5a
	defb 014h,0c9h,09bh	; 4e5d
	defb 014h,0b0h,09bh	; 4e60
	defb 014h,0f2h,09ah	; 4e63
	defb 018h,0c9h,09bh	; 4e66
	defb 018h,0b0h,09bh	; 4e69
	defb 018h,0f2h,09ah	; 4e6c
	defb 01ch,0c9h,09bh	; 4e6f
	defb 01ch,0b0h,09bh	; 4e72
	defb 01ch,0f2h,09ah	; 4e75
	defb 01ch,062h,09ch	; 4e78
	defb 020h,0c9h,09bh	; 4e7b
	defb 020h,0b0h,09bh	; 4e7e
	defb 020h,0f2h,09ah	; 4e81
	defb 024h,0c9h,09bh	; 4e84
	defb 024h,0b0h,09bh	; 4e87
	defb 024h,0f2h,09ah	; 4e8a
	defb 028h,0c9h,09bh	; 4e8d
	defb 028h,0b0h,09bh	; 4e90
	defb 028h,054h,09bh	; 4e93
	defb 02ch,0c9h,09bh	; 4e96
	defb 02ch,0b0h,09bh	; 4e99
	defb 02ch,0eeh,09bh	; 4e9c
	defb 030h,0c9h,09bh	; 4e9f
	defb 030h,0b0h,09bh	; 4ea2
	defb 030h,05ah,09bh	; 4ea5
	defb 034h,032h,09bh	; 4ea8
	defb 034h,0b0h,09bh	; 4eab
	defb 034h,0c9h,09bh	; 4eae
	defb 034h,0c4h,09bh	; 4eb1
	defb 038h,0c9h,09bh	; 4eb4
	defb 038h,0b0h,09bh	; 4eb7
	defb 03ah,050h,09bh	; 4eba
	defb 03bh,054h,09bh	; 4ebd
	defb 03ch,03ch,09bh	; 4ec0
	defb 03ch,0b0h,09bh	; 4ec3
	defb 03fh,05ah,09ch	; 4ec6
	defb 040h,0c9h,09bh	; 4ec9
	defb 040h,0b0h,09bh	; 4ecc
	defb 040h,056h,09ch	; 4ecf
	defb 041h,04ah,09ch	; 4ed2
	defb 042h,04ah,09ch	; 4ed5
	defb 044h,0fdh,09bh	; 4ed8
	defb 044h,026h,09ch	; 4edb
	defb 044h,05eh,09ch	; 4ede
	defb 048h,0c9h,09bh	; 4ee1
	defb 048h,0b0h,09bh	; 4ee4
	defb 048h,05eh,09ch	; 4ee7
	defb 04ah,050h,09bh	; 4eea
	defb 04bh,054h,09bh	; 4eed
	defb 0ffh	; 4ef0

; ----------------------------------------------------------------------
; DATOS decorado_0E: Decorado de la sala 0x0E: columna y lista de piezas
;   0x4ef1..0x4f91  (160 bytes)
DATA_decorado_0E:
	defb 000h,077h,09bh	; 4ef1
	defb 000h,050h,09bh	; 4ef4
	defb 001h,02ch,09ch	; 4ef7
	defb 004h,06eh,09bh	; 4efa
	defb 008h,067h,09bh	; 4efd
	defb 008h,01ah,09ch	; 4f00
	defb 009h,002h,09ch	; 4f03
	defb 00ch,06eh,09bh	; 4f06
	defb 00ch,023h,09ch	; 4f09
	defb 010h,067h,09bh	; 4f0c
	defb 010h,011h,09ch	; 4f0f
	defb 011h,02ch,09ch	; 4f12
	defb 011h,08eh,09bh	; 4f15
	defb 014h,077h,09bh	; 4f18
	defb 014h,023h,09ch	; 4f1b
	defb 014h,07ch,09bh	; 4f1e
	defb 016h,07fh,09bh	; 4f21
	defb 018h,06eh,09bh	; 4f24
	defb 018h,011h,09ch	; 4f27
	defb 019h,002h,09ch	; 4f2a
	defb 01ch,06eh,09bh	; 4f2d
	defb 020h,077h,09bh	; 4f30
	defb 020h,01ah,09ch	; 4f33
	defb 024h,06eh,09bh	; 4f36
	defb 028h,077h,09bh	; 4f39
	defb 029h,005h,09ch	; 4f3c
	defb 02ch,032h,09bh	; 4f3f
	defb 02ch,0e8h,09bh	; 4f42
	defb 02ch,02fh,09ch	; 4f45
	defb 02ch,0b0h,09bh	; 4f48
	defb 02ch,062h,09ch	; 4f4b
	defb 030h,014h,09ch	; 4f4e
	defb 030h,0b0h,09bh	; 4f51
	defb 034h,00eh,09ch	; 4f54
	defb 034h,0b0h,09bh	; 4f57
	defb 038h,03ch,09bh	; 4f5a
	defb 03ch,0c9h,09bh	; 4f5d
	defb 03ch,0c4h,09bh	; 4f60
	defb 03dh,05eh,09bh	; 4f63
	defb 040h,077h,09bh	; 4f66
	defb 040h,0f2h,09ah	; 4f69
	defb 041h,01ah,09ch	; 4f6c
	defb 044h,06eh,09bh	; 4f6f
	defb 044h,07ch,09bh	; 4f72
	defb 046h,07fh,09bh	; 4f75
	defb 048h,067h,09bh	; 4f78
	defb 049h,02ch,09ch	; 4f7b
	defb 049h,08eh,09bh	; 4f7e
	defb 04ch,06eh,09bh	; 4f81
	defb 050h,032h,09bh	; 4f84
	defb 050h,0b0h,09bh	; 4f87
	defb 054h,032h,09bh	; 4f8a
	defb 054h,0b0h,09bh	; 4f8d
	defb 0ffh	; 4f90

; ----------------------------------------------------------------------
; DATOS decorado_0F: Decorado de la sala 0x0F: columna y lista de piezas
;   0x4f91..0x505b  (202 bytes)
DATA_decorado_0F:
	defb 000h,0fdh,09bh	; 4f91
	defb 000h,0b0h,09bh	; 4f94
	defb 000h,054h,09bh	; 4f97
	defb 003h,05ah,09ch	; 4f9a
	defb 004h,0fdh,09bh	; 4f9d
	defb 004h,0b0h,09bh	; 4fa0
	defb 004h,056h,09ch	; 4fa3
	defb 005h,04ah,09ch	; 4fa6
	defb 006h,04ah,09ch	; 4fa9
	defb 008h,0fdh,09bh	; 4fac
	defb 008h,0b0h,09bh	; 4faf
	defb 008h,05eh,09ch	; 4fb2
	defb 00bh,05ah,09ch	; 4fb5
	defb 00ch,0fdh,09bh	; 4fb8
	defb 00ch,0b0h,09bh	; 4fbb
	defb 00ch,056h,09ch	; 4fbe
	defb 00dh,04ah,09ch	; 4fc1
	defb 00eh,04ah,09ch	; 4fc4
	defb 010h,0fdh,09bh	; 4fc7
	defb 010h,0b0h,09bh	; 4fca
	defb 010h,056h,09ch	; 4fcd
	defb 011h,04ah,09ch	; 4fd0
	defb 012h,04ah,09ch	; 4fd3
	defb 014h,0fdh,09bh	; 4fd6
	defb 014h,0b0h,09bh	; 4fd9
	defb 014h,05eh,09ch	; 4fdc
	defb 017h,05ah,09ch	; 4fdf
	defb 018h,0fdh,09bh	; 4fe2
	defb 018h,0b0h,09bh	; 4fe5
	defb 018h,056h,09ch	; 4fe8
	defb 019h,04ah,09ch	; 4feb
	defb 01ah,04ah,09ch	; 4fee
	defb 01ch,0fdh,09bh	; 4ff1
	defb 01ch,0b0h,09bh	; 4ff4
	defb 01ch,056h,09ch	; 4ff7
	defb 01dh,04ah,09ch	; 4ffa
	defb 01eh,04ah,09ch	; 4ffd
	defb 020h,0fdh,09bh	; 5000
	defb 020h,0b0h,09bh	; 5003
	defb 020h,05eh,09ch	; 5006
	defb 024h,0fdh,09bh	; 5009
	defb 024h,0b0h,09bh	; 500c
	defb 028h,0fdh,09bh	; 500f
	defb 028h,0b0h,09bh	; 5012
	defb 02bh,050h,09bh	; 5015
	defb 02bh,0f7h,09bh	; 5018
	defb 02ch,0fdh,09bh	; 501b
	defb 02ch,0b0h,09bh	; 501e
	defb 02ch,054h,09bh	; 5021
	defb 02dh,04ah,09ch	; 5024
	defb 02eh,04ah,09ch	; 5027
	defb 02fh,04ah,09ch	; 502a
	defb 030h,0fdh,09bh	; 502d
	defb 030h,0b0h,09bh	; 5030
	defb 030h,04ah,09ch	; 5033
	defb 031h,04ah,09ch	; 5036
	defb 032h,04ah,09ch	; 5039
	defb 033h,04ah,09ch	; 503c
	defb 034h,0fdh,09bh	; 503f
	defb 034h,0b0h,09bh	; 5042
	defb 034h,0c4h,09bh	; 5045
	defb 034h,062h,09ch	; 5048
	defb 038h,0fdh,09bh	; 504b
	defb 038h,0b0h,09bh	; 504e
	defb 03ah,050h,09bh	; 5051
	defb 03ah,0f7h,09bh	; 5054
	defb 03bh,054h,09bh	; 5057
	defb 0ffh	; 505a

; ----------------------------------------------------------------------
; DATOS decorado_10: Decorado de la sala 0x10: columna y lista de piezas
;   0x505b..0x511f  (196 bytes)
DATA_decorado_10:
	defb 000h,032h,09bh	; 505b
	defb 004h,032h,09bh	; 505e
	defb 008h,032h,09bh	; 5061
	defb 008h,0b0h,09bh	; 5064
	defb 008h,0a7h,09bh	; 5067
	defb 00ah,050h,09bh	; 506a
	defb 00bh,00bh,09ch	; 506d
	defb 00ch,077h,09bh	; 5070
	defb 00ch,07ch,09bh	; 5073
	defb 00ch,0a1h,09bh	; 5076
	defb 00eh,07fh,09bh	; 5079
	defb 010h,077h,09bh	; 507c
	defb 010h,01ah,09ch	; 507f
	defb 010h,08ch,09ch	; 5082
	defb 014h,06eh,09bh	; 5085
	defb 018h,077h,09bh	; 5088
	defb 019h,02ch,09ch	; 508b
	defb 019h,005h,09ch	; 508e
	defb 01ch,077h,09bh	; 5091
	defb 01ch,086h,09ch	; 5094
	defb 01dh,02ch,09ch	; 5097
	defb 01dh,01ah,09ch	; 509a
	defb 020h,077h,09bh	; 509d
	defb 020h,0a1h,09bh	; 50a0
	defb 024h,067h,09bh	; 50a3
	defb 024h,07ch,09bh	; 50a6
	defb 026h,07fh,09bh	; 50a9
	defb 028h,032h,09bh	; 50ac
	defb 028h,0e7h,09ah	; 50af
	defb 028h,0b0h,09bh	; 50b2
	defb 028h,02fh,09ch	; 50b5
	defb 02ch,032h,09bh	; 50b8
	defb 02ch,0f9h,09ah	; 50bb
	defb 02ch,0b0h,09bh	; 50be
	defb 02dh,00bh,09ch	; 50c1
	defb 02eh,054h,09bh	; 50c4
	defb 02fh,054h,09bh	; 50c7
	defb 02fh,09eh,09bh	; 50ca
	defb 030h,077h,09bh	; 50cd
	defb 030h,01ah,09ch	; 50d0
	defb 030h,082h,09bh	; 50d3
	defb 032h,086h,09bh	; 50d6
	defb 034h,077h,09bh	; 50d9
	defb 034h,086h,09ch	; 50dc
	defb 034h,07ch,09bh	; 50df
	defb 036h,07fh,09bh	; 50e2
	defb 038h,077h,09bh	; 50e5
	defb 038h,0a1h,09bh	; 50e8
	defb 038h,08ah,09bh	; 50eb
	defb 03ch,06eh,09bh	; 50ee
	defb 03ch,062h,09ch	; 50f1
	defb 03dh,02ch,09ch	; 50f4
	defb 040h,077h,09bh	; 50f7
	defb 040h,089h,09ch	; 50fa
	defb 044h,077h,09bh	; 50fd
	defb 044h,01ah,09ch	; 5100
	defb 044h,008h,09ch	; 5103
	defb 045h,002h,09ch	; 5106
	defb 048h,06eh,09bh	; 5109
	defb 04ch,032h,09bh	; 510c
	defb 04ch,0e7h,09ah	; 510f
	defb 04ch,0b0h,09bh	; 5112
	defb 050h,032h,09bh	; 5115
	defb 050h,0b0h,09bh	; 5118
	defb 053h,0d3h,09bh	; 511b
	defb 0ffh	; 511e

; ----------------------------------------------------------------------
; DATOS decorado_11: Decorado de la sala 0x11: columna y lista de piezas
;   0x511f..0x5120  (1 bytes)
DATA_decorado_11:
	defb 0ffh	; 511f

; ----------------------------------------------------------------------
; DATOS decorado_12: Decorado de la sala 0x12: columna y lista de piezas
;   0x5120..0x51e1  (193 bytes)
DATA_decorado_12:
	defb 000h,0fdh,09bh	; 5120
	defb 000h,0b0h,09bh	; 5123
	defb 000h,056h,09ch	; 5126
	defb 004h,0fdh,09bh	; 5129
	defb 004h,0b0h,09bh	; 512c
	defb 004h,056h,09ch	; 512f
	defb 008h,0fdh,09bh	; 5132
	defb 008h,0b0h,09bh	; 5135
	defb 008h,05eh,09ch	; 5138
	defb 00ah,050h,09bh	; 513b
	defb 00ah,0f7h,09bh	; 513e
	defb 00bh,054h,09bh	; 5141
	defb 00ch,0c9h,09bh	; 5144
	defb 00ch,0b0h,09bh	; 5147
	defb 00eh,036h,09ch	; 514a
	defb 010h,0c9h,09bh	; 514d
	defb 010h,0b0h,09bh	; 5150
	defb 010h,062h,09ch	; 5153
	defb 012h,03ah,09ch	; 5156
	defb 014h,0c9h,09bh	; 5159
	defb 014h,0b0h,09bh	; 515c
	defb 016h,03eh,09ch	; 515f
	defb 018h,0c9h,09bh	; 5162
	defb 018h,0b0h,09bh	; 5165
	defb 01ah,03eh,09ch	; 5168
	defb 01ch,0c9h,09bh	; 516b
	defb 01ch,0b0h,09bh	; 516e
	defb 01eh,050h,09bh	; 5171
	defb 01eh,0f7h,09bh	; 5174
	defb 01fh,054h,09bh	; 5177
	defb 020h,0fdh,09bh	; 517a
	defb 020h,0b0h,09bh	; 517d
	defb 020h,0f4h,09bh	; 5180
	defb 024h,0fdh,09bh	; 5183
	defb 024h,0b0h,09bh	; 5186
	defb 028h,0fdh,09bh	; 5189
	defb 028h,0b0h,09bh	; 518c
	defb 028h,0f4h,09bh	; 518f
	defb 02ch,0fdh,09bh	; 5192
	defb 02ch,0b0h,09bh	; 5195
	defb 030h,0fdh,09bh	; 5198
	defb 030h,0b0h,09bh	; 519b
	defb 030h,0f4h,09bh	; 519e
	defb 034h,0fdh,09bh	; 51a1
	defb 034h,0b0h,09bh	; 51a4
	defb 038h,0fdh,09bh	; 51a7
	defb 038h,0b0h,09bh	; 51aa
	defb 038h,0f4h,09bh	; 51ad
	defb 03ch,0fdh,09bh	; 51b0
	defb 03ch,0b0h,09bh	; 51b3
	defb 040h,0fdh,09bh	; 51b6
	defb 040h,0b0h,09bh	; 51b9
	defb 040h,0f4h,09bh	; 51bc
	defb 044h,0fdh,09bh	; 51bf
	defb 044h,0b0h,09bh	; 51c2
	defb 048h,0fdh,09bh	; 51c5
	defb 048h,0b0h,09bh	; 51c8
	defb 048h,0f4h,09bh	; 51cb
	defb 04ch,0fdh,09bh	; 51ce
	defb 04ch,0b0h,09bh	; 51d1
	defb 050h,0fdh,09bh	; 51d4
	defb 050h,0b0h,09bh	; 51d7
	defb 050h,0f4h,09bh	; 51da
	defb 050h,062h,09ch	; 51dd
	defb 0ffh	; 51e0

; ----------------------------------------------------------------------
; DATOS decorado_13: Decorado de la sala 0x13: columna y lista de piezas
;   0x51e1..0x5260  (127 bytes)
DATA_decorado_13:
	defb 000h,032h,09bh	; 51e1
	defb 000h,0efh,09ah	; 51e4
	defb 000h,033h,09ch	; 51e7
	defb 004h,032h,09bh	; 51ea
	defb 004h,0f6h,09ah	; 51ed
	defb 004h,033h,09ch	; 51f0
	defb 008h,032h,09bh	; 51f3
	defb 008h,0efh,09ah	; 51f6
	defb 008h,033h,09ch	; 51f9
	defb 00ch,032h,09bh	; 51fc
	defb 00ch,0f6h,09ah	; 51ff
	defb 00ch,033h,09ch	; 5202
	defb 00eh,033h,09ch	; 5205
	defb 010h,032h,09bh	; 5208
	defb 010h,06ah,09ch	; 520b
	defb 010h,0efh,09ah	; 520e
	defb 014h,032h,09bh	; 5211
	defb 014h,099h,09ch	; 5214
	defb 014h,0f6h,09ah	; 5217
	defb 018h,032h,09bh	; 521a
	defb 018h,0efh,09ah	; 521d
	defb 018h,033h,09ch	; 5220
	defb 01ah,033h,09ch	; 5223
	defb 01ch,032h,09bh	; 5226
	defb 01ch,0f6h,09ah	; 5229
	defb 020h,032h,09bh	; 522c
	defb 020h,0efh,09ah	; 522f
	defb 020h,033h,09ch	; 5232
	defb 022h,033h,09ch	; 5235
	defb 024h,0f6h,09ah	; 5238
	defb 024h,06ah,09ch	; 523b
	defb 024h,0b4h,09ch	; 523e
	defb 028h,0efh,09ah	; 5241
	defb 028h,099h,09ch	; 5244
	defb 028h,0b7h,09ch	; 5247
	defb 02ch,032h,09bh	; 524a
	defb 02ch,0f6h,09ah	; 524d
	defb 02ch,033h,09ch	; 5250
	defb 02eh,033h,09ch	; 5253
	defb 030h,032h,09bh	; 5256
	defb 030h,0efh,09ah	; 5259
	defb 033h,0d3h,09bh	; 525c
	defb 0ffh	; 525f

; ----------------------------------------------------------------------
; DATOS decorado_14: Decorado de la sala 0x14: columna y lista de piezas
;   0x5260..0x52f7  (151 bytes)
DATA_decorado_14:
	defb 000h,0c3h,09ah	; 5260
	defb 000h,008h,09ch	; 5263
	defb 001h,033h,09ch	; 5266
	defb 004h,0c3h,09ah	; 5269
	defb 004h,008h,09ch	; 526c
	defb 005h,033h,09ch	; 526f
	defb 008h,0c3h,09ah	; 5272
	defb 008h,008h,09ch	; 5275
	defb 009h,033h,09ch	; 5278
	defb 00ch,0c3h,09ah	; 527b
	defb 00ch,008h,09ch	; 527e
	defb 00dh,033h,09ch	; 5281
	defb 010h,0c3h,09ah	; 5284
	defb 010h,008h,09ch	; 5287
	defb 011h,033h,09ch	; 528a
	defb 014h,0c3h,09ah	; 528d
	defb 014h,008h,09ch	; 5290
	defb 015h,033h,09ch	; 5293
	defb 018h,0c3h,09ah	; 5296
	defb 018h,008h,09ch	; 5299
	defb 019h,033h,09ch	; 529c
	defb 01ch,0c3h,09ah	; 529f
	defb 01ch,008h,09ch	; 52a2
	defb 01dh,033h,09ch	; 52a5
	defb 020h,0c3h,09ah	; 52a8
	defb 020h,008h,09ch	; 52ab
	defb 021h,033h,09ch	; 52ae
	defb 024h,0c3h,09ah	; 52b1
	defb 024h,008h,09ch	; 52b4
	defb 025h,033h,09ch	; 52b7
	defb 028h,0c3h,09ah	; 52ba
	defb 02ch,0c3h,09ah	; 52bd
	defb 02ch,062h,09ch	; 52c0
	defb 02dh,033h,09ch	; 52c3
	defb 030h,0c3h,09ah	; 52c6
	defb 034h,0c3h,09ah	; 52c9
	defb 035h,033h,09ch	; 52cc
	defb 038h,032h,09bh	; 52cf
	defb 038h,0f1h,09bh	; 52d2
	defb 038h,017h,09ch	; 52d5
	defb 038h,0f6h,09ah	; 52d8
	defb 03ch,032h,09bh	; 52db
	defb 03ch,020h,09ch	; 52de
	defb 03ch,0efh,09ah	; 52e1
	defb 040h,032h,09bh	; 52e4
	defb 040h,0fah,09bh	; 52e7
	defb 040h,029h,09ch	; 52ea
	defb 040h,0f6h,09ah	; 52ed
	defb 044h,0c3h,09ah	; 52f0
	defb 045h,033h,09ch	; 52f3
	defb 0ffh	; 52f6

; ----------------------------------------------------------------------
; DATOS decorado_15: Decorado de la sala 0x15: columna y lista de piezas
;   0x52f7..0x536d  (118 bytes)
DATA_decorado_15:
	defb 000h,0c3h,09ah	; 52f7
	defb 001h,046h,09ch	; 52fa
	defb 004h,0c3h,09ah	; 52fd
	defb 004h,0f6h,09ah	; 5300
	defb 004h,062h,09ch	; 5303
	defb 005h,042h,09ch	; 5306
	defb 008h,0c3h,09ah	; 5309
	defb 009h,03eh,09ch	; 530c
	defb 00ch,0c3h,09ah	; 530f
	defb 00ch,0f6h,09ah	; 5312
	defb 00dh,03ah,09ch	; 5315
	defb 010h,0c3h,09ah	; 5318
	defb 011h,036h,09ch	; 531b
	defb 014h,0c8h,09ah	; 531e
	defb 018h,0b9h,09ah	; 5321
	defb 019h,09ch,09ch	; 5324
	defb 01ch,0b9h,09ah	; 5327
	defb 01dh,09fh,09ch	; 532a
	defb 020h,0b9h,09ah	; 532d
	defb 021h,0a2h,09ch	; 5330
	defb 024h,0b9h,09ah	; 5333
	defb 025h,0a5h,09ch	; 5336
	defb 028h,0b9h,09ah	; 5339
	defb 029h,0a8h,09ch	; 533c
	defb 02ch,032h,09bh	; 533f
	defb 02ch,0e7h,09ah	; 5342
	defb 02eh,033h,09ch	; 5345
	defb 030h,032h,09bh	; 5348
	defb 030h,0efh,09ah	; 534b
	defb 030h,033h,09ch	; 534e
	defb 032h,0e3h,09ch	; 5351
	defb 034h,037h,09bh	; 5354
	defb 036h,0e7h,09ch	; 5357
	defb 038h,037h,09bh	; 535a
	defb 038h,033h,09ch	; 535d
	defb 03ah,033h,09ch	; 5360
	defb 03ah,0efh,09ah	; 5363
	defb 03ch,0f9h,09ah	; 5366
	defb 03eh,0abh,09ch	; 5369
	defb 0ffh	; 536c

; ----------------------------------------------------------------------
; DATOS decorado_16: Decorado de la sala 0x16: columna y lista de piezas
;   0x536d..0x53b9  (76 bytes)
DATA_decorado_16:
	defb 000h,0c9h,09bh	; 536d
	defb 000h,0efh,09ah	; 5370
	defb 000h,036h,09ch	; 5373
	defb 002h,03eh,09ch	; 5376
	defb 004h,0c9h,09bh	; 5379
	defb 004h,0c4h,09bh	; 537c
	defb 004h,0f6h,09ah	; 537f
	defb 004h,062h,09ch	; 5382
	defb 008h,0c9h,09bh	; 5385
	defb 008h,0efh,09ah	; 5388
	defb 008h,042h,09ch	; 538b
	defb 00ah,03ah,09ch	; 538e
	defb 00ch,0c9h,09bh	; 5391
	defb 00ch,0f6h,09ah	; 5394
	defb 00ch,046h,09ch	; 5397
	defb 00eh,03eh,09ch	; 539a
	defb 010h,0c9h,09bh	; 539d
	defb 010h,0efh,09ah	; 53a0
	defb 010h,036h,09ch	; 53a3
	defb 012h,03ah,09ch	; 53a6
	defb 014h,0c9h,09bh	; 53a9
	defb 014h,0f6h,09ah	; 53ac
	defb 014h,062h,09ch	; 53af
	defb 014h,046h,09ch	; 53b2
	defb 016h,042h,09ch	; 53b5
	defb 0ffh	; 53b8

; ----------------------------------------------------------------------
; DATOS decorado_17: Decorado de la sala 0x17: columna y lista de piezas
;   0x53b9..0x544d  (148 bytes)
DATA_decorado_17:
	defb 000h,03ch,09bh	; 53b9
	defb 000h,0b0h,09bh	; 53bc
	defb 000h,054h,09bh	; 53bf
	defb 003h,052h,09ch	; 53c2
	defb 004h,0c9h,09bh	; 53c5
	defb 004h,0b0h,09bh	; 53c8
	defb 004h,04eh,09ch	; 53cb
	defb 004h,043h,09bh	; 53ce
	defb 004h,062h,09ch	; 53d1
	defb 008h,0c9h,09bh	; 53d4
	defb 008h,0b0h,09bh	; 53d7
	defb 008h,052h,09ch	; 53da
	defb 009h,052h,09ch	; 53dd
	defb 00ch,0c9h,09bh	; 53e0
	defb 00ch,0b0h,09bh	; 53e3
	defb 00ch,043h,09bh	; 53e6
	defb 00ch,056h,09ch	; 53e9
	defb 010h,0c9h,09bh	; 53ec
	defb 010h,0b0h,09bh	; 53ef
	defb 010h,046h,09bh	; 53f2
	defb 010h,05eh,09ch	; 53f5
	defb 013h,054h,09bh	; 53f8
	defb 014h,03ch,09bh	; 53fb
	defb 014h,0b0h,09bh	; 53fe
	defb 014h,054h,09bh	; 5401
	defb 017h,0f2h,09ah	; 5404
	defb 018h,06ah,09ch	; 5407
	defb 018h,0b4h,09ch	; 540a
	defb 018h,0b0h,09bh	; 540d
	defb 01ch,099h,09ch	; 5410
	defb 01ch,0b7h,09ch	; 5413
	defb 01ch,0b0h,09bh	; 5416
	defb 020h,0c9h,09bh	; 5419
	defb 020h,0b0h,09bh	; 541c
	defb 020h,0f2h,09ah	; 541f
	defb 023h,054h,09bh	; 5422
	defb 024h,03ch,09bh	; 5425
	defb 024h,0b0h,09bh	; 5428
	defb 024h,054h,09bh	; 542b
	defb 028h,0c9h,09bh	; 542e
	defb 028h,0b0h,09bh	; 5431
	defb 02ch,0c9h,09bh	; 5434
	defb 02ch,0b0h,09bh	; 5437
	defb 030h,0c9h,09bh	; 543a
	defb 030h,0b0h,09bh	; 543d
	defb 034h,0c9h,09bh	; 5440
	defb 034h,0b0h,09bh	; 5443
	defb 034h,062h,09ch	; 5446
	defb 037h,054h,09bh	; 5449
	defb 0ffh	; 544c

; ----------------------------------------------------------------------
; DATOS decorado_18: Decorado de la sala 0x18: columna y lista de piezas
;   0x544d..0x54b7  (106 bytes)
DATA_decorado_18:
	defb 000h,032h,09bh	; 544d
	defb 000h,0e7h,09ah	; 5450
	defb 000h,0b0h,09bh	; 5453
	defb 003h,0a4h,09bh	; 5456
	defb 004h,032h,09bh	; 5459
	defb 007h,0a7h,09bh	; 545c
	defb 008h,032h,09bh	; 545f
	defb 008h,0b0h,09bh	; 5462
	defb 00bh,050h,09bh	; 5465
	defb 00ch,077h,09bh	; 5468
	defb 00ch,090h,09ch	; 546b
	defb 010h,077h,09bh	; 546e
	defb 010h,090h,09ch	; 5471
	defb 014h,077h,09bh	; 5474
	defb 014h,090h,09ch	; 5477
	defb 018h,077h,09bh	; 547a
	defb 018h,090h,09ch	; 547d
	defb 01ch,077h,09bh	; 5480
	defb 01ch,090h,09ch	; 5483
	defb 020h,077h,09bh	; 5486
	defb 020h,090h,09ch	; 5489
	defb 024h,077h,09bh	; 548c
	defb 024h,090h,09ch	; 548f
	defb 028h,077h,09bh	; 5492
	defb 028h,090h,09ch	; 5495
	defb 02ch,077h,09bh	; 5498
	defb 02ch,011h,09ch	; 549b
	defb 02dh,08eh,09bh	; 549e
	defb 030h,077h,09bh	; 54a1
	defb 034h,032h,09bh	; 54a4
	defb 034h,0b0h,09bh	; 54a7
	defb 038h,032h,09bh	; 54aa
	defb 038h,0b0h,09bh	; 54ad
	defb 03ah,050h,09bh	; 54b0
	defb 03bh,0f2h,09ah	; 54b3
	defb 0ffh	; 54b6

; ----------------------------------------------------------------------
; DATOS decorado_19: Decorado de la sala 0x19: columna y lista de piezas
;   0x54b7..0x54fd  (70 bytes)
DATA_decorado_19:
	defb 000h,0c3h,09ah	; 54b7
	defb 000h,0f2h,09ah	; 54ba
	defb 001h,04ah,09ch	; 54bd
	defb 002h,036h,09ch	; 54c0
	defb 004h,0c3h,09ah	; 54c3
	defb 004h,0f6h,09ah	; 54c6
	defb 004h,03ah,09ch	; 54c9
	defb 006h,03eh,09ch	; 54cc
	defb 008h,0c3h,09ah	; 54cf
	defb 008h,042h,09ch	; 54d2
	defb 00ah,046h,09ch	; 54d5
	defb 00ch,0c3h,09ah	; 54d8
	defb 00ch,0f6h,09ah	; 54db
	defb 00ch,036h,09ch	; 54de
	defb 00eh,03ah,09ch	; 54e1
	defb 010h,0c3h,09ah	; 54e4
	defb 010h,03eh,09ch	; 54e7
	defb 012h,042h,09ch	; 54ea
	defb 014h,0c3h,09ah	; 54ed
	defb 014h,0f6h,09ah	; 54f0
	defb 014h,046h,09ch	; 54f3
	defb 014h,062h,09ch	; 54f6
	defb 016h,036h,09ch	; 54f9
	defb 0ffh	; 54fc

; ----------------------------------------------------------------------
; DATOS decorado_1A: Decorado de la sala 0x1A: columna y lista de piezas
;   0x54fd..0x5516  (25 bytes)
DATA_decorado_1A:
	defb 000h,06dh,09ch	; 54fd
	defb 000h,07fh,09ch	; 5500
	defb 004h,06dh,09ch	; 5503
	defb 008h,06dh,09ch	; 5506
	defb 00ch,06dh,09ch	; 5509
	defb 010h,06dh,09ch	; 550c
	defb 010h,073h,09ch	; 550f
	defb 010h,0cch,09ch	; 5512
	defb 0ffh	; 5515

; ----------------------------------------------------------------------
; DATOS decorado_1B: Decorado de la sala 0x1B: columna y lista de piezas
;   0x5516..0x5547  (49 bytes)
DATA_decorado_1B:
	defb 000h,06dh,09ch	; 5516
	defb 000h,07fh,09ch	; 5519
	defb 004h,06dh,09ch	; 551c
	defb 008h,06dh,09ch	; 551f
	defb 00ch,06dh,09ch	; 5522
	defb 010h,06dh,09ch	; 5525
	defb 014h,06dh,09ch	; 5528
	defb 014h,096h,09ch	; 552b
	defb 018h,06dh,09ch	; 552e
	defb 01ch,06dh,09ch	; 5531
	defb 020h,06dh,09ch	; 5534
	defb 024h,06dh,09ch	; 5537
	defb 028h,06dh,09ch	; 553a
	defb 02ch,06dh,09ch	; 553d
	defb 02ch,073h,09ch	; 5540
	defb 02ch,0cch,09ch	; 5543
	defb 0ffh	; 5546

; ----------------------------------------------------------------------
; DATOS decorado_1C: Decorado de la sala 0x1C: columna y lista de piezas
;   0x5547..0x5566  (31 bytes)
DATA_decorado_1C:
	defb 000h,06dh,09ch	; 5547
	defb 000h,078h,09ch	; 554a
	defb 000h,0cfh,09ch	; 554d
	defb 004h,06dh,09ch	; 5550
	defb 008h,06dh,09ch	; 5553
	defb 00ch,06dh,09ch	; 5556
	defb 00ch,070h,09ch	; 5559
	defb 00ch,096h,09ch	; 555c
	defb 010h,06dh,09ch	; 555f
	defb 010h,07fh,09ch	; 5562
	defb 0ffh	; 5565

; ----------------------------------------------------------------------
; DATOS decorado_1D: Decorado de la sala 0x1D: columna y lista de piezas
;   0x5566..0x5591  (43 bytes)
DATA_decorado_1D:
	defb 000h,06dh,09ch	; 5566
	defb 000h,07fh,09ch	; 5569
	defb 004h,06dh,09ch	; 556c
	defb 008h,06dh,09ch	; 556f
	defb 00ch,06dh,09ch	; 5572
	defb 010h,06dh,09ch	; 5575
	defb 014h,06dh,09ch	; 5578
	defb 018h,06dh,09ch	; 557b
	defb 018h,070h,09ch	; 557e
	defb 018h,096h,09ch	; 5581
	defb 01ch,06dh,09ch	; 5584
	defb 020h,06dh,09ch	; 5587
	defb 020h,073h,09ch	; 558a
	defb 020h,0cch,09ch	; 558d
	defb 0ffh	; 5590

; ----------------------------------------------------------------------
; DATOS decorado_1E: Decorado de la sala 0x1E: columna y lista de piezas
;   0x5591..0x55f2  (97 bytes)
DATA_decorado_1E:
	defb 000h,06dh,09ch	; 5591
	defb 004h,06dh,09ch	; 5594
	defb 008h,06dh,09ch	; 5597
	defb 008h,070h,09ch	; 559a
	defb 00ch,06dh,09ch	; 559d
	defb 010h,06dh,09ch	; 55a0
	defb 014h,06dh,09ch	; 55a3
	defb 014h,096h,09ch	; 55a6
	defb 018h,06dh,09ch	; 55a9
	defb 01ch,06dh,09ch	; 55ac
	defb 020h,06dh,09ch	; 55af
	defb 024h,06dh,09ch	; 55b2
	defb 028h,06dh,09ch	; 55b5
	defb 02ch,06dh,09ch	; 55b8
	defb 030h,06dh,09ch	; 55bb
	defb 034h,06dh,09ch	; 55be
	defb 038h,06dh,09ch	; 55c1
	defb 03ch,06dh,09ch	; 55c4
	defb 040h,06dh,09ch	; 55c7
	defb 044h,06dh,09ch	; 55ca
	defb 048h,06dh,09ch	; 55cd
	defb 04ch,06dh,09ch	; 55d0
	defb 050h,06dh,09ch	; 55d3
	defb 054h,06dh,09ch	; 55d6
	defb 058h,06dh,09ch	; 55d9
	defb 05ch,06dh,09ch	; 55dc
	defb 060h,06dh,09ch	; 55df
	defb 064h,06dh,09ch	; 55e2
	defb 068h,06dh,09ch	; 55e5
	defb 068h,070h,09ch	; 55e8
	defb 06ch,06dh,09ch	; 55eb
	defb 06ch,07fh,09ch	; 55ee
	defb 0ffh	; 55f1

; ----------------------------------------------------------------------
; DATOS decorado_1F: Decorado de la sala 0x1F: columna y lista de piezas
;   0x55f2..0x562f  (61 bytes)
DATA_decorado_1F:
	defb 000h,06dh,09ch	; 55f2
	defb 000h,078h,09ch	; 55f5
	defb 000h,0cfh,09ch	; 55f8
	defb 004h,06dh,09ch	; 55fb
	defb 008h,06dh,09ch	; 55fe
	defb 008h,070h,09ch	; 5601
	defb 00ch,06dh,09ch	; 5604
	defb 010h,06dh,09ch	; 5607
	defb 010h,070h,09ch	; 560a
	defb 014h,06dh,09ch	; 560d
	defb 018h,06dh,09ch	; 5610
	defb 018h,070h,09ch	; 5613
	defb 01ch,06dh,09ch	; 5616
	defb 020h,06dh,09ch	; 5619
	defb 020h,070h,09ch	; 561c
	defb 024h,06dh,09ch	; 561f
	defb 028h,06dh,09ch	; 5622
	defb 02ch,06dh,09ch	; 5625
	defb 030h,06dh,09ch	; 5628
	defb 030h,07fh,09ch	; 562b
	defb 0ffh	; 562e

; ----------------------------------------------------------------------
; DATOS decorado_20: Decorado de la sala 0x20: columna y lista de piezas
;   0x562f..0x5648  (25 bytes)
DATA_decorado_20:
	defb 000h,06dh,09ch	; 562f
	defb 000h,078h,09ch	; 5632
	defb 000h,0cfh,09ch	; 5635
	defb 004h,06dh,09ch	; 5638
	defb 008h,06dh,09ch	; 563b
	defb 00ch,06dh,09ch	; 563e
	defb 010h,06dh,09ch	; 5641
	defb 010h,07fh,09ch	; 5644
	defb 0ffh	; 5647

; ----------------------------------------------------------------------
; DATOS decorado_21: Decorado de la sala 0x21: columna y lista de piezas
;   0x5648..0x5661  (25 bytes)
DATA_decorado_21:
	defb 000h,06dh,09ch	; 5648
	defb 000h,078h,09ch	; 564b
	defb 000h,0cfh,09ch	; 564e
	defb 004h,06dh,09ch	; 5651
	defb 008h,06dh,09ch	; 5654
	defb 00ch,06dh,09ch	; 5657
	defb 010h,06dh,09ch	; 565a
	defb 010h,07fh,09ch	; 565d
	defb 0ffh	; 5660

; ----------------------------------------------------------------------
; DATOS decorado_22: Decorado de la sala 0x22: columna y lista de piezas
;   0x5661..0x567a  (25 bytes)
DATA_decorado_22:
	defb 000h,06dh,09ch	; 5661
	defb 000h,078h,09ch	; 5664
	defb 000h,0cfh,09ch	; 5667
	defb 004h,06dh,09ch	; 566a
	defb 008h,06dh,09ch	; 566d
	defb 00ch,06dh,09ch	; 5670
	defb 010h,06dh,09ch	; 5673
	defb 010h,07fh,09ch	; 5676
	defb 0ffh	; 5679

; ----------------------------------------------------------------------
; DATOS decorado_23: Decorado de la sala 0x23: columna y lista de piezas
;   0x567a..0x569c  (34 bytes)
DATA_decorado_23:
	defb 000h,06dh,09ch	; 567a
	defb 000h,078h,09ch	; 567d
	defb 000h,0cfh,09ch	; 5680
	defb 004h,06dh,09ch	; 5683
	defb 008h,06dh,09ch	; 5686
	defb 00ch,06dh,09ch	; 5689
	defb 010h,06dh,09ch	; 568c
	defb 014h,06dh,09ch	; 568f
	defb 018h,06dh,09ch	; 5692
	defb 018h,073h,09ch	; 5695
	defb 018h,0cch,09ch	; 5698
	defb 0ffh	; 569b

; ----------------------------------------------------------------------
; DATOS decorado_24: Decorado de la sala 0x24: columna y lista de piezas
;   0x569c..0x56ca  (46 bytes)
DATA_decorado_24:
	defb 000h,06dh,09ch	; 569c
	defb 004h,06dh,09ch	; 569f
	defb 008h,06dh,09ch	; 56a2
	defb 00ch,06dh,09ch	; 56a5
	defb 010h,06dh,09ch	; 56a8
	defb 014h,06dh,09ch	; 56ab
	defb 018h,06dh,09ch	; 56ae
	defb 018h,096h,09ch	; 56b1
	defb 01ch,06dh,09ch	; 56b4
	defb 020h,06dh,09ch	; 56b7
	defb 020h,070h,09ch	; 56ba
	defb 024h,06dh,09ch	; 56bd
	defb 028h,06dh,09ch	; 56c0
	defb 02ch,06dh,09ch	; 56c3
	defb 02ch,07fh,09ch	; 56c6
	defb 0ffh	; 56c9

; ----------------------------------------------------------------------
; DATOS decorado_25: Decorado de la sala 0x25: columna y lista de piezas
;   0x56ca..0x571c  (82 bytes)
DATA_decorado_25:
	defb 000h,0fdh,09bh	; 56ca
	defb 000h,0efh,09ah	; 56cd
	defb 000h,0f2h,09ah	; 56d0
	defb 001h,05ah,09bh	; 56d3
	defb 004h,0fdh,09bh	; 56d6
	defb 004h,0f6h,09ah	; 56d9
	defb 004h,02fh,09ch	; 56dc
	defb 006h,0d2h,09ch	; 56df
	defb 008h,0fdh,09bh	; 56e2
	defb 008h,0efh,09ah	; 56e5
	defb 008h,02fh,09ch	; 56e8
	defb 008h,0d6h,09ch	; 56eb
	defb 00ah,02fh,09ch	; 56ee
	defb 00ah,0d2h,09ch	; 56f1
	defb 00ch,0fdh,09bh	; 56f4
	defb 00ch,0d2h,09ch	; 56f7
	defb 00ch,0f6h,09ah	; 56fa
	defb 00ch,02fh,09ch	; 56fd
	defb 00ch,0d6h,09ch	; 5700
	defb 00ch,08ch,09ch	; 5703
	defb 00eh,0d6h,09ch	; 5706
	defb 010h,0fdh,09bh	; 5709
	defb 010h,0f6h,09ah	; 570c
	defb 010h,02fh,09ch	; 570f
	defb 010h,0d2h,09ch	; 5712
	defb 010h,0d6h,09ch	; 5715
	defb 010h,0dfh,09ch	; 5718
	defb 0ffh	; 571b

; ----------------------------------------------------------------------
; DATOS decorado_26: Decorado de la sala 0x26: columna y lista de piezas
;   0x571c..0x576e  (82 bytes)
DATA_decorado_26:
	defb 000h,06ah,09ch	; 571c
	defb 000h,0aeh,09ch	; 571f
	defb 000h,0efh,09ah	; 5722
	defb 004h,099h,09ch	; 5725
	defb 004h,0b1h,09ch	; 5728
	defb 004h,0f6h,09ah	; 572b
	defb 008h,033h,09ch	; 572e
	defb 008h,0efh,09ah	; 5731
	defb 00ah,033h,09ch	; 5734
	defb 00ch,06ah,09ch	; 5737
	defb 00ch,0aeh,09ch	; 573a
	defb 00ch,0f6h,09ah	; 573d
	defb 010h,099h,09ch	; 5740
	defb 010h,0b1h,09ch	; 5743
	defb 010h,0efh,09ah	; 5746
	defb 014h,0c9h,09bh	; 5749
	defb 014h,0f6h,09ah	; 574c
	defb 014h,033h,09ch	; 574f
	defb 018h,0c9h,09bh	; 5752
	defb 018h,0efh,09ah	; 5755
	defb 01ch,0c9h,09bh	; 5758
	defb 01ch,0f6h,09ah	; 575b
	defb 020h,0c9h,09bh	; 575e
	defb 020h,0efh,09ah	; 5761
	defb 024h,032h,09bh	; 5764
	defb 024h,0e8h,09bh	; 5767
	defb 024h,0f6h,09ah	; 576a
	defb 0ffh	; 576d

; ----------------------------------------------------------------------
; DATOS decorado_27: Decorado de la sala 0x27: columna y lista de piezas
;   0x576e..0x57c3  (85 bytes)
DATA_decorado_27:
	defb 000h,0fdh,09bh	; 576e
	defb 000h,0ech,09ah	; 5771
	defb 000h,082h,09ch	; 5774
	defb 004h,0fdh,09bh	; 5777
	defb 004h,0e2h,09bh	; 577a
	defb 004h,082h,09ch	; 577d
	defb 008h,0fdh,09bh	; 5780
	defb 008h,0ech,09ah	; 5783
	defb 008h,082h,09ch	; 5786
	defb 00ch,0fdh,09bh	; 5789
	defb 00ch,0e2h,09bh	; 578c
	defb 00ch,082h,09ch	; 578f
	defb 010h,0fdh,09bh	; 5792
	defb 010h,0ech,09ah	; 5795
	defb 010h,082h,09ch	; 5798
	defb 014h,0fdh,09bh	; 579b
	defb 014h,0e2h,09bh	; 579e
	defb 014h,082h,09ch	; 57a1
	defb 018h,0fdh,09bh	; 57a4
	defb 018h,0ech,09ah	; 57a7
	defb 018h,082h,09ch	; 57aa
	defb 01ch,0fdh,09bh	; 57ad
	defb 01ch,0e2h,09bh	; 57b0
	defb 01ch,082h,09ch	; 57b3
	defb 020h,0fdh,09bh	; 57b6
	defb 020h,0efh,09ah	; 57b9
	defb 020h,082h,09ch	; 57bc
	defb 020h,062h,09ch	; 57bf
	defb 0ffh	; 57c2

; ----------------------------------------------------------------------
; DATOS decorado_28: Decorado de la sala 0x28: columna y lista de piezas
;   0x57c3..0x586f  (172 bytes)
DATA_decorado_28:
	defb 000h,032h,09bh	; 57c3
	defb 000h,06ah,09ch	; 57c6
	defb 000h,0bah,09ch	; 57c9
	defb 000h,0efh,09ah	; 57cc
	defb 004h,032h,09bh	; 57cf
	defb 004h,099h,09ch	; 57d2
	defb 004h,0f6h,09ah	; 57d5
	defb 007h,0bah,09ch	; 57d8
	defb 008h,032h,09bh	; 57db
	defb 008h,06ah,09ch	; 57de
	defb 008h,0efh,09ah	; 57e1
	defb 008h,0bah,09ch	; 57e4
	defb 00ch,032h,09bh	; 57e7
	defb 00ch,099h,09ch	; 57ea
	defb 00ch,0f6h,09ah	; 57ed
	defb 00fh,0bah,09ch	; 57f0
	defb 010h,032h,09bh	; 57f3
	defb 010h,06ah,09ch	; 57f6
	defb 010h,0efh,09ah	; 57f9
	defb 010h,0bah,09ch	; 57fc
	defb 014h,032h,09bh	; 57ff
	defb 014h,099h,09ch	; 5802
	defb 014h,0f6h,09ah	; 5805
	defb 017h,0bah,09ch	; 5808
	defb 018h,032h,09bh	; 580b
	defb 018h,06ah,09ch	; 580e
	defb 018h,0bah,09ch	; 5811
	defb 018h,0efh,09ah	; 5814
	defb 01ch,032h,09bh	; 5817
	defb 01ch,099h,09ch	; 581a
	defb 01ch,0f6h,09ah	; 581d
	defb 01fh,0bah,09ch	; 5820
	defb 020h,014h,09ch	; 5823
	defb 020h,0efh,09ah	; 5826
	defb 024h,032h,09bh	; 5829
	defb 024h,0ebh,09bh	; 582c
	defb 024h,0f6h,09ah	; 582f
	defb 028h,032h,09bh	; 5832
	defb 028h,0efh,09ah	; 5835
	defb 02ch,032h,09bh	; 5838
	defb 02ch,0ebh,09bh	; 583b
	defb 02ch,0f6h,09ah	; 583e
	defb 030h,00eh,09ch	; 5841
	defb 030h,0efh,09ah	; 5844
	defb 034h,032h,09bh	; 5847
	defb 034h,08ch,09ch	; 584a
	defb 034h,0f6h,09ah	; 584d
	defb 038h,032h,09bh	; 5850
	defb 038h,043h,09bh	; 5853
	defb 038h,0efh,09ah	; 5856
	defb 03ch,032h,09bh	; 5859
	defb 03ch,046h,09bh	; 585c
	defb 03ch,0f6h,09ah	; 585f
	defb 040h,032h,09bh	; 5862
	defb 040h,0ebh,09bh	; 5865
	defb 040h,0efh,09ah	; 5868
	defb 041h,091h,09bh	; 586b
	defb 0ffh	; 586e

; ----------------------------------------------------------------------
; DATOS decorado_29: Decorado de la sala 0x29: columna y lista de piezas
;   0x586f..0x588e  (31 bytes)
DATA_decorado_29:
	defb 000h,06dh,09ch	; 586f
	defb 000h,078h,09ch	; 5872
	defb 000h,0cfh,09ch	; 5875
	defb 004h,06dh,09ch	; 5878
	defb 008h,06dh,09ch	; 587b
	defb 00ch,06dh,09ch	; 587e
	defb 010h,06dh,09ch	; 5881
	defb 010h,070h,09ch	; 5884
	defb 014h,06dh,09ch	; 5887
	defb 014h,07fh,09ch	; 588a
	defb 0ffh	; 588d

; ----------------------------------------------------------------------
; DATOS decorado_2A: Decorado de la sala 0x2A: columna y lista de piezas
;   0x588e..0x58a7  (25 bytes)
DATA_decorado_2A:
	defb 000h,06dh,09ch	; 588e
	defb 000h,07fh,09ch	; 5891
	defb 004h,06dh,09ch	; 5894
	defb 008h,06dh,09ch	; 5897
	defb 008h,070h,09ch	; 589a
	defb 00ch,06dh,09ch	; 589d
	defb 010h,073h,09ch	; 58a0
	defb 010h,0cch,09ch	; 58a3
	defb 0ffh	; 58a6

; ----------------------------------------------------------------------
; DATOS decorado_2B: Decorado de la sala 0x2B: columna y lista de piezas
;   0x58a7..0x58db  (52 bytes)
DATA_decorado_2B:
	defb 000h,06dh,09ch	; 58a7
	defb 000h,078h,09ch	; 58aa
	defb 000h,0cfh,09ch	; 58ad
	defb 004h,06dh,09ch	; 58b0
	defb 008h,06dh,09ch	; 58b3
	defb 00ch,06dh,09ch	; 58b6
	defb 010h,06dh,09ch	; 58b9
	defb 014h,06dh,09ch	; 58bc
	defb 018h,06dh,09ch	; 58bf
	defb 01ch,06dh,09ch	; 58c2
	defb 020h,06dh,09ch	; 58c5
	defb 024h,06dh,09ch	; 58c8
	defb 028h,06dh,09ch	; 58cb
	defb 02ch,06dh,09ch	; 58ce
	defb 02ch,070h,09ch	; 58d1
	defb 030h,06dh,09ch	; 58d4
	defb 030h,07fh,09ch	; 58d7
	defb 0ffh	; 58da

; ----------------------------------------------------------------------
; DATOS decorado_2C: Decorado de la sala 0x2C: columna y lista de piezas
;   0x58db..0x58fd  (34 bytes)
DATA_decorado_2C:
	defb 000h,06dh,09ch	; 58db
	defb 000h,07fh,09ch	; 58de
	defb 004h,06dh,09ch	; 58e1
	defb 004h,070h,09ch	; 58e4
	defb 008h,06dh,09ch	; 58e7
	defb 00ch,06dh,09ch	; 58ea
	defb 010h,06dh,09ch	; 58ed
	defb 014h,06dh,09ch	; 58f0
	defb 018h,06dh,09ch	; 58f3
	defb 01ch,073h,09ch	; 58f6
	defb 01ch,0cch,09ch	; 58f9
	defb 0ffh	; 58fc

; ----------------------------------------------------------------------
; DATOS decorado_2D: Decorado de la sala 0x2D: columna y lista de piezas
;   0x58fd..0x5916  (25 bytes)
DATA_decorado_2D:
	defb 000h,06dh,09ch	; 58fd
	defb 000h,07fh,09ch	; 5900
	defb 004h,06dh,09ch	; 5903
	defb 004h,070h,09ch	; 5906
	defb 008h,06dh,09ch	; 5909
	defb 00ch,06dh,09ch	; 590c
	defb 010h,073h,09ch	; 590f
	defb 010h,0cch,09ch	; 5912
	defb 0ffh	; 5915

; ----------------------------------------------------------------------
; DATOS decorado_2E: Decorado de la sala 0x2E: columna y lista de piezas
;   0x5916..0x5932  (28 bytes)
DATA_decorado_2E:
	defb 000h,06dh,09ch	; 5916
	defb 000h,078h,09ch	; 5919
	defb 000h,0cfh,09ch	; 591c
	defb 004h,06dh,09ch	; 591f
	defb 008h,06dh,09ch	; 5922
	defb 00ch,06dh,09ch	; 5925
	defb 010h,06dh,09ch	; 5928
	defb 014h,06dh,09ch	; 592b
	defb 014h,07fh,09ch	; 592e
	defb 0ffh	; 5931

; ----------------------------------------------------------------------
; DATOS decorado_2F: Decorado de la sala 0x2F: columna y lista de piezas
;   0x5932..0x5975  (67 bytes)
DATA_decorado_2F:
	defb 000h,06dh,09ch	; 5932
	defb 000h,078h,09ch	; 5935
	defb 000h,0cfh,09ch	; 5938
	defb 004h,06dh,09ch	; 593b
	defb 008h,06dh,09ch	; 593e
	defb 00ch,06dh,09ch	; 5941
	defb 010h,06dh,09ch	; 5944
	defb 014h,06dh,09ch	; 5947
	defb 018h,06dh,09ch	; 594a
	defb 01ch,06dh,09ch	; 594d
	defb 020h,06dh,09ch	; 5950
	defb 024h,06dh,09ch	; 5953
	defb 028h,06dh,09ch	; 5956
	defb 02ch,06dh,09ch	; 5959
	defb 030h,06dh,09ch	; 595c
	defb 030h,070h,09ch	; 595f
	defb 034h,06dh,09ch	; 5962
	defb 034h,070h,09ch	; 5965
	defb 038h,06dh,09ch	; 5968
	defb 038h,070h,09ch	; 596b
	defb 03ch,06dh,09ch	; 596e
	defb 03ch,07fh,09ch	; 5971
	defb 0ffh	; 5974

; ----------------------------------------------------------------------
; DATOS decorado_30: Decorado de la sala 0x30: columna y lista de piezas
;   0x5975..0x5994  (31 bytes)
DATA_decorado_30:
	defb 000h,06dh,09ch	; 5975
	defb 000h,07fh,09ch	; 5978
	defb 004h,06dh,09ch	; 597b
	defb 008h,06dh,09ch	; 597e
	defb 00ch,06dh,09ch	; 5981
	defb 010h,06dh,09ch	; 5984
	defb 014h,06dh,09ch	; 5987
	defb 018h,06dh,09ch	; 598a
	defb 01ch,073h,09ch	; 598d
	defb 01ch,0cch,09ch	; 5990
	defb 0ffh	; 5993

; ----------------------------------------------------------------------
; DATOS decorado_31: Decorado de la sala 0x31: columna y lista de piezas
;   0x5994..0x59b3  (31 bytes)
DATA_decorado_31:
	defb 000h,06dh,09ch	; 5994
	defb 000h,07fh,09ch	; 5997
	defb 004h,06dh,09ch	; 599a
	defb 008h,06dh,09ch	; 599d
	defb 00ch,06dh,09ch	; 59a0
	defb 010h,06dh,09ch	; 59a3
	defb 014h,06dh,09ch	; 59a6
	defb 018h,06dh,09ch	; 59a9
	defb 01ch,073h,09ch	; 59ac
	defb 01ch,0cch,09ch	; 59af
	defb 0ffh	; 59b2

; ----------------------------------------------------------------------
; DATOS decorado_32: Decorado de la sala 0x32: columna y lista de piezas
;   0x59b3..0x59d8  (37 bytes)
DATA_decorado_32:
	defb 000h,06dh,09ch	; 59b3
	defb 000h,07fh,09ch	; 59b6
	defb 004h,06dh,09ch	; 59b9
	defb 004h,0bdh,09ch	; 59bc
	defb 008h,06dh,09ch	; 59bf
	defb 00ch,06dh,09ch	; 59c2
	defb 010h,06dh,09ch	; 59c5
	defb 014h,06dh,09ch	; 59c8
	defb 018h,06dh,09ch	; 59cb
	defb 01ch,06dh,09ch	; 59ce
	defb 01ch,073h,09ch	; 59d1
	defb 01ch,0cch,09ch	; 59d4
	defb 0ffh	; 59d7

; ----------------------------------------------------------------------
; DATOS decorado_33: Decorado de la sala 0x33: columna y lista de piezas
;   0x59d8..0x5a0f  (55 bytes)
DATA_decorado_33:
	defb 000h,03ch,09bh	; 59d8
	defb 004h,0c9h,09bh	; 59db
	defb 004h,0c4h,09bh	; 59de
	defb 008h,0c9h,09bh	; 59e1
	defb 008h,026h,09ch	; 59e4
	defb 00ch,0c9h,09bh	; 59e7
	defb 00eh,050h,09bh	; 59ea
	defb 00eh,0f7h,09bh	; 59ed
	defb 00fh,054h,09bh	; 59f0
	defb 010h,0c9h,09bh	; 59f3
	defb 014h,0c9h,09bh	; 59f6
	defb 018h,0c9h,09bh	; 59f9
	defb 01ch,0c9h,09bh	; 59fc
	defb 01ch,0c4h,09bh	; 59ff
	defb 020h,0c9h,09bh	; 5a02
	defb 022h,050h,09bh	; 5a05
	defb 022h,0f7h,09bh	; 5a08
	defb 023h,054h,09bh	; 5a0b
	defb 0ffh	; 5a0e

; ----------------------------------------------------------------------
; DATOS decorado_34: Decorado de la sala 0x34: columna y lista de piezas
;   0x5a0f..0x5a40  (49 bytes)
DATA_decorado_34:
	defb 000h,032h,09bh	; 5a0f
	defb 000h,0e7h,09ah	; 5a12
	defb 000h,0b0h,09bh	; 5a15
	defb 004h,032h,09bh	; 5a18
	defb 004h,0b0h,09bh	; 5a1b
	defb 008h,032h,09bh	; 5a1e
	defb 008h,0b0h,09bh	; 5a21
	defb 008h,0f9h,09ah	; 5a24
	defb 008h,0b0h,09bh	; 5a27
	defb 009h,00bh,09ch	; 5a2a
	defb 00ah,054h,09bh	; 5a2d
	defb 00bh,054h,09bh	; 5a30
	defb 00ch,077h,09bh	; 5a33
	defb 010h,077h,09bh	; 5a36
	defb 014h,077h,09bh	; 5a39
	defb 018h,067h,09bh	; 5a3c
	defb 0ffh	; 5a3f

; ----------------------------------------------------------------------
; DATOS decorado_35: Decorado de la sala 0x35: columna y lista de piezas
;   0x5a40..0x5a83  (67 bytes)
DATA_decorado_35:
	defb 000h,032h,09bh	; 5a40
	defb 000h,0e7h,09ah	; 5a43
	defb 000h,0b0h,09bh	; 5a46
	defb 004h,032h,09bh	; 5a49
	defb 004h,0b0h,09bh	; 5a4c
	defb 008h,0f9h,09ah	; 5a4f
	defb 008h,0b0h,09bh	; 5a52
	defb 009h,00bh,09ch	; 5a55
	defb 00ah,054h,09bh	; 5a58
	defb 00bh,054h,09bh	; 5a5b
	defb 00ch,06eh,09bh	; 5a5e
	defb 010h,077h,09bh	; 5a61
	defb 014h,077h,09bh	; 5a64
	defb 014h,086h,09ch	; 5a67
	defb 018h,077h,09bh	; 5a6a
	defb 01ch,077h,09bh	; 5a6d
	defb 01ch,090h,09ch	; 5a70
	defb 01ch,062h,09ch	; 5a73
	defb 020h,077h,09bh	; 5a76
	defb 020h,090h,09ch	; 5a79
	defb 024h,077h,09bh	; 5a7c
	defb 027h,0d3h,09bh	; 5a7f
	defb 0ffh	; 5a82

; ----------------------------------------------------------------------
; DATOS decorado_36: Decorado de la sala 0x36: columna y lista de piezas
;   0x5a83..0x5ad8  (85 bytes)
DATA_decorado_36:
	defb 000h,032h,09bh	; 5a83
	defb 000h,0efh,09ah	; 5a86
	defb 004h,032h,09bh	; 5a89
	defb 004h,0ech,09ah	; 5a8c
	defb 008h,032h,09bh	; 5a8f
	defb 008h,0e2h,09bh	; 5a92
	defb 00ch,0f9h,09ah	; 5a95
	defb 010h,000h,09bh	; 5a98
	defb 014h,005h,09bh	; 5a9b
	defb 018h,005h,09bh	; 5a9e
	defb 01ch,005h,09bh	; 5aa1
	defb 020h,005h,09bh	; 5aa4
	defb 024h,005h,09bh	; 5aa7
	defb 028h,005h,09bh	; 5aaa
	defb 02ch,00ah,09bh	; 5aad
	defb 030h,00fh,09bh	; 5ab0
	defb 034h,005h,09bh	; 5ab3
	defb 038h,00ah,09bh	; 5ab6
	defb 03ch,00fh,09bh	; 5ab9
	defb 040h,005h,09bh	; 5abc
	defb 044h,00ah,09bh	; 5abf
	defb 048h,00fh,09bh	; 5ac2
	defb 04ch,005h,09bh	; 5ac5
	defb 050h,0beh,09ah	; 5ac8
	defb 050h,014h,09bh	; 5acb
	defb 054h,0c3h,09ah	; 5ace
	defb 058h,0c8h,09ah	; 5ad1
	defb 05ch,0cdh,09ah	; 5ad4
	defb 0ffh	; 5ad7

; ----------------------------------------------------------------------
; DATOS decorado_37: Decorado de la sala 0x37: columna y lista de piezas
;   0x5ad8..0x5c41  (361 bytes)
DATA_decorado_37:
	defb 000h,032h,09bh	; 5ad8
	defb 000h,06ah,09ch	; 5adb
	defb 000h,0bah,09ch	; 5ade
	defb 000h,0efh,09ah	; 5ae1
	defb 004h,032h,09bh	; 5ae4
	defb 004h,099h,09ch	; 5ae7
	defb 004h,0f6h,09ah	; 5aea
	defb 007h,0bah,09ch	; 5aed
	defb 008h,032h,09bh	; 5af0
	defb 008h,06ah,09ch	; 5af3
	defb 008h,0bah,09ch	; 5af6
	defb 008h,0efh,09ah	; 5af9
	defb 00ch,032h,09bh	; 5afc
	defb 00ch,099h,09ch	; 5aff
	defb 00ch,0f6h,09ah	; 5b02
	defb 00fh,0bah,09ch	; 5b05
	defb 010h,032h,09bh	; 5b08
	defb 010h,06ah,09ch	; 5b0b
	defb 010h,0bah,09ch	; 5b0e
	defb 010h,0efh,09ah	; 5b11
	defb 014h,032h,09bh	; 5b14
	defb 014h,099h,09ch	; 5b17
	defb 014h,0f6h,09ah	; 5b1a
	defb 017h,0bah,09ch	; 5b1d
	defb 018h,032h,09bh	; 5b20
	defb 018h,06ah,09ch	; 5b23
	defb 018h,0bah,09ch	; 5b26
	defb 018h,0efh,09ah	; 5b29
	defb 01ch,032h,09bh	; 5b2c
	defb 01ch,099h,09ch	; 5b2f
	defb 01ch,0f6h,09ah	; 5b32
	defb 01fh,0bah,09ch	; 5b35
	defb 020h,032h,09bh	; 5b38
	defb 020h,06ah,09ch	; 5b3b
	defb 020h,0bah,09ch	; 5b3e
	defb 020h,0efh,09ah	; 5b41
	defb 024h,032h,09bh	; 5b44
	defb 024h,099h,09ch	; 5b47
	defb 024h,0f6h,09ah	; 5b4a
	defb 027h,0bah,09ch	; 5b4d
	defb 028h,032h,09bh	; 5b50
	defb 028h,06ah,09ch	; 5b53
	defb 028h,0bah,09ch	; 5b56
	defb 028h,0efh,09ah	; 5b59
	defb 02ch,032h,09bh	; 5b5c
	defb 02ch,099h,09ch	; 5b5f
	defb 02ch,0f6h,09ah	; 5b62
	defb 02fh,0bah,09ch	; 5b65
	defb 030h,032h,09bh	; 5b68
	defb 030h,06ah,09ch	; 5b6b
	defb 030h,0bah,09ch	; 5b6e
	defb 030h,0efh,09ah	; 5b71
	defb 034h,032h,09bh	; 5b74
	defb 034h,099h,09ch	; 5b77
	defb 034h,0f6h,09ah	; 5b7a
	defb 037h,0bah,09ch	; 5b7d
	defb 038h,032h,09bh	; 5b80
	defb 038h,06ah,09ch	; 5b83
	defb 038h,0bah,09ch	; 5b86
	defb 038h,0efh,09ah	; 5b89
	defb 03ch,032h,09bh	; 5b8c
	defb 03ch,099h,09ch	; 5b8f
	defb 03ch,0ech,09ah	; 5b92
	defb 03fh,0bah,09ch	; 5b95
	defb 040h,032h,09bh	; 5b98
	defb 040h,06ah,09ch	; 5b9b
	defb 040h,0bah,09ch	; 5b9e
	defb 040h,0e2h,09bh	; 5ba1
	defb 044h,032h,09bh	; 5ba4
	defb 044h,099h,09ch	; 5ba7
	defb 044h,0f6h,09ah	; 5baa
	defb 047h,0bah,09ch	; 5bad
	defb 048h,032h,09bh	; 5bb0
	defb 048h,06ah,09ch	; 5bb3
	defb 048h,0bah,09ch	; 5bb6
	defb 048h,0efh,09ah	; 5bb9
	defb 04ch,032h,09bh	; 5bbc
	defb 04ch,099h,09ch	; 5bbf
	defb 04ch,0f6h,09ah	; 5bc2
	defb 04fh,0bah,09ch	; 5bc5
	defb 050h,032h,09bh	; 5bc8
	defb 050h,06ah,09ch	; 5bcb
	defb 050h,0bah,09ch	; 5bce
	defb 050h,0efh,09ah	; 5bd1
	defb 054h,032h,09bh	; 5bd4
	defb 054h,099h,09ch	; 5bd7
	defb 054h,0f6h,09ah	; 5bda
	defb 057h,0bah,09ch	; 5bdd
	defb 058h,032h,09bh	; 5be0
	defb 058h,06ah,09ch	; 5be3
	defb 058h,0bah,09ch	; 5be6
	defb 058h,0efh,09ah	; 5be9
	defb 05ch,032h,09bh	; 5bec
	defb 05ch,099h,09ch	; 5bef
	defb 05ch,0f6h,09ah	; 5bf2
	defb 05fh,0bah,09ch	; 5bf5
	defb 060h,032h,09bh	; 5bf8
	defb 060h,06ah,09ch	; 5bfb
	defb 060h,0bah,09ch	; 5bfe
	defb 060h,0efh,09ah	; 5c01
	defb 064h,032h,09bh	; 5c04
	defb 064h,099h,09ch	; 5c07
	defb 064h,0f6h,09ah	; 5c0a
	defb 067h,0bah,09ch	; 5c0d
	defb 068h,032h,09bh	; 5c10
	defb 068h,06ah,09ch	; 5c13
	defb 068h,0bah,09ch	; 5c16
	defb 068h,0efh,09ah	; 5c19
	defb 06ch,032h,09bh	; 5c1c
	defb 06ch,099h,09ch	; 5c1f
	defb 06ch,0f6h,09ah	; 5c22
	defb 06fh,0bah,09ch	; 5c25
	defb 070h,032h,09bh	; 5c28
	defb 070h,06ah,09ch	; 5c2b
	defb 070h,0bah,09ch	; 5c2e
	defb 070h,0efh,09ah	; 5c31
	defb 074h,032h,09bh	; 5c34
	defb 074h,099h,09ch	; 5c37
	defb 074h,0f6h,09ah	; 5c3a
	defb 077h,0bah,09ch	; 5c3d
	defb 0ffh	; 5c40

; ----------------------------------------------------------------------
; DATOS decorado_38: Decorado de la sala 0x38: columna y lista de piezas
;   0x5c41..0x5daa  (361 bytes)
DATA_decorado_38:
	defb 000h,032h,09bh	; 5c41
	defb 000h,06ah,09ch	; 5c44
	defb 000h,0bah,09ch	; 5c47
	defb 000h,0efh,09ah	; 5c4a
	defb 004h,032h,09bh	; 5c4d
	defb 004h,099h,09ch	; 5c50
	defb 004h,0f6h,09ah	; 5c53
	defb 007h,0bah,09ch	; 5c56
	defb 008h,032h,09bh	; 5c59
	defb 008h,06ah,09ch	; 5c5c
	defb 008h,0bah,09ch	; 5c5f
	defb 008h,0efh,09ah	; 5c62
	defb 00ch,032h,09bh	; 5c65
	defb 00ch,099h,09ch	; 5c68
	defb 00ch,0f6h,09ah	; 5c6b
	defb 00fh,0bah,09ch	; 5c6e
	defb 010h,032h,09bh	; 5c71
	defb 010h,06ah,09ch	; 5c74
	defb 010h,0bah,09ch	; 5c77
	defb 010h,0efh,09ah	; 5c7a
	defb 014h,032h,09bh	; 5c7d
	defb 014h,099h,09ch	; 5c80
	defb 014h,0f6h,09ah	; 5c83
	defb 017h,0bah,09ch	; 5c86
	defb 018h,032h,09bh	; 5c89
	defb 018h,06ah,09ch	; 5c8c
	defb 018h,0bah,09ch	; 5c8f
	defb 018h,0efh,09ah	; 5c92
	defb 01ch,032h,09bh	; 5c95
	defb 01ch,099h,09ch	; 5c98
	defb 01ch,0f6h,09ah	; 5c9b
	defb 01fh,0bah,09ch	; 5c9e
	defb 020h,032h,09bh	; 5ca1
	defb 020h,06ah,09ch	; 5ca4
	defb 020h,0bah,09ch	; 5ca7
	defb 020h,0efh,09ah	; 5caa
	defb 024h,032h,09bh	; 5cad
	defb 024h,099h,09ch	; 5cb0
	defb 024h,0f6h,09ah	; 5cb3
	defb 027h,0bah,09ch	; 5cb6
	defb 028h,032h,09bh	; 5cb9
	defb 028h,06ah,09ch	; 5cbc
	defb 028h,0bah,09ch	; 5cbf
	defb 028h,0efh,09ah	; 5cc2
	defb 02ch,032h,09bh	; 5cc5
	defb 02ch,099h,09ch	; 5cc8
	defb 02ch,0f6h,09ah	; 5ccb
	defb 02fh,0bah,09ch	; 5cce
	defb 030h,032h,09bh	; 5cd1
	defb 030h,06ah,09ch	; 5cd4
	defb 030h,0bah,09ch	; 5cd7
	defb 030h,0efh,09ah	; 5cda
	defb 034h,032h,09bh	; 5cdd
	defb 034h,099h,09ch	; 5ce0
	defb 034h,0ech,09ah	; 5ce3
	defb 037h,0bah,09ch	; 5ce6
	defb 038h,032h,09bh	; 5ce9
	defb 038h,06ah,09ch	; 5cec
	defb 038h,0bah,09ch	; 5cef
	defb 038h,0e2h,09bh	; 5cf2
	defb 03ch,032h,09bh	; 5cf5
	defb 03ch,099h,09ch	; 5cf8
	defb 03ch,0ech,09ah	; 5cfb
	defb 03fh,0bah,09ch	; 5cfe
	defb 040h,032h,09bh	; 5d01
	defb 040h,06ah,09ch	; 5d04
	defb 040h,0bah,09ch	; 5d07
	defb 040h,0e2h,09bh	; 5d0a
	defb 044h,032h,09bh	; 5d0d
	defb 044h,099h,09ch	; 5d10
	defb 044h,0f6h,09ah	; 5d13
	defb 047h,0bah,09ch	; 5d16
	defb 048h,032h,09bh	; 5d19
	defb 048h,06ah,09ch	; 5d1c
	defb 048h,0bah,09ch	; 5d1f
	defb 048h,0efh,09ah	; 5d22
	defb 04ch,032h,09bh	; 5d25
	defb 04ch,099h,09ch	; 5d28
	defb 04ch,0f6h,09ah	; 5d2b
	defb 04fh,0bah,09ch	; 5d2e
	defb 050h,032h,09bh	; 5d31
	defb 050h,06ah,09ch	; 5d34
	defb 050h,0bah,09ch	; 5d37
	defb 050h,0efh,09ah	; 5d3a
	defb 054h,032h,09bh	; 5d3d
	defb 054h,099h,09ch	; 5d40
	defb 054h,0f6h,09ah	; 5d43
	defb 057h,0bah,09ch	; 5d46
	defb 058h,032h,09bh	; 5d49
	defb 058h,06ah,09ch	; 5d4c
	defb 058h,0bah,09ch	; 5d4f
	defb 058h,0efh,09ah	; 5d52
	defb 05ch,032h,09bh	; 5d55
	defb 05ch,099h,09ch	; 5d58
	defb 05ch,0f6h,09ah	; 5d5b
	defb 05fh,0bah,09ch	; 5d5e
	defb 060h,032h,09bh	; 5d61
	defb 060h,06ah,09ch	; 5d64
	defb 060h,0bah,09ch	; 5d67
	defb 060h,0efh,09ah	; 5d6a
	defb 064h,032h,09bh	; 5d6d
	defb 064h,099h,09ch	; 5d70
	defb 064h,0f6h,09ah	; 5d73
	defb 067h,0bah,09ch	; 5d76
	defb 068h,032h,09bh	; 5d79
	defb 068h,06ah,09ch	; 5d7c
	defb 068h,0bah,09ch	; 5d7f
	defb 068h,0efh,09ah	; 5d82
	defb 06ch,032h,09bh	; 5d85
	defb 06ch,099h,09ch	; 5d88
	defb 06ch,0f6h,09ah	; 5d8b
	defb 06fh,0bah,09ch	; 5d8e
	defb 070h,032h,09bh	; 5d91
	defb 070h,06ah,09ch	; 5d94
	defb 070h,0bah,09ch	; 5d97
	defb 070h,0efh,09ah	; 5d9a
	defb 074h,032h,09bh	; 5d9d
	defb 074h,099h,09ch	; 5da0
	defb 074h,0f6h,09ah	; 5da3
	defb 077h,0bah,09ch	; 5da6
	defb 0ffh	; 5da9

; ----------------------------------------------------------------------
; DATOS decorado_39: Decorado de la sala 0x39: columna y lista de piezas
;   0x5daa..0x5f13  (361 bytes)
DATA_decorado_39:
	defb 000h,032h,09bh	; 5daa
	defb 000h,06ah,09ch	; 5dad
	defb 000h,0bah,09ch	; 5db0
	defb 000h,0efh,09ah	; 5db3
	defb 004h,032h,09bh	; 5db6
	defb 004h,099h,09ch	; 5db9
	defb 004h,0f6h,09ah	; 5dbc
	defb 007h,0bah,09ch	; 5dbf
	defb 008h,032h,09bh	; 5dc2
	defb 008h,06ah,09ch	; 5dc5
	defb 008h,0bah,09ch	; 5dc8
	defb 008h,0efh,09ah	; 5dcb
	defb 00ch,032h,09bh	; 5dce
	defb 00ch,099h,09ch	; 5dd1
	defb 00ch,0f6h,09ah	; 5dd4
	defb 00fh,0bah,09ch	; 5dd7
	defb 010h,032h,09bh	; 5dda
	defb 010h,06ah,09ch	; 5ddd
	defb 010h,0bah,09ch	; 5de0
	defb 010h,0efh,09ah	; 5de3
	defb 014h,032h,09bh	; 5de6
	defb 014h,099h,09ch	; 5de9
	defb 014h,0f6h,09ah	; 5dec
	defb 017h,0bah,09ch	; 5def
	defb 018h,032h,09bh	; 5df2
	defb 018h,06ah,09ch	; 5df5
	defb 018h,0bah,09ch	; 5df8
	defb 018h,0efh,09ah	; 5dfb
	defb 01ch,032h,09bh	; 5dfe
	defb 01ch,099h,09ch	; 5e01
	defb 01ch,0f6h,09ah	; 5e04
	defb 01fh,0bah,09ch	; 5e07
	defb 020h,032h,09bh	; 5e0a
	defb 020h,06ah,09ch	; 5e0d
	defb 020h,0bah,09ch	; 5e10
	defb 020h,0efh,09ah	; 5e13
	defb 024h,032h,09bh	; 5e16
	defb 024h,099h,09ch	; 5e19
	defb 024h,0f6h,09ah	; 5e1c
	defb 027h,0bah,09ch	; 5e1f
	defb 028h,032h,09bh	; 5e22
	defb 028h,06ah,09ch	; 5e25
	defb 028h,0bah,09ch	; 5e28
	defb 028h,0efh,09ah	; 5e2b
	defb 02ch,032h,09bh	; 5e2e
	defb 02ch,099h,09ch	; 5e31
	defb 02ch,0f6h,09ah	; 5e34
	defb 02fh,0bah,09ch	; 5e37
	defb 030h,032h,09bh	; 5e3a
	defb 030h,06ah,09ch	; 5e3d
	defb 030h,0bah,09ch	; 5e40
	defb 030h,0efh,09ah	; 5e43
	defb 034h,032h,09bh	; 5e46
	defb 034h,099h,09ch	; 5e49
	defb 034h,0ech,09ah	; 5e4c
	defb 037h,0bah,09ch	; 5e4f
	defb 038h,032h,09bh	; 5e52
	defb 038h,06ah,09ch	; 5e55
	defb 038h,0bah,09ch	; 5e58
	defb 038h,0e2h,09bh	; 5e5b
	defb 03ch,032h,09bh	; 5e5e
	defb 03ch,099h,09ch	; 5e61
	defb 03ch,0f6h,09ah	; 5e64
	defb 03fh,0bah,09ch	; 5e67
	defb 040h,032h,09bh	; 5e6a
	defb 040h,06ah,09ch	; 5e6d
	defb 040h,0bah,09ch	; 5e70
	defb 040h,0efh,09ah	; 5e73
	defb 044h,032h,09bh	; 5e76
	defb 044h,099h,09ch	; 5e79
	defb 044h,0f6h,09ah	; 5e7c
	defb 047h,0bah,09ch	; 5e7f
	defb 048h,032h,09bh	; 5e82
	defb 048h,06ah,09ch	; 5e85
	defb 048h,0bah,09ch	; 5e88
	defb 048h,0efh,09ah	; 5e8b
	defb 04ch,032h,09bh	; 5e8e
	defb 04ch,099h,09ch	; 5e91
	defb 04ch,0f6h,09ah	; 5e94
	defb 04fh,0bah,09ch	; 5e97
	defb 050h,032h,09bh	; 5e9a
	defb 050h,06ah,09ch	; 5e9d
	defb 050h,0bah,09ch	; 5ea0
	defb 050h,0efh,09ah	; 5ea3
	defb 054h,032h,09bh	; 5ea6
	defb 054h,099h,09ch	; 5ea9
	defb 054h,0f6h,09ah	; 5eac
	defb 057h,0bah,09ch	; 5eaf
	defb 058h,032h,09bh	; 5eb2
	defb 058h,06ah,09ch	; 5eb5
	defb 058h,0bah,09ch	; 5eb8
	defb 058h,0efh,09ah	; 5ebb
	defb 05ch,032h,09bh	; 5ebe
	defb 05ch,099h,09ch	; 5ec1
	defb 05ch,0ech,09ah	; 5ec4
	defb 05fh,0bah,09ch	; 5ec7
	defb 060h,032h,09bh	; 5eca
	defb 060h,06ah,09ch	; 5ecd
	defb 060h,0bah,09ch	; 5ed0
	defb 060h,0e2h,09bh	; 5ed3
	defb 064h,032h,09bh	; 5ed6
	defb 064h,099h,09ch	; 5ed9
	defb 064h,0f6h,09ah	; 5edc
	defb 067h,0bah,09ch	; 5edf
	defb 068h,032h,09bh	; 5ee2
	defb 068h,06ah,09ch	; 5ee5
	defb 068h,0bah,09ch	; 5ee8
	defb 068h,0efh,09ah	; 5eeb
	defb 06ch,032h,09bh	; 5eee
	defb 06ch,099h,09ch	; 5ef1
	defb 06ch,0f6h,09ah	; 5ef4
	defb 06fh,0bah,09ch	; 5ef7
	defb 070h,032h,09bh	; 5efa
	defb 070h,06ah,09ch	; 5efd
	defb 070h,0bah,09ch	; 5f00
	defb 070h,0efh,09ah	; 5f03
	defb 074h,032h,09bh	; 5f06
	defb 074h,099h,09ch	; 5f09
	defb 074h,0f6h,09ah	; 5f0c
	defb 077h,0bah,09ch	; 5f0f
	defb 0ffh	; 5f12

; ----------------------------------------------------------------------
; DATOS decorado_3A: Decorado de la sala 0x3A: columna y lista de piezas
;   0x5f13..0x6000  (237 bytes)
DATA_decorado_3A:
	defb 000h,032h,09bh	; 5f13
	defb 000h,06ah,09ch	; 5f16
	defb 000h,0bah,09ch	; 5f19
	defb 000h,0efh,09ah	; 5f1c
	defb 004h,032h,09bh	; 5f1f
	defb 004h,099h,09ch	; 5f22
	defb 004h,0f6h,09ah	; 5f25
	defb 007h,0bah,09ch	; 5f28
	defb 008h,032h,09bh	; 5f2b
	defb 008h,06ah,09ch	; 5f2e
	defb 008h,0bah,09ch	; 5f31
	defb 008h,0efh,09ah	; 5f34
	defb 00ch,032h,09bh	; 5f37
	defb 00ch,099h,09ch	; 5f3a
	defb 00ch,0f6h,09ah	; 5f3d
	defb 00fh,0bah,09ch	; 5f40
	defb 010h,032h,09bh	; 5f43
	defb 010h,06ah,09ch	; 5f46
	defb 010h,0bah,09ch	; 5f49
	defb 010h,0efh,09ah	; 5f4c
	defb 014h,032h,09bh	; 5f4f
	defb 014h,099h,09ch	; 5f52
	defb 014h,0f6h,09ah	; 5f55
	defb 017h,0bah,09ch	; 5f58
	defb 018h,032h,09bh	; 5f5b
	defb 018h,06ah,09ch	; 5f5e
	defb 018h,0bah,09ch	; 5f61
	defb 018h,0efh,09ah	; 5f64
	defb 01ch,032h,09bh	; 5f67
	defb 01ch,099h,09ch	; 5f6a
	defb 01ch,0ech,09ah	; 5f6d
	defb 01fh,0bah,09ch	; 5f70
	defb 020h,032h,09bh	; 5f73
	defb 020h,06ah,09ch	; 5f76
	defb 020h,0bah,09ch	; 5f79
	defb 020h,0e2h,09bh	; 5f7c
	defb 024h,032h,09bh	; 5f7f
	defb 024h,099h,09ch	; 5f82
	defb 024h,0f6h,09ah	; 5f85
	defb 027h,0bah,09ch	; 5f88
	defb 028h,032h,09bh	; 5f8b
	defb 028h,06ah,09ch	; 5f8e
	defb 028h,0bah,09ch	; 5f91
	defb 028h,0efh,09ah	; 5f94
	defb 02ch,032h,09bh	; 5f97
	defb 02ch,099h,09ch	; 5f9a
	defb 02ch,0f6h,09ah	; 5f9d
	defb 02fh,0bah,09ch	; 5fa0
	defb 030h,032h,09bh	; 5fa3
	defb 030h,06ah,09ch	; 5fa6
	defb 030h,0bah,09ch	; 5fa9
	defb 030h,0efh,09ah	; 5fac
	defb 034h,032h,09bh	; 5faf
	defb 034h,099h,09ch	; 5fb2
	defb 034h,0f6h,09ah	; 5fb5
	defb 037h,0bah,09ch	; 5fb8
	defb 038h,032h,09bh	; 5fbb
	defb 038h,06ah,09ch	; 5fbe
	defb 038h,0bah,09ch	; 5fc1
	defb 038h,0efh,09ah	; 5fc4
	defb 03ch,032h,09bh	; 5fc7
	defb 03ch,099h,09ch	; 5fca
	defb 03ch,0f6h,09ah	; 5fcd
	defb 03fh,0bah,09ch	; 5fd0
	defb 040h,032h,09bh	; 5fd3
	defb 040h,06ah,09ch	; 5fd6
	defb 040h,0bah,09ch	; 5fd9
	defb 040h,0efh,09ah	; 5fdc
	defb 044h,032h,09bh	; 5fdf
	defb 044h,099h,09ch	; 5fe2
	defb 044h,0f6h,09ah	; 5fe5
	defb 047h,0bah,09ch	; 5fe8
	defb 048h,032h,09bh	; 5feb
	defb 048h,06ah,09ch	; 5fee
	defb 048h,0bah,09ch	; 5ff1
	defb 048h,0efh,09ah	; 5ff4
	defb 04ch,032h,09bh	; 5ff7
	defb 04ch,099h,09ch	; 5ffa
	defb 04ch,0f6h,09ah	; 5ffd
