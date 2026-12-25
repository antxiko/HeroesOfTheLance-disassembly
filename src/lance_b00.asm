; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x00
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ======================================================================
; CODIGO 0x4000..0x42e2  (738 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== BANCO 0: el arranque, el desplazamiento de la sala, los encuentros al azar, el azar, los letreros, los retratos, las puertas y las simas =====
; ----------------------------------------------------------------------
L_4000:
	ld b,c			;4000
	ld b,d			;4001
	ld sp,00040h		;4002
	nop			;4005
	nop			;4006
	nop			;4007
	nop			;4008
	nop			;4009
	nop			;400a
	nop			;400b
	nop			;400c
	nop			;400d
	nop			;400e
	nop			;400f
t_espera_tecla:		; Espera el disparo o ESC
	jp espera_tecla		;4010   ; Espera el disparo o ESC
t_espera_cuadros:		; Espera A cuadros
	jp espera_cuadros		;4013   ; Espera A cuadros
t_abre_letrero:		; Abre el pergamino en la pagina que se ve
	jp abre_letrero		;4016   ; Abre el pergamino en la pagina que se ve
t_quita_letrero:		; Quita el pergamino y vuelve a pintar
	jp quita_letrero		;4019   ; Quita el pergamino y vuelve a pintar la sala
t_pinta_paso:		; Pinta el heroe solo y espera al cuadro siguiente
	jp 06ae2h		;401c   ; Pinta el heroe solo y espera al cuadro siguiente
t_retratos:		; Pinta los ocho retratos y sus barras
	jp retratos		;401f   ; Pinta los ocho retratos y sus barras
t_azar:		; Un numero al azar de 0 a A - 1
	jp azar		;4022   ; Un numero al azar de 0 a A - 1
t_ventana:		; Pinta el pergamino vacio
	jp 07f42h		;4025   ; Pinta el pergamino vacio
t_numero:		; Escribe HL en decimal
	jp numero		;4028   ; Escribe HL en decimal, sin ceros delante
t_lee_teclas:		; Teclas y mando, a 0xD475
	jp 06b08h		;402b   ; Teclas y mando, a 0xD475
t_suelta_todo:		; Espera a que se suelten las teclas
	jp suelta_todo		;402e   ; Espera a que se suelten las teclas y el mando
arranque:		; INIT: aqui entra la BIOS al ver el cartucho
	di			;4031
	ld (0f37eh),sp		;4032   ; la pila que dejo la BIOS
	ld sp,0f37ch		;4036   ; la pila, justo debajo de donde la BIOS guarda la suya
	ld hl,0d1c0h		;4039   ; la RAM del juego, a cero: 0x596 bytes desde 0xD1C0
	xor a			;403c
	ld (hl),a			;403d
	ld de,0d1c1h		;403e   ; su ranura, para CALSLT
	ld bc,00595h		;4041   ; 1429 bytes
	ldir		;4044
	xor a			;4046   ; a cero
	ld (0d205h),a		;4047   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	ld (0d206h),a		;404a   ; la pagina puesta en 0x4000
	ld (06000h),a		;404d   ; el banco de 0x4000
	ld a,01fh		;4050   ; sobra: es el numero de pagina de 16 KB en un registro de 8 KB; c000:C06F pondra los bancos buenos enseguida
	ld (0d207h),a		;4052   ; la pagina puesta en 0x8000
	ld (07000h),a		;4055   ; el de 0x8000
	ld hl,0ffffh		;4058   ; 0xFFFF: todavia no hay ningun conjuro elegido
	ld (0d4b0h),hl		;405b   ; la rutina del conjuro de Raistlin
	ld (0d4b2h),hl		;405e   ; la rutina del conjuro del baculo
	nop			;4061   ; un hueco de un byte
	ld hl,0ee00h		;4062   ; desde aqui reparte memoria, de 0xEE00 para abajo
	ld (0d200h),hl		;4065   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	push hl			;4068
	push de			;4069
	ld hl,(0d200h)		;406a   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,00010h		;406d   ; 16 bytes para ordenes del VDP
	or a			;4070
	sbc hl,de		;4071   ; por debajo de lo ya repartido
	ld (0d200h),hl		;4073   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d26fh),hl		;4076   ; bufer de 16 bytes: ordenes del VDP y musica
	ex de,hl			;4079
	ld (0d271h),hl		;407a   ; y cuanto mide
	pop de			;407d
	pop hl			;407e
	push hl			;407f
	push de			;4080
	ld hl,(0d200h)		;4081   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,00400h		;4084   ; 1 KB para las listas de la sala
	or a			;4087
	sbc hl,de		;4088   ; por debajo de lo ya repartido
	ld (0d200h),hl		;408a   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d273h),hl		;408d   ; bufer de las listas de la sala
	ex de,hl			;4090
	ld (0d275h),hl		;4091   ; y cuanto mide
	pop de			;4094
	pop hl			;4095
	push hl			;4096
	push de			;4097
	ld hl,(0d200h)		;4098   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,00800h		;409b   ; 2 KB, el bufer grande
	or a			;409e
	sbc hl,de		;409f   ; por debajo de lo ya repartido
	ld (0d200h),hl		;40a1   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d277h),hl		;40a4   ; bufer grande
	ex de,hl			;40a7
	ld (0d279h),hl		;40a8   ; y cuanto mide
	pop de			;40ab
	pop hl			;40ac
	push hl			;40ad
	push de			;40ae
	ld hl,(0d200h)		;40af   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,00080h		;40b2   ; 128 bytes: una linea de pantalla
	or a			;40b5
	sbc hl,de		;40b6   ; por debajo de lo ya repartido
	ld (0d200h),hl		;40b8   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d27bh),hl		;40bb   ; bufer de una linea
	ex de,hl			;40be
	ld (0d27dh),hl		;40bf   ; y cuanto mide
	pop de			;40c2
	pop hl			;40c3
	push hl			;40c4
	push de			;40c5
	ld hl,(0d200h)		;40c6   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,000a0h		;40c9   ; 160 bytes: la lista de lo que hay que pintar
	or a			;40cc
	sbc hl,de		;40cd   ; por debajo de lo ya repartido
	ld (0d200h),hl		;40cf   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d27fh),hl		;40d2   ; la lista de lo que hay que pintar
	ex de,hl			;40d5
	ld (0d281h),hl		;40d6   ; y cuanto mide
	pop de			;40d9
	pop hl			;40da
	push hl			;40db
	push de			;40dc
	ld hl,(0d200h)		;40dd   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,00037h		;40e0   ; 55 bytes: los once monstruos en marcha
	or a			;40e3
	sbc hl,de		;40e4   ; por debajo de lo ya repartido
	ld (0d200h),hl		;40e6   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d287h),hl		;40e9   ; los once que se mueven: cinco bytes cada uno
	ex de,hl			;40ec
	ld (0d289h),hl		;40ed   ; y cuanto mide
	pop de			;40f0
	pop hl			;40f1
	push hl			;40f2
	push de			;40f3
	ld hl,(0d200h)		;40f4   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,00200h		;40f7   ; 512 bytes: los 102 monstruos
	or a			;40fa
	sbc hl,de		;40fb   ; por debajo de lo ya repartido
	ld (0d200h),hl		;40fd   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d283h),hl		;4100   ; los 102 monstruos: vida, casilla, estado y cuenta
	ex de,hl			;4103
	ld (0d285h),hl		;4104   ; y cuanto mide
	pop de			;4107
	pop hl			;4108
	push hl			;4109
	push de			;410a
	ld hl,(0d200h)		;410b   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld de,003f7h		;410e   ; 1.015 bytes: los objetos, los heridos y los proyectiles
	or a			;4111
	sbc hl,de		;4112   ; por debajo de lo ya repartido
	ld (0d200h),hl		;4114   ; por donde va el reparto de memoria, de 0xEE00 para abajo
	ld (0d28bh),hl		;4117   ; los objetos: siete bytes cada uno
	ex de,hl			;411a
	ld (0d28dh),hl		;411b   ; y cuanto mide
	pop de			;411e
	pop hl			;411f
	ld hl,(0d283h)		;4120   ; lo de los monstruos y lo que sigue, a cero
	xor a			;4123
	ld (hl),a			;4124
	ld d,h			;4125
	ld e,l			;4126
	inc de			;4127
	ld bc,00236h		;4128   ; 566 bytes
	ldir		;412b
	call busca_ram		;412d   ; busca la RAM de cada pagina y copia a 0xC000 lo que corre alli
	call 0c614h		;4130   ; Orden 1
	call 0c0d9h		;4133   ; el cartucho en 0x4000-0xBFFF
	di			;4136
	ld a,(00007h)		;4137   ; los puertos del VDP, de la BIOS
	ld (0d210h),a		;413a   ; el puerto del VDP, el de leer
	ld a,(00006h)		;413d
	ld (0d211h),a		;4140   ; el puerto del VDP, el de escribir
	ld a,005h		;4143   ; SCREEN 5
	call 0005fh		;4145   ; BIOS CHGMOD - Switches to given screen mode | CHGMOD: cambia de SCREEN
	di			;4148
	ld a,(0d210h)		;4149   ; el puerto del VDP, el de leer
	inc a			;414c   ; el puerto de los registros
	ld c,a			;414d
	ld d,007h		;414e   ; R#7: borde de color 0
	ld e,0f0h		;4150   ; el valor: 0xF0
	out (c),e		;4152
	ld a,080h		;4154   ; el bit 7 dice que es un registro
	add a,d			;4156   ; D es el numero
	out (c),a		;4157   ; escrito el registro del VDP
	exx			;4159   ; llamada a otra pagina, sin tocar los registros
	push hl			;415a   ; guarda los de repuesto
	push de			;415b
	ld de,00017h		;415c   ; busca un FM-PAC y calla el sonido
	ld hl,08015h		;415f   ; b2E:8015: Borra las cuatro paginas de VRAM
	exx			;4162
	call 0c039h		;4163   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;4166   ; los de repuesto, como estaban
	pop de			;4167
	pop hl			;4168
	exx			;4169
	di			;416a
	ld a,001h		;416b
	exx			;416d   ; llamada a otra pagina, sin tocar los registros
	push hl			;416e   ; guarda los de repuesto
	push de			;416f
	ld de,00017h		;4170   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0800fh		;4173   ; b2E:800F: La pagina en la que se pinta
	exx			;4176
	call 0c039h		;4177   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;417a   ; los de repuesto, como estaban
	pop de			;417b
	pop hl			;417c
	exx			;417d
	ld a,001h		;417e
	exx			;4180   ; llamada a otra pagina, sin tocar los registros
	push hl			;4181   ; guarda los de repuesto
	push de			;4182
	ld de,00017h		;4183   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08012h		;4186   ; b2E:8012: La pagina que se ve
	exx			;4189
	call 0c039h		;418a   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;418d   ; los de repuesto, como estaban
	pop de			;418e
	pop hl			;418f
	exx			;4190
	di			;4191
	ld a,(0d210h)		;4192   ; R#9: 212 lineas... y las dos paginas quietas
	inc a			;4195   ; el puerto de los registros
	ld c,a			;4196
	ld a,(0ffe8h)		;4197   ; copia de R#9
	or 080h		;419a
	ld (0ffe8h),a		;419c   ; copia de R#9
	ld e,a			;419f
	ld d,009h		;41a0   ; R#9
	out (c),e		;41a2
	ld a,080h		;41a4   ; el bit 7 dice que es un registro
	add a,d			;41a6   ; D es el numero
	out (c),a		;41a7   ; escrito el registro del VDP
	xor a			;41a9   ; a cero
	ld (0f3dbh),a		;41aa   ; sin chasquido de teclas
	ld a,(0ffe7h)		;41ad   ; copia de R#8
	and 0fdh		;41b0
	or 020h		;41b2   ; R#8: sin raton y con el color 0 de verdad
	ld (0ffe7h),a		;41b4   ; copia de R#8
	ld e,a			;41b7
	ld d,008h		;41b8   ; R#8
	out (c),e		;41ba
	ld a,080h		;41bc   ; el bit 7 dice que es un registro
	add a,d			;41be   ; D es el numero
	out (c),a		;41bf   ; escrito el registro del VDP
	ld a,(0f3e0h)		;41c1   ; copia de R#1
	or 002h		;41c4   ; R#1: sprites de 16 x 16
	ld (0f3e0h),a		;41c6   ; copia de R#1
	ld e,a			;41c9
	ld d,001h		;41ca   ; R#1
	out (c),e		;41cc
	ld a,080h		;41ce   ; el bit 7 dice que es un registro
	add a,d			;41d0   ; D es el numero
	out (c),a		;41d1   ; escrito el registro del VDP
	ld a,00eh		;41d3   ; R#6: los dibujos de sprite, en 0x7000
	ld (0f3e5h),a		;41d5   ; copia de R#6
	ld e,a			;41d8
	ld d,006h		;41d9   ; R#6
	out (c),e		;41db
	ld a,080h		;41dd   ; el bit 7 dice que es un registro
	add a,d			;41df   ; D es el numero
	out (c),a		;41e0   ; escrito el registro del VDP
	xor a			;41e2   ; R#11 y R#5: los atributos, en 0x7600
	ld (0ffeah),a		;41e3   ; copia de R#11
	ld e,a			;41e6
	ld d,00bh		;41e7   ; R#11
	out (c),e		;41e9
	ld a,080h		;41eb   ; el bit 7 dice que es un registro
	add a,d			;41ed   ; D es el numero
	out (c),a		;41ee   ; escrito el registro del VDP
	ld a,0ech		;41f0
	ld (0f3e4h),a		;41f2   ; copia de R#5
	ld e,a			;41f5
	ld d,005h		;41f6   ; R#5
	out (c),e		;41f8
	ld a,080h		;41fa   ; el bit 7 dice que es un registro
	add a,d			;41fc   ; D es el numero
	out (c),a		;41fd   ; escrito el registro del VDP
	ld hl,(0d277h)		;41ff   ; un sprite de 16 x 16 con la mitad izquierda llena
	ld b,010h		;4202   ; 16 veces
	ld a,0ffh		;4204
L_4206:
	ld (hl),a			;4206
	inc hl			;4207   ; 16 lineas llenas y 16 vacias
	djnz L_4206		;4208   ; otra vuelta
	ld b,010h		;420a   ; 16 veces
	xor a			;420c
L_420D:
	ld (hl),a			;420d
	inc hl			;420e   ; un sprite de 16 x 16
	djnz L_420D		;420f   ; otra vuelta
	xor a			;4211
	ld hl,07000h		;4212   ; a 0x7000, donde los dibujos de sprite
	ld e,h			;4215   ; parte la direccion de VRAM en 3, 6 y 8 bits
	sla h		;4216
	rla			;4218
	sla h		;4219
	rla			;421b
	ld d,a			;421c   ; D, los tres altos
	ld a,e			;421d
	and 03fh		;421e   ; los seis del medio
	ld b,l			;4220   ; B, los ocho de abajo
	ld l,a			;4221
	ld h,d			;4222   ; H, los tres altos
	ld a,l			;4223
	or 040h		;4224   ; el bit de escribir
	ld l,a			;4226
	out (c),h		;4227   ; los tres bits altos de la direccion...
	ld a,08eh		;4229
	out (c),a		;422b   ; ...a R#14
	out (c),b		;422d
	out (c),l		;422f
	dec c			;4231
	ld hl,(0d277h)		;4232   ; bufer grande
	ld b,020h		;4235   ; 32 bytes
	otir		;4237
	inc c			;4239
	ld hl,(0d277h)		;423a   ; bufer grande
	ld b,000h		;423d   ; 256 veces
	ld a,020h		;423f
L_4241:
	ld (hl),a			;4241   ; el color de los 32 sprites
	inc hl			;4242
	djnz L_4241		;4243   ; a: el color de los 32 sprites
	xor a			;4245
	ld hl,07400h		;4246   ; y a 0x7400, el color de 32 sprites: 256 bytes a 0x20
	ld e,h			;4249   ; parte la direccion de VRAM en 3, 6 y 8 bits
	sla h		;424a
	rla			;424c
	sla h		;424d
	rla			;424f
	ld d,a			;4250   ; D, los tres altos
	ld a,e			;4251
	and 03fh		;4252   ; los seis del medio
	ld b,l			;4254   ; B, los ocho de abajo
	ld l,a			;4255
	ld h,d			;4256   ; H, los tres altos
	ld a,l			;4257
	or 040h		;4258   ; el bit de escribir
	ld l,a			;425a
	out (c),h		;425b   ; los tres bits altos de la direccion...
	ld a,08eh		;425d
	out (c),a		;425f   ; ...a R#14
	out (c),b		;4261
	out (c),l		;4263
	dec c			;4265
	ld hl,(0d277h)		;4266   ; bufer grande
	ld b,000h		;4269   ; 256 bytes
	otir		;426b
	inc c			;426d
	ld hl,(0d277h)		;426e   ; dos columnas de ocho sprites, una a cada lado: x 0 y x 248
	ld e,000h		;4271
	ld d,e			;4273
	ld a,005h		;4274   ; la primera, en la linea 5
	ld b,008h		;4276   ; 8 veces
L_4278:
	ld (hl),a			;4278
	inc hl			;4279
	ld (hl),e			;427a
	inc hl			;427b
	ld (hl),d			;427c   ; y guardada la palabra
	inc hl			;427d
	ld (hl),d			;427e
	inc hl			;427f
	add a,010h		;4280   ; cada 16 lineas
	djnz L_4278		;4282   ; otra vuelta
	ld a,0d8h		;4284   ; 0xD8: aqui se acaba la lista
	ld (hl),a			;4286
	ld e,0f8h		;4287   ; x 248: la otra columna
	ld a,005h		;4289   ; otros ocho
	ld b,008h		;428b   ; 8 veces
L_428D:
	ld (hl),a			;428d
	inc hl			;428e
	ld (hl),e			;428f
	inc hl			;4290
	ld (hl),d			;4291   ; y guardada la palabra
	inc hl			;4292
	ld (hl),d			;4293
	inc hl			;4294
	add a,010h		;4295
	djnz L_428D		;4297   ; otra vuelta
	xor a			;4299
	ld hl,07600h		;429a
	ld e,h			;429d   ; parte la direccion de VRAM en 3, 6 y 8 bits
	sla h		;429e
	rla			;42a0
	sla h		;42a1
	rla			;42a3
	ld d,a			;42a4   ; D, los tres altos
	ld a,e			;42a5
	and 03fh		;42a6   ; los seis del medio
	ld b,l			;42a8   ; B, los ocho de abajo
	ld l,a			;42a9
	ld h,d			;42aa   ; H, los tres altos
	ld a,l			;42ab
	or 040h		;42ac   ; el bit de escribir
	ld l,a			;42ae
	out (c),h		;42af   ; los tres bits altos de la direccion...
	ld a,08eh		;42b1
	out (c),a		;42b3   ; ...a R#14
	out (c),b		;42b5
	out (c),l		;42b7
	dec c			;42b9
	ld hl,(0d277h)		;42ba   ; bufer grande
	ld b,041h		;42bd   ; 65 bytes: 16 sprites y el final
	otir		;42bf
	ld a,(0d205h)		;42c1   ; la RAM de 0000 entra en juego
	or 001h		;42c4
	ld (0d205h),a		;42c6   ; que hay puesto: 0, RAM en 0000; 1 y 2, RAM en 4000 y 8000
	ld a,(0d208h)		;42c9   ; la ranura de la RAM de 0000
	ld e,000h		;42cc   ; la pagina 0
	call 0c080h		;42ce   ; Pone la ranura A en la pagina E
	ld hl,042e2h		;42d1   ; un `jp C547` en 0x0038: la interrupcion pasa a ser del juego
	ld de,00038h		;42d4
	ld bc,00003h		;42d7   ; 3 bytes
	ldir		;42da
	call pinta_marco		;42dc   ; el marco de la pantalla
	jp 0974eh		;42df   ; y al programa, en la pagina 0x1F

; ----------------------------------------------------------------------
; DATOS salto_del_gancho: jp C547, que se copia a 0x0038
;   0x42e2..0x42e5  (3 bytes)
DATA_salto_del_gancho:
	defb 0c3h,047h,0c5h	; 42e2

; ======================================================================
; CODIGO 0x42e5..0x43fd  (280 bytes)
; ======================================================================


busca_ram:		; Apunta la ranura de la RAM de cada pagina, la del cartucho, y copia el programa de RAM
	ld hl,0d208h		;42e5   ; la ranura de la RAM de 0000
	call ranuras_de_ram		;42e8   ; La ranura de RAM de las paginas 0, 1 y 2, en 0xD208
	push hl			;42eb
	call ranura_cartucho		;42ec   ; La ranura en la que esta el cartucho, con su subranura
	pop hl			;42ef
	ld (hl),a			;42f0
	ld hl,044f9h		;42f1   ; 0x1035 bytes: lo que corre en 0xC000
	ld de,0c000h		;42f4
	ld bc,01035h		;42f7   ; 4149 bytes
	ldir		;42fa
	ret			;42fc
ranuras_de_ram:		; La ranura de RAM de las paginas 0, 1 y 2, en 0xD208
	ld hl,0d208h		;42fd   ; la ranura de la RAM de 0000
	ld b,000h		;4300
L_4302:
	push bc			;4302
	push hl			;4303
	call ranura_con_ram		;4304   ; las cuatro ranuras posibles, por paginas
	ld a,h			;4307
	add a,a			;4308
	add a,a			;4309   ; ranura y subranura en un byte
	or l			;430a
	pop hl			;430b
	ld (hl),a			;430c
	inc hl			;430d
	pop bc			;430e
	inc b			;430f
	ld a,b			;4310
	cp 003h		;4311   ; las tres paginas
	jr nz,L_4302		;4313   ; otra vuelta
	ret			;4315
ranura_con_ram:		; Prueba las cuatro ranuras, de la 3 a la 0
	ld l,003h		;4316
	ld de,0fcc4h		;4318   ; si la ranura 3 tiene subranuras
L_431B:
	ld a,(de)			;431b
	and 080h		;431c   ; tiene subranuras?
	jr z,L_4328		;431e
	push bc			;4320
	push de			;4321
	call subranura_con_ram		;4322   ; Prueba las cuatro subranuras
	pop de			;4325
	pop bc			;4326
	ret z			;4327
L_4328:
	ld h,000h		;4328
	call es_ram		;432a   ; Escribe y lee dos valores
	ret z			;432d
	dec de			;432e
	dec l			;432f
	jp p,L_431B		;4330   ; otra vuelta
	ret			;4333
subranura_con_ram:		; Prueba las cuatro subranuras
	ld h,023h		;4334
	ld c,003h		;4336
L_4338:
	call es_ram		;4338   ; Escribe y lee dos valores
	ret z			;433b
	dec h			;433c
	dec c			;433d   ; las cuatro
	jp p,L_4338		;433e   ; otra vuelta
	or a			;4341
	ret			;4342
es_ram:		; Escribe y lee dos valores: Z si es RAM
	ld e,000h		;4343
	call prueba_byte		;4345   ; un valor...
	ret nz			;4348
	ld e,0ffh		;4349   ; ...y el contrario
	call prueba_byte		;434b   ; Escribe E en el ultimo byte de la pagina y mira si se queda
	ret			;434e
prueba_byte:		; Escribe E en el ultimo byte de la pagina y mira si se queda
	push bc			;434f   ; guarda los registros que va a usar
	push hl			;4350
	push de			;4351
	ld a,h			;4352
	add a,a			;4353
	add a,a			;4354   ; por 4
	or l			;4355
	push af			;4356   ; la ranura, en A
	ld a,b			;4357
	rrca			;4358
	rrca			;4359   ; 2 bits a la derecha
	add a,040h		;435a   ; 0x3FFF, 0x7FFF o 0xBFFF
	ld h,a			;435c
	ld l,000h		;435d
	dec hl			;435f
	pop af			;4360
	push af			;4361   ; lo que habia
	push hl			;4362
	call 0000ch		;4363   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: lee de otra ranura
	ex af,af'			;4366
	pop hl			;4367   ; y los deja como estaban
	pop af			;4368
	pop de			;4369
	dec sp			;436a   ; recupera la direccion que se quedo por debajo de la pila
	dec sp			;436b
	dec sp			;436c
	dec sp			;436d
	dec sp			;436e
	dec sp			;436f
	call 00014h		;4370   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribe en otra ranura
	pop hl			;4373
	pop af			;4374
	dec sp			;4375
	dec sp			;4376
	dec sp			;4377
	dec sp			;4378
	call 0000ch		;4379   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT: lee de otra ranura
	ex af,af'			;437c
	ld e,a			;437d
	pop hl			;437e
	pop af			;437f
	call 00014h		;4380   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT: escribe en otra ranura
	pop de			;4383   ; y los deja como estaban
	pop hl			;4384
	pop bc			;4385
	ex af,af'			;4386
	cp e			;4387   ; se ha escrito?
	ret			;4388
ranura_cartucho:		; La ranura en la que esta el cartucho, con su subranura
	in a,(0a8h)		;4389
	rrca			;438b
	rrca			;438c   ; 2 bits a la derecha
	and 003h		;438d
	ld e,a			;438f
	ld d,000h		;4390   ; la ranura de la pagina 1
	ld hl,0fcc1h		;4392   ; la ranura de la BIOS
	add hl,de			;4395
	ld a,(hl)			;4396
	and 080h		;4397   ; tiene subranuras?
	ld a,e			;4399
	ret z			;439a
	ld hl,0fcc5h		;439b   ; las subranuras puestas
	add hl,de			;439e
	ld a,(hl)			;439f
	and 00ch		;43a0   ; los bits 2 y 3 de la subranura
	or 080h		;43a2
	or e			;43a4
	ret			;43a5
prepara_cuadro:		; Espera el cambio de pagina, mueve la camara y copia el fondo a la pagina que se va a pintar
	ld a,(0d28fh)		;43a6   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 001h		;43a9   ; queda cambio de pagina por hacer?
	jp nz,L_43B1		;43ab   ; queda cambio de pagina por hacer: si
	jp L_43B4		;43ae
L_43B1:
	jp prepara_cuadro		;43b1   ; Espera el cambio de pagina, mueve la camara y copia el fondo a la pagina que se va a pinta
L_43B4:
	ld a,(0d266h)		;43b4   ; la camara: la primera casilla que se ve
	ld e,a			;43b7
	ld a,(0d4c1h)		;43b8   ; la casilla del heroe
	sub e			;43bb
	ld (0d268h),a		;43bc   ; la casilla del heroe, en la pantalla
	call mueve_camara		;43bf   ; Si el heroe se acerca a un borde, corre la camara una columna
copia_fondo:		; Copia el fondo limpio a la pagina que se pinta
	ld hl,043fdh		;43c2   ; Los nueve bytes que lee b2F
	ld de,(0d26fh)		;43c5   ; bufer de 16 bytes: ordenes del VDP y musica
	ld bc,00009h		;43c9   ; 9 bytes
	ldir		;43cc   ; la copia de 240 x 124 desde la pagina 2 (el fondo limpio)
	ld a,(0d28fh)		;43ce   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;43d1   ; la pagina que se pinta
	rrca			;43d3
	inc a			;43d4   ; la pagina 1 o la 2
	ld de,00005h		;43d5
	ld hl,(0d26fh)		;43d8   ; bufer de 16 bytes: ordenes del VDP y musica
	add hl,de			;43db   ; la pagina a la que se copia
	ld (hl),a			;43dc
	ld hl,(0d26fh)		;43dd   ; bufer de 16 bytes: ordenes del VDP y musica
	exx			;43e0   ; llamada a otra pagina, sin tocar los registros
	push hl			;43e1   ; guarda los de repuesto
	push de			;43e2
	ld de,00017h		;43e3   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0801bh		;43e6   ; b2E:801B: La copia rapida del fondo
	exx			;43e9
	call 0c039h		;43ea   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;43ed   ; los de repuesto, como estaban
	pop de			;43ee
	pop hl			;43ef
	exx			;43f0
	ld a,(0d266h)		;43f1   ; la camara: la primera casilla que se ve
	ld e,a			;43f4
	ld a,(0d4c1h)		;43f5   ; la casilla del heroe
	sub e			;43f8
	ld (0d268h),a		;43f9   ; la casilla del heroe, en la pantalla
	ret			;43fc

; ----------------------------------------------------------------------
; DATOS orden_fondo: Los nueve bytes que lee b2F:AC7E: la copia del fondo
;   limpio
;   0x43fd..0x4406  (9 bytes)
DATA_orden_fondo:
	defb 006h,000h,000h,000h,006h,000h,07ch,000h,000h	; 43fd  ......|..

; ======================================================================
; CODIGO 0x4406..0x4448  (66 bytes)
; ======================================================================


mueve_camara:		; Si el heroe se acerca a un borde, corre la camara una columna
	call camara_izquierda		;4406   ; A menos de 17 casillas del borde izquierdo
	jr $+76		;4409
camara_izquierda:		; A menos de 17 casillas del borde izquierdo
	ld a,(0d268h)		;440b   ; la casilla del heroe, en la pantalla
	cp 011h		;440e
	ret nc			;4410
	ld hl,0d4c1h		;4411   ; la casilla del heroe
	ld a,(hl)			;4414   ; a 17 casillas o mas, nada
	cp 002h		;4415
	jp nc,L_441E		;4417   ; la columna del heroe en pantalla se corrige poco a poco
	inc (hl)			;441a
	jp L_4447		;441b
L_441E:
	ld hl,0d266h		;441e   ; la camara: la primera casilla que se ve
	ld a,(hl)			;4421
	or a			;4422
	jp z,L_4447		;4423   ; ya esta al principio
	dec (hl)			;4426   ; una columna menos
	ld a,(hl)			;4427
	di			;4428
	call 0c3a2h		;4429   ; De dos bits por punto a cuatro
	ld hl,00301h		;442c   ; la columna nueva, a la VRAM
	call pon_columna		;442f   ; Escribe en la VRAM una columna de 6 x 124 puntos, en la columna HL
	ld hl,04448h		;4432   ; La copia que corre la pantalla 6 puntos a la derecha
	exx			;4435   ; llamada a otra pagina, sin tocar los registros
	push hl			;4436   ; guarda los de repuesto
	push de			;4437
	ld de,00017h		;4438   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08021h		;443b   ; b2E:8021: HMMM con los trece bytes de HL
	exx			;443e
	call 0c039h		;443f   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;4442   ; los de repuesto, como estaban
	pop de			;4443
	pop hl			;4444
	exx			;4445
	ei			;4446
L_4447:
	ret			;4447

; ----------------------------------------------------------------------
; DATOS orden_corre_derecha: La copia que corre la pantalla 6 puntos a la
;   derecha
;   0x4448..0x4455  (13 bytes)
DATA_orden_corre_derecha:
	defb 0f1h,000h,006h,000h,0f7h,000h,006h,000h,0f0h,000h,07ch,000h,004h	; 4448  ..........|..

; ======================================================================
; CODIGO 0x4455..0x44a4  (79 bytes)
; ======================================================================


camara_derecha:		; A mas de 22 casillas (18 en la guarida) del borde
	ld a,(0d254h)		;4455   ; la sala
	cp 028h		;4458   ; en la guarida del dragon se ve mas por delante
	ld a,(0d268h)		;445a   ; la casilla del heroe, en la pantalla
	jr nz,L_4464		;445d   ; a: fuera de ella, desde 22
	cp 012h		;445f
	ret c			;4461
	jr L_4467		;4462   ; en la guarida, desde 18
L_4464:
	cp 016h		;4464   ; fuera de ella, desde 22
	ret c			;4466
L_4467:
	ld hl,0d4c1h		;4467   ; la casilla del heroe
	ld a,(0d255h)		;446a   ; su ancho, en trozos de 12 puntos
	add a,a			;446d
	sub 006h		;446e   ; el ancho menos tres casillas
	cp (hl)			;4470
	jr nc,L_4475		;4471
	dec (hl)			;4473
	ret			;4474
L_4475:
	ld a,(0d255h)		;4475   ; su ancho, en trozos de 12 puntos
	add a,a			;4478
	sub 028h		;4479
	ld hl,0d266h		;447b   ; la camara: la primera casilla que se ve
	cp (hl)			;447e   ; la camara llega hasta el ancho menos 40
	ret z			;447f
	inc (hl)			;4480   ; uno mas
	ld a,(hl)			;4481
	add a,027h		;4482   ; la columna nueva, por la derecha
	di			;4484
	call 0c3a2h		;4485   ; De dos bits por punto a cuatro
	ld hl,0037ch		;4488   ; la de la derecha
	call pon_columna		;448b   ; Escribe en la VRAM una columna de 6 x 124 puntos, en la columna HL
	ld hl,044a4h		;448e   ; La copia que corre la pantalla 6 puntos a la izquierda
	exx			;4491   ; llamada a otra pagina, sin tocar los registros
	push hl			;4492   ; guarda los de repuesto
	push de			;4493
	ld de,00017h		;4494   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08021h		;4497   ; b2E:8021: HMMM con los trece bytes de HL
	exx			;449a
	call 0c039h		;449b   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;449e   ; los de repuesto, como estaban
	pop de			;449f
	pop hl			;44a0
	exx			;44a1
	ei			;44a2
	ret			;44a3

; ----------------------------------------------------------------------
; DATOS orden_corre_izquierda: La copia que corre la pantalla 6 puntos a la
;   izquierda
;   0x44a4..0x44b1  (13 bytes)
DATA_orden_corre_izquierda:
	defb 00eh,000h,006h,000h,008h,000h,006h,000h,0f0h,000h,07ch,000h,000h	; 44a4  ..........|..

; ======================================================================
; CODIGO 0x44b1..0x44f9  (72 bytes)
; ======================================================================


pon_columna:		; Escribe en la VRAM una columna de 6 x 124 puntos, en la columna HL
	ld b,07ch		;44b1
	push hl			;44b3
	ld de,(0d277h)		;44b4   ; bufer grande
	ld hl,000bah		;44b8
	add hl,de			;44bb
	ex de,hl			;44bc
	pop hl			;44bd
	ld a,(0d210h)		;44be   ; el puerto del VDP, el de leer
	inc a			;44c1   ; el puerto de los registros
	ld c,a			;44c2
L_44C3:
	push bc			;44c3
	push hl			;44c4
	xor a			;44c5
	push de			;44c6
	ld e,h			;44c7   ; parte la direccion de VRAM en 3, 6 y 8 bits
	sla h		;44c8
	rla			;44ca
	sla h		;44cb
	rla			;44cd
	ld d,a			;44ce   ; D, los tres altos
	ld a,e			;44cf
	and 03fh		;44d0   ; los seis del medio
	ld b,l			;44d2   ; B, los ocho de abajo
	ld l,a			;44d3
	ld h,d			;44d4   ; H, los tres altos
	ld a,l			;44d5
	or 040h		;44d6   ; el bit de escribir
	ld l,a			;44d8
	di			;44d9   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;44da   ; los tres bits altos de la direccion...
	ld a,08eh		;44dc
	out (c),a		;44de   ; ...a R#14
	out (c),b		;44e0
	out (c),l		;44e2
	dec c			;44e4
	ld b,003h		;44e5   ; 3 veces
	pop hl			;44e7   ; tres bytes: 6 puntos
	outi		;44e8
	outi		;44ea
	outi		;44ec
	ei			;44ee
	ex de,hl			;44ef
	pop hl			;44f0
	ld bc,00080h		;44f1   ; una linea mas abajo
	add hl,bc			;44f4
	pop bc			;44f5
	djnz L_44C3		;44f6   ; otra vuelta
	ret			;44f8

; ----------------------------------------------------------------------
; DATOS codigo_de_ram: El programa que corre en 0xC000. Su listado es
;   lance_c000.asm
;   0x44f9..0x552e  (4149 bytes)
DATA_codigo_de_ram:
	defb 0c3h,039h,0c0h,0c3h,0c2h,0c8h,0c3h,045h,0cbh,0c3h,064h,0ceh,0c3h,028h,0c6h,0c3h	; 44f9  .9.....E..d..(..
	defb 0b6h,0c4h,0c3h,033h,0c6h,0c3h,03ch,0c6h,0c3h,056h,0c9h,0c3h,01bh,0c6h,0c3h,0b8h	; 4509  ...3..<..V......
	defb 0c8h,0c3h,0e0h,0c6h,0c3h,0f7h,0c9h,0c3h,0c1h,0c6h,0c3h,06dh,0c9h,0c3h,005h,0c9h	; 4519  ...........m....
	defb 0c3h,012h,0c9h,0c3h,0cch,0c8h,0c3h,07eh,0cah,0d9h,008h,0edh,04bh,006h,0d2h,0c5h	; 4529  .......~....K...
	defb 07ah,0cdh,05eh,0c0h,07bh,0cdh,06fh,0c0h,011h,050h,0c0h,0d5h,0e5h,0d9h,008h,0c9h	; 4539  z.^.{.o..P......
	defb 0d9h,008h,0e1h,07dh,0cdh,05eh,0c0h,07ch,0cdh,06fh,0c0h,0d9h,008h,0c9h,0f3h,0f5h	; 4549  ...}.^.|.o......
	defb 032h,006h,0d2h,0cbh,027h,032h,000h,060h,03ch,032h,000h,068h,0f1h,0fbh,0c9h,0f3h	; 4559  2...'2.`<2.h....
	defb 0f5h,032h,007h,0d2h,0cbh,027h,032h,000h,070h,03ch,032h,000h,078h,0f1h,0fbh,0c9h	; 4569  .2...'2.p<2.x...
	defb 057h,07bh,0feh,003h,0d0h,0cdh,0a4h,0c0h,0dbh,0a8h,0a0h,0b1h,0d3h,0a8h,07ah,0e6h	; 4579  W{............z.
	defb 080h,0c8h,0cbh,00ah,0cbh,00ah,0cdh,0a4h,0c0h,03ah,0ffh,0ffh,0eeh,0ffh,0a0h,0b1h	; 4589  .........:......
	defb 032h,0ffh,0ffh,0c9h,07ah,0e6h,003h,04fh,07bh,006h,0fch,0b7h,0c8h,0cbh,021h,0cbh	; 4599  2...z..O{.....!.
	defb 021h,0cbh,000h,0cbh,000h,03dh,018h,0f3h,0d5h,0c5h,0f5h,03ah,005h,0d2h,0f6h,006h	; 45a9  !....=.....:....
	defb 032h,005h,0d2h,0f3h,03ah,009h,0d2h,01eh,001h,0cdh,080h,0c0h,03ah,00ah,0d2h,01eh	; 45b9  2...:.......:...
	defb 002h,0cdh,080h,0c0h,0fbh,0f1h,0c1h,0d1h,0c9h,0d5h,0c5h,0f5h,03ah,005h,0d2h,0e6h	; 45c9  ............:...
	defb 0f9h,032h,005h,0d2h,0f3h,03ah,00bh,0d2h,01eh,001h,0cdh,080h,0c0h,03ah,00bh,0d2h	; 45d9  .2...:.......:..
	defb 01eh,002h,0cdh,080h,0c0h,0fbh,0f1h,0c1h,0d1h,0c9h,0d5h,0c5h,0f5h,03ah,005h,0d2h	; 45e9  .............:..
	defb 0e6h,0feh,032h,005h,0d2h,0f3h,03ah,0c1h,0fch,01eh,000h,0cdh,080h,0c0h,0fbh,0f1h	; 45f9  ..2...:.........
	defb 0c1h,0d1h,0c9h,0d5h,0c5h,0f5h,03ah,005h,0d2h,0f6h,001h,032h,005h,0d2h,0f3h,03ah	; 4609  ......:....2...:
	defb 008h,0d2h,01eh,000h,0cdh,080h,0c0h,0fbh,0f1h,0c1h,0d1h,0c9h,0cdh,0b8h,0c0h,021h	; 4619  ...............!
	defb 000h,002h,011h,001h,002h,001h,05fh,0aeh,0afh,077h,0edh,0b0h,0cdh,0d9h,0c0h,03eh	; 4629  ......_..w.....>
	defb 001h,0cdh,05eh,0c0h,03ch,0cdh,06fh,0c0h,03ah,054h,0d2h,0cdh,000h,040h,02ah,056h	; 4639  ..^.<.o.:T...@*V
	defb 0d2h,07eh,0feh,0ffh,028h,017h,04fh,023h,05eh,023h,056h,023h,0e5h,0ebh,07eh,0b7h	; 4649  .~..(.O#^#V#..~.
	defb 028h,008h,023h,0c5h,0cdh,08eh,0c1h,0c1h,018h,0f4h,0e1h,018h,0e4h,0afh,0f3h,032h	; 4659  (.#............2
	defb 006h,0d2h,032h,000h,060h,03ch,032h,000h,068h,03eh,01fh,032h,007h,0d2h,0cbh,027h	; 4669  ..2.`<2.h>.2...'
	defb 032h,000h,070h,03ch,032h,000h,078h,0fbh,0cdh,05ah,055h,0c3h,0aah,0c2h,0feh,0feh	; 4679  2.p<2.x..ZU.....
	defb 028h,022h,0feh,0ffh,028h,00eh,046h,023h,0e5h,0cdh,038h,0c2h,0cdh,0e8h,0c1h,0cdh	; 4689  ("..(.F#..8.....
	defb 00ch,0c2h,018h,036h,07eh,023h,046h,023h,0e5h,0cdh,038h,0c2h,0cdh,0e8h,0c1h,0cdh	; 4699  ...6~#F#..8.....
	defb 071h,0c2h,018h,026h,079h,05eh,01ch,023h,056h,023h,023h,0e5h,0d9h,006h,000h,04fh	; 46a9  q..&y^.#V##....O
	defb 0c5h,0afh,02ah,077h,0d2h,077h,05dh,054h,013h,001h,064h,005h,0edh,0b0h,0cdh,0b8h	; 46b9  ..*w.w]T..d.....
	defb 0c0h,0c1h,0cdh,0e8h,0c1h,0cdh,00ch,0c2h,018h,000h,0cdh,0d9h,0c0h,03eh,001h,0cdh	; 46c9  .............>..
	defb 05eh,0c0h,03ch,0cdh,06fh,0c0h,0e1h,0c9h,058h,016h,000h,068h,062h,019h,019h,0e5h	; 46d9  ^.<.o...X..hb...
	defb 079h,06fh,026h,000h,029h,029h,0e5h,029h,029h,029h,029h,029h,0d1h,0b7h,0edh,052h	; 46e9  yo&.)).)))))...R
	defb 05dh,054h,019h,019h,011h,000h,002h,019h,0d1h,019h,0ebh,0c9h,0d9h,001h,000h,000h	; 46f9  ]T..............
	defb 0d9h,02ah,077h,0d2h,0d5h,001h,003h,000h,0edh,0b0h,0d9h,00ch,079h,0bbh,030h,009h	; 4709  .*w.........y.0.
	defb 0d9h,001h,071h,001h,0ebh,009h,0ebh,018h,0ech,00eh,000h,0d9h,0d1h,013h,013h,013h	; 4719  ..q.............
	defb 0d9h,004h,078h,0bah,0d9h,038h,0ddh,0c9h,0c5h,06fh,026h,000h,04fh,044h,029h,029h	; 4729  ..x..8...o&.OD))
	defb 029h,0b7h,0edh,042h,0edh,04bh,06ah,0d2h,009h,07eh,023h,008h,05eh,023h,056h,023h	; 4739  )..B.Kj..~#.^#V#
	defb 04eh,023h,046h,023h,07eh,023h,066h,06fh,0ebh,0d9h,008h,0cdh,05eh,0c0h,03ch,0cdh	; 4749  N#F#~#fo....^.<.
	defb 06fh,0c0h,0d9h,0d5h,0edh,05bh,077h,0d2h,0edh,0b0h,0d1h,0d9h,0cdh,0b8h,0c0h,0c1h	; 4759  o....[w.........
	defb 0c9h,0d9h,001h,000h,000h,0d9h,02ah,077h,0d2h,0d5h,001h,003h,000h,01ah,0b6h,012h	; 4769  ......*w........
	defb 023h,013h,01ah,0b6h,012h,023h,013h,01ah,0b6h,012h,023h,013h,0d9h,00ch,079h,0bbh	; 4779  #....#....#...y.
	defb 030h,009h,0d9h,001h,071h,001h,0ebh,009h,0ebh,018h,0dfh,00eh,000h,0d9h,0d1h,013h	; 4789  0...q...........
	defb 013h,013h,0d9h,004h,078h,0bah,0d9h,038h,0d0h,0c9h,0cdh,0b8h,0c0h,03ah,055h,0d2h	; 4799  ....x..8.....:U.
	defb 021h,000h,002h,0e5h,0edh,05bh,077h,0d2h,001h,074h,001h,0edh,0b0h,008h,0d9h,0cdh	; 47a9  !....[w..t......
	defb 0ddh,0c2h,0cdh,007h,0c3h,0d9h,008h,02ah,077h,0d2h,011h,074h,001h,019h,0d1h,001h	; 47b9  .......*w..t....
	defb 074h,001h,0edh,0b0h,0ebh,03dh,0b7h,020h,0dah,0cdh,0d9h,0c0h,0c9h,0edh,05bh,077h	; 47c9  t....=. ......[w
	defb 0d2h,021h,074h,001h,019h,0ebh,006h,03eh,07eh,012h,023h,07eh,023h,023h,0edh,06fh	; 47d9  .!t....>~.#~##.o
	defb 013h,012h,07eh,0e6h,0f0h,04fh,023h,07eh,00fh,00fh,00fh,00fh,0e6h,00fh,0b1h,013h	; 47e9  ..~..O#~........
	defb 012h,013h,023h,023h,010h,0e2h,0c9h,0edh,05bh,077h,0d2h,021h,02eh,002h,019h,013h	; 47f9  ..##....[w.!....
	defb 0ebh,006h,03eh,07eh,007h,007h,007h,007h,023h,0edh,06fh,012h,07eh,0e6h,0f0h,04fh	; 4809  ..>~....#.o.~..O
	defb 023h,023h,07eh,0e6h,00fh,0b1h,013h,012h,023h,013h,07eh,012h,023h,023h,013h,010h	; 4819  ##~.....#.~.##..
	defb 0e2h,0c9h,008h,078h,0cdh,0a2h,0c3h,008h,0b7h,0cah,0d8h,0c3h,03eh,027h,0c3h,0d8h	; 4829  ...x........>'..
	defb 0c3h,03ah,055h,0d2h,087h,05fh,03ah,067h,0d2h,0feh,015h,0d2h,052h,0c3h,0afh,0c3h	; 4839  .:U.._:g....R...
	defb 05bh,0c3h,0c6h,014h,0bbh,0dah,059h,0c3h,07bh,0d6h,028h,032h,066h,0d2h,008h,0afh	; 4849  [.....Y.{.(2f...
	defb 008h,006h,028h,0c5h,0f5h,0cdh,0a2h,0c3h,008h,0f5h,0cdh,0d8h,0c3h,0f1h,03ch,008h	; 4859  ..(...........<.
	defb 0f1h,0c1h,03ch,010h,0eeh,0c9h,06fh,026h,000h,029h,0e5h,029h,029h,029h,029h,029h	; 4869  ..<...o&.).)))))
	defb 0d1h,0b7h,0edh,052h,05dh,054h,019h,019h,011h,000h,002h,019h,0c9h,0cdh,076h,0c3h	; 4879  ...R]T........v.
	defb 0e5h,0cdh,0b8h,0c0h,0e1h,0edh,05bh,077h,0d2h,001h,0bah,000h,0edh,0b0h,0cdh,0d9h	; 4889  ......[w........
	defb 0c0h,0c9h,0cdh,08dh,0c3h,0edh,05bh,077h,0d2h,021h,0bah,000h,019h,0ebh,001h,0bah	; 4899  ......[w.!......
	defb 000h,07eh,0d9h,04fh,00fh,00fh,05fh,0e6h,030h,057h,07bh,00fh,00fh,0e6h,003h,0b2h	; 48a9  .~.O.._.0W{.....
	defb 0d9h,012h,013h,0d9h,079h,0e6h,003h,057h,079h,007h,007h,0e6h,030h,0b2h,0d9h,012h	; 48b9  ....y..Wy...0...
	defb 013h,023h,00bh,079h,0b0h,020h,0dah,0c9h,05fh,087h,083h,0c6h,004h,06fh,026h,000h	; 48c9  .#.y. .._....o&.
	defb 011h,000h,003h,019h,006h,07ch,0e5h,0edh,05bh,077h,0d2h,021h,0bah,000h,019h,0ebh	; 48d9  .....|..[w.!....
	defb 0e1h,03ah,010h,0d2h,03ch,04fh,0c5h,0e5h,0afh,0d5h,05ch,0cbh,024h,017h,0cbh,024h	; 48e9  .:..<O....\.$..$
	defb 017h,057h,07bh,0e6h,03fh,045h,06fh,062h,07dh,0f6h,040h,06fh,0f3h,0edh,061h,03eh	; 48f9  .W{.?Eob}.@o..a>
	defb 08eh,0edh,079h,0edh,041h,0edh,069h,00dh,006h,003h,0e1h,0edh,0a3h,0edh,0a3h,0edh	; 4909  ..y.A.i.........
	defb 0a3h,0fbh,0ebh,0e1h,001h,080h,000h,009h,0c1h,010h,0cbh,0c9h,021h,08fh,0d2h,07eh	; 4919  ............!..~
	defb 0e6h,001h,0c8h,03ah,010h,0d2h,03ch,04fh,016h,00fh,01eh,002h,0edh,059h,03eh,080h	; 4929  ...:..<O.....Y>.
	defb 082h,0edh,079h,03ah,011h,0d2h,03ch,04fh,0edh,078h,0f5h,03ah,010h,0d2h,03ch,04fh	; 4939  ..y:..<O.x.:..<O
	defb 01eh,000h,0edh,059h,03eh,080h,082h,0edh,079h,0f1h,0e6h,001h,0c0h,07eh,0eeh,001h	; 4949  ...Y>...y....~..
	defb 077h,07eh,0e6h,002h,0c6h,002h,007h,007h,007h,007h,0f6h,01fh,05fh,016h,002h,03ah	; 4959  w~.........._..:
	defb 010h,0d2h,03ch,04fh,0edh,059h,03eh,080h,082h,0edh,079h,021h,08fh,0d2h,07eh,0eeh	; 4969  ..<O.Y>...y!..~.
	defb 002h,077h,0e6h,002h,00fh,03ch,032h,0f6h,0fah,0c9h,03ah,010h,0d2h,03ch,04fh,0d5h	; 4979  .w...<2...:..<O.
	defb 016h,00fh,01eh,002h,0f3h,0edh,059h,03eh,080h,082h,0edh,079h,03ah,011h,0d2h,03ch	; 4989  ......Y>...y:..<
	defb 04fh,0edh,078h,0f5h,03ah,010h,0d2h,03ch,04fh,01eh,000h,0edh,059h,03eh,080h,082h	; 4999  O.x.:..<O...Y>..
	defb 0edh,079h,0fbh,0f1h,0d1h,0c9h,0cdh,08ah,0c4h,0e6h,001h,020h,0f9h,0c9h,0e5h,02ah	; 49a9  .y......... ...*
	defb 077h,0d2h,077h,0e1h,0cdh,0d9h,0c0h,04fh,03eh,001h,0cdh,05eh,0c0h,03ch,0cdh,06fh	; 49b9  w.w....O>..^.<.o
	defb 0c0h,05eh,023h,056h,021h,002h,000h,019h,079h,0e6h,07fh,0ebh,06fh,026h,000h,04dh	; 49c9  .^#V!...y...o&.M
	defb 044h,029h,029h,009h,019h,07eh,023h,05eh,023h,056h,023h,04eh,023h,046h,0ebh,011h	; 49d9  D))..~#^#V#N#F..
	defb 000h,040h,019h,0c9h,03ah,07ch,0d3h,087h,05fh,016h,000h,021h,00ch,040h,019h,0cdh	; 49e9  .@..:|.._..!.@..
	defb 0d9h,0c0h,03eh,001h,0cdh,05eh,0c0h,03ch,0cdh,06fh,0c0h,05eh,023h,056h,0ebh,07eh	; 49f9  ..>..^.<.o.^#V.~
	defb 032h,076h,0d4h,023h,03eh,073h,06eh,095h,032h,0c2h,0d4h,07dh,032h,077h,0d4h,0afh	; 4a09  2v.#>sn.2..}2w..
	defb 032h,074h,0d4h,03ah,075h,0d4h,0e6h,020h,032h,075h,0d4h,0afh,0f3h,032h,006h,0d2h	; 4a19  2t.:u.. 2u...2..
	defb 032h,000h,060h,03ch,032h,000h,068h,03eh,01fh,032h,007h,0d2h,0cbh,027h,032h,000h	; 4a29  2.`<2.h>.2...'2.
	defb 070h,03ch,032h,000h,078h,0fbh,0c9h,0f3h,0e5h,0d5h,0c5h,0f5h,0d9h,008h,0e5h,0d5h	; 4a39  p<2.x...........
	defb 0c5h,0f5h,0ddh,0e5h,0fdh,0e5h,03ah,005h,0d2h,0f5h,02ah,006h,0d2h,0e5h,03ah,0c1h	; 4a49  ......:...*...:.
	defb 0fch,01eh,000h,0cdh,080h,0c0h,03ah,00bh,0d2h,01eh,001h,0cdh,080h,0c0h,03ah,00bh	; 4a59  ......:.......:.
	defb 0d2h,01eh,002h,0cdh,080h,0c0h,03eh,017h,0cbh,027h,032h,000h,070h,03ch,032h,000h	; 4a69  ......>..'2.p<2.
	defb 078h,03ah,000h,080h,0feh,0c3h,0c2h,090h,0c5h,03ah,003h,0d2h,0b7h,0cch,000h,080h	; 4a79  x:.......:......
	defb 03ah,008h,0d2h,01eh,000h,0cdh,080h,0c0h,03ah,00bh,0d2h,01eh,001h,0cdh,080h,0c0h	; 4a89  :.......:.......
	defb 03ah,00bh,0d2h,01eh,002h,0cdh,080h,0c0h,0e1h,07dh,032h,006h,0d2h,0cbh,027h,032h	; 4a99  :........}2...'2
	defb 000h,060h,03ch,032h,000h,068h,07ch,032h,007h,0d2h,0cbh,027h,032h,000h,070h,03ch	; 4aa9  .`<2.h|2...'2.p<
	defb 032h,000h,078h,0f1h,0e6h,006h,0cah,0d9h,0c5h,03ah,009h,0d2h,01eh,001h,0cdh,080h	; 4ab9  2.x......:......
	defb 0c0h,03ah,00ah,0d2h,01eh,002h,0cdh,080h,0c0h,03eh,001h,032h,052h,0d2h,021h,0bbh	; 4ac9  .:.......>.2R.!.
	defb 0d6h,035h,0cdh,02ch,0c4h,03ah,010h,0d2h,03ch,04fh,016h,00fh,01eh,000h,0edh,059h	; 4ad9  .5.,.:..<O.....Y
	defb 03eh,080h,082h,0edh,079h,03ah,011h,0d2h,03ch,04fh,0edh,078h,0fdh,0e1h,0ddh,0e1h	; 4ae9  >...y:..<O.x....
	defb 0f1h,0c1h,0d1h,0e1h,008h,0d9h,0f1h,0c1h,0d1h,0e1h,0fbh,0edh,04dh,002h,002h,003h	; 4af9  ............M...
	defb 005h,006h,007h,007h,02ah,06fh,0d2h,036h,001h,018h,026h,032h,004h,0d2h,05fh,016h	; 4b09  ....*o.6..&2.._.
	defb 000h,021h,00dh,0c6h,019h,07eh,006h,0ffh,02ah,06fh,0d2h,036h,002h,023h,077h,023h	; 4b19  .!...~..*o.6.#w#
	defb 070h,018h,00eh,02ah,06fh,0d2h,036h,003h,023h,077h,018h,005h,02ah,06fh,0d2h,036h	; 4b29  p..*o.6.#w..*o.6
	defb 004h,0e5h,0d5h,0c5h,0ddh,0e5h,0fdh,0e5h,03ah,005h,0d2h,0f5h,02ah,006h,0d2h,0e5h	; 4b39  ........:...*...
	defb 0cdh,0fah,0c0h,0cdh,0d9h,0c0h,03eh,017h,0cdh,06fh,0c0h,02ah,06fh,0d2h,07eh,023h	; 4b49  ......>..o.*o.~#
	defb 0f3h,008h,03ah,000h,080h,0feh,0c3h,0c2h,09fh,0c6h,03ah,003h,0d2h,0b7h,0c2h,09fh	; 4b59  ..:.......:.....
	defb 0c6h,008h,0feh,001h,0c2h,07dh,0c6h,0cdh,003h,080h,0c3h,09fh,0c6h,0feh,002h,0c2h	; 4b69  .....}..........
	defb 08bh,0c6h,07eh,023h,046h,0cdh,006h,080h,0c3h,09fh,0c6h,0feh,003h,0c2h,097h,0c6h	; 4b79  ..~#F...........
	defb 07eh,0cdh,009h,080h,0c3h,09fh,0c6h,0feh,004h,0c2h,09fh,0c6h,0cdh,00ch,080h,0fbh	; 4b89  ~...............
	defb 0cdh,0d9h,0c0h,0e1h,07dh,0cdh,05eh,0c0h,07ch,0cdh,06fh,0c0h,0f1h,0f5h,0e6h,001h	; 4b99  ....}.^.|.o.....
	defb 0c4h,013h,0c1h,0f1h,0e6h,006h,0c4h,0b8h,0c0h,0fdh,0e1h,0ddh,0e1h,0c1h,0d1h,0e1h	; 4ba9  ................
	defb 0c9h,03ah,0b2h,0d6h,0f5h,03eh,009h,032h,0b2h,0d6h,02ah,077h,0d2h,001h,020h,000h	; 4bb9  .:...>.2..*w.. .
	defb 036h,099h,023h,00bh,078h,0b1h,020h,0f8h,0cdh,087h,0c7h,0f1h,032h,0b2h,0d6h,0c9h	; 4bc9  6.#.x. .....2...
	defb 02ah,006h,0d2h,0e5h,0feh,086h,0dah,00bh,0c7h,06fh,026h,000h,029h,029h,029h,0edh	; 4bd9  *........o&.))).
	defb 05bh,020h,0f9h,019h,0edh,05bh,07bh,0d2h,0d5h,0f3h,0cdh,0fah,0c0h,0f3h,001h,008h	; 4be9  [ ...[{.........
	defb 000h,0edh,0b0h,0cdh,013h,0c1h,0e1h,0d9h,0c3h,023h,0c7h,0d6h,020h,087h,06fh,026h	; 4bf9  .........#.. .o&
	defb 000h,029h,029h,0ebh,03eh,001h,0cdh,05eh,0c0h,03eh,002h,0cdh,06fh,0c0h,02ah,03ch	; 4c09  .)).>..^.>..o.*<
	defb 040h,019h,0d9h,02ah,077h,0d2h,006h,008h,03ah,0b2h,0d6h,0b7h,0c2h,035h,0c7h,011h	; 4c19  @..*w...:....5..
	defb 0f0h,00fh,0c3h,03bh,0c7h,057h,087h,087h,087h,087h,05fh,0d9h,07eh,023h,0d9h,04fh	; 4c29  .....W...._.~#.O
	defb 0afh,0cbh,079h,0cah,047h,0c7h,07bh,0cbh,071h,0cah,04dh,0c7h,082h,077h,023h,0afh	; 4c39  ..y.G.{.q.M..w#.
	defb 0cbh,069h,0cah,056h,0c7h,07bh,0cbh,061h,0cah,05ch,0c7h,082h,077h,023h,0afh,0cbh	; 4c49  .i.V.{.a.\..w#..
	defb 059h,0cah,065h,0c7h,07bh,0cbh,051h,0cah,06bh,0c7h,082h,077h,023h,0afh,0cbh,049h	; 4c59  Y.e.{.Q.k..w#..I
	defb 0cah,074h,0c7h,07bh,0cbh,041h,0cah,07ah,0c7h,082h,077h,023h,010h,0bdh,0d1h,07bh	; 4c69  .t.{.A.z..w#...{
	defb 0cdh,05eh,0c0h,07ah,0cdh,06fh,0c0h,03ah,0b0h,0d6h,087h,087h,0c6h,004h,032h,0ach	; 4c79  .^.z.o.:......2.
	defb 0d6h,03ah,0afh,0d6h,06fh,03ah,08fh,0d2h,0e6h,002h,00fh,03ch,067h,022h,0adh,0d6h	; 4c89  .:..o:.....<g"..
	defb 0cdh,0b6h,0c4h,0edh,05bh,077h,0d2h,0d9h,006h,008h,0d9h,03ah,0ach,0d6h,047h,02ah	; 4c99  ....[w.....:..G*
	defb 0adh,0d6h,029h,0cbh,03dh,0cbh,020h,0cbh,03dh,0cbh,018h,07dh,0e6h,03fh,06fh,078h	; 4ca9  ..).=. .=..}.?ox
	defb 032h,00dh,0d2h,022h,00eh,0d2h,03ah,010h,0d2h,03ch,04fh,0f3h,0edh,061h,03eh,08eh	; 4cb9  2.."..:..<O..a>.
	defb 0edh,079h,0edh,041h,0edh,069h,00dh,006h,004h,02ah,07bh,0d2h,03ah,011h,0d2h,03ch	; 4cc9  .y.A.i...*{.:..<
	defb 04fh,00dh,0edh,0b2h,0fbh,02ah,07bh,0d2h,03ah,0b2h,0d6h,0b7h,0cah,069h,0c8h,01ah	; 4cd9  O....*{.:....i..
	defb 04fh,0b7h,03eh,0ffh,0cah,008h,0c8h,079h,0e6h,00fh,03eh,00fh,0cah,008h,0c8h,079h	; 4ce9  O.>....y..>....y
	defb 0e6h,0f0h,03eh,0f0h,0cah,008h,0c8h,0afh,0a6h,0b1h,077h,023h,013h,01ah,04fh,0b7h	; 4cf9  ..>.......w#..O.
	defb 03eh,0ffh,0cah,026h,0c8h,079h,0e6h,00fh,03eh,00fh,0cah,026h,0c8h,079h,0e6h,0f0h	; 4d09  >..&.y..>..&.y..
	defb 03eh,0f0h,0cah,026h,0c8h,0afh,0a6h,0b1h,077h,023h,013h,01ah,04fh,0b7h,03eh,0ffh	; 4d19  >..&....w#..O.>.
	defb 0cah,044h,0c8h,079h,0e6h,00fh,03eh,00fh,0cah,044h,0c8h,079h,0e6h,0f0h,03eh,0f0h	; 4d29  .D.y..>..D.y..>.
	defb 0cah,044h,0c8h,0afh,0a6h,0b1h,077h,023h,013h,01ah,04fh,0b7h,03eh,0ffh,0cah,062h	; 4d39  .D....w#..O.>..b
	defb 0c8h,079h,0e6h,00fh,03eh,00fh,0cah,062h,0c8h,079h,0e6h,0f0h,03eh,0f0h,0cah,062h	; 4d49  .y..>..b.y..>..b
	defb 0c8h,0afh,0a6h,0b1h,077h,013h,0c3h,084h,0c8h,01ah,0eeh,0ffh,0a6h,077h,023h,013h	; 4d59  ....w........w#.
	defb 01ah,0eeh,0ffh,0a6h,077h,023h,013h,01ah,0eeh,0ffh,0a6h,077h,023h,013h,01ah,0eeh	; 4d69  ....w#.....w#...
	defb 0ffh,0a6h,077h,013h,03ah,00dh,0d2h,047h,02ah,00eh,0d2h,07dh,0f6h,040h,06fh,03ah	; 4d79  ..w.:..G*..}.@o:
	defb 010h,0d2h,03ch,04fh,0f3h,0edh,061h,03eh,08eh,0edh,079h,0edh,041h,0edh,069h,00dh	; 4d89  ..<O..a>..y.A.i.
	defb 006h,004h,02ah,07bh,0d2h,0edh,0b3h,0fbh,021h,0adh,0d6h,034h,0d9h,005h,0c2h,0b4h	; 4d99  ..*{....!..4....
	defb 0c8h,0c3h,0b7h,0c8h,0c3h,0aah,0c7h,0c9h,0e5h,021h,012h,0c9h,022h,0fbh,0c8h,0e1h	; 4da9  .........!.."...
	defb 018h,012h,0e5h,021h,005h,0c9h,022h,0fbh,0c8h,0e1h,018h,008h,0e5h,021h,038h,0c9h	; 4db9  ...!.."......!8.
	defb 022h,0fbh,0c8h,0e1h,0e5h,07eh,02ah,006h,0d2h,0e5h,0f5h,03eh,01eh,0cdh,05eh,0c0h	; 4dc9  "....~*....>..^.
	defb 0cdh,0b6h,0c4h,0f1h,06fh,026h,000h,029h,029h,011h,000h,050h,03ah,002h,0d2h,0e6h	; 4dd9  ....o&.))..P:...
	defb 002h,028h,002h,013h,013h,019h,05eh,023h,056h,0ebh,0cdh,005h,0c9h,0e1h,07dh,0cdh	; 4de9  .(....^#V.....}.
	defb 05eh,0c0h,0e1h,023h,0c9h,07eh,032h,0b0h,0d6h,032h,0b1h,0d6h,023h,07eh,032h,0afh	; 4df9  ^..#.~2..2..#~2.
	defb 0d6h,023h,07eh,023h,0b7h,0c8h,0feh,00dh,020h,010h,03ah,0afh,0d6h,0c6h,009h,032h	; 4e09  .#~#.... .:....2
	defb 0afh,0d6h,03ah,0b1h,0d6h,032h,0b0h,0d6h,018h,0e8h,0e5h,0cdh,0e0h,0c6h,0e1h,03ah	; 4e19  ..:..2.........:
	defb 0b0h,0d6h,03ch,032h,0b0h,0d6h,018h,0dah,0e5h,0d9h,0e1h,0e5h,05dh,054h,001h,000h	; 4e29  ..<2........]T..
	defb 001h,079h,0edh,0b1h,0b7h,0edh,052h,04dh,044h,0edh,05bh,0a4h,0d6h,0e1h,0edh,0b0h	; 4e39  .y....RMD.[.....
	defb 0edh,053h,0a4h,0d6h,0d9h,0c9h,057h,03ah,0adh,0d6h,05fh,0d5h,03eh,001h,032h,0aeh	; 4e49  .S....W:.._.>.2.
	defb 0d6h,07ah,0cdh,06dh,0c9h,0d1h,06bh,026h,002h,022h,0adh,0d6h,07ah,02ah,006h,0d2h	; 4e59  .z.m..k&."..z*..
	defb 0e5h,06fh,026h,000h,05dh,054h,029h,029h,029h,0b7h,0edh,052h,0cdh,0b6h,0c4h,03eh	; 4e69  .o&.]T)))..R...>
	defb 001h,0cdh,05eh,0c0h,03ch,0cdh,06fh,0c0h,0edh,05bh,03ah,040h,019h,07eh,023h,05eh	; 4e79  ..^.<.o..[:@.~#^
	defb 023h,056h,023h,04eh,023h,046h,023h,0e5h,0d9h,0e1h,046h,023h,04eh,0d9h,0cdh,05eh	; 4e89  #V#N#F#...F#N..^
	defb 0c0h,021h,000h,040h,019h,0e5h,0d9h,0e1h,0d9h,03ah,0ach,0d6h,047h,02ah,0adh,0d6h	; 4e99  .!.@.....:..G*..
	defb 029h,0cbh,03dh,0cbh,020h,0cbh,03dh,0cbh,018h,07dh,0e6h,03fh,06fh,07dh,0f6h,040h	; 4ea9  ).=. .=..}.?o}.@
	defb 06fh,03ah,010h,0d2h,03ch,04fh,0f3h,0edh,061h,03eh,08eh,0edh,079h,0edh,041h,0edh	; 4eb9  o:..<O..a>..y.A.
	defb 069h,00dh,0d9h,0c5h,03ah,010h,0d2h,04fh,0edh,0b3h,0fbh,0c1h,03ah,0adh,0d6h,03ch	; 4ec9  i...:..O....:..<
	defb 032h,0adh,0d6h,00dh,0c2h,0eah,0c9h,0c3h,0edh,0c9h,0c3h,0a8h,0c9h,0e1h,07dh,0cdh	; 4ed9  2.............}.
	defb 05eh,0c0h,07ch,0cdh,06fh,0c0h,0c9h,0e5h,0d5h,02ah,006h,0d2h,0e5h,05fh,0afh,0cdh	; 4ee9  ^.|.o....*..._..
	defb 05eh,0c0h,03eh,01fh,0cdh,06fh,0c0h,021h,016h,09ah,016h,000h,019h,019h,019h,05eh	; 4ef9  ^.>..o.!.......^
	defb 0e1h,07dh,0cdh,05eh,0c0h,07ch,0cdh,06fh,0c0h,07bh,0d1h,0e1h,0c9h,02ah,006h,0d2h	; 4f09  .}.^.|.o.{...*..
	defb 0e5h,03eh,040h,0f3h,032h,000h,060h,021h,000h,0d2h,011h,000h,040h,001h,001h,01ch	; 4f19  .>@.2.`!....@...
	defb 0edh,0b0h,03eh,053h,032h,0feh,05fh,018h,03ch,02ah,006h,0d2h,0e5h,03eh,040h,0f3h	; 4f29  ..>S2._.<*...>@.
	defb 032h,000h,060h,03ah,0feh,05fh,0feh,053h,020h,02bh,02ah,008h,0d2h,0e5h,02ah,00ah	; 4f39  2.`:._.S +*...*.
	defb 0d2h,0e5h,021h,0ddh,0d6h,011h,0ddh,044h,001h,079h,000h,0edh,0b0h,03eh,056h,032h	; 4f49  ..!....D.y...>V2
	defb 0ffh,05fh,021h,000h,040h,011h,000h,0d2h,001h,001h,01ch,0edh,0b0h,0e1h,022h,00ah	; 4f59  ._!.@.........".
	defb 0d2h,0e1h,022h,008h,0d2h,0e1h,07dh,0cbh,027h,032h,000h,060h,0fbh,0c9h,02ah,006h	; 4f69  .."...}.'2.`..*.
	defb 0d2h,0e5h,021h,0ddh,0d6h,011h,0ddh,044h,001h,079h,000h,0b7h,0f5h,03eh,040h,0f3h	; 4f79  ..!....D.y...>@.
	defb 032h,000h,060h,0f1h,028h,00ah,03ah,0ffh,05fh,0feh,056h,020h,0d8h,0ebh,018h,005h	; 4f89  2.`.(.:._.V ....
	defb 03eh,056h,032h,0ffh,05fh,0edh,0b0h,018h,0cch,02ah,006h,0d2h,0e5h,03eh,040h,0f3h	; 4f99  >V2._....*...>@.
	defb 032h,000h,060h,021h,000h,040h,011h,001h,040h,001h,0ffh,01fh,036h,0ffh,0edh,0b0h	; 4fa9  2.`!.@..@...6...
	defb 018h,0b3h,0feh,0ffh,0c8h,0e5h,02ah,0aah,0d6h,0c1h,071h,023h,070h,023h,077h,023h	; 4fb9  ......*...q#p#w#
	defb 072h,023h,073h,023h,022h,0aah,0d6h,03ah,0a9h,0d6h,03ch,032h,0a9h,0d6h,0c9h,0cdh	; 4fc9  r#s#"..:..<2....
	defb 0b6h,0c4h,03ah,0a9h,0d6h,03dh,05fh,016h,000h,06bh,062h,029h,029h,019h,0edh,05bh	; 4fd9  ..:..=_..kb))..[
	defb 07fh,0d2h,019h,03ch,0b7h,0cah,044h,0cbh,0f5h,0e5h,05eh,023h,056h,023h,07eh,023h	; 4fe9  ...<..D...^#V#~#
	defb 0ebh,0feh,0ffh,0cah,03ah,0cbh,0d5h,0cdh,0beh,0c4h,0cdh,05eh,0c0h,0d1h,01ah,013h	; 4ff9  ....:......^....
	defb 04fh,087h,081h,0c6h,004h,032h,0ach,0d6h,01ah,032h,0adh,0d6h,0cdh,045h,0cbh,0afh	; 5009  O....2...2...E..
	defb 0f3h,032h,006h,0d2h,032h,000h,060h,03ch,032h,000h,068h,03eh,01fh,032h,007h,0d2h	; 5019  .2..2.`<2.h>.2..
	defb 0cbh,027h,032h,000h,070h,03ch,032h,000h,078h,0fbh,0e1h,001h,0fbh,0ffh,009h,0f1h	; 5029  .'2.p<2.x.......
	defb 03dh,0c3h,0f4h,0cah,0c9h,07eh,0c6h,006h,04fh,023h,07eh,023h,0ebh,008h,03ah,08fh	; 5039  =....~..O#~#..:.
	defb 0d2h,0e6h,002h,00fh,0c6h,001h,067h,03ah,0adh,0d6h,081h,06fh,022h,0adh,0d6h,008h	; 5049  ......g:...o"...
	defb 047h,0d9h,011h,064h,0cdh,0d9h,02ah,077h,0d2h,07eh,0e6h,080h,0c2h,065h,0cch,0c5h	; 5059  G..d..*w.~...e..
	defb 03ah,0adh,0d6h,0feh,006h,0dah,07dh,0cbh,0feh,0ceh,0dah,088h,0cbh,0ebh,023h,05eh	; 5069  :.....}.......#^
	defb 016h,000h,023h,019h,0ebh,0c3h,053h,0cch,0ebh,03ah,0ach,0d6h,086h,023h,047h,0ebh	; 5079  ..#...S..:...#G.
	defb 01ah,013h,04fh,0c5h,0d9h,0c1h,0d9h,0b7h,0cah,053h,0cch,069h,026h,000h,019h,0e5h	; 5089  ..O......S.i&...
	defb 078h,0d6h,004h,0feh,078h,0dah,0b6h,0cbh,0d9h,078h,081h,0d6h,004h,047h,079h,090h	; 5099  x...x....x...Gy.
	defb 0d9h,006h,004h,0c3h,0cbh,0cbh,078h,081h,0feh,07ch,0dah,0c7h,0cbh,0d9h,03eh,07ch	; 50a9  ......x..|....>|
	defb 090h,047h,0d9h,0afh,0c3h,0cbh,0cbh,0d9h,041h,0d9h,0afh,0d9h,008h,078h,0d9h,03dh	; 50b9  .G......A....x.=
	defb 0feh,078h,0d2h,052h,0cch,008h,06fh,026h,000h,019h,0ebh,02ah,0adh,0d6h,029h,0cbh	; 50c9  .x.R..o&...*..).
	defb 03dh,0cbh,020h,0cbh,03dh,0cbh,018h,07dh,0e6h,03fh,06fh,078h,032h,00dh,0d2h,022h	; 50d9  =. .=..}.?ox2.."
	defb 00eh,0d2h,03ah,010h,0d2h,03ch,04fh,0f3h,0edh,061h,03eh,08eh,0edh,079h,0edh,041h	; 50e9  ..:..<O..a>..y.A
	defb 0edh,069h,00dh,0d9h,078h,0d9h,047h,02ah,07bh,0d2h,03ah,011h,0d2h,03ch,04fh,00dh	; 50f9  .i..x.G*{.:..<O.
	defb 0edh,0b2h,0fbh,0d9h,078h,0d9h,047h,02ah,07bh,0d2h,01ah,0b7h,0cah,020h,0cch,077h	; 5109  ....x.G*{.... .w
	defb 023h,013h,005h,0c2h,029h,0cch,0c3h,02ch,0cch,0c3h,01ah,0cch,03ah,00dh,0d2h,047h	; 5119  #...)..,....:..G
	defb 02ah,00eh,0d2h,07dh,0f6h,040h,06fh,03ah,010h,0d2h,03ch,04fh,0f3h,0edh,061h,03eh	; 5129  *..}.@o:..<O..a>
	defb 08eh,0edh,079h,0edh,041h,0edh,069h,00dh,0d9h,078h,0d9h,047h,02ah,07bh,0d2h,0edh	; 5139  ..y.A.i..x.G*{..
	defb 0b3h,0fbh,0d1h,021h,0adh,0d6h,034h,0c1h,005h,0c2h,05fh,0cch,0c3h,062h,0cch,0c3h	; 5149  ...!..4..._..b..
	defb 06fh,0cbh,0c3h,063h,0cdh,0c5h,03ah,0adh,0d6h,0feh,006h,0dah,073h,0cch,0feh,0ceh	; 5159  o..c..:.....s...
	defb 0dah,07eh,0cch,0ebh,023h,05eh,016h,000h,023h,019h,0ebh,0c3h,054h,0cdh,0ebh,03ah	; 5169  .~..#^..#...T..:
	defb 0ach,0d6h,096h,023h,047h,0ebh,01ah,013h,04fh,0c5h,0d9h,0c1h,011h,064h,0cdh,0d9h	; 5179  ...#G...O....d..
	defb 0b7h,0cah,054h,0cdh,078h,069h,026h,000h,019h,0e5h,078h,0feh,07ch,0dah,0ach,0cch	; 5189  ..T.xi&...x.|...
	defb 091h,047h,03eh,07ch,090h,0d9h,047h,079h,0d9h,0c3h,0c7h,0cch,078h,091h,0d6h,004h	; 5199  .G>|..Gy....x...
	defb 0feh,078h,0dah,0c0h,0cch,0d9h,078h,0d6h,004h,047h,0d9h,006h,004h,0c3h,0c7h,0cch	; 51a9  .x....x..G......
	defb 078h,091h,047h,0d9h,041h,079h,0d9h,0d9h,008h,078h,0d9h,03dh,0feh,078h,0d2h,053h	; 51b9  x.G.Ay...x.=.x.S
	defb 0cdh,008h,03dh,06fh,026h,000h,019h,0ebh,02ah,0adh,0d6h,029h,0cbh,03dh,0cbh,020h	; 51c9  ..=o&...*..).=.
	defb 0cbh,03dh,0cbh,018h,07dh,0e6h,03fh,06fh,078h,032h,00dh,0d2h,022h,00eh,0d2h,03ah	; 51d9  .=..}.?ox2.."..:
	defb 010h,0d2h,03ch,04fh,0f3h,0edh,061h,03eh,08eh,0edh,079h,0edh,041h,0edh,069h,00dh	; 51e9  ..<O..a>..y.A.i.
	defb 0d9h,078h,0d9h,047h,02ah,07bh,0d2h,03ah,011h,0d2h,03ch,04fh,00dh,0edh,0b2h,0fbh	; 51f9  .x.G*{.:..<O....
	defb 0d9h,078h,0d9h,047h,02ah,07bh,0d2h,01ah,00fh,00fh,00fh,00fh,0b7h,0cah,021h,0cdh	; 5209  .x.G*{........!.
	defb 077h,023h,01bh,005h,0c2h,02ah,0cdh,0c3h,02dh,0cdh,0c3h,017h,0cdh,03ah,00dh,0d2h	; 5219  w#...*..-....:..
	defb 047h,02ah,00eh,0d2h,07dh,0f6h,040h,06fh,03ah,010h,0d2h,03ch,04fh,0f3h,0edh,061h	; 5229  G*..}.@o:..<O..a
	defb 03eh,08eh,0edh,079h,0edh,041h,0edh,069h,00dh,0d9h,078h,0d9h,047h,02ah,07bh,0d2h	; 5239  >..y.A.i..x.G*{.
	defb 0edh,0b3h,0fbh,0d1h,021h,0adh,0d6h,034h,0c1h,005h,0c2h,060h,0cdh,0c3h,063h,0cdh	; 5249  ....!..4...`..c.
	defb 0c3h,065h,0cch,0c9h,000h,010h,020h,030h,040h,050h,060h,070h,080h,090h,0a0h,0b0h	; 5259  .e.... 0@P`p....
	defb 0c0h,0d0h,0e0h,0f0h,001h,011h,021h,031h,041h,051h,061h,071h,081h,091h,0a1h,0b1h	; 5269  ......!1AQaq....
	defb 0c1h,0d1h,0e1h,0f1h,002h,012h,022h,032h,042h,052h,062h,072h,082h,092h,0a2h,0b2h	; 5279  ......"2BRbr....
	defb 0c2h,0d2h,0e2h,0f2h,003h,013h,023h,033h,043h,053h,063h,073h,083h,093h,0a3h,0b3h	; 5289  ......#3CScs....
	defb 0c3h,0d3h,0e3h,0f3h,004h,014h,024h,034h,044h,054h,064h,074h,084h,094h,0a4h,0b4h	; 5299  ......$4DTdt....
	defb 0c4h,0d4h,0e4h,0f4h,005h,015h,025h,035h,045h,055h,065h,075h,085h,095h,0a5h,0b5h	; 52a9  ......%5EUeu....
	defb 0c5h,0d5h,0e5h,0f5h,006h,016h,026h,036h,046h,056h,066h,076h,086h,096h,0a6h,0b6h	; 52b9  ......&6FVfv....
	defb 0c6h,0d6h,0e6h,0f6h,007h,017h,027h,037h,047h,057h,067h,077h,087h,097h,0a7h,0b7h	; 52c9  ......'7GWgw....
	defb 0c7h,0d7h,0e7h,0f7h,008h,018h,028h,038h,048h,058h,068h,078h,088h,098h,0a8h,0b8h	; 52d9  ......(8HXhx....
	defb 0c8h,0d8h,0e8h,0f8h,009h,019h,029h,039h,049h,059h,069h,079h,089h,099h,0a9h,0b9h	; 52e9  ......)9IYiy....
	defb 0c9h,0d9h,0e9h,0f9h,00ah,01ah,02ah,03ah,04ah,05ah,06ah,07ah,08ah,09ah,0aah,0bah	; 52f9  ......*:JZjz....
	defb 0cah,0dah,0eah,0fah,00bh,01bh,02bh,03bh,04bh,05bh,06bh,07bh,08bh,09bh,0abh,0bbh	; 5309  ......+.K[k{....
	defb 0cbh,0dbh,0ebh,0fbh,00ch,01ch,02ch,03ch,04ch,05ch,06ch,07ch,08ch,09ch,0ach,0bch	; 5319  ......,<L\l|....
	defb 0cch,0dch,0ech,0fch,00dh,01dh,02dh,03dh,04dh,05dh,06dh,07dh,08dh,09dh,0adh,0bdh	; 5329  ......-=M]m}....
	defb 0cdh,0ddh,0edh,0fdh,00eh,01eh,02eh,03eh,04eh,05eh,06eh,07eh,08eh,09eh,0aeh,0beh	; 5339  .......>N^n~....
	defb 0ceh,0deh,0eeh,0feh,00fh,01fh,02fh,03fh,04fh,05fh,06fh,07fh,08fh,09fh,0afh,0bfh	; 5349  ....../?O_o.....
	defb 0cfh,0dfh,0efh,0ffh,0e5h,0d5h,0c5h,02ah,006h,0d2h,0e5h,008h,07ah,032h,0ach,0d6h	; 5359  .......*....z2..
	defb 07bh,032h,0adh,0d6h,03eh,001h,0cdh,05eh,0c0h,03ch,0cdh,06fh,0c0h,008h,05fh,087h	; 5369  {2..>..^.<.o.._.
	defb 087h,083h,06fh,026h,000h,0edh,05bh,03eh,040h,019h,07eh,023h,05eh,023h,056h,023h	; 5379  ..o&..[>@.~#^#V#
	defb 04eh,023h,046h,0ebh,0cdh,05eh,0c0h,03ch,0cdh,06fh,0c0h,011h,000h,002h,0cdh,0c7h	; 5389  N#F..^.<.o......
	defb 0ceh,0d5h,0cdh,0b8h,0c0h,021h,000h,002h,0cdh,013h,0cfh,0afh,02ah,077h,0d2h,077h	; 5399  .....!......*w.w
	defb 0e1h,0cdh,0b6h,0c4h,0cdh,045h,0cbh,0cdh,0d9h,0c0h,0e1h,07dh,0cdh,05eh,0c0h,07ch	; 53a9  .....E.....}.^.|
	defb 0cdh,06fh,0c0h,0c1h,0d1h,0e1h,0c9h,0d5h,0e5h,069h,060h,011h,000h,008h,0b7h,0edh	; 53b9  .o.......i`.....
	defb 052h,0edh,05bh,077h,0d2h,038h,021h,04dh,044h,0e1h,0c5h,001h,000h,008h,0cdh,00ch	; 53c9  R.[w.8!MD.......
	defb 0cfh,0cdh,0b8h,0c0h,0c1h,0d1h,0c5h,0e5h,02ah,077h,0d2h,001h,000h,008h,0cdh,00ch	; 53d9  ........*w......
	defb 0cfh,0e1h,0c1h,0cdh,0d9h,0c0h,018h,0cfh,0e1h,0c5h,0cdh,00ch,0cfh,0cdh,0b8h,0c0h	; 53e9  ................
	defb 0c1h,0d1h,02ah,077h,0d2h,0cdh,00ch,0cfh,0cdh,0d9h,0c0h,0c9h,0edh,0a0h,078h,0b1h	; 53f9  ..*w..........x.
	defb 020h,0fah,0c9h,023h,023h,07eh,023h,04fh,07eh,023h,047h,018h,019h,0e5h,0d5h,0c5h	; 5409   ..##~#O~#G.....
	defb 0afh,032h,0b3h,0d6h,032h,0b4h,0d6h,02ah,077h,0d2h,011h,000h,008h,00eh,000h,0cdh	; 5419  .2..2..*w.......
	defb 02dh,0d0h,0c1h,0d1h,0e1h,0c9h,0cdh,01dh,0cfh,0e5h,009h,07dh,032h,0b5h,0d6h,07ch	; 5429  -..........}2..|
	defb 032h,0b6h,0d6h,0e1h,07ah,0feh,0b8h,0d0h,03ah,0b6h,0d6h,0bch,0d8h,020h,006h,03ah	; 5439  2...z...:.... .:
	defb 0b5h,0d6h,0bdh,0d8h,0c8h,001h,044h,0cfh,0c5h,07eh,023h,0cbh,07fh,020h,003h,0c3h	; 5449  ......D..~#.. ..
	defb 0bah,0cfh,0cbh,077h,020h,010h,0e6h,03fh,03ch,047h,0c5h,07eh,012h,013h,0cdh,00eh	; 5459  ...w ..?<G.~....
	defb 0d0h,0c1h,005h,020h,0f5h,0c9h,0f5h,0cbh,06fh,028h,008h,0e6h,007h,047h,07eh,023h	; 5469  ... ....o(...G~#
	defb 04fh,018h,005h,0e6h,007h,04fh,006h,000h,003h,003h,0f1h,01fh,01fh,01fh,0e6h,003h	; 5479  O....O..........
	defb 03ch,032h,0b8h,0d6h,0e5h,0c5h,03ah,0b8h,0d6h,032h,0b9h,0d6h,07eh,012h,013h,0cdh	; 5489  <2....:..2..~...
	defb 00eh,0d0h,03ah,0b9h,0d6h,03dh,032h,0b9h,0d6h,020h,0f1h,0c1h,0e1h,00bh,078h,0b1h	; 5499  ..:..=2.. ....x.
	defb 020h,0e2h,03ah,0b8h,0d6h,04fh,006h,000h,009h,0c9h,0e5h,026h,000h,06fh,029h,029h	; 54a9   .:..O.....&.o))
	defb 029h,029h,04dh,044h,0e1h,07eh,01fh,01fh,01fh,01fh,0e6h,00fh,0b1h,04fh,00bh,079h	; 54b9  ))MD.~.......O.y
	defb 02fh,04fh,078h,02fh,047h,0e5h,021h,0b3h,0d6h,07eh,023h,066h,06fh,009h,07ch,0e6h	; 54c9  /Ox/G.!..~#fo.|.
	defb 007h,047h,04dh,0e1h,07eh,023h,0e6h,00fh,0c6h,002h,032h,0b7h,0d6h,0e5h,0f5h,0d5h	; 54d9  .GM.~#....2.....
	defb 02ah,077h,0d2h,009h,07eh,012h,013h,003h,078h,0e6h,007h,047h,021h,0b7h,0d6h,035h	; 54e9  *w..~...x..G!..5
	defb 020h,0eeh,0e1h,0f1h,0f5h,0cdh,00eh,0d0h,0f1h,03dh,020h,0f8h,0e1h,0c9h,03ah,0b3h	; 54f9   ........= ...:.
	defb 0d6h,04fh,03ah,0b4h,0d6h,047h,0e5h,02ah,077h,0d2h,009h,003h,079h,032h,0b3h,0d6h	; 5509  .O:..G.*w...y2..
	defb 078h,0e6h,007h,032h,0b4h,0d6h,04dh,044h,0e1h,07eh,023h,002h,0c9h,071h,023h,01bh	; 5519  x..2..MD.~#..q#.
	defb 07ah,0b3h,020h,0f9h,0c9h	; 5529

; ----------------------------------------------------------------------
; DATOS divide_de_8: Una division de HL entre E, de 8 bits, que nadie llama:
;   el programa usa la de 5548
;   0x552e..0x5548  (26 bytes)
DATA_divide_de_8:
	defb 07bh,0b7h,0c8h,006h,008h,0afh,0edh,06ah,07ch,038h,003h,0bbh,038h,003h,093h,067h	; 552e  {......j|8..8..g
	defb 0afh,03fh,010h,0f2h,0cbh,015h,07ch,065h,06fh,0c9h	; 553e  .?....|eo.

; ======================================================================
; CODIGO 0x5548..0x573a  (498 bytes)
; ======================================================================


divide:		; HL / DE: cociente en HL y resto en DE
	push bc			;5548
	ld bc,00000h		;5549
L_554C:
	or a			;554c
	sbc hl,de		;554d
	jr c,L_5554		;554f   ; a: el resto
	inc bc			;5551
	jr L_554C		;5552   ; otra vuelta
L_5554:
	add hl,de			;5554   ; el resto
	ex de,hl			;5555
	ld l,c			;5556
	ld h,b			;5557
	pop bc			;5558
	ret			;5559
encuentro:		; Al entrar en una sala, puede que aparezca un monstruo de paso
	ld a,(0d254h)		;555a   ; la sala
	cp 028h		;555d   ; la guarida de Khisanth?
	ret z			;555f   ; la guarida de Khisanth: si
	cp 035h		;5560   ; ni en la guarida ni en la 0x35
	ret z			;5562   ; la sala de los pinchos: si
	ld a,064h		;5563   ; de 0 a eso menos uno: 100
	call azar		;5565   ; Un numero al azar de 0 a A - 1
	ld hl,0d26eh		;5568   ; de 0 a 99: hay encuentro si llega a 0xD26E (70, 50, 30... segun lo hondo)
	cp (hl)			;556b
	ret c			;556c   ; sale menos: nada
	ld a,009h		;556d   ; de 0 a eso menos uno: 9
	call azar		;556f   ; una clase de 1 a 9: nunca un Hatchling ni Khisanth
	ld c,a			;5572
	inc c			;5573
	ld iy,(0d283h)		;5574   ; los 102 monstruos: vida, casilla, estado y cuenta
	ld de,00194h		;5578   ; el sitio 101 de la tabla
	add iy,de		;557b
	ld a,(iy+002h)		;557d   ; el estado
	and 007h		;5580
	cp 001h		;5582   ; si el de paso esta dormido o atado, se queda
	ret z			;5584
	cp 002h		;5585
	ret z			;5587
	cp 003h		;5588
	ret z			;558a
	xor a			;558b
	ld (iy+000h),a		;558c   ; la vida
	ld (iy+001h),a		;558f   ; la casilla
	ld (iy+002h),a		;5592   ; el estado
	ld (iy+003h),a		;5595
	ld ix,09a16h		;5598
L_559C:
	ld a,(ix+000h)		;559c   ; si la sala ya tiene uno de esa clase, no hay encuentro
	cp 0ffh		;559f   ; 0xFF: el final o nada
	jr z,L_55C4		;55a1
	ld a,(0d254h)		;55a3   ; la sala
	cp (ix+001h)		;55a6   ; la sala
	jr nz,L_55B1		;55a9
	ld a,c			;55ab
	cp (ix+000h)		;55ac   ; de la misma clase y en la misma sala
	jr z,L_55B8		;55af
L_55B1:
	ld de,00003h		;55b1
	add ix,de		;55b4
	jr L_559C		;55b6   ; a: si la sala ya tiene uno de esa clase, no hay encuentro
L_55B8:
	ld hl,0d587h		;55b8   ; el monstruo de paso: clase, sala y casilla
	ld (hl),001h		;55bb
	inc hl			;55bd
	ld (hl),064h		;55be
	inc hl			;55c0   ; 0x64: el que no hay
	ld (hl),010h		;55c1
	ret			;55c3
L_55C4:
	ld ix,0d587h		;55c4   ; el monstruo de paso: clase, sala y casilla
	ld (ix+000h),c		;55c8   ; con su vida entera
	ld hl,0a4ebh		;55cb   ; La vida de cada clase
	ld b,000h		;55ce
	add hl,bc			;55d0
	ld a,(hl)			;55d1   ; el dato de esa tabla
	ld (iy+000h),a		;55d2   ; la vida
	ld (iy+002h),000h		;55d5   ; el estado
	ld a,(0d254h)		;55d9   ; la sala
	ld (ix+001h),a		;55dc   ; la sala
	ld a,(0d255h)		;55df   ; su ancho, en trozos de 12 puntos
	sub 002h		;55e2   ; el ancho en columnas, menos dos
	call azar		;55e4   ; en cualquier sitio de la sala...
	push af			;55e7
	ld e,a			;55e8
	call hay_sima		;55e9   ; A = 1 si la casilla A cae en una sima
	cp 001h		;55ec
	pop de			;55ee   ; cae en una sima?
	ld a,d			;55ef
	jr z,L_55B8		;55f0   ; que no sea una sima
	ld (ix+002h),a		;55f2   ; la casilla
	ret			;55f5
numero:		; Escribe HL en decimal, sin ceros delante
	push af			;55f6   ; guarda los registros que va a usar
	push bc			;55f7
	push de			;55f8
	push hl			;55f9
	ld bc,(0d26fh)		;55fa   ; bufer de 16 bytes: ordenes del VDP y musica
	ld de,02710h		;55fe   ; entre 10000
	call divide		;5601   ; HL / DE
	ld a,l			;5604
	ld (bc),a			;5605   ; las decenas de millar
	inc bc			;5606
	ex de,hl			;5607
	ld de,003e8h		;5608   ; entre 1000
	call divide		;560b   ; HL / DE
	ld a,l			;560e
	ld (bc),a			;560f   ; los millares
	inc bc			;5610
	ex de,hl			;5611
	ld de,00064h		;5612   ; entre 100
	call divide		;5615   ; HL / DE
	ld a,l			;5618
	ld (bc),a			;5619   ; las centenas
	inc bc			;561a
	ex de,hl			;561b
	ld de,0000ah		;561c   ; entre 10
	call divide		;561f   ; HL / DE
	ld a,l			;5622
	ld (bc),a			;5623   ; las decenas
	inc bc			;5624
	ld a,e			;5625
	ld (bc),a			;5626   ; y las unidades
	ld hl,(0d26fh)		;5627   ; bufer de 16 bytes: ordenes del VDP y musica
	ld b,005h		;562a   ; 5 veces
L_562C:
	ld a,(hl)			;562c
	or a			;562d   ; salta los ceros de delante
	jr nz,L_563B		;562e
	inc hl			;5630
	djnz L_562C		;5631   ; todo ceros: un cero
	ld (hl),030h		;5633
	inc hl			;5635
	xor a			;5636
	ld (hl),a			;5637
	dec hl			;5638
	jr L_5646		;5639
L_563B:
	push hl			;563b
L_563C:
	ld a,(hl)			;563c
	add a,030h		;563d   ; a letra
	ld (hl),a			;563f
	inc hl			;5640
	djnz L_563C		;5641   ; otra vuelta
	xor a			;5643
	ld (hl),a			;5644
	pop hl			;5645
L_5646:
	call 0c912h		;5646   ; Letra a letra
	pop hl			;5649   ; y los deja como estaban
	pop de			;564a
	pop bc			;564b
	pop af			;564c
	ret			;564d
azar:		; Un numero al azar de 0 a A - 1
	push bc			;564e
	push de			;564f
	ld b,a			;5650
	ld e,a			;5651
	ld a,0ffh		;5652
	ld c,000h		;5654
L_5656:
	inc c			;5656   ; 256 entre A
	sub e			;5657   ; cuantas veces cabe
	jr nc,L_5656		;5658   ; a: 256 entre A
	dec c			;565a
	ld a,(0d6bah)		;565b   ; la semilla del azar
	ld e,a			;565e   ; la semilla, partida por dos y con todos los bits cambiados
	srl e		;565f
	rr a		;5661   ; (semilla / 2) con los bits al reves
	xor 0ffh		;5663
	ld (0d6bah),a		;5665   ; la semilla del azar
	ld e,000h		;5668
L_566A:
	inc e			;566a   ; la semilla entre ese cociente
	sub c			;566b   ; el resto que queda, de 0 a A - 1
	jr nc,L_566A		;566c   ; a: la semilla entre ese cociente
	dec e			;566e
	ld a,e			;566f
L_5670:
	cp b			;5670   ; y que no se pase
	jr c,L_5676		;5671
	sub b			;5673
	jr L_5670		;5674   ; sobraba uno
L_5676:
	pop de			;5676
	pop bc			;5677
	ret			;5678
hay_sima:		; A = 1 si la casilla A cae en una sima
	push hl			;5679   ; guarda los registros que va a usar
	push de			;567a
	push bc			;567b
	ld hl,(0d258h)		;567c   ; su lista de simas
	ld c,a			;567f
	ld e,000h		;5680
L_5682:
	ld a,(hl)			;5682
	inc hl			;5683
	or a			;5684
	jr z,L_5694		;5685
	inc c			;5687
	inc c			;5688
	cp c			;5689   ; empieza antes de la casilla?
	jr nc,L_5699		;568a
	dec c			;568c
	dec c			;568d
	ld a,c			;568e   ; y no ha acabado
	cp (hl)			;568f
	jr nc,L_5699		;5690
	ld e,001h		;5692
L_5694:
	ld a,e			;5694
	pop bc			;5695   ; y los deja como estaban
	pop de			;5696
	pop hl			;5697
	ret			;5698
L_5699:
	inc hl			;5699
	jr L_5682		;569a   ; otra vuelta
pinta_marco:		; Pinta el marco y el fondo de los retratos en las dos paginas
	ld a,002h		;569c
	ld (0cb55h),a		;569e   ; el operando del `add a,` de c000:CB54: en que pagina pinta
	ld hl,0d28fh		;56a1   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(hl)			;56a4
	or 002h		;56a5
	ld (hl),a			;56a7
L_56A8:
	bit 0,(hl)		;56a8
	jr nz,L_56A8		;56aa   ; otra vuelta
	ld de,00600h		;56ac   ; en la columna 6, linea 0
	ld a,00ch		;56af   ; la pantalla 12
	call 0ce64h		;56b1   ; Descomprime la pantalla A en la RAM y la pinta en la columna y linea DE
	ld a,001h		;56b4
	ld (0cb55h),a		;56b6   ; el operando del `add a,` de c000:CB54: en que pagina pinta
	ld a,(0d28fh)		;56b9   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;56bc   ; la pagina que se pinta
	rrca			;56be
	inc a			;56bf   ; la pagina 1 o la 2
	ld (0faf6h),a		;56c0   ; la pagina en la que se pinta
	ret			;56c3
abre_letrero:		; Abre el pergamino en la pagina que se ve
	ld a,082h		;56c4
	ld hl,0cb79h		;56c6   ; parchea los limites de c000:CB45: por abajo, 0x82
	ld e,(hl)			;56c9
	ld (hl),a			;56ca
	ld hl,0cc6fh		;56cb
	ld d,(hl)			;56ce
	ld (hl),a			;56cf
	push de			;56d0
	ld hl,0d28fh		;56d1   ; 0: cambiar de pagina; 1: la pagina que se pinta
L_56D4:
	bit 0,(hl)		;56d4   ; queda cambio de pagina por hacer?
	jr nz,L_56D4		;56d6   ; otra vuelta
	ld a,(hl)			;56d8   ; pinta en la otra pagina
	xor 002h		;56d9   ; la otra pagina
	ld (hl),a			;56db
	ld a,(0faf6h)		;56dc   ; la pagina en la que se pinta
	xor 003h		;56df   ; 1 por 2, y al reves
	ld (0faf6h),a		;56e1   ; la pagina en la que se pinta
	ld a,001h		;56e4   ; y el pergamino, con la paleta puesta
	push ix		;56e6
	exx			;56e8   ; llamada a otra pagina, sin tocar los registros
	push hl			;56e9   ; guarda los de repuesto
	push de			;56ea
	ld de,00017h		;56eb   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0802ah		;56ee   ; b2E:802A: Carga la paleta A y la pone
	exx			;56f1
	call 0c039h		;56f2   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;56f5   ; los de repuesto, como estaban
	pop de			;56f6
	pop hl			;56f7
	exx			;56f8
	pop ix		;56f9
	ld hl,0573ah		;56fb   ; Copia de una pagina a la otra
	ld de,(0d26fh)		;56fe   ; bufer de 16 bytes: ordenes del VDP y musica
	ld bc,00007h		;5702   ; 7 bytes
	ldir		;5705
	ld a,(0d28fh)		;5707   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;570a   ; la pagina que se pinta
	rrca			;570c
	inc a			;570d   ; la pagina 1 o la 2
	ld (de),a			;570e   ; de la que se ve a la que se pinta
	inc de			;570f
	ld bc,00004h		;5710   ; 4 bytes
	ldir		;5713
	ld hl,(0d26fh)		;5715   ; bufer de 16 bytes: ordenes del VDP y musica
	exx			;5718   ; llamada a otra pagina, sin tocar los registros
	push hl			;5719   ; guarda los de repuesto
	push de			;571a
	ld de,00017h		;571b   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08051h		;571e   ; b2E:8051: HMMM opaca, de una pagina a otra
	exx			;5721
	call 0c039h		;5722   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;5725   ; los de repuesto, como estaban
	pop de			;5726
	pop hl			;5727
	exx			;5728
	xor a			;5729   ; negro
	ld (0d6b2h),a		;572a   ; el color del texto
	call 07f42h		;572d   ; Pinta el pergamino vacio
	pop de			;5730
	ld hl,0cb79h		;5731
	ld (hl),e			;5734
	ld hl,0cc6fh		;5735
	ld (hl),d			;5738
	ret			;5739

; ----------------------------------------------------------------------
; DATOS orden_letrero: Copia de una pagina a la otra
;   0x573a..0x5745  (11 bytes)
DATA_orden_letrero:
	defb 006h,000h,006h,003h,006h,000h,006h	; 573a
	defb 0f0h,000h,07ch,000h	; 5741

; ======================================================================
; CODIGO 0x5745..0x5c3a  (1269 bytes)
; ======================================================================


quita_letrero:		; Quita el pergamino y vuelve a pintar la sala
	ld hl,0d28fh		;5745   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(hl)			;5748
	xor 002h		;5749   ; la otra pagina
	ld (hl),a			;574b
	ld a,(0faf6h)		;574c   ; la pagina en la que se pinta
	xor 003h		;574f   ; 1 por 2, y al reves
	ld (0faf6h),a		;5751   ; la pagina en la que se pinta
	push hl			;5754
	call prepara_cuadro		;5755   ; Espera el cambio de pagina, mueve la camara y copia el fondo a la pagina que se va a pinta
	call 071e7h		;5758   ; Mueve los proyectiles y mete en la lista los objetos que se ven
	call 0cadfh		;575b   ; Pinta todos los dibujos de la lista, del ultimo al primero
	call retratos		;575e   ; Pinta los ocho retratos y sus barras
	pop hl			;5761
	ld a,(hl)			;5762
	or 001h		;5763   ; que cambie de pagina en la interrupcion
	ld (hl),a			;5765
	ld a,001h		;5766   ; 1 cuadros
	call espera_cuadros		;5768   ; Espera A cuadros
	xor a			;576b
	push ix		;576c
	exx			;576e   ; llamada a otra pagina, sin tocar los registros
	push hl			;576f   ; guarda los de repuesto
	push de			;5770
	ld de,00017h		;5771   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0802ah		;5774   ; b2E:802A: Carga la paleta A y la pone
	exx			;5777
	call 0c039h		;5778   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;577b   ; los de repuesto, como estaban
	pop de			;577c
	pop hl			;577d
	exx			;577e
	pop ix		;577f
	ret			;5781
entra_en_sala:		; Al cambiar de sala: los proyectiles caen, los monstruos dejan de estar en marcha y el que recula se queda parado
	call recoge_proyectiles		;5782   ; Lo que iba volando se queda en el suelo, donde iba a caer
	ld a,(0d47bh)		;5785   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	and 0cfh		;5788   ; ni pelea ni golpe
	ld (0d47bh),a		;578a   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	ld hl,(0d287h)		;578d   ; los once que se mueven: cinco bytes cada uno
	ld b,00bh		;5790   ; 11 veces
	ld c,0ffh		;5792
L_5794:
	ld e,000h		;5794   ; cuatro bytes por sitio y el de mas
	ld d,050h		;5796   ; once sitios
	ld (hl),e			;5798
	inc hl			;5799
	ld (hl),d			;579a   ; y guardada la palabra
	inc hl			;579b
	ld (hl),e			;579c
	inc hl			;579d
	ld e,(hl)			;579e
	ld (hl),c			;579f
	inc hl			;57a0
	ld d,(hl)			;57a1
	ld (hl),c			;57a2
	inc hl			;57a3
	ld a,e			;57a4
	and d			;57a5
	cp 0ffh		;57a6   ; 0xFF en los dos: libre
	jr nz,L_57AD		;57a8
	djnz L_5794		;57aa   ; a: cuatro bytes por sitio y el de mas
	ret			;57ac
L_57AD:
	ld a,(de)			;57ad
	inc de			;57ae
	inc de			;57af   ; 0, quieto; 5 si estaba muerto
	or a			;57b0
	ld a,000h		;57b1
	jr nz,L_57B7		;57b3
	ld a,005h		;57b5
L_57B7:
	ld (de),a			;57b7
	inc de			;57b8
	xor a			;57b9
	ld (de),a			;57ba
	djnz L_5794		;57bb   ; a: cuatro bytes por sitio y el de mas
	ret			;57bd
recoge_proyectiles:		; Lo que iba volando se queda en el suelo, donde iba a caer
	ld ix,(0d28bh)		;57be   ; los objetos: siete bytes cada uno
	ld de,00299h		;57c2   ; objeto 0x5F: la clase
	add ix,de		;57c5
	ld iy,0d5a0h		;57c7   ; la casilla donde cae
	ld de,0d5e8h		;57cb   ; lo que corre y a donde llega
	ld b,000h		;57ce   ; 256 veces
L_57D0:
	ld a,(ix+000h)		;57d0   ; a la vista?
	bit 7,a		;57d3
	jr z,L_580D		;57d5
	and 007h		;57d7
	cp 002h		;57d9
	jr z,L_57E1		;57db   ; volando, o cayendo
	cp 005h		;57dd
	jr nz,L_580D		;57df
L_57E1:
	ld a,(de)			;57e1
	and 00fh		;57e2
	cp 00fh		;57e4   ; los que no caen al suelo
	jr nz,L_57F2		;57e6   ; a: los demas se quedan en el suelo
	ld (ix+003h),0f0h		;57e8   ; la casilla o el dueño
	ld (ix+002h),0ffh		;57ec   ; la sala
	jr L_580D		;57f0
L_57F2:
	ld a,(ix+000h)		;57f2   ; los demas se quedan en el suelo
	and 040h		;57f5
	or 004h		;57f7
	ld (ix+000h),a		;57f9   ; la clase
	ld a,(iy+000h)		;57fc   ; la casilla donde cae
	cp 0ffh		;57ff
	jr nz,L_5806		;5801
	ld a,(ix+003h)		;5803   ; la casilla o el dueño
L_5806:
	ld (ix+003h),a		;5806   ; la casilla o el dueño
	ld (ix+004h),000h		;5809   ; la altura
L_580D:
	push de			;580d
	ld de,00007h		;580e
	add ix,de		;5811
	pop de			;5813
	inc iy		;5814
	inc iy		;5816
	inc de			;5818
	inc de			;5819
	djnz L_57D0		;581a   ; a: a la vista
	ld hl,0d593h		;581c   ; nubes de los Bozak que revientan
	xor a			;581f
	ld b,007h		;5820   ; 7 veces
L_5822:
	ld (hl),a			;5822
	inc hl			;5823
	djnz L_5822		;5824   ; otra vuelta
	ret			;5826
recoge_caidos:		; El que ha muerto en esta sala se queda atras: perdido, y sus cosas con el
	ld hl,0d37ch		;5827   ; el heroe que va delante, y detras los demas
	ld b,008h		;582a   ; 8 veces
L_582C:
	push hl			;582c
	ld a,(hl)			;582d
	ld e,a			;582e
	ld d,000h		;582f
	ex af,af'			;5831
	ld hl,0d36ch		;5832   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	add hl,de			;5835
	ld a,(hl)			;5836   ; 0x80, recien muerto
	cp 080h		;5837   ; 0x80: muerto y con el cuerpo aqui
	jr nz,L_5873		;5839
	ld (hl),0ffh		;583b   ; 0xFF: ya no se le puede resucitar
	ld l,e			;583d
	ld h,d			;583e
	add hl,hl			;583f
	add hl,hl			;5840
	add hl,hl			;5841   ; por 8
	or a			;5842
	sbc hl,de		;5843   ; menos uno: siete bytes por ficha
	ex de,hl			;5845
	ld ix,(0d28bh)		;5846   ; los objetos: siete bytes cada uno
	add ix,de		;584a
	ld de,00245h		;584c   ; los ocho cuerpos
	add ix,de		;584f
	ld a,(ix+003h)		;5851   ; la casilla o el dueño
	ld (ix+003h),0f0h		;5854   ; la casilla o el dueño
	ex af,af'			;5858
	cp 003h		;5859   ; Raistlin: su baculo se queda en la sala
	jr nz,L_5873		;585b
	ld ix,(0d28bh)		;585d   ; los objetos: siete bytes cada uno
	ex af,af'			;5861
	ld (ix+003h),a		;5862   ; en la sala, donde cayo
	ld (ix+000h),004h		;5865   ; la clase
	ld a,(0d254h)		;5869   ; la sala
	ld (ix+002h),a		;586c   ; la sala
	ld (ix+004h),000h		;586f   ; la altura
L_5873:
	pop hl			;5873
	inc hl			;5874
	djnz L_582C		;5875   ; otra vuelta
	call retratos		;5877   ; Pinta los ocho retratos y sus barras
	ret			;587a
golpe_recibido:		; El heroe recibe un golpe: queda aturdido, un paso Sturm y cinco los demas
	push af			;587b
	ld a,(0d474h)		;587c   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	cp 004h		;587f   ; cae?
	jr z,L_58D4		;5881   ; cae: si
	ld a,(0d481h)		;5883   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	and 040h		;5886   ; en un pasadizo
	jr nz,L_58D4		;5888
	ld a,(0d480h)		;588a   ; ya esta aturdido?
	and 00fh		;588d   ; aturdido?
	jr nz,L_58D4		;588f   ; aturdido: si
	ld a,(0d480h)		;5891   ; pasos que sigue aturdido
	and 0f0h		;5894   ; y la espera de despues
	jr nz,L_58D4		;5896
	ld a,(0d47bh)		;5898   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	or 040h		;589b   ; lo que mira `quita_vida`
	ld (0d47bh),a		;589d   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	ld a,(0d37ch)		;58a0   ; Sturm aguanta: solo un paso
	cp 001h		;58a3   ; Sturm?
	jr nz,L_58B3		;58a5   ; Sturm: no
L_58A7:
	ld a,(0d480h)		;58a7   ; pasos que sigue aturdido
	and 0f0h		;58aa   ; y la espera de despues
	or 001h		;58ac
	ld (0d480h),a		;58ae   ; pasos que sigue aturdido
	jr L_58D4		;58b1
L_58B3:
	ld a,064h		;58b3   ; uno de cada diez golpes tampoco aturde a los demas
	call azar		;58b5   ; Un numero al azar de 0 a A - 1
	cp 05ah		;58b8   ; nueve de cada diez
	jr nc,L_58A7		;58ba   ; otra vuelta
	ld a,(0d480h)		;58bc   ; pasos que sigue aturdido
	and 0f0h		;58bf   ; y la espera de despues
	or 002h		;58c1
	ld (0d480h),a		;58c3   ; pasos que sigue aturdido
	ld a,024h		;58c6   ; aturdido
	ld (0d4c0h),a		;58c8   ; el dibujo de aturdido
	xor a			;58cb   ; quieto
	ld (0d474h),a		;58cc   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld a,004h		;58cf
	call 0c633h		;58d1   ; Orden 3
L_58D4:
	pop af			;58d4
	ret			;58d5
quita_vida:		; Quita al que va delante 0xD4BB decimas mas una tirada de A, y una decima parte a los de detras
	push af			;58d6   ; guarda los registros que va a usar
	push de			;58d7
	push hl			;58d8
	push bc			;58d9
	ld d,a			;58da
	ld a,(0d202h)		;58db   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	and 001h		;58de   ; inmortal?
	jr nz,L_5949		;58e0   ; inmortal: si
	ld a,(0d47bh)		;58e2   ; solo si el golpe no estaba contado ya
	ld e,a			;58e5
	and 040h		;58e6   ; golpe sin contar
	jr z,L_5949		;58e8
	ld a,e			;58ea
	and 0bfh		;58eb   ; ya no cuenta otra vez
	ld (0d47bh),a		;58ed   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	ld a,d			;58f0
	call azar		;58f1   ; la tirada
	ld e,a			;58f4
	ld a,(0d4bbh)		;58f5   ; lo que quita como poco
	add a,e			;58f8   ; lo fijo y la tirada
	ld e,a			;58f9
	ld a,(0d37ch)		;58fa   ; al que va delante
	call resta_vida		;58fd   ; Quita E decimas al heroe A, sin bajar de cero
	call 0c4b6h		;5900   ; Espera a que el VDP acabe
	xor a			;5903   ; su barra
	call barra		;5904   ; Pinta la barra de vida del puesto A
	ld a,064h		;5907   ; cincuenta de cien
	call azar		;5909   ; Un numero al azar de 0 a A - 1
	cp 032h		;590c
	jr c,L_591D		;590e   ; al segundo, uno de cada dos golpes le quita un punto
	ld e,00ah		;5910   ; un punto
	ld a,(0d37dh)		;5912   ; el segundo
	call resta_vida		;5915   ; Quita E decimas al heroe A, sin bajar de cero
	ld a,001h		;5918
	call barra		;591a   ; Pinta la barra de vida del puesto A
L_591D:
	ld a,064h		;591d   ; de 0 a eso menos uno: 100
	call azar		;591f   ; otra tirada
	cp 032h		;5922
	jr nc,L_5933		;5924   ; y al tercero
	ld e,00ah		;5926   ; 10 decimas
	ld a,(0d37eh)		;5928   ; el tercero
	call resta_vida		;592b   ; Quita E decimas al heroe A, sin bajar de cero
	ld a,002h		;592e
	call barra		;5930   ; Pinta la barra de vida del puesto A
L_5933:
	ld a,064h		;5933   ; de 0 a eso menos uno: 100
	call azar		;5935   ; y otra
	cp 032h		;5938
	jr c,L_5949		;593a   ; y al cuarto
	ld e,00ah		;593c   ; 10 decimas
	ld a,(0d37fh)		;593e   ; y al cuarto
	call resta_vida		;5941   ; Quita E decimas al heroe A, sin bajar de cero
	ld a,003h		;5944
	call barra		;5946   ; Pinta la barra de vida del puesto A
L_5949:
	pop bc			;5949   ; y los deja como estaban
	pop hl			;594a
	pop de			;594b
	pop af			;594c
	ret			;594d
resta_vida:		; Quita E decimas al heroe A, sin bajar de cero
	push de			;594e
	ld l,a			;594f
	ld h,000h		;5950
	add hl,hl			;5952
	ld e,l			;5953
	ld d,h			;5954
	add hl,hl			;5955
	add hl,hl			;5956
	add hl,hl			;5957
	add hl,hl			;5958   ; por 16
	or a			;5959
	sbc hl,de		;595a   ; menos dos: 30 bytes por ficha
	ld de,0d39ch		;595c   ; los puntos de golpe del primero, en decimas
	add hl,de			;595f
	ld e,(hl)			;5960
	inc hl			;5961   ; su vida
	ld d,(hl)			;5962   ; una palabra, a DE
	dec hl			;5963
	ld c,l			;5964
	ld b,h			;5965
	ex de,hl			;5966
	pop de			;5967
	ld d,000h		;5968
	or a			;596a
	sbc hl,de		;596b
	jr nc,L_5972		;596d
	ld hl,00000h		;596f   ; nunca menos de cero
L_5972:
	ex de,hl			;5972
	ld l,c			;5973
	ld h,b			;5974
	ld (hl),e			;5975
	inc hl			;5976
	ld (hl),d			;5977   ; y guardada la palabra
	ret			;5978
partida_nueva:		; Deja como al principio los conjuros, los heroes, los objetos, las trampas y los records
	ld hl,0a910h		;5979   ; los conjuros
	ld de,0d50bh		;597c   ; los conjuros de Raistlin
	ld bc,0006ah		;597f   ; 106 bytes
	ldir		;5982
	ld hl,0a7bch		;5984   ; lo que hace cada uno al disparar
	ld de,0d290h		;5987   ; lo que hace cada heroe al disparar: ocho jp
	ld bc,00028h		;598a   ; 40 bytes
	ldir		;598d
	ld hl,09b49h		;598f   ; las 44 clases de objeto
	ld de,0d2b8h		;5992   ; las clases de objeto: que es, quien lo usa y cuantos usos
	ld bc,000b0h		;5995   ; 176 bytes
	ldir		;5998
	ld hl,0a890h		;599a   ; las fichas de los heroes: catorce numeros por diez y una palabra
	ld de,0d384h		;599d   ; las fichas de los heroes: 30 bytes cada una
	ld b,008h		;59a0   ; 8 veces
L_59A2:
	ld c,00eh		;59a2
L_59A4:
	call por_diez		;59a4   ; Lee un byte y guarda diez veces su valor, en 16 bits
	dec c			;59a7
	jr nz,L_59A4		;59a8   ; otra vuelta
	ld a,(hl)			;59aa   ; el dato de esa tabla
	ld (de),a			;59ab
	inc hl			;59ac
	inc de			;59ad
	ld a,(hl)			;59ae   ; el dato de esa tabla
	ld (de),a			;59af
	inc hl			;59b0
	inc de			;59b1
	djnz L_59A2		;59b2   ; otra vuelta
	xor a			;59b4   ; el orden: Goldmoon, Sturm, Caramon, Raistlin, Tanis, Tasslehoff, Riverwind, Flint
	ld b,008h		;59b5   ; 8 veces
	ld hl,0d37ch		;59b7   ; el heroe que va delante, y detras los demas
L_59BA:
	ld (hl),a			;59ba
	inc hl			;59bb
	inc a			;59bc
	djnz L_59BA		;59bd   ; otra vuelta
	xor a			;59bf   ; todos bien
	ld b,008h		;59c0   ; 8 veces
	ld hl,0d36ch		;59c2   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
L_59C5:
	ld (hl),a			;59c5
	inc hl			;59c6
	djnz L_59C5		;59c7   ; otra vuelta
	ld a,0c8h		;59c9   ; 200 cargas para el baculo azul
	ld (0d4a5h),a		;59cb   ; cargas del baculo azul
	ld (0d4a6h),a		;59ce   ; las que puede tener
	ld a,064h		;59d1   ; y 100 para el de Magius
	ld (0d4a3h),a		;59d3   ; cargas del baculo de Magius
	ld a,0ffh		;59d6   ; nadie
	ld (0d4a7h),a		;59d8   ; quien tiene el baculo azul para lanzarlo, en la guarida
	ld hl,0a131h		;59db   ; Lo que quita cada proyectil, en decimas como mucho, y como vuela
	ld de,0d5e7h		;59de   ; lo que quita cada proyectil
	ld bc,00048h		;59e1   ; 72 bytes
	ldir		;59e4
	ld hl,0a3c9h		;59e6   ; Las cinco piedras
	ld de,0d643h		;59e9   ; la piedra de las trampas
	ld bc,00043h		;59ec   ; 67 bytes
	ldir		;59ef
	ld hl,0a9e7h		;59f1   ; Los cinco records de fabrica
	ld de,0d6ddh		;59f4   ; la tabla de records
	ld bc,00079h		;59f7   ; 121 bytes
	ldir		;59fa
	ld hl,0a3b9h		;59fc   ; Las cinco del final, en la guarida
	ld de,0d691h		;59ff   ; los derrumbes del final
	ld bc,00010h		;5a02   ; 16 bytes
	ldir		;5a05   ; 100 pasos desde que muere Khisanth
	ld a,064h		;5a07
	ld (0d585h),a		;5a09   ; la tabla de records de fabrica
	call entra_en_sala		;5a0c   ; Al cambiar de sala
	ld a,046h		;5a0f   ; 70: tres encuentros de cada diez salas
	ld (0d26eh),a		;5a11   ; por debajo de esta tirada no hay encuentro
	ret			;5a14
por_diez:		; Lee un byte y guarda diez veces su valor, en 16 bits
	push bc			;5a15
	push de			;5a16
	ld e,(hl)			;5a17   ; el valor
	ld d,000h		;5a18
	inc hl			;5a1a
	push hl			;5a1b
	ex de,hl			;5a1c
	add hl,hl			;5a1d
	ld e,l			;5a1e
	ld d,h			;5a1f
	add hl,hl			;5a20
	add hl,hl			;5a21   ; por diez
	add hl,de			;5a22
	ld c,l			;5a23
	ld b,h			;5a24
	pop hl			;5a25
	pop de			;5a26
	ex de,hl			;5a27
	ld (hl),c			;5a28   ; en 16 bits
	inc hl			;5a29
	ld (hl),b			;5a2a
	inc hl			;5a2b
	ex de,hl			;5a2c
	pop bc			;5a2d
	ret			;5a2e
busca_libre:		; Z si el objeto A esta en uso; HL, su ficha
	push de			;5a2f
	push af			;5a30
	ld l,a			;5a31
	ld h,000h		;5a32
	ld e,l			;5a34
	ld d,h			;5a35
	add hl,hl			;5a36
	add hl,hl			;5a37
	add hl,hl			;5a38   ; por 8
	or a			;5a39
	sbc hl,de		;5a3a   ; menos uno: siete bytes por ficha
	ld de,(0d28bh)		;5a3c   ; siete bytes por objeto
	add hl,de			;5a40
	ld a,(hl)			;5a41
	and 080h		;5a42
	cp 080h		;5a44   ; en uso
	pop de			;5a46
	ld a,d			;5a47
	pop de			;5a48
	ret			;5a49
espera_tecla:		; Espera el disparo o ESC
	call suelta_disparo		;5a4a   ; Espera a que se suelte el disparo
ee_bucle:		; Mientras espera, gasta azar: la semilla baja en cada vuelta
	call 06b08h		;5a4d   ; Teclas y mando, a 0xD475
	ld a,(0d475h)		;5a50   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	bit 4,a		;5a53   ; el disparo?
	ret nz			;5a55
	ld a,007h		;5a56
	exx			;5a58   ; llamada a otra pagina, sin tocar los registros
	push hl			;5a59   ; guarda los de repuesto
	push de			;5a5a
	ld de,00017h		;5a5b   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08039h		;5a5e   ; b2E:8039: Lee la fila A del teclado
	exx			;5a61
	call 0c039h		;5a62   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;5a65   ; los de repuesto, como estaban
	pop de			;5a66
	pop hl			;5a67
	exx			;5a68
	and 004h		;5a69   ; ESC?
	ret z			;5a6b
	ld a,(0d6bah)		;5a6c   ; la semilla del azar
	dec a			;5a6f
	ld (0d6bah),a		;5a70   ; la semilla del azar
	jr ee_bucle		;5a73
suelta_disparo:		; Espera a que se suelte el disparo
	push hl			;5a75   ; guarda los registros que va a usar
	push de			;5a76
	push bc			;5a77
	push af			;5a78
L_5A79:
	xor a			;5a79
	exx			;5a7a   ; llamada a otra pagina, sin tocar los registros
	push hl			;5a7b   ; guarda los de repuesto
	push de			;5a7c
	ld de,00017h		;5a7d   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0803fh		;5a80   ; b2E:803F: 0 si se aprieta el espacio o el boton 1
	exx			;5a83
	call 0c039h		;5a84   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;5a87   ; los de repuesto, como estaban
	pop de			;5a88
	pop hl			;5a89   ; 0xFF: sigue apretado
	exx			;5a8a
	cp 0ffh		;5a8b   ; 0xFF: el final o nada
	jr z,L_5A79		;5a8d   ; otra vuelta
	pop af			;5a8f   ; y los deja como estaban
	pop bc			;5a90
	pop de			;5a91
	pop hl			;5a92
	ret			;5a93
suelta_todo:		; Espera a que se suelten las teclas y el mando
	push hl			;5a94   ; guarda los registros que va a usar
	push de			;5a95
	push bc			;5a96
	push af			;5a97
L_5A98:
	call 06b08h		;5a98   ; Teclas y mando, a 0xD475
	and 01fh		;5a9b
	jr nz,L_5A98		;5a9d   ; otra vuelta
L_5A9F:
	exx			;5a9f   ; llamada a otra pagina, sin tocar los registros
	push hl			;5aa0   ; guarda los de repuesto
	push de			;5aa1
	ld de,00017h		;5aa2   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0804bh		;5aa5   ; b2E:804B: La letra que se aprieta
	exx			;5aa8
	call 0c039h		;5aa9   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;5aac   ; los de repuesto, como estaban
	pop de			;5aad
	pop hl			;5aae
	exx			;5aaf
	or a			;5ab0
	jr nz,L_5A9F		;5ab1   ; otra vuelta
	pop af			;5ab3   ; y los deja como estaban
	pop bc			;5ab4
	pop de			;5ab5
	pop hl			;5ab6
	ret			;5ab7
espera_cuadros:		; Espera A cuadros
	ld (0d6bbh),a		;5ab8   ; cuadros que faltan
	ei			;5abb
L_5ABC:
	ld a,(0d6bbh)		;5abc   ; cuadros que faltan
	or a			;5abf
	jr nz,L_5ABC		;5ac0   ; otra vuelta
	ret			;5ac2
suelta_puesto:		; Si lo que se va era lo que llevaba puesto, se queda sin nada
	push hl			;5ac3   ; guarda los registros que va a usar
	push de			;5ac4
	push ix		;5ac5
	ld hl,0d483h		;5ac7   ; lo que lleva puesto cada heroe: su ficha
	ld a,(0d37ch)		;5aca   ; el heroe que va delante, y detras los demas
	add a,a			;5acd   ; dos bytes por entrada
	ld e,a			;5ace
	ld d,000h		;5acf
	add hl,de			;5ad1
	ld e,(hl)			;5ad2
	inc hl			;5ad3
	ld d,(hl)			;5ad4   ; una palabra, a DE
	dec hl			;5ad5
	push hl			;5ad6
	push ix		;5ad7   ; es el mismo?
	pop hl			;5ad9
	or a			;5ada
	sbc hl,de		;5adb
	pop hl			;5add
	pop ix		;5ade
	jr nz,L_5AEE		;5ae0
	ld a,(ix+001h)		;5ae2   ; que objeto es
	and 07fh		;5ae5   ; deja de estar puesto
	ld (ix+001h),a		;5ae7   ; que objeto es
	xor a			;5aea
	ld (hl),a			;5aeb   ; y su dueño, sin nada puesto
	inc hl			;5aec
	ld (hl),a			;5aed
L_5AEE:
	pop de			;5aee
	pop hl			;5aef
	ret			;5af0
aviso_pelea:		; Hay un monstruo cerca: enciende COMBAT
	ld a,(0d47bh)		;5af1   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	set 5,a		;5af4
	ld (0d47bh),a		;5af6   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	ld a,00ah		;5af9
	ld (0d6ach),a		;5afb   ; columna, en bytes
	ld a,0beh		;5afe
	ld (0d6adh),a		;5b00   ; la linea; y en el byte siguiente, la pagina
	ld a,01ah		;5b03   ; el dibujo rectangular 0x1A
	jp 0c956h		;5b05   ; Pinta el dibujo rectangular A en las dos paginas
quita_pelea:		; Ya no lo hay: apaga COMBAT
	ld a,(0d47bh)		;5b08   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	res 5,a		;5b0b
	ld (0d47bh),a		;5b0d   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	ld a,00ah		;5b10
	ld (0d6ach),a		;5b12   ; columna, en bytes
	ld a,0beh		;5b15
	ld (0d6adh),a		;5b17   ; la linea; y en el byte siguiente, la pagina
	ld a,01bh		;5b1a   ; el dibujo rectangular 0x1B
	jp 0c956h		;5b1c   ; Pinta el dibujo rectangular A en las dos paginas
retratos:		; Pinta los ocho retratos y sus barras
	xor a			;5b1f
	ld b,008h		;5b20   ; 8 veces
L_5B22:
	push bc			;5b22
	push af			;5b23
	call retrato		;5b24   ; Pinta el retrato del puesto A
	pop af			;5b27
	pop bc			;5b28
	inc a			;5b29
	djnz L_5B22		;5b2a   ; otra vuelta
	jr barras		;5b2c
retrato:		; Pinta el retrato del puesto A: vivo, muerto (en gris) o la lapida
	ld hl,0d37ch		;5b2e   ; el heroe que va delante, y detras los demas
	ld e,a			;5b31
	ld d,000h		;5b32
	add hl,de			;5b34   ; que heroe va en ese puesto
	ld a,(hl)			;5b35
	ld c,a			;5b36
	ld hl,0a880h		;5b37   ; Columna y linea de cada retrato
	add hl,de			;5b3a
	add hl,de			;5b3b
	ld e,(hl)			;5b3c
	inc hl			;5b3d
	ld d,(hl)			;5b3e   ; columna y linea del retrato
	ld (0d6ach),de		;5b3f   ; columna, en bytes
	ld hl,0d36ch		;5b43   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ld b,000h		;5b46
	add hl,bc			;5b48
	ld a,(hl)			;5b49   ; como esta
	cp 080h		;5b4a
	jr nz,L_5B53		;5b4c
	ld a,c			;5b4e
	add a,008h		;5b4f
	jr L_5B5C		;5b51   ; en gris: ocho dibujos mas alla
L_5B53:
	cp 0ffh		;5b53
	jr nz,L_5B5B		;5b55
	ld a,010h		;5b57   ; la lapida
	jr L_5B5C		;5b59
L_5B5B:
	ld a,c			;5b5b
L_5B5C:
	inc a			;5b5c
	call 0c956h		;5b5d   ; Pinta el dibujo rectangular A en las dos paginas
	ret			;5b60
barras:		; Pinta las ocho barras de vida
	ld b,008h		;5b61   ; 8 veces
	xor a			;5b63
L_5B64:
	push bc			;5b64
	push af			;5b65
	call barra		;5b66   ; Pinta la barra de vida del puesto A
	pop af			;5b69
	pop bc			;5b6a
	inc a			;5b6b
	djnz L_5B64		;5b6c   ; otra vuelta
	ret			;5b6e
barra:		; Pinta la barra de vida del puesto A
	ld hl,0d37ch		;5b6f   ; el heroe que va delante, y detras los demas
	ld e,a			;5b72
	ld d,000h		;5b73
	add hl,de			;5b75
	ld c,(hl)			;5b76
	ld hl,0a880h		;5b77   ; Columna y linea de cada retrato
	add a,a			;5b7a
	ld e,a			;5b7b
	add hl,de			;5b7c   ; el sitio del retrato
	ld a,(hl)			;5b7d   ; el dato de esa tabla
	sub 006h		;5b7e   ; la barra, seis puntos a la izquierda
	ld e,a			;5b80
	inc hl			;5b81
	ld d,(hl)			;5b82
	inc d			;5b83
	ld (0d6ach),de		;5b84   ; columna, en bytes
	ld l,c			;5b88
	ld h,000h		;5b89
	add hl,hl			;5b8b
	ld c,l			;5b8c
	ld b,h			;5b8d
	add hl,hl			;5b8e
	add hl,hl			;5b8f
	add hl,hl			;5b90
	add hl,hl			;5b91   ; por 16
	or a			;5b92
	sbc hl,bc		;5b93   ; menos dos: 30 bytes por ficha
	ld bc,0d39ch		;5b95
	add hl,bc			;5b98
	ld e,(hl)			;5b99
	inc hl			;5b9a
	ld d,(hl)			;5b9b   ; una palabra, a DE
	inc hl			;5b9c
	ld a,d			;5b9d   ; es cero?
	or e			;5b9e
	jr z,L_5BB6		;5b9f   ; a: el trozo vacio, y si le queda poca cambia de color
	ld c,(hl)			;5ba1
	inc hl			;5ba2
	ld b,(hl)			;5ba3   ; una palabra, a BC
	ld l,c			;5ba4
	ld h,b			;5ba5
	add hl,hl			;5ba6
	add hl,hl			;5ba7
	add hl,hl			;5ba8   ; x 16
	add hl,hl			;5ba9   ; por 16
	call divide		;5baa   ; HL / DE
	ld e,l			;5bad
	ld d,h			;5bae
	ld hl,001f0h		;5baf   ; 31 lineas: la vida entre la que puede tener
	call divide		;5bb2   ; 0x1F0: 31 lineas x 16
	ld a,l			;5bb5
L_5BB6:
	ld de,(0d27bh)		;5bb6   ; el trozo vacio, y si le queda poca cambia de color
	ld hl,05c3ah		;5bba   ; Tres bytes para lo vacio y tres para lo lleno
	ld bc,00003h		;5bbd   ; 3 bytes
	ldir		;5bc0
	ld e,01dh		;5bc2
	cp 008h		;5bc4
	jr c,raya_doble		;5bc6   ; con poca vida...
	cp 01dh		;5bc8
	jr nc,L_5BD6		;5bca
	ld e,a			;5bcc
	ld a,01dh		;5bcd   ; lo vacio
	sub e			;5bcf
	push de			;5bd0
	ld e,a			;5bd1
	call raya_doble		;5bd2   ; E lineas de la barra, en las dos paginas
	pop de			;5bd5
L_5BD6:
	push de			;5bd6
	ld de,(0d27bh)		;5bd7   ; bufer de una linea
	ld hl,05c3dh		;5bdb
	ld bc,00003h		;5bde   ; 3 bytes
	ldir		;5be1
	pop de			;5be3
	call raya_doble		;5be4   ; E lineas de la barra, en las dos paginas
	ret			;5be7
raya_doble:		; E lineas de la barra, en las dos paginas
	ld b,e			;5be8
L_5BE9:
	push bc			;5be9
	ld a,(0d6adh)		;5bea   ; la linea; y en el byte siguiente, la pagina
	ld e,a			;5bed
	ld a,001h		;5bee
	ld (0d6aeh),a		;5bf0   ; la pagina
	call raya		;5bf3   ; Una linea de la barra
	ld a,e			;5bf6
	ld (0d6adh),a		;5bf7   ; la linea; y en el byte siguiente, la pagina
	ld a,002h		;5bfa
	ld (0d6aeh),a		;5bfc   ; la pagina
	call raya		;5bff   ; Una linea de la barra
	ld hl,0d6adh		;5c02   ; la linea; y en el byte siguiente, la pagina
	inc (hl)			;5c05   ; uno mas
	pop bc			;5c06
	djnz L_5BE9		;5c07   ; otra vuelta
	ret			;5c09
raya:		; Una linea de la barra: tres bytes
	ld a,(0d6ach)		;5c0a   ; columna, en bytes
	ld b,a			;5c0d
	ld hl,(0d6adh)		;5c0e   ; la linea; y en el byte siguiente, la pagina
	add hl,hl			;5c11   ; la linea, por 128 bytes
	srl l		;5c12
	sla b		;5c14   ; la columna
	srl l		;5c16
	rr b		;5c18   ; sumadas sin sumar
	ld a,l			;5c1a
	and 03fh		;5c1b   ; los seis del medio
	ld l,a			;5c1d
	set 6,l		;5c1e   ; el bit de escribir
	ld a,(0d210h)		;5c20   ; el puerto del VDP, el de leer
	inc a			;5c23   ; el puerto de los registros
	ld c,a			;5c24
	di			;5c25   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),h		;5c26   ; los tres bits altos de la direccion...
	ld a,08eh		;5c28
	out (c),a		;5c2a   ; ...a R#14
	out (c),b		;5c2c
	out (c),l		;5c2e
	dec c			;5c30
	ld hl,(0d27bh)		;5c31   ; bufer de una linea
	ld b,003h		;5c34   ; 3 bytes
	otir		;5c36   ; tres bytes: seis puntos
	ei			;5c38
	ret			;5c39

; ----------------------------------------------------------------------
; DATOS colores_barra: Tres bytes para lo vacio y tres para lo lleno
;   0x5c3a..0x5c40  (6 bytes)
DATA_colores_barra:
	defb 011h,011h,011h	; 5c3a
	defb 017h,077h,071h	; 5c3d

; ======================================================================
; CODIGO 0x5c40..0x5f0d  (717 bytes)
; ======================================================================


quita_recuadro:		; Borra el recuadro del retrato
	ld a,003h		;5c40
	jr L_5C46		;5c42
pon_recuadro:		; Pinta el recuadro del retrato
	ld a,00bh		;5c44   ; rojo
L_5C46:
	ld (0d6b2h),a		;5c46   ; el color del texto
	ld a,(0d4eah)		;5c49   ; columna del recuadro, en puntos
	ld d,a			;5c4c
	ld a,(0d4ebh)		;5c4d   ; su linea
	ld e,a			;5c50
	ld bc,01700h		;5c51   ; largo 23; bit 0, de arriba abajo: 0
	call linea_recuadro		;5c54   ; Una de las cuatro lineas del recuadro, con la orden LINE del VDP
	ld a,(0d4eah)		;5c57   ; columna del recuadro, en puntos
	ld d,a			;5c5a
	ld a,(0d4ebh)		;5c5b   ; su linea
	ld e,a			;5c5e
	ld bc,01f01h		;5c5f   ; largo 31; bit 0, de arriba abajo: 1
	call linea_recuadro		;5c62   ; arriba
	ld a,(0d4eah)		;5c65   ; columna del recuadro, en puntos
	ld d,a			;5c68
	ld a,(0d4ebh)		;5c69   ; su linea
	add a,01fh		;5c6c   ; abajo
	ld e,a			;5c6e
	ld bc,01700h		;5c6f   ; largo 23; bit 0, de arriba abajo: 0
	call linea_recuadro		;5c72   ; Una de las cuatro lineas del recuadro, con la orden LINE del VDP
	ld a,(0d4eah)		;5c75   ; columna del recuadro, en puntos
	add a,017h		;5c78   ; a la derecha
	ld d,a			;5c7a
	ld a,(0d4ebh)		;5c7b   ; su linea
	ld e,a			;5c7e
	ld bc,01f01h		;5c7f   ; largo 31; bit 0, de arriba abajo: 1
	call linea_recuadro		;5c82   ; Una de las cuatro lineas del recuadro, con la orden LINE del VDP
	ret			;5c85
linea_recuadro:		; Una de las cuatro lineas del recuadro, con la orden LINE del VDP
	push bc			;5c86
	call 0c4b6h		;5c87   ; Espera a que el VDP acabe
	ld hl,(0d26fh)		;5c8a   ; bufer de 16 bytes: ordenes del VDP y musica
	ld (hl),d			;5c8d   ; x de origen
	inc hl			;5c8e
	ld (hl),000h		;5c8f
	inc hl			;5c91
	ld (hl),e			;5c92   ; y
	inc hl			;5c93
	ld a,(0d28fh)		;5c94   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;5c97   ; la pagina que se pinta
	rrca			;5c99
	inc a			;5c9a   ; la pagina 1 o la 2
	ld (hl),a			;5c9b   ; la pagina
	inc hl			;5c9c
	ld (hl),b			;5c9d   ; lo largo
	inc hl			;5c9e
	xor a			;5c9f
	ld (hl),a			;5ca0
	inc hl			;5ca1
	ld (hl),a			;5ca2
	inc hl			;5ca3
	ld (hl),a			;5ca4
	inc hl			;5ca5
	ld a,(0d6b2h)		;5ca6   ; el color del texto
	ld (hl),a			;5ca9   ; el color
	inc hl			;5caa
	pop bc			;5cab
	ld (hl),c			;5cac   ; la direccion de la linea
	inc hl			;5cad
	xor a			;5cae
	ld (hl),a			;5caf
	ld hl,(0d26fh)		;5cb0   ; bufer de 16 bytes: ordenes del VDP y musica
	exx			;5cb3   ; llamada a otra pagina, sin tocar los registros
	push hl			;5cb4   ; guarda los de repuesto
	push de			;5cb5
	ld de,00017h		;5cb6   ; la pagina de 0x4000 y la de 0x8000
	ld hl,08027h		;5cb9   ; b2E:8027: LINE con los once bytes de HL
	exx			;5cbc
	call 0c039h		;5cbd   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;5cc0   ; los de repuesto, como estaban
	pop de			;5cc1
	pop hl			;5cc2
	exx			;5cc3
	ret			;5cc4
busca_puertas:		; Que puertas tiene a tiro el heroe: una para arriba y otra para abajo
	ld hl,0ffffh		;5cc5   ; las subranuras de la ranura de la pagina 3
	ld (0d260h),hl		;5cc8   ; la puerta de arriba a tiro: sala; 0xFF, no hay
	ld (0d262h),hl		;5ccb   ; donde se llega
	ld (0d264h),hl		;5cce   ; sus banderas
	ld hl,(0d25ah)		;5cd1   ; su lista de puertas
	ld a,(0d4c1h)		;5cd4   ; la casilla del heroe
	add a,003h		;5cd7
	ld e,a			;5cd9
	ld a,(hl)			;5cda
L_5CDB:
	or a			;5cdb
	jp z,L_5D28		;5cdc   ; la puerta empieza antes de su casilla?
	inc hl			;5cdf
	add a,a			;5ce0
	cp e			;5ce1   ; aun no ha llegado
	jp nc,L_5D20		;5ce2
	ld a,e			;5ce5
	sub 004h		;5ce6   ; una de margen por detras
	ld d,a			;5ce8   ; y no ha acabado?
	ld a,(hl)			;5ce9
	add a,a			;5cea
	cp d			;5ceb
	jp c,L_5D20		;5cec
	inc hl			;5cef
	ld d,(hl)			;5cf0   ; a que sala
	inc hl			;5cf1
	ld c,(hl)			;5cf2
	inc hl			;5cf3
	ld b,(hl)			;5cf4   ; una palabra, a BC
	inc hl			;5cf5
	ld a,c			;5cf6
	and 080h		;5cf7
	jp nz,L_5D0B		;5cf9   ; bit 7 de las banderas: es de las de abajo
	ld a,d			;5cfc
	ld (0d260h),a		;5cfd   ; la puerta de arriba a tiro: sala; 0xFF, no hay
	ld a,c			;5d00
	ld (0d261h),a		;5d01   ; sus banderas
	ld a,b			;5d04
	ld (0d262h),a		;5d05   ; donde se llega
	jp L_5D17		;5d08
L_5D0B:
	ld a,d			;5d0b
	ld (0d263h),a		;5d0c   ; la puerta de abajo a tiro: sala; 0xFF, no hay
	ld a,c			;5d0f
	ld (0d264h),a		;5d10   ; sus banderas
	ld a,b			;5d13
	ld (0d265h),a		;5d14   ; donde se llega
L_5D17:
	ld a,c			;5d17
	and 040h		;5d18   ; bit 6: pasadizo magico, se cruza con solo pisarlo
	ld (0d481h),a		;5d1a   ; bit 6, por un pasadizo magico; bit 7, sale de el; y su cuenta
	jp L_5D24		;5d1d
L_5D20:
	inc hl			;5d20
	inc hl			;5d21
	inc hl			;5d22   ; la puerta siguiente
	inc hl			;5d23
L_5D24:
	ld a,(hl)			;5d24
	jp L_5CDB		;5d25   ; otra vuelta
L_5D28:
	ld a,(0d260h)		;5d28   ; enciende o apaga la flecha de la brujula
	cp 0ffh		;5d2b   ; no hay puerta arriba?
	jp z,L_5D4E		;5d2d   ; no hay puerta arriba: si
	ld a,(0d26ch)		;5d30   ; flechas de la brujula encendidas
	and 001h		;5d33   ; la de delante
	jp nz,L_5D4B		;5d35
	ld a,(0d25eh)		;5d38   ; su brujula
	add a,016h		;5d3b
	ld hl,08a0fh		;5d3d
	call pinta_flecha		;5d40   ; Un trozo de la brujula
	ld a,(0d26ch)		;5d43   ; flechas de la brujula encendidas
	or 001h		;5d46
	ld (0d26ch),a		;5d48   ; flechas de la brujula encendidas
L_5D4B:
	jp L_5D69		;5d4b
L_5D4E:
	ld a,(0d26ch)		;5d4e   ; flechas de la brujula encendidas
	and 001h		;5d51   ; la de delante
	jp z,L_5D69		;5d53
	ld a,(0d25eh)		;5d56   ; la flecha apagada
	add a,012h		;5d59
	ld hl,08a0fh		;5d5b
	call pinta_flecha		;5d5e   ; Un trozo de la brujula
	ld a,(0d26ch)		;5d61   ; flechas de la brujula encendidas
	and 0feh		;5d64   ; la de delante, apagada
	ld (0d26ch),a		;5d66   ; flechas de la brujula encendidas
L_5D69:
	ld a,(0d263h)		;5d69   ; la puerta de abajo a tiro: sala; 0xFF, no hay
	cp 0ffh		;5d6c   ; no hay puerta abajo?
	jp z,L_5D93		;5d6e   ; no hay puerta abajo: si
	ld a,(0d26ch)		;5d71   ; flechas de la brujula encendidas
	and 002h		;5d74   ; la de detras
	jp nz,L_5D90		;5d76
	ld a,(0d25eh)		;5d79   ; su brujula
	add a,002h		;5d7c
	and 003h		;5d7e
	add a,016h		;5d80
	ld hl,0aa0fh		;5d82
	call pinta_flecha		;5d85   ; Un trozo de la brujula
	ld a,(0d26ch)		;5d88   ; flechas de la brujula encendidas
	or 002h		;5d8b
	ld (0d26ch),a		;5d8d   ; flechas de la brujula encendidas
L_5D90:
	jp L_5DB2		;5d90
L_5D93:
	ld a,(0d26ch)		;5d93   ; flechas de la brujula encendidas
	and 002h		;5d96   ; la de detras
	jp z,L_5DB2		;5d98
	ld a,(0d25eh)		;5d9b   ; su brujula
	add a,002h		;5d9e
	and 003h		;5da0
	add a,012h		;5da2
	ld hl,0aa0fh		;5da4
	call pinta_flecha		;5da7   ; Un trozo de la brujula
	ld a,(0d26ch)		;5daa   ; flechas de la brujula encendidas
	and 0fdh		;5dad   ; la de detras, apagada
	ld (0d26ch),a		;5daf   ; flechas de la brujula encendidas
L_5DB2:
	ret			;5db2
brujula:		; Pinta la brujula girada como la sala
	xor a			;5db3   ; a cero
	ld (0d26ch),a		;5db4   ; flechas de la brujula encendidas
	ld a,(0d25eh)		;5db7   ; su brujula
	add a,012h		;5dba
	ld hl,08a0fh		;5dbc
	call pinta_flecha		;5dbf   ; Un trozo de la brujula
	sub 011h		;5dc2   ; cada flecha, un cuarto de vuelta mas
	and 003h		;5dc4
	add a,012h		;5dc6
	ld hl,09a16h		;5dc8   ; los monstruos
	call pinta_flecha		;5dcb   ; Un trozo de la brujula
	sub 011h		;5dce
	and 003h		;5dd0
	add a,012h		;5dd2
	ld hl,0aa0fh		;5dd4
	call pinta_flecha		;5dd7   ; Un trozo de la brujula
	sub 011h		;5dda
	and 003h		;5ddc
	add a,012h		;5dde
	ld hl,09a07h		;5de0
	jp pinta_flecha		;5de3   ; Un trozo de la brujula
pinta_flecha:		; Un trozo de la brujula
	push af			;5de6
	ld (0d6ach),hl		;5de7   ; columna, en bytes
	call 0c956h		;5dea   ; Pinta el dibujo rectangular A en las dos paginas
	pop af			;5ded
	ret			;5dee
cruza_puerta:		; Si aprieta arriba o abajo delante de una puerta, cambia de sala. A = 0xFF si la cruza
	push de			;5def
	ld e,000h		;5df0
	ld a,(0d475h)		;5df2   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 00fh		;5df5   ; las direcciones
	cp 001h		;5df7   ; solo arriba?
	jp nz,L_5E35		;5df9   ; solo arriba, sin nada mas
	ld a,(0d260h)		;5dfc   ; la puerta de arriba a tiro: sala; 0xFF, no hay
	cp 0ffh		;5dff   ; no hay puerta arriba?
	jp z,L_5E32		;5e01   ; no hay puerta arriba: si
	ld a,027h		;5e04   ; de frente
	ld (0d4c0h),a		;5e06   ; el dibujo del heroe
	call 06ae2h		;5e09   ; Pinta el heroe solo y espera al cuadro siguiente
	ld a,016h		;5e0c   ; de pie
	ld (0d4c0h),a		;5e0e   ; el dibujo del heroe
	ld a,(0d260h)		;5e11   ; la puerta de arriba a tiro: sala; 0xFF, no hay
	ld (0d254h),a		;5e14   ; la sala
	ld a,(0d262h)		;5e17   ; donde se llega
	add a,a			;5e1a   ; dos casillas por columna
	ld (0d4c1h),a		;5e1b   ; la casilla del heroe
	ld (0d267h),a		;5e1e   ; la casilla a la que se llega
	ld a,(0d261h)		;5e21   ; sus banderas
	ld (0d253h),a		;5e24   ; las banderas de la puerta por la que se entra
	ld a,(0d25eh)		;5e27   ; su brujula
	ld (0d25fh),a		;5e2a   ; la brujula de la sala de antes
	call entra_en_sala		;5e2d   ; Al cambiar de sala
	ld e,0ffh		;5e30
L_5E32:
	jp L_5E77		;5e32
L_5E35:
	cp 004h		;5e35
	jp nz,L_5E77		;5e37   ; solo abajo
	ld a,(0d263h)		;5e3a   ; la puerta de abajo a tiro: sala; 0xFF, no hay
	cp 0ffh		;5e3d   ; no hay puerta abajo?
	jp z,L_5E74		;5e3f   ; no hay puerta abajo: si
	ld a,026h		;5e42   ; de espaldas
	ld (0d4c0h),a		;5e44   ; el dibujo del heroe
	call 06ae2h		;5e47   ; Pinta el heroe solo y espera al cuadro siguiente
	ld a,016h		;5e4a   ; de pie
	ld (0d4c0h),a		;5e4c   ; el dibujo del heroe
	ld a,(0d263h)		;5e4f   ; la puerta de abajo a tiro: sala; 0xFF, no hay
	ld (0d254h),a		;5e52   ; la sala
	ld a,(0d265h)		;5e55   ; donde se llega
	add a,a			;5e58
	ld (0d4c1h),a		;5e59   ; la casilla del heroe
	ld (0d267h),a		;5e5c   ; la casilla a la que se llega
	ld a,(0d264h)		;5e5f   ; sus banderas
	ld (0d253h),a		;5e62   ; las banderas de la puerta por la que se entra
	ld a,(0d25eh)		;5e65   ; su brujula
	add a,002h		;5e68   ; por detras: la brujula, al reves
	and 003h		;5e6a
	ld (0d25fh),a		;5e6c   ; la brujula de la sala de antes
	call entra_en_sala		;5e6f   ; Al cambiar de sala
	ld e,0ffh		;5e72
L_5E74:
	jp L_5E77		;5e74
L_5E77:
	ld a,e			;5e77
	pop de			;5e78
	ret			;5e79
mira_al_entrar:		; Hacia donde mira al salir de una puerta, segun gira la brujula
	ld a,(0d475h)		;5e7a   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 0dfh		;5e7d   ; que mire a la derecha
	ld (0d475h),a		;5e7f   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld a,(0d25fh)		;5e82   ; la brujula de la sala de antes
	ld e,a			;5e85
	ld a,(0d25eh)		;5e86   ; su brujula
	inc a			;5e89
	and 003h		;5e8a
	cp e			;5e8c
	ret z			;5e8d
	add a,002h		;5e8e   ; gira a la derecha: sale mirando a la derecha
	and 003h		;5e90
	cp e			;5e92
	ret nz			;5e93
	ld a,(0d475h)		;5e94   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	or 020h		;5e97   ; o al contrario
	ld (0d475h),a		;5e99   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ret			;5e9c
mira_simas:		; Si anda, mira si pisa una sima; al saltar, no
	ld a,(0d474h)		;5e9d   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	cp 004h		;5ea0   ; cayendo, no
	ret z			;5ea2   ; cae: si
	ld a,(0d474h)		;5ea3   ; ni saltando
	cp 003h		;5ea6   ; salta?
	ret z			;5ea8   ; salta: si
cae_en_sima:		; Si la casilla del heroe es una sima, empieza a caer
	ld a,(0d202h)		;5ea9   ; opciones: 0, inmortal; 1, japones; 2, con sonido; 3, ver el titulo
	and 001h		;5eac   ; el inmortal tampoco cae
	ret nz			;5eae   ; inmortal: si
	ld ix,(0d258h)		;5eaf   ; su lista de simas
L_5EB3:
	ld a,(ix+000h)		;5eb3   ; donde empieza la sima
	or a			;5eb6
	ret z			;5eb7
	ld b,a			;5eb8
	ld a,(0d4c1h)		;5eb9   ; la casilla del heroe
	add a,002h		;5ebc
	ld c,a			;5ebe
	ld a,b			;5ebf
	cp c			;5ec0   ; dentro de la sima?
	jr nc,L_5ED5		;5ec1   ; a: la siguiente
	ld a,c			;5ec3
	ld c,(ix+001h)		;5ec4   ; donde acaba
	cp c			;5ec7
	jr nc,L_5ED5		;5ec8   ; a: la siguiente
	ld a,004h		;5eca   ; 4: cae
	ld (0d474h),a		;5ecc   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld hl,0d475h		;5ecf   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	set 6,(hl)		;5ed2   ; acaba de empezar: si
	ret			;5ed4
L_5ED5:
	ld de,00002h		;5ed5   ; la siguiente
	add ix,de		;5ed8
	jr L_5EB3		;5eda   ; otra vuelta
mueve_heroe:		; Un paso del heroe: lo que hace, segun las teclas
	ld hl,0d480h		;5edc   ; pasos que sigue aturdido
	ld e,(hl)			;5edf
	ld a,e			;5ee0
	and 0f0h		;5ee1
	ld d,a			;5ee3
	ld a,e			;5ee4
	and 00fh		;5ee5
	jp z,L_5F10		;5ee7   ; un paso menos aturdido
	dec e			;5eea
	ld (hl),e			;5eeb
	ld a,e			;5eec
	and 00fh		;5eed
	jp nz,L_5F04		;5eef   ; y dos de espera
	ld (hl),020h		;5ef2
	ld a,(0d37ch)		;5ef4   ; el heroe que va delante, y detras los demas
	cp 001h		;5ef7   ; Sturm?
	jp z,L_5F01		;5ef9   ; Sturm: si
	ld a,016h		;5efc   ; de pie
	ld (0d4c0h),a		;5efe   ; el dibujo del heroe
L_5F01:
	call 07d63h		;5f01   ; mira si ha muerto
L_5F04:
	ld a,(0d475h)		;5f04   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 0e0h		;5f07   ; sin las teclas: a donde mira
	ld (0d475h),a		;5f09   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ret			;5f0c

; ----------------------------------------------------------------------
; DATOS salto_muerto: Un `jp 5F1B` al que no llega nadie
;   0x5f0d..0x5f10  (3 bytes)
DATA_salto_muerto:
	defb 0c3h,01bh,05fh	; 5f0d

; ======================================================================
; CODIGO 0x5f10..0x5fff  (239 bytes)
; ======================================================================


L_5F10:
	ld a,e			;5f10
	and 0f0h		;5f11
	jp z,L_5F1B		;5f13
	ld a,e			;5f16
	sub 010h		;5f17
	ld (hl),a			;5f19
	ret			;5f1a
L_5F1B:
	call 06b08h		;5f1b   ; Teclas y mando, a 0xD475
	ld hl,0d475h		;5f1e   ; bit 5: a que lado miraba
	ld e,(hl)			;5f21
	ld a,e			;5f22
	and 020h		;5f23   ; mira a la izquierda
	ld c,a			;5f25
	ld a,(0d474h)		;5f26   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;5f29
	cp 003h		;5f2a   ; salta?
	jp c,L_5F34		;5f2c
	cp 008h		;5f2f
	jp c,mh_estado		;5f31   ; Segun lo que este haciendo
L_5F34:
	ld a,e			;5f34
	and 00ah		;5f35   ; a un lado
	cp 002h		;5f37   ; aprieta a la derecha
	jp nz,L_5F43		;5f39   ; a la derecha: no
	ld a,c			;5f3c
	and 0dfh		;5f3d
	ld c,a			;5f3f
	jp mh_estado		;5f40   ; Segun lo que este haciendo
L_5F43:
	cp 008h		;5f43   ; a la izquierda
	jp nz,mh_estado		;5f45   ; Segun lo que este haciendo
	ld a,c			;5f48
	or 020h		;5f49
	ld c,a			;5f4b
mh_estado:		; Segun lo que este haciendo
	ld a,d			;5f4c
	and 007h		;5f4d   ; quieto?
	cp 000h		;5f4f
	jp nz,L_5FC7		;5f51
	ld a,e			;5f54
	and 020h		;5f55   ; mira a la izquierda
	cp c			;5f57
	jp z,L_5F7E		;5f58   ; a: ese lado, sin mas: anda
	ld a,026h		;5f5b   ; se da la vuelta
	ld (0d4c0h),a		;5f5d   ; el dibujo del heroe
	call 06ae2h		;5f60   ; Pinta el heroe solo y espera al cuadro siguiente
	ld a,e			;5f63   ; da la vuelta de espaldas
	xor 020h		;5f64
	ld (0d475h),a		;5f66   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld e,a			;5f69
	ld a,026h		;5f6a   ; de espaldas
	ld (0d4c0h),a		;5f6c   ; el dibujo del heroe
	call 06ae2h		;5f6f   ; Pinta el heroe solo y espera al cuadro siguiente
	ld a,016h		;5f72   ; de pie
	ld (0d4c0h),a		;5f74   ; el dibujo del heroe
	xor a			;5f77   ; quieto
	ld (0d474h),a		;5f78   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	jp L_5FC2		;5f7b   ; a: el estado nuevo, y otra vez
L_5F7E:
	ld a,e			;5f7e   ; ese lado, sin mas: anda
	and 01fh		;5f7f   ; direcciones y disparo
	cp 002h		;5f81   ; solo a la derecha?
	jp z,L_5F8B		;5f83   ; solo a la derecha: si
	cp 008h		;5f86   ; solo a la izquierda?
	jp nz,L_5F95		;5f88   ; solo a la izquierda: no
L_5F8B:
	ld a,001h		;5f8b   ; anda
	ld (0d474h),a		;5f8d   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	set 6,e		;5f90   ; acaba de empezar: si
	jp L_5FC2		;5f92   ; a: el estado nuevo, y otra vez
L_5F95:
	cp 003h		;5f95   ; con arriba: corre
	jp z,L_5F9F		;5f97
	cp 009h		;5f9a
	jp nz,L_5FA9		;5f9c   ; a: disparo: dispara, o pega si hay pelea
L_5F9F:
	ld a,002h		;5f9f   ; corre
	ld (0d474h),a		;5fa1   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	set 6,e		;5fa4   ; acaba de empezar: si
	jp L_5FC2		;5fa6   ; a: el estado nuevo, y otra vez
L_5FA9:
	and 010h		;5fa9   ; disparo: dispara, o pega si hay pelea
	jp z,L_5FC2		;5fab   ; a: el estado nuevo, y otra vez
	ld a,005h		;5fae   ; dispara
	ld (0d474h),a		;5fb0   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	set 6,e		;5fb3   ; acaba de empezar: si
	ld a,(0d47bh)		;5fb5   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	bit 5,a		;5fb8
	jp z,L_5FC2		;5fba   ; a: el estado nuevo, y otra vez
	ld a,006h		;5fbd   ; pega
	ld (0d474h),a		;5fbf   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
L_5FC2:
	ld d,0ffh		;5fc2   ; el estado nuevo, y otra vez
	jp 064c0h		;5fc4   ; D = 0xFF
L_5FC7:
	cp 001h		;5fc7
	jp nz,06073h		;5fc9
	bit 6,e		;5fcc   ; acaba de empezar?
	jp z,L_5FD8		;5fce   ; acaba de empezar: no
	res 6,e		;5fd1   ; acaba de empezar: ya no
	ld a,0ffh		;5fd3   ; no se le ve
	ld (0d4c0h),a		;5fd5   ; el dibujo del heroe
L_5FD8:
	ld a,e			;5fd8
	and 020h		;5fd9   ; mira a la izquierda
	cp c			;5fdb
	jp z,L_5FEC		;5fdc   ; miraba al reves?
	xor a			;5fdf   ; quieto
	ld (0d474h),a		;5fe0   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;5fe3
	ld a,016h		;5fe4   ; de pie
	ld (0d4c0h),a		;5fe6   ; el dibujo del heroe
	jp 06070h		;5fe9
L_5FEC:
	ld a,e			;5fec
	and 00ah		;5fed   ; a un lado
	jp nz,L_5FFF		;5fef
	ld (0d474h),a		;5ff2   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,0ffh		;5ff5
	ld a,016h		;5ff7   ; de pie
	ld (0d4c0h),a		;5ff9   ; el dibujo del heroe
	jp 06070h		;5ffc

; ----------------------------------------------------------------------
; DATOS corte: El primer byte de un `ld a,(D37C)` que sigue en el banco 1;
;   llega de 5FEF
;   0x5fff..0x6000  (1 bytes)
L_5FFF:
	defb 03ah	; 5fff
