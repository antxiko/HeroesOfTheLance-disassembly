; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x01
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS corte: El resto del `ld a,(D37C)` que empieza en b00:5FFF
;   0x6000..0x6002  (2 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 1: el heroe, sus golpes y disparos, los monstruos, los objetos y proyectiles, las trampas, la muerte y el menu =====
; ----------------------------------------------------------------------
DATA_corte:
	defb 07ch,0d3h	; 6000

; ======================================================================
; CODIGO 0x6002..0x7423  (5153 bytes)
; ======================================================================


L_6002:
	cp 003h		;6002   ; Raistlin no corre
	ld a,e			;6004
	jp z,L_6018		;6005   ; a: disparo, andando
	and 001h		;6008   ; arriba
	jp z,L_6018		;600a   ; a: disparo, andando
	ld a,002h		;600d   ; corre
	ld (0d474h),a		;600f   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;6012
	set 6,e		;6013   ; acaba de empezar: si
	jp L_6070		;6015
L_6018:
	bit 4,e		;6018   ; disparo, andando
	jp z,L_6050		;601a   ; el disparo: no
	ld a,(0d47bh)		;601d   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	bit 5,a		;6020
	jp z,L_6032		;6022   ; a: Raistlin, en vez de disparar, salta
	xor a			;6025   ; quieto
	ld (0d474h),a		;6026   ; con pelea se para, para poder pegar
	ld d,a			;6029
	ld a,016h		;602a   ; de pie
	ld (0d4c0h),a		;602c   ; el dibujo del heroe
	jp L_604D		;602f
L_6032:
	ld a,(0d37ch)		;6032   ; Raistlin, en vez de disparar, salta
	cp 003h		;6035   ; Raistlin?
	jp nz,L_6045		;6037   ; Raistlin: no
	ld a,003h		;603a   ; salta
	ld (0d474h),a		;603c   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;603f
	set 6,e		;6040   ; acaba de empezar: si
	jp L_604D		;6042
L_6045:
	ld a,005h		;6045   ; dispara
	ld (0d474h),a		;6047   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;604a
	set 6,e		;604b   ; acaba de empezar: si
L_604D:
	jp L_6070		;604d
L_6050:
	ld a,(0d4c0h)		;6050   ; el dibujo siguiente, y cada dos una casilla
	inc a			;6053
	and 007h		;6054
	ld (0d4c0h),a		;6056   ; el dibujo del heroe
	and 001h		;6059
	xor 001h		;605b
	ld b,a			;605d
	ld a,(0d4c1h)		;605e   ; la casilla del heroe
	bit 5,e		;6061   ; mira a la izquierda?
	jp nz,L_606A		;6063   ; mira a la izquierda: si
	add a,b			;6066
	jp L_606B		;6067
L_606A:
	sub b			;606a
L_606B:
	ld (0d4c1h),a		;606b   ; la casilla del heroe
	ld d,0ffh		;606e
L_6070:
	jp mh_fin		;6070   ; D = 0xFF
L_6073:
	cp 002h		;6073
	jp nz,mh_salta		;6075   ; 3
	bit 6,e		;6078   ; acaba de empezar?
	jp z,L_6084		;607a   ; acaba de empezar: no
	res 6,e		;607d   ; acaba de empezar: ya no
	ld a,007h		;607f   ; el ultimo de andar
	ld (0d4c0h),a		;6081   ; el dibujo del heroe
L_6084:
	ld a,e			;6084
	and 020h		;6085   ; mira a la izquierda
	cp c			;6087
	jp z,L_6098		;6088
	xor a			;608b   ; quieto
	ld (0d474h),a		;608c   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;608f
	ld a,016h		;6090   ; de pie
	ld (0d4c0h),a		;6092   ; el dibujo del heroe
	jp L_60F7		;6095
L_6098:
	ld a,(0d37ch)		;6098   ; el heroe que va delante, y detras los demas
	cp 003h		;609b   ; Raistlin?
	jp nz,L_60A9		;609d   ; Raistlin: no
	ld a,001h		;60a0   ; anda
	ld (0d474h),a		;60a2   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;60a5
	jp L_60F7		;60a6
L_60A9:
	bit 4,e		;60a9   ; corriendo, el disparo es saltar
	jp z,L_60B9		;60ab   ; el disparo: no
	ld a,003h		;60ae   ; salta
	ld (0d474h),a		;60b0   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;60b3
	set 6,e		;60b4   ; acaba de empezar: si
	jp L_60F7		;60b6
L_60B9:
	ld a,e			;60b9
	and 00ah		;60ba   ; a un lado
	jp nz,L_60CC		;60bc
	ld a,001h		;60bf   ; anda
	ld (0d474h),a		;60c1   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;60c4
	dec a			;60c5
	ld (0d4c0h),a		;60c6   ; el dibujo del heroe
	jp L_60F7		;60c9
L_60CC:
	ld a,e			;60cc
	and 001h		;60cd   ; arriba
	jp nz,L_60DA		;60cf   ; a: corriendo, una casilla en cada paso
	inc a			;60d2
	ld (0d474h),a		;60d3   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;60d6
	jp L_60F7		;60d7
L_60DA:
	ld a,(0d4c0h)		;60da   ; corriendo, una casilla en cada paso
	inc a			;60dd
	and 007h		;60de
	or 008h		;60e0
	ld (0d4c0h),a		;60e2   ; el dibujo del heroe
	ld a,(0d4c1h)		;60e5   ; la casilla del heroe
	bit 5,e		;60e8   ; mira a la izquierda?
	jp nz,L_60F1		;60ea   ; mira a la izquierda: si
	inc a			;60ed
	jp L_60F2		;60ee
L_60F1:
	dec a			;60f1
L_60F2:
	ld (0d4c1h),a		;60f2   ; la casilla del heroe
	ld d,0ffh		;60f5
L_60F7:
	jp mh_fin		;60f7   ; D = 0xFF
mh_salta:		; 3: salta; una casilla por paso, lo que dure la lista de dibujos
	cp 003h		;60fa
	jp nz,mh_cae		;60fc   ; 4
	bit 6,e		;60ff   ; acaba de empezar?
	jp z,L_611A		;6101   ; acaba de empezar: no
	res 6,e		;6104   ; acaba de empezar: ya no
	exx			;6106
	ld hl,0a843h		;6107   ; El salto de cada heroe
	ld a,(0d37ch)		;610a   ; el heroe que va delante, y detras los demas
	add a,a			;610d   ; dos bytes por entrada
	ld e,a			;610e
	ld d,000h		;610f
	add hl,de			;6111
	ld e,(hl)			;6112
	inc hl			;6113
	ld d,(hl)			;6114   ; una palabra, a DE
	ld (0d479h),de		;6115   ; por donde va el salto
	exx			;6119
L_611A:
	ld a,(0d4c1h)		;611a   ; la casilla del heroe
	bit 5,e		;611d   ; mira a la izquierda?
	jp nz,L_6126		;611f   ; mira a la izquierda: si
	inc a			;6122
	jp L_6127		;6123   ; los dibujos de su salto
L_6126:
	dec a			;6126
L_6127:
	ld (0d4c1h),a		;6127   ; la casilla del heroe
	exx			;612a
	ld hl,(0d479h)		;612b   ; por donde va el salto
	ld a,(hl)			;612e
	inc hl			;612f
	ld (0d479h),hl		;6130   ; por donde va el salto
	exx			;6133
	cp 0ffh		;6134   ; 0xFF: ya esta en el suelo
	jp nz,L_6147		;6136
	xor a			;6139   ; quieto
	ld (0d474h),a		;613a   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,0ffh		;613d
	ld a,016h		;613f   ; de pie
	ld (0d4c0h),a		;6141   ; el dibujo del heroe
	jp L_614C		;6144
L_6147:
	ld (0d4c0h),a		;6147   ; el dibujo del heroe
	ld d,0ffh		;614a
L_614C:
	jp mh_fin		;614c   ; D = 0xFF
mh_cae:		; 4: cae por la sima
	cp 004h		;614f
	jp nz,mh_dispara		;6151   ; 5
	bit 6,e		;6154   ; acaba de empezar?
	jp z,L_616A		;6156   ; acaba de empezar: no
	ld a,026h		;6159   ; de espaldas
	ld (0d4c0h),a		;615b   ; el efecto de caer
	res 6,e		;615e   ; acaba de empezar: ya no
	ld a,00bh		;6160
	call 0c633h		;6162   ; Orden 3
	ld d,0ffh		;6165
	jp L_61EC		;6167
L_616A:
	ld a,(0d4c2h)		;616a   ; su linea
	add a,008h		;616d   ; ocho lineas mas abajo
	cp 081h		;616f
	jp nc,L_617C		;6171   ; a: ha caido: perdido, con todo lo que llevaba
	ld (0d4c2h),a		;6174   ; su linea
	ld d,0ffh		;6177
	jp L_61EC		;6179
L_617C:
	ld a,(0d37ch)		;617c   ; ha caido: perdido, con todo lo que llevaba
	ld hl,0d36ch		;617f   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ld c,a			;6182
	ld b,000h		;6183
	add hl,bc			;6185
	ld (hl),0ffh		;6186   ; no hay cuerpo que recoger
	push de			;6188
	push bc			;6189
	ld l,c			;618a
	ld h,b			;618b
	add hl,hl			;618c
	ld c,l			;618d
	ld b,h			;618e
	add hl,hl			;618f
	add hl,hl			;6190
	add hl,hl			;6191
	add hl,hl			;6192   ; por 16
	or a			;6193   ; Goldmoon?
	sbc hl,bc		;6194   ; menos dos: 30 bytes por ficha
	ld bc,0d39ch		;6196   ; su vida
	add hl,bc			;6199
	ld (hl),000h		;619a
	inc hl			;619c
	ld (hl),000h		;619d
	ld hl,0d37dh		;619f   ; el segundo
	ld de,0d37ch		;61a2   ; el heroe que va delante, y detras los demas
	ld bc,00007h		;61a5   ; los demas avanzan un puesto
	ldir		;61a8
	pop bc			;61aa
	ld a,c			;61ab
	ld (0d383h),a		;61ac   ; el ultimo
	call 05b1fh		;61af   ; Pinta los ocho retratos y sus barras
	pop de			;61b2
L_61B3:
	bit 5,e		;61b3   ; el siguiente aparece en el borde: cuatro casillas atras hasta que no pise sima
	jp nz,L_61BD		;61b5   ; mira a la izquierda: si
	ld c,0fch		;61b8
	jp L_61BF		;61ba
L_61BD:
	ld c,004h		;61bd
L_61BF:
	ld a,(0d4c1h)		;61bf   ; la casilla del heroe
	add a,c			;61c2
	ld (0d4c1h),a		;61c3   ; la casilla del heroe
	xor a			;61c6   ; quieto
	ld (0d474h),a		;61c7   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	push de			;61ca
	call 05e9dh		;61cb   ; Si anda, mira si pisa una sima
	pop de			;61ce
	ld a,(0d474h)		;61cf   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	or a			;61d2   ; quieto?
	jp nz,L_61D9		;61d3   ; quieto: no
	jp L_61DC		;61d6
L_61D9:
	jp L_61B3		;61d9   ; a: el siguiente aparece en el borde: cuatro casillas atras hasta que no p
L_61DC:
	push de			;61dc
	call muertos_y_dibujos		;61dd   ; Revisa los muertos y busca los dibujos del que va delante
	ld a,(0d4c1h)		;61e0   ; la casilla del heroe
	ld (0d267h),a		;61e3   ; la casilla a la que se llega
	call 0c341h		;61e6   ; La camara, centrada en el heroe sin salirse de la sala, y pinta las 40 columnas
	pop de			;61e9
	ld d,0ffh		;61ea
L_61EC:
	jp mh_fin		;61ec   ; D = 0xFF
mh_dispara:		; 5: dispara, lanza o tira
	cp 005h		;61ef
	jp nz,mh_pega		;61f1   ; 6
	ld a,e			;61f4
	and 01fh		;61f5   ; direcciones y disparo
	cp 014h		;61f7   ; abajo y disparo?
	jp nz,L_6201		;61f9   ; abajo y disparo: no
	ld a,010h		;61fc
	jp L_622D		;61fe   ; a: se agacha con el
L_6201:
	ld a,(0d47bh)		;6201   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	bit 5,a		;6204
	jp z,L_620E		;6206
	ld a,020h		;6209
	jp L_622D		;620b   ; a: se agacha con el
L_620E:
	bit 6,e		;620e   ; acaba de empezar?
	jp z,L_6228		;6210   ; tiene con que?
	call puede_disparar		;6213   ; A = 0 si el que va delante no tiene que lanzar
	or a			;6216
	jp nz,L_621F		;6217
	ld a,020h		;621a
	jp L_6225		;621c
L_621F:
	xor a			;621f   ; a cero
	ld (0d478h),a		;6220   ; que golpe; bit 7, en marcha
	res 6,e		;6223   ; acaba de empezar: ya no
L_6225:
	jp L_622D		;6225   ; a: se agacha con el
L_6228:
	ld a,(0d478h)		;6228   ; que golpe; bit 7, en marcha
	and 07fh		;622b   ; cual
L_622D:
	cp 010h		;622d   ; se agacha con el
	jp nz,L_6244		;622f
	set 6,e		;6232   ; acaba de empezar: si
	ld a,007h		;6234   ; agachado
	ld (0d474h),a		;6236   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld a,015h		;6239   ; agachado
	ld (0d4c0h),a		;623b   ; el dibujo del heroe
	call deja_golpe		;623e   ; Se acabo el golpe
	jp L_6379		;6241
L_6244:
	cp 020h		;6244
	jp nz,L_625A		;6246
	set 6,e		;6249   ; acaba de empezar: si
	xor a			;624b   ; quieto
	ld (0d474h),a		;624c   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld a,016h		;624f   ; de pie
	ld (0d4c0h),a		;6251   ; el dibujo del heroe
	call deja_golpe		;6254   ; Se acabo el golpe
	jp L_6379		;6257
L_625A:
	cp 000h		;625a
	jp nz,L_628D		;625c
	ld a,(0d478h)		;625f   ; que golpe; bit 7, en marcha
	bit 7,a		;6262
	jp nz,L_6270		;6264   ; a: el primer dibujo
	set 7,a		;6267
	ld (0d478h),a		;6269   ; que golpe; bit 7, en marcha
	xor a			;626c   ; a cero
	ld (0d47dh),a		;626d   ; el dibujo del golpe
L_6270:
	call dibujo_disparo		;6270   ; el primer dibujo
	cp 0fdh		;6273
	jp nz,L_6280		;6275
	ld a,001h		;6278
	ld (0d478h),a		;627a   ; que golpe; bit 7, en marcha
	jp L_628A		;627d
L_6280:
	ld (0d4c0h),a		;6280   ; el dibujo del heroe
	ld a,(0d47dh)		;6283   ; el dibujo del golpe
	inc a			;6286
	ld (0d47dh),a		;6287   ; el dibujo del golpe
L_628A:
	jp L_6379		;628a
L_628D:
	cp 001h		;628d
	jp nz,L_62FB		;628f   ; a: suelta el proyectil
	ld c,0ffh		;6292
	ld a,(0d478h)		;6294   ; que golpe; bit 7, en marcha
	bit 7,a		;6297
	jp nz,L_62D9		;6299
	inc c			;629c
	call busca_lanza		;629d   ; Se coloca en el dibujo de lanzar
	call dibujo_disparo		;62a0   ; El dibujo que toca del disparo, en A
	ld (0d4c0h),a		;62a3   ; el dibujo del heroe
	bit 4,e		;62a6   ; el disparo?
	jp nz,L_62B3		;62a8   ; el disparo: si
	ld a,003h		;62ab
	ld (0d478h),a		;62ad   ; que golpe; bit 7, en marcha
	jp L_62D9		;62b0
L_62B3:
	call puede_disparar		;62b3   ; no hay ya uno en el aire?
	or a			;62b6
	jp z,L_62D9		;62b7
	push de			;62ba
	call sitio_para_disparar		;62bb   ; Queda un proyectil libre de los suyos? A = 0, no
	pop de			;62be
	or a			;62bf
	jp z,L_62D9		;62c0
	ld a,e			;62c3   ; y mirando hacia donde apunta
	and 02ah		;62c4   ; a donde mira y a donde aprieta
	cp 002h		;62c6   ; mira a la derecha y aprieta a la derecha?
	jp z,L_62D0		;62c8   ; mira a la derecha y aprieta a la derecha: si
	cp 028h		;62cb   ; mira a la izquierda y aprieta a la izquierda?
	jp nz,L_62D9		;62cd   ; mira a la izquierda y aprieta a la izquierda: no
L_62D0:
	dec c			;62d0
	ld a,(0d478h)		;62d1   ; que golpe; bit 7, en marcha
	or 080h		;62d4
	ld (0d478h),a		;62d6   ; que golpe; bit 7, en marcha
L_62D9:
	ld a,c			;62d9
	or a			;62da
	jp z,L_62F8		;62db
	call dibujo_disparo		;62de   ; El dibujo que toca del disparo, en A
	cp 0feh		;62e1
	jp nz,L_62EE		;62e3
	ld a,002h		;62e6
	ld (0d478h),a		;62e8   ; que golpe; bit 7, en marcha
	jp L_62F8		;62eb
L_62EE:
	ld (0d4c0h),a		;62ee   ; el dibujo del heroe
	ld a,(0d47dh)		;62f1   ; el dibujo del golpe
	inc a			;62f4
	ld (0d47dh),a		;62f5   ; el dibujo del golpe
L_62F8:
	jp L_6379		;62f8
L_62FB:
	cp 002h		;62fb   ; suelta el proyectil
	jp nz,L_6334		;62fd
	ld a,(0d478h)		;6300   ; que golpe; bit 7, en marcha
	bit 7,a		;6303
	jp nz,L_6325		;6305
	push de			;6308
	call dispara		;6309   ; Suelta el proyectil del que va delante, hacia arriba o hacia abajo si aprieta
	pop de			;630c
	ld a,(0d47dh)		;630d   ; el dibujo del golpe
	inc a			;6310
	ld (0d47dh),a		;6311   ; el dibujo del golpe
	call dibujo_disparo		;6314   ; El dibujo que toca del disparo, en A
	ld (0d4c0h),a		;6317   ; el dibujo del heroe
	ld a,(0d478h)		;631a   ; que golpe; bit 7, en marcha
	set 7,a		;631d
	ld (0d478h),a		;631f   ; que golpe; bit 7, en marcha
	jp L_6331		;6322
L_6325:
	ld a,001h		;6325
	bit 4,e		;6327   ; el disparo?
	jp nz,L_632E		;6329   ; el disparo: si
	ld a,003h		;632c
L_632E:
	ld (0d478h),a		;632e   ; que golpe; bit 7, en marcha
L_6331:
	jp L_6379		;6331
L_6334:
	cp 003h		;6334
	jp nz,L_6379		;6336
	ld a,(0d478h)		;6339   ; que golpe; bit 7, en marcha
	bit 7,a		;633c
	jp nz,L_6353		;633e
	call busca_recoge		;6341   ; Se coloca en el de recoger
	ld a,(0d47dh)		;6344   ; el dibujo del golpe
	inc a			;6347
	ld (0d47dh),a		;6348   ; el dibujo del golpe
	ld a,(0d478h)		;634b   ; que golpe; bit 7, en marcha
	set 7,a		;634e
	ld (0d478h),a		;6350   ; que golpe; bit 7, en marcha
L_6353:
	call dibujo_disparo		;6353   ; El dibujo que toca del disparo, en A
	cp 0ffh		;6356   ; 0xFF: el final o nada
	jp nz,L_636C		;6358
	ld a,016h		;635b   ; de pie
	ld (0d4c0h),a		;635d   ; el dibujo del heroe
	xor a			;6360   ; quieto
	ld (0d474h),a		;6361   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	set 6,e		;6364   ; acaba de empezar: si
	call deja_golpe		;6366   ; Se acabo el golpe
	jp L_6376		;6369
L_636C:
	ld (0d4c0h),a		;636c   ; el dibujo del heroe
	ld a,(0d47dh)		;636f   ; el dibujo del golpe
	inc a			;6372
	ld (0d47dh),a		;6373   ; el dibujo del golpe
L_6376:
	jp L_6379		;6376
L_6379:
	ld d,0ffh		;6379
	jp mh_fin		;637b   ; D = 0xFF
mh_pega:		; 6: pega
	cp 006h		;637e
	jp nz,mh_agachado		;6380   ; 7
	bit 6,e		;6383   ; acaba de empezar?
	jp z,L_6392		;6385   ; acaba de empezar: no
	res 6,e		;6388   ; acaba de empezar: ya no
	ld a,016h		;638a   ; de pie
	ld (0d4c0h),a		;638c   ; el dibujo del heroe
	jp L_6497		;638f
L_6392:
	ld a,e			;6392
	and 00fh		;6393   ; las direcciones
	cp 004h		;6395   ; solo abajo?
	jp nz,L_63AD		;6397   ; solo abajo: no
	set 6,e		;639a   ; acaba de empezar: si
	call deja_golpe		;639c   ; Se acabo el golpe
	ld a,007h		;639f   ; agachado
	ld (0d474h),a		;63a1   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;63a4
	ld a,015h		;63a5   ; agachado
	ld (0d4c0h),a		;63a7   ; el dibujo del heroe
	jp L_6497		;63aa
L_63AD:
	bit 4,e		;63ad   ; al soltar el disparo, deja de pegar
	jp nz,L_63C7		;63af   ; el disparo: si
	ld a,e			;63b2
	and 0e0h		;63b3   ; sin las teclas: a donde mira
	or 040h		;63b5
	ld e,a			;63b7
	call deja_golpe		;63b8   ; Se acabo el golpe
	ld (0d474h),a		;63bb   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld d,a			;63be
	ld a,016h		;63bf   ; de pie
	ld (0d4c0h),a		;63c1   ; el dibujo del heroe
	jp L_6497		;63c4
L_63C7:
	ld a,(0d478h)		;63c7   ; que golpe: arriba y al lado, alto; al lado, medio; abajo y al lado, bajo
	bit 7,a		;63ca
	jp nz,L_6477		;63cc   ; a: el dibujo siguiente del golpe
	bit 5,e		;63cf   ; mira a la izquierda?
	jp nz,L_63F4		;63d1   ; mira a la izquierda: si
	ld a,e			;63d4
	and 00fh		;63d5   ; las direcciones
	cp 003h		;63d7   ; arriba y a la derecha?
	jp nz,L_63E0		;63d9   ; arriba y a la derecha: no
	xor a			;63dc
	jp L_63F1		;63dd
L_63E0:
	cp 002h		;63e0
	jp nz,L_63EA		;63e2
	ld a,001h		;63e5
	jp L_63F1		;63e7
L_63EA:
	cp 006h		;63ea
	jp nz,L_63F1		;63ec
	ld a,002h		;63ef
L_63F1:
	jp L_6411		;63f1   ; a: ya esta elegido
L_63F4:
	ld a,e			;63f4
	and 00fh		;63f5   ; las direcciones
	cp 009h		;63f7   ; arriba y a la izquierda?
	jp nz,L_6400		;63f9   ; arriba y a la izquierda: no
	xor a			;63fc
	jp L_6411		;63fd   ; a: ya esta elegido
L_6400:
	cp 008h		;6400
	jp nz,L_640A		;6402
	ld a,001h		;6405
	jp L_6411		;6407   ; a: ya esta elegido
L_640A:
	cp 00ch		;640a
	jp nz,L_6411		;640c   ; a: ya esta elegido
	ld a,002h		;640f
L_6411:
	ld (0d478h),a		;6411   ; ya esta elegido
	bit 5,e		;6414   ; mira a la izquierda?
	jp nz,L_642E		;6416   ; mira a la izquierda: si
	xor a			;6419
	bit 1,e		;641a   ; derecha?
	jp z,L_6424		;641c   ; derecha: no
	ld a,001h		;641f
	jp L_642B		;6421
L_6424:
	bit 3,e		;6424   ; izquierda?
	jp z,L_642B		;6426   ; izquierda: no
	ld a,002h		;6429
L_642B:
	jp L_6440		;642b   ; a: 1: hacia delante
L_642E:
	xor a			;642e
	bit 3,e		;642f   ; izquierda?
	jp z,L_6439		;6431   ; izquierda: no
	ld a,001h		;6434
	jp L_6440		;6436   ; a: 1: hacia delante
L_6439:
	bit 1,e		;6439   ; derecha?
	jp z,L_6440		;643b   ; derecha: no
	ld a,002h		;643e
L_6440:
	cp 001h		;6440   ; 1: hacia delante
	jp nz,L_6454		;6442   ; a: 2: al reves, retrocede sin darse la vuelta
	ld a,(0d478h)		;6445   ; que golpe; bit 7, en marcha
	or 080h		;6448
	ld (0d478h),a		;644a   ; que golpe; bit 7, en marcha
	xor a			;644d   ; a cero
	ld (0d47dh),a		;644e   ; el dibujo del golpe
	jp L_6477		;6451   ; a: el dibujo siguiente del golpe
L_6454:
	cp 002h		;6454   ; 2: al reves, retrocede sin darse la vuelta
	jp nz,L_6477		;6456   ; a: el dibujo siguiente del golpe
	ld a,(0d4c0h)		;6459   ; el dibujo del heroe
	dec a			;645c
	and 007h		;645d
	ld (0d4c0h),a		;645f   ; el dibujo del heroe
	and 001h		;6462
	jp z,L_6477		;6464   ; a: el dibujo siguiente del golpe
	ld a,(0d4c1h)		;6467   ; la casilla del heroe
	bit 5,e		;646a   ; mira a la izquierda?
	jp nz,L_6473		;646c   ; mira a la izquierda: si
	inc a			;646f
	jp L_6474		;6470
L_6473:
	dec a			;6473
L_6474:
	ld (0d4c1h),a		;6474   ; la casilla del heroe
L_6477:
	ld a,(0d478h)		;6477   ; el dibujo siguiente del golpe
	bit 7,a		;647a
	jp z,L_6497		;647c
	call dibujo_golpe		;647f   ; El dibujo que toca del golpe, en A
	cp 0ffh		;6482   ; 0xFF: el final o nada
	jp z,L_6494		;6484   ; a: y cuando acaban, el golpe
	ld (0d4c0h),a		;6487   ; el dibujo del heroe
	ld a,(0d47dh)		;648a   ; el dibujo del golpe
	inc a			;648d
	ld (0d47dh),a		;648e   ; el dibujo del golpe
	jp L_6497		;6491
L_6494:
	call da_el_golpe		;6494   ; y cuando acaban, el golpe
L_6497:
	ld d,0ffh		;6497
	jp mh_fin		;6499   ; D = 0xFF
mh_agachado:		; 7: agachado mientras apriete abajo
	cp 007h		;649c
	jp nz,mh_fin		;649e   ; D = 0xFF
	bit 6,e		;64a1   ; acaba de empezar?
	jp z,L_64A8		;64a3   ; acaba de empezar: no
	res 6,e		;64a6   ; acaba de empezar: ya no
L_64A8:
	ld a,e			;64a8
	and 00fh		;64a9   ; las direcciones
	cp 004h		;64ab   ; solo abajo?
	jp z,L_64BB		;64ad   ; solo abajo: si
	xor a			;64b0   ; quieto
	ld (0d474h),a		;64b1   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld a,016h		;64b4   ; de pie
	ld (0d4c0h),a		;64b6   ; el dibujo del heroe
	set 6,e		;64b9   ; acaba de empezar: si
L_64BB:
	ld d,0ffh		;64bb
	jp mh_fin		;64bd   ; D = 0xFF
mh_fin:		; D = 0xFF: ya ha dado el paso; si no, vuelve a mirarlo con el estado nuevo
	ld a,d			;64c0
	cp 0ffh		;64c1   ; 0xFF: el final o nada
	jp nz,L_64C9		;64c3
	jp L_64CC		;64c6
L_64C9:
	jp 05f4ch		;64c9   ; Segun lo que este haciendo
L_64CC:
	ld a,e			;64cc
	ld (0d475h),a		;64cd   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ret			;64d0
busca_lanza:		; Se coloca en el dibujo de lanzar
	xor a			;64d1   ; a cero
	ld (0d47dh),a		;64d2   ; el dibujo del golpe
L_64D5:
	call dibujo_disparo		;64d5   ; El dibujo que toca del disparo, en A
	push af			;64d8
	ld a,(0d47dh)		;64d9   ; el dibujo del golpe
	inc a			;64dc
	ld (0d47dh),a		;64dd   ; el dibujo del golpe
	pop af			;64e0
	cp 0fdh		;64e1
	jr nz,L_64D5		;64e3   ; otra vuelta
	ret			;64e5
busca_recoge:		; Se coloca en el de recoger
	xor a			;64e6   ; a cero
	ld (0d47dh),a		;64e7   ; el dibujo del golpe
L_64EA:
	call dibujo_disparo		;64ea   ; El dibujo que toca del disparo, en A
	push af			;64ed
	ld a,(0d47dh)		;64ee   ; el dibujo del golpe
	inc a			;64f1
	ld (0d47dh),a		;64f2   ; el dibujo del golpe
	pop af			;64f5
	cp 0feh		;64f6
	jr nz,L_64EA		;64f8   ; otra vuelta
	ret			;64fa
dibujo_disparo:		; El dibujo que toca del disparo, en A
	push de			;64fb
	push hl			;64fc
	ld a,(0d37ch)		;64fd   ; el heroe que va delante, y detras los demas
	add a,a			;6500   ; dos bytes por entrada
	ld e,a			;6501
	ld d,000h		;6502
	ld hl,0d2a8h		;6504   ; la animacion del disparo de cada heroe
	add hl,de			;6507
	ld e,(hl)			;6508
	inc hl			;6509
	ld d,(hl)			;650a   ; una palabra, a DE
	ld a,(0d47dh)		;650b   ; el dibujo del golpe
	ld l,a			;650e
	ld h,000h		;650f
	add hl,de			;6511
	ld a,(hl)			;6512
	pop hl			;6513
	pop de			;6514
	ret			;6515
da_el_golpe:		; El golpe llega: mira a cual de los once monstruos en marcha le da
	push de			;6516
	ld a,e			;6517
	ld (0d475h),a		;6518   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld a,(0d37ch)		;651b   ; el heroe que va delante, y detras los demas
	add a,a			;651e
	add a,a			;651f   ; por 4
	ld c,a			;6520
	add a,a			;6521
	add a,c			;6522
	ld l,a			;6523
	ld h,000h		;6524   ; doce bytes por heroe
	ld a,(0d478h)		;6526   ; que golpe; bit 7, en marcha
	and 003h		;6529   ; cual de los tres
	add a,a			;652b
	add a,a			;652c   ; por golpe y por lado: casillas por delante y altura
	ld c,a			;652d   ; cuatro por golpe
	ld b,000h		;652e
	add hl,bc			;6530
	bit 5,e		;6531
	jp z,L_6538		;6533
	inc hl			;6536   ; mirando a la izquierda, los otros dos
	inc hl			;6537
L_6538:
	ld bc,0a66ah		;6538   ; De cada heroe y golpe
	add hl,bc			;653b
	ld a,(0d4c1h)		;653c   ; la casilla del heroe
	add a,(hl)			;653f
	ld (0d47eh),a		;6540   ; la casilla del golpe
	inc hl			;6543
	ld a,(hl)			;6544
	ld (0d47fh),a		;6545   ; su altura
	ld a,(0d478h)		;6548   ; que golpe; bit 7, en marcha
	and 07fh		;654b   ; cual
	ld (0d478h),a		;654d   ; que golpe; bit 7, en marcha
	ld a,016h		;6550   ; de pie
	ld (0d4c0h),a		;6552   ; los once sitios
	ld hl,(0d287h)		;6555   ; los once que se mueven: cinco bytes cada uno
	ld b,001h		;6558
L_655A:
	push bc			;655a
	push hl			;655b
	ld a,b			;655c
	ld de,0d577h		;655d   ; ficha: el ataque y por donde va
	ld bc,00005h		;6560   ; 5 bytes
	ldir		;6563   ; su sitio
	ld hl,(0d57ah)		;6565   ; ficha: donde estan sus datos
	ld de,0d57ch		;6568   ; su vida
	ld bc,00004h		;656b   ; 4 bytes
	ldir		;656e   ; y sus datos
	ld b,a			;6570
	ld a,(0d57eh)		;6571   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 080h		;6574   ; vivo
	jp z,L_66AC		;6576
	ld hl,0d57ah		;6579   ; ficha: donde estan sus datos
	ld a,(hl)			;657c
	inc hl			;657d
	and (hl)			;657e   ; sin ficha: libre
	cp 0ffh		;657f   ; 0xFF: el final o nada
	jp z,L_66AC		;6581
	ld a,(0d57ch)		;6584   ; su vida
	or a			;6587   ; ya no tiene vida
	jp z,L_66AC		;6588
	ld a,(0d47eh)		;658b   ; la casilla del golpe
	ld c,a			;658e
	ld a,(0d57dh)		;658f   ; su casilla
	cp c			;6592   ; el golpe cae antes que el
	jp nc,L_66AC		;6593   ; el golpe cae entre su casilla y su casilla mas el ancho
	ld a,b			;6596
	add a,a			;6597   ; dos bytes por entrada
	ld e,a			;6598
	ld d,000h		;6599
	ld hl,0a177h		;659b   ; el ancho de cada clase
	add hl,de			;659e
	ld a,(0d57dh)		;659f   ; su casilla
	add a,(hl)			;65a2
	cp c			;65a3   ; o despues
	jp c,L_66AC		;65a4
	ld e,b			;65a7
	ld hl,0a4a3h		;65a8   ; el golpe mas alto que le da a cada clase
	add hl,de			;65ab
	ld a,(0d47fh)		;65ac   ; su altura
	cp (hl)			;65af   ; por encima de su cabeza
	jp c,L_66AC		;65b0   ; y a una altura a la que llega: por encima de su cabeza no da
	ld a,(0d37ch)		;65b3   ; la espada de Caramon no hace nada a un Wraith ni a un Spectral minion
	ld c,000h		;65b6
	cp 002h		;65b8   ; Caramon?
	jp nz,L_65C9		;65ba   ; Caramon: no
	ld a,b			;65bd
	cp 004h		;65be   ; Wraith?
	jp z,L_65C8		;65c0   ; Wraith: si
	cp 005h		;65c3   ; Spectral minion?
	jp nz,L_65C9		;65c5   ; Spectral minion: no
L_65C8:
	dec c			;65c8
L_65C9:
	ld a,c			;65c9
	or a			;65ca
	jp nz,L_6693		;65cb
	ld a,003h		;65ce   ; el efecto del golpe al aire
	call 0c633h		;65d0   ; Orden 3
	ld hl,0a74eh		;65d3   ; lo dificil que es cada clase
	add hl,de			;65d6
	ld c,(hl)			;65d7
	ld a,(0d37ch)		;65d8   ; el heroe que va delante, y detras los demas
	ld e,a			;65db
	ld hl,0a75ah		;65dc   ; el numero que hay que sacar: el del monstruo...
	add hl,de			;65df
	ld a,c			;65e0
	add a,(hl)			;65e1   ; y el del heroe
	ld c,a			;65e2
	ld a,(0d57eh)		;65e3   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 007h		;65e6   ; parado?
	ld a,014h		;65e8
	jp z,L_65EF		;65ea   ; un dado de 20; de 30 si esta parado por un conjuro
	ld a,01eh		;65ed   ; de 0 a eso menos uno: 30
L_65EF:
	call 0564eh		;65ef   ; Un numero al azar de 0 a A - 1
	inc a			;65f2
	cp c			;65f3   ; no llega
	jp c,L_6693		;65f4   ; la marca de sangre
	ld a,(0d47ch)		;65f7   ; bit 7: la marca del golpe; el resto, su cuenta
	and 080h		;65fa   ; hay marca?
	jp nz,L_661D		;65fc   ; hay marca: si
	ld de,002efh		;65ff   ; el objeto de la marca
	ld hl,(0d28bh)		;6602   ; los objetos: siete bytes cada uno
	add hl,de			;6605
	ld a,(0d254h)		;6606   ; la sala
	ld (hl),a			;6609
	inc hl			;660a
	ld a,(0d47eh)		;660b   ; la casilla del golpe
	ld (hl),a			;660e
	inc hl			;660f
	ld a,(0d47fh)		;6610   ; su altura
	ld e,a			;6613
	ld a,073h		;6614   ; la altura se cuenta desde abajo
	sub e			;6616
	ld (hl),a			;6617
	ld a,080h		;6618
	ld (0d47ch),a		;661a   ; bit 7: la marca del golpe; el resto, su cuenta
L_661D:
	ld a,(0d577h)		;661d   ; ficha: el ataque y por donde va
	and 0e0h		;6620   ; desde el principio
	or 003h		;6622   ; tres dibujos de golpeado
	ld (0d577h),a		;6624   ; ficha: el ataque y por donde va
	ld a,(0d57eh)		;6627   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	or 040h		;662a   ; golpeado
	ld (0d57eh),a		;662c   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	ld a,005h		;662f
	call 0c633h		;6631   ; el efecto del golpe
	ld a,(0d37ch)		;6634   ; el heroe que va delante, y detras los demas
	add a,a			;6637
	ld c,a			;6638
	add a,a			;6639
	add a,c			;663a   ; seis bytes por heroe
	ld e,a			;663b
	ld d,000h		;663c
	ld hl,0a777h		;663e   ; el daño: los numeros del heroe
	add hl,de			;6641
	ld a,(hl)			;6642   ; el dato de esa tabla
	inc a			;6643
	call 0564eh		;6644   ; una tirada...
	dec hl			;6647
	add a,(hl)			;6648   ; con el de la tabla: la tirada del golpe de cada heroe
	inc hl			;6649
	inc hl			;664a   ; mas lo fijo, mas lo que añadan los objetos
	add a,(hl)			;664b   ; con el de la tabla: la tirada del golpe de cada heroe
	inc hl			;664c
	add a,(hl)			;664d   ; con el de la tabla: la tirada del golpe de cada heroe
	inc hl			;664e
	inc hl			;664f
	add a,(hl)			;6650   ; con el de la tabla: la tirada del golpe de cada heroe
	ld c,a			;6651
	ld a,(0d57ch)		;6652   ; se queda sin vida?
	sub c			;6655   ; le queda vida?
	jp c,L_665C		;6656   ; a: a morir: los dibujos, desde el principio
	jp nz,L_6665		;6659
L_665C:
	ld a,(0d577h)		;665c   ; a morir: los dibujos, desde el principio
	and 0e0h		;665f   ; desde el principio
	ld (0d577h),a		;6661   ; ficha: el ataque y por donde va
	xor a			;6664   ; a cero
L_6665:
	ld (0d57ch),a		;6665   ; su vida
	ld a,(0d57eh)		;6668   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 007h		;666b   ; parado?
	cp 003h		;666d   ; por la pocion roja?
	jp nz,L_668B		;666f   ; parado por la pocion roja y con Charm como ultimo conjuro: el golpe lo despierta
	ld a,(0d4ach)		;6672   ; el primer objeto del conjuro
	cp 084h		;6675
	jp z,L_667F		;6677
	cp 085h		;667a
	jp nz,L_668B		;667c   ; a: el siguiente golpe, desde el principio
L_667F:
	xor a			;667f   ; a cero
	ld (0d57fh),a		;6680   ; lo que le queda al conjuro
	ld a,(0d57eh)		;6683   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 0f8h		;6686   ; ya no esta parado
	ld (0d57eh),a		;6688   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
L_668B:
	ld a,(0d475h)		;668b   ; el siguiente golpe, desde el principio
	and 0f0h		;668e   ; sin las direcciones
	ld (0d475h),a		;6690   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
L_6693:
	ld de,(0d57ah)		;6693   ; ficha: donde estan sus datos
	ld hl,0d57ch		;6697   ; su vida
	ld bc,00004h		;669a   ; 4 bytes
	ldir		;669d
	pop de			;669f
	ld hl,0d577h		;66a0   ; ficha: el ataque y por donde va
	ld bc,00005h		;66a3   ; 5 bytes
	ldir		;66a6
	ex de,hl			;66a8
	jp L_66B1		;66a9
L_66AC:
	pop hl			;66ac
	ld de,00005h		;66ad
	add hl,de			;66b0
L_66B1:
	pop bc			;66b1
	inc b			;66b2
	ld a,b			;66b3
	cp 00ch		;66b4   ; el final: once clases?
	jp c,L_655A		;66b6   ; otra vuelta
	pop de			;66b9
	ld a,(0d475h)		;66ba   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld e,a			;66bd
	ret			;66be
dibujo_golpe:		; El dibujo que toca del golpe, en A
	ld a,(0d37ch)		;66bf   ; el heroe que va delante, y detras los demas
	add a,a			;66c2
	ld c,a			;66c3
	add a,a			;66c4
	add a,c			;66c5   ; seis bytes por heroe
	ld c,a			;66c6
	ld b,000h		;66c7
	ld hl,0a5dah		;66c9   ; Tres golpes de cada heroe
	add hl,bc			;66cc
	ld a,(0d478h)		;66cd   ; que golpe; bit 7, en marcha
	and 003h		;66d0   ; cual de los tres
	add a,a			;66d2   ; dos por golpe
	ld c,a			;66d3
	ld b,000h		;66d4
	add hl,bc			;66d6
	ld c,(hl)			;66d7
	inc hl			;66d8
	ld b,(hl)			;66d9   ; una palabra, a BC
	ld a,(0d47dh)		;66da   ; el dibujo del golpe
	ld l,a			;66dd
	ld h,000h		;66de
	add hl,bc			;66e0
	ld a,(hl)			;66e1   ; el dibujo
	ret			;66e2
deja_golpe:		; Se acabo el golpe
	xor a			;66e3   ; a cero
	ld (0d478h),a		;66e4   ; que golpe; bit 7, en marcha
	ld (0d47dh),a		;66e7   ; el dibujo del golpe
	ret			;66ea
suelta_proyectil:		; Pone en marcha el objeto libre A: sale de la mano del heroe
	ex af,af'			;66eb
	push de			;66ec
	push hl			;66ed
	ld de,0d58ch		;66ee   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld bc,00007h		;66f1   ; 7 bytes
	ldir		;66f4
	ld a,(0d254h)		;66f6   ; la sala
	ld (0d58eh),a		;66f9   ; su sala
	ld a,(0d4c1h)		;66fc   ; la casilla del heroe
	ld e,a			;66ff
	ld a,(0d475h)		;6700   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	bit 5,a		;6703
	jp z,L_6711		;6705
	ld a,(0d4b8h)		;6708   ; a la izquierda
	ld d,a			;670b
	ld a,0c2h		;670c
	jp L_6717		;670e
L_6711:
	ld a,(0d4b7h)		;6711   ; casillas por delante a la derecha
	ld d,a			;6714
	ld a,082h		;6715
L_6717:
	ld (0d58ch),a		;6717   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld a,e			;671a
	add a,d			;671b   ; por delante de el
	ld (0d58fh),a		;671c   ; su casilla o su dueño
	ld a,(0d591h)		;671f   ; su dibujo
	ld e,a			;6722
	ld d,000h		;6723
	ld hl,0a190h		;6725   ; el alto de cada dibujo de objeto
	add hl,de			;6728
	add hl,de			;6729
	ld a,(0d4b9h)		;672a   ; a que altura sale
	sub (hl)			;672d   ; menos lo que mide el dibujo
	ld (0d590h),a		;672e   ; su altura
	ex af,af'			;6731
	sub 05fh		;6732   ; el primer proyectil es el 0x5F
	add a,a			;6734   ; dos bytes por entrada
	ld e,a			;6735
	ld d,000h		;6736
	push de			;6738
	ld hl,0d59fh		;6739   ; lo que sube o baja cada proyectil
	add hl,de			;673c
	ld a,(0d4bah)		;673d   ; lo que sube o baja
	ld (hl),a			;6740   ; si sube o baja
	inc hl			;6741
	ex de,hl			;6742
	pop bc			;6743
	ld hl,0d5e7h		;6744   ; lo que quita cada proyectil
	add hl,bc			;6747
	inc hl			;6748
	ld a,(hl)			;6749   ; el dato de esa tabla
	and 00fh		;674a
	cp 00fh		;674c   ; 0x0F: vuela hasta salirse
	jp nz,L_6755		;674e   ; donde cae: cinco casillas por cada numero de su alcance
	xor a			;6751
	jp L_677D		;6752
L_6755:
	ld c,a			;6755
	add a,a			;6756
	add a,a			;6757   ; por 4
	add a,c			;6758
	ld c,a			;6759
	ld a,(0d475h)		;675a   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 020h		;675d   ; mira a la izquierda
	ld a,(0d58fh)		;675f   ; su casilla o su dueño
	jp z,L_676D		;6762
	sub c			;6765
	jp nc,L_676A		;6766
	xor a			;6769   ; no pasa del principio de la sala
L_676A:
	jp L_677D		;676a
L_676D:
	ld a,(0d58fh)		;676d   ; su casilla o su dueño
	add a,c			;6770
	ld c,a			;6771
	ld a,(0d255h)		;6772   ; su ancho, en trozos de 12 puntos
	add a,a			;6775
	cp c			;6776
	ld a,c			;6777
	jp nc,L_677D		;6778   ; ni del final
	sub 004h		;677b
L_677D:
	ld (de),a			;677d
	pop de			;677e
	ld hl,0d58ch		;677f   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld bc,00007h		;6782   ; 7 bytes
	ldir		;6785
	pop de			;6787
	ret			;6788
puede_disparar:		; A = 0 si el que va delante no tiene que lanzar
	push de			;6789
	ld a,(0d37ch)		;678a   ; el heroe que va delante, y detras los demas
	ld e,a			;678d
	add a,a			;678e
	add a,e			;678f   ; por tres
	ld e,a			;6790
	ld d,000h		;6791
	ld hl,L_6799		;6793
	add hl,de			;6796
	pop de			;6797
	jp (hl)			;6798
L_6799:
	jp pd_baculo		;6799   ; El baculo azul en la guarida
L_679C:
	jp pd_sturm		;679c   ; Solo el baculo azul, si lo lleva para lanzarlo
L_679F:
	jp pd_caramon		;679f   ; El baculo o su lanza, si la tiene
L_67A2:
	jp pd_raistlin		;67a2   ; Un conjuro, un pergamino o la varita
L_67A5:
	jp pd_tanis		;67a5   ; Una flecha, si tiene puesto un carcaj
L_67A8:
	jp pd_tasslehoff		;67a8   ; Su honda, si lleva la bolsa
L_67AB:
	jp pd_riverwind		;67ab   ; El baculo o una flecha
L_67AE:
	jp pd_flint		;67ae   ; Su hacha, si la tiene
pd_baculo:		; El baculo azul en la guarida; si no, un conjuro, si quedan cargas
	ld a,(0d4a7h)		;67b1   ; quien tiene el baculo azul para lanzarlo, en la guarida
	or a			;67b4   ; Goldmoon?
	jr nz,L_67C1		;67b5   ; Goldmoon: no
	ld a,(0d4a8h)		;67b7   ; 1: el baculo ya esta lanzado
	or a			;67ba   ; lo tiene en la mano?
	jp nz,pd_no		;67bb   ; lo tiene en la mano: no
	jp pd_si		;67be
L_67C1:
	ld a,(0d4a5h)		;67c1   ; cargas del baculo azul
	or a			;67c4
	jr nz,L_67E4		;67c5
	call 056c4h		;67c7   ; Abre el pergamino en la pagina que se ve
	ld hl,0a9b4h		;67ca   ; «El bastón de cristal azul / no tiene ningún poder / por ahora»
	call 0c8c2h		;67cd   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;67d0   ; Espera el disparo o ESC
	call 05745h		;67d3   ; Quita el pergamino y vuelve a pintar la sala
	ld a,014h		;67d6   ; 20 cuadros
	call 05ab8h		;67d8   ; Espera A cuadros
	ld a,(0d475h)		;67db   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 020h		;67de   ; mira a la izquierda
	ld (0d475h),a		;67e0   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld e,a			;67e3
L_67E4:
	ld a,(0d4a5h)		;67e4   ; cargas del baculo azul
	ret			;67e7
pd_sturm:		; Solo el baculo azul, si lo lleva para lanzarlo
	ld a,(0d4a7h)		;67e8   ; quien tiene el baculo azul para lanzarlo, en la guarida
	cp 001h		;67eb   ; Sturm?
	jp nz,pd_no		;67ed   ; Sturm: no
	ld a,(0d4a8h)		;67f0   ; 1: el baculo ya esta lanzado
	or a			;67f3   ; lo tiene en la mano?
	jp nz,pd_no		;67f4   ; lo tiene en la mano: no
	jp pd_si		;67f7
pd_caramon:		; El baculo o su lanza, si la tiene
	ld a,(0d4a7h)		;67fa   ; quien tiene el baculo azul para lanzarlo, en la guarida
	cp 002h		;67fd   ; Caramon?
	jr nz,L_680B		;67ff   ; Caramon: no
	ld a,(0d4a8h)		;6801   ; 1: el baculo ya esta lanzado
	or a			;6804   ; lo tiene en la mano?
	jp nz,pd_no		;6805   ; lo tiene en la mano: no
	ld a,001h		;6808
	ret			;680a
L_680B:
	ld hl,(0d28bh)		;680b   ; los objetos: siete bytes cada uno
	push de			;680e
	ld de,002a3h		;680f
	add hl,de			;6812
	pop de			;6813
	ld a,(hl)			;6814
	cp 002h		;6815
	jp nz,pd_no		;6817
	dec hl			;681a
	ld a,(hl)			;681b
	or a			;681c
	jp nz,pd_no		;681d
	ld a,001h		;6820
	ret			;6822
pd_raistlin:		; Un conjuro, un pergamino o la varita
	ld a,(0d4a4h)		;6823   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
	or a			;6826   ; un conjuro?
	jp nz,pd_si		;6827   ; un conjuro: no
	ld a,(0d4a3h)		;682a   ; cargas del baculo de Magius
	or a			;682d
	jr nz,L_684D		;682e
	call 056c4h		;6830   ; Abre el pergamino en la pagina que se ve
	ld hl,0a9b3h		;6833   ; «El bastón de Magius no / tiene ningún poder / por ahora»
	call 0c8c2h		;6836   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;6839   ; Espera el disparo o ESC
	call 05745h		;683c   ; Quita el pergamino y vuelve a pintar la sala
	ld a,014h		;683f   ; 20 cuadros
	call 05ab8h		;6841   ; Espera A cuadros
	ld a,(0d475h)		;6844   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 020h		;6847   ; mira a la izquierda
	ld (0d475h),a		;6849   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld e,a			;684c
L_684D:
	ld a,(0d4a3h)		;684d   ; cargas del baculo de Magius
	ret			;6850
pd_tanis:		; Una flecha, si tiene puesto un carcaj
	ld hl,(0d48bh)		;6851   ; lo que tiene puesto Tanis
	ld a,h			;6854   ; es cero?
	or l			;6855
	jp z,pd_no		;6856
	ld hl,(0d49bh)		;6859   ; la clase de lo de Tanis
	ld a,(hl)			;685c
	cp 002h		;685d
	jp z,pd_si		;685f
	cp 003h		;6862
	jp nz,pd_no		;6864
	ld a,001h		;6867
	ret			;6869
pd_tasslehoff:		; Su honda, si lleva la bolsa
	ld hl,(0d48dh)		;686a   ; lo que tiene puesto Tasslehoff
	ld a,h			;686d   ; es cero?
	or l			;686e
	jp z,pd_no		;686f
	ld hl,(0d49dh)		;6872   ; la clase de lo de Tasslehoff
	ld a,(hl)			;6875
	cp 001h		;6876
	jp nz,pd_no		;6878
	ld a,001h		;687b
	ret			;687d
pd_riverwind:		; El baculo o una flecha
	ld a,(0d4a7h)		;687e   ; quien tiene el baculo azul para lanzarlo, en la guarida
	cp 006h		;6881   ; Riverwind?
	jr nz,L_688F		;6883   ; Riverwind: no
	ld a,(0d4a8h)		;6885   ; 1: el baculo ya esta lanzado
	or a			;6888   ; lo tiene en la mano?
	jp nz,pd_no		;6889   ; lo tiene en la mano: no
	ld a,001h		;688c
	ret			;688e
L_688F:
	ld hl,(0d48fh)		;688f   ; lo que tiene puesto Riverwind
	ld a,h			;6892   ; es cero?
	or l			;6893
	jp z,pd_no		;6894
	ld hl,(0d49fh)		;6897   ; la clase de lo de Riverwind
	ld a,(hl)			;689a
	cp 002h		;689b
	jp z,pd_si		;689d
	cp 003h		;68a0
	jp nz,pd_no		;68a2
	ld a,001h		;68a5
	ret			;68a7
pd_flint:		; Su hacha, si la tiene
	ld hl,(0d28bh)		;68a8   ; los objetos: siete bytes cada uno
	push de			;68ab
	ld de,0002ch		;68ac
	add hl,de			;68af
	pop de			;68b0
	ld a,(hl)			;68b1
	or a			;68b2
	jr nz,pd_no		;68b3
	inc hl			;68b5
	ld a,(hl)			;68b6
	cp 007h		;68b7
	jr nz,pd_no		;68b9
pd_si:
	ld a,001h		;68bb
	ret			;68bd
pd_no:
	xor a			;68be
	ret			;68bf
sitio_para_disparar:		; Queda un proyectil libre de los suyos? A = 0, no
	ld a,(0d37ch)		;68c0   ; el heroe que va delante, y detras los demas
	ld e,a			;68c3
	add a,a			;68c4
	add a,e			;68c5   ; por tres
	ld e,a			;68c6
	ld d,000h		;68c7
	ld hl,sp_tabla		;68c9
	add hl,de			;68cc
	jp (hl)			;68cd
sp_tabla:
	jp sp_goldmoon		;68ce
L_68D1:
	jp sp_sturm		;68d1
L_68D4:
	jp sp_caramon		;68d4
L_68D7:
	jp sp_raistlin		;68d7
L_68DA:
	jp sp_tanis		;68da
L_68DD:
	jp sp_tasslehoff		;68dd
L_68E0:
	jp sp_riverwind		;68e0
L_68E3:
	jp sp_flint		;68e3
sp_goldmoon:
	ld a,001h		;68e6
	ret			;68e8
sp_sturm:
	ld a,001h		;68e9
	ret			;68eb
sp_caramon:
	ld a,001h		;68ec
	ret			;68ee
sp_raistlin:
	ld a,001h		;68ef
	ret			;68f1
sp_tanis:
	ld a,061h		;68f2   ; el objeto 0x61
	call 05a2fh		;68f4   ; Z si el objeto A esta en uso
	ret nz			;68f7
	ld a,062h		;68f8   ; el objeto 0x62
	call 05a2fh		;68fa   ; Z si el objeto A esta en uso
	ret nz			;68fd
	xor a			;68fe
	ret			;68ff
sp_tasslehoff:
	ld a,066h		;6900   ; el objeto 0x66
	call 05a2fh		;6902   ; Z si el objeto A esta en uso
	ret nz			;6905
	xor a			;6906
	ret			;6907
sp_riverwind:
	ld a,061h		;6908   ; el objeto 0x61
	call 05a2fh		;690a   ; Z si el objeto A esta en uso
	ret nz			;690d
	ld a,062h		;690e   ; el objeto 0x62
	call 05a2fh		;6910   ; Z si el objeto A esta en uso
	ret nz			;6913
	xor a			;6914
	ret			;6915
sp_flint:
	ld a,067h		;6916   ; el objeto 0x67
	call 05a2fh		;6918   ; Z si el objeto A esta en uso
	ret nz			;691b
	xor a			;691c
	ret			;691d
dispara:		; Suelta el proyectil del que va delante, hacia arriba o hacia abajo si aprieta
	xor a			;691e   ; a cero
	ld (0d4bah),a		;691f   ; lo que sube o baja
	bit 2,e		;6922   ; abajo?
	jr z,L_6928		;6924   ; abajo: no
	ld a,002h		;6926
L_6928:
	bit 0,e		;6928   ; arriba?
	jr z,L_692E		;692a   ; arriba: no
	ld a,0feh		;692c
L_692E:
	ld (0d4bah),a		;692e   ; lo que sube o baja
	ld a,(0d37ch)		;6931   ; el heroe que va delante, y detras los demas
	push de			;6934
	ld e,a			;6935
	add a,a			;6936
	add a,e			;6937   ; por tres
	ld e,a			;6938
	ld d,000h		;6939
	ld hl,0d290h		;693b   ; lo que hace cada heroe al disparar: ocho jp
	add hl,de			;693e
	pop de			;693f
	jp (hl)			;6940
di_conjuro_baculo:		; Goldmoon: el ultimo conjuro del baculo
	ld hl,(0d4b2h)		;6941   ; la rutina del conjuro del baculo
	ld a,h			;6944
	and l			;6945
	cp 0ffh		;6946   ; 0xFF: el final o nada
	ret z			;6948
	jp (hl)			;6949
di_lanza:		; Caramon lanza su lanza
	ld a,060h		;694a   ; el objeto 0x60
	call 05a2fh		;694c   ; Z si el objeto A esta en uso
	ret z			;694f
	jr L_695F		;6950
di_baculo:		; Lanza el baculo azul: es lo unico que mata a Khisanth
	ld a,05fh		;6952   ; el objeto 0x5F
	call 05a2fh		;6954   ; Z si el objeto A esta en uso
	ex af,af'			;6957
	ld a,001h		;6958
	ld (0d4a8h),a		;695a   ; 1: el baculo ya esta lanzado
	ex af,af'			;695d
	ret z			;695e
L_695F:
	ex af,af'			;695f
	ld a,003h		;6960
	ld (0d4b7h),a		;6962   ; casillas por delante a la derecha
	ld a,0feh		;6965
	ld (0d4b8h),a		;6967   ; a la izquierda
	ld a,027h		;696a
	ld (0d4b9h),a		;696c   ; a que altura sale
	ld a,002h		;696f
	ld (0d4e2h),a		;6971   ; pasos entre disparos
	ex af,af'			;6974
	call suelta_proyectil		;6975   ; Pone en marcha el objeto libre A
	ld a,015h		;6978
	call 0c633h		;697a   ; Orden 3
	ret			;697d
di_raistlin:		; Raistlin: el conjuro elegido, o los pergaminos y la varita
	ld a,(0d4a4h)		;697e   ; lo que lanza Raistlin: 0, un conjuro; 1, un pergamino de misiles; 2, uno de los otros o la varita
	or a			;6981   ; un conjuro?
	jr z,L_6987		;6982   ; un conjuro: si
	jp 085c1h		;6984   ; Raistlin gasta un uso de lo que tiene
L_6987:
	ld hl,(0d4b0h)		;6987   ; la rutina del conjuro de Raistlin
	ld a,h			;698a
	and l			;698b
	cp 0ffh		;698c   ; 0xFF: el final o nada
	ret z			;698e
	jp (hl)			;698f
di_tanis:		; Una flecha; al acabarse el carcaj, desaparece
	ld a,061h		;6990   ; el objeto 0x61
	call 05a2fh		;6992   ; Z si el objeto A esta en uso
	jr nz,L_699D		;6995
	ld a,062h		;6997   ; el objeto 0x62
	call 05a2fh		;6999   ; Z si el objeto A esta en uso
	ret z			;699c
L_699D:
	ex af,af'			;699d
	ld a,004h		;699e
	ld (0d4b7h),a		;69a0   ; casillas por delante a la derecha
	ld a,0fdh		;69a3
	ld (0d4b8h),a		;69a5   ; a la izquierda
	ld a,020h		;69a8
	ld (0d4b9h),a		;69aa   ; a que altura sale
	ld a,002h		;69ad
	ld (0d4e2h),a		;69af   ; pasos entre disparos
	ex af,af'			;69b2   ; el objeto que estaba libre
	call suelta_proyectil		;69b3   ; Pone en marcha el objeto libre A
	ld a,007h		;69b6
	call 0c633h		;69b8   ; Orden 3
	ld hl,(0d49bh)		;69bb   ; la clase de lo de Tanis
	inc hl			;69be
	inc hl			;69bf
	push de			;69c0
	ld e,(hl)			;69c1
	inc hl			;69c2
	ld d,(hl)			;69c3   ; una palabra, a DE
	dec de			;69c4   ; un uso menos
	ld (hl),d			;69c5
	dec hl			;69c6
	ld (hl),e			;69c7
	ld a,e			;69c8   ; se ha acabado?
	or d			;69c9
	pop de			;69ca
	ret nz			;69cb   ; le quedan
	ld hl,(0d48bh)		;69cc   ; lo que tiene puesto Tanis
	inc hl			;69cf
	ld (hl),000h		;69d0   ; el carcaj, vacio
	inc hl			;69d2
	inc hl			;69d3
	ld (hl),0f0h		;69d4   ; fuera del mapa
	ld hl,0d48bh		;69d6   ; lo que tiene puesto Tanis
	ld (hl),000h		;69d9   ; y nada puesto
	inc hl			;69db
	ld (hl),000h		;69dc
	ret			;69de
di_tasslehoff:		; Una piedra de la honda
	ld a,066h		;69df   ; el objeto 0x66
	call 05a2fh		;69e1   ; Z si el objeto A esta en uso
	ret z			;69e4
	ex af,af'			;69e5
	ld a,004h		;69e6
	ld (0d4b7h),a		;69e8   ; casillas por delante a la derecha
	ld a,0fdh		;69eb
	ld (0d4b8h),a		;69ed   ; a la izquierda
	ld a,01eh		;69f0
	ld (0d4b9h),a		;69f2   ; a que altura sale
	ld a,002h		;69f5
	ld (0d4e2h),a		;69f7   ; pasos entre disparos
	ex af,af'			;69fa   ; la piedra que estaba libre
	call suelta_proyectil		;69fb   ; Pone en marcha el objeto libre A
	ld a,014h		;69fe
	call 0c633h		;6a00   ; Orden 3
	ld hl,(0d49dh)		;6a03   ; la clase de lo de Tasslehoff
	inc hl			;6a06
	inc hl			;6a07
	push de			;6a08
	ld e,(hl)			;6a09
	inc hl			;6a0a
	ld d,(hl)			;6a0b   ; una palabra, a DE
	dec de			;6a0c   ; un uso menos
	ld (hl),d			;6a0d
	dec hl			;6a0e
	ld (hl),e			;6a0f
	ld a,e			;6a10   ; se ha acabado?
	or d			;6a11
	pop de			;6a12
	ret nz			;6a13   ; le quedan
	ld hl,(0d48dh)		;6a14   ; lo que tiene puesto Tasslehoff
	inc hl			;6a17
	ld (hl),000h		;6a18   ; la bolsa, vacia
	inc hl			;6a1a
	inc hl			;6a1b
	ld (hl),0f0h		;6a1c
	ld hl,0d48dh		;6a1e   ; lo que tiene puesto Tasslehoff
	ld (hl),000h		;6a21
	inc hl			;6a23
	ld (hl),000h		;6a24
	ret			;6a26
di_riverwind:		; Una flecha
	ld a,061h		;6a27   ; el objeto 0x61
	call 05a2fh		;6a29   ; Z si el objeto A esta en uso
	jr nz,L_6A34		;6a2c   ; a: la flecha que estaba libre
	ld a,062h		;6a2e   ; el objeto 0x62
	call 05a2fh		;6a30   ; Z si el objeto A esta en uso
	ret z			;6a33
L_6A34:
	ex af,af'			;6a34   ; la flecha que estaba libre
	ld a,004h		;6a35
	ld (0d4b7h),a		;6a37   ; casillas por delante a la derecha
	ld a,0fdh		;6a3a
	ld (0d4b8h),a		;6a3c   ; a la izquierda
	ld a,020h		;6a3f
	ld (0d4b9h),a		;6a41   ; a que altura sale
	ld a,002h		;6a44
	ld (0d4e2h),a		;6a46   ; pasos entre disparos
	ex af,af'			;6a49
	call suelta_proyectil		;6a4a   ; Pone en marcha el objeto libre A
	ld a,007h		;6a4d
	call 0c633h		;6a4f   ; Orden 3
	ld hl,(0d49fh)		;6a52   ; la clase de lo de Riverwind
	inc hl			;6a55
	inc hl			;6a56
	push de			;6a57
	ld e,(hl)			;6a58
	inc hl			;6a59
	ld d,(hl)			;6a5a   ; una palabra, a DE
	dec de			;6a5b   ; un uso menos
	ld (hl),d			;6a5c
	dec hl			;6a5d
	ld (hl),e			;6a5e
	ld a,e			;6a5f   ; se ha acabado?
	or d			;6a60
	pop de			;6a61
	ret nz			;6a62   ; le quedan
	ld hl,(0d48fh)		;6a63   ; lo que tiene puesto Riverwind
	inc hl			;6a66
	ld (hl),000h		;6a67   ; el carcaj, vacio
	inc hl			;6a69
	inc hl			;6a6a
	ld (hl),0f0h		;6a6b
	ld hl,0d48fh		;6a6d   ; lo que tiene puesto Riverwind
	ld (hl),000h		;6a70
	inc hl			;6a72
	ld (hl),000h		;6a73
	ret			;6a75
di_flint:		; El hacha, que hay que recoger luego
	ld a,067h		;6a76   ; el objeto 0x67
	call 05a2fh		;6a78   ; Z si el objeto A esta en uso
	ret z			;6a7b
	ex af,af'			;6a7c
	push hl			;6a7d
	ld hl,(0d28bh)		;6a7e   ; los objetos: siete bytes cada uno
	push de			;6a81
	ld de,0002dh		;6a82   ; su hacha
	add hl,de			;6a85
	pop de			;6a86
	ld a,0f0h		;6a87   ; deja de tenerla: esta volando
	ld (hl),a			;6a89
	ld a,004h		;6a8a
	ld (0d4b7h),a		;6a8c   ; casillas por delante a la derecha
	ld a,0fdh		;6a8f
	ld (0d4b8h),a		;6a91   ; a la izquierda
	ld a,023h		;6a94
	ld (0d4b9h),a		;6a96   ; a que altura sale
	ld a,002h		;6a99
	ld (0d4e2h),a		;6a9b   ; pasos entre disparos
	ex af,af'			;6a9e
	pop hl			;6a9f
	call suelta_proyectil		;6aa0   ; Pone en marcha el objeto libre A
	ld a,007h		;6aa3
	call 0c633h		;6aa5   ; Orden 3
	ret			;6aa8
apunta_heroe:		; Mete al heroe en la lista de lo que hay que pintar
	push hl			;6aa9   ; guarda los registros que va a usar
	push de			;6aaa
	push bc			;6aab
	ld a,(0d37ch)		;6aac   ; el heroe que va delante, y detras los demas
	add a,a			;6aaf   ; dos bytes por entrada
	ld e,a			;6ab0
	ld d,000h		;6ab1
	ld hl,0400ch		;6ab3   ; su lista de dibujos
	add hl,de			;6ab6
	ex de,hl			;6ab7
	ld hl,(0d27fh)		;6ab8   ; la lista de lo que hay que pintar
	ld (hl),e			;6abb
	inc hl			;6abc
	ld (hl),d			;6abd   ; y guardada la palabra
	inc hl			;6abe
	ld c,000h		;6abf
	ld a,(0d475h)		;6ac1   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	rlca			;6ac4
	rlca			;6ac5
	and 080h		;6ac6   ; el bit 5 de las teclas, al 7: del reves
	ld e,a			;6ac8
	jp z,L_6ACE		;6ac9
	ld c,004h		;6acc   ; del reves se corre cuatro casillas
L_6ACE:
	ld a,(0d4c0h)		;6ace   ; el dibujo del heroe
	or e			;6ad1
	ld (hl),a			;6ad2
	inc hl			;6ad3
	ld a,(0d268h)		;6ad4   ; la casilla del heroe, en la pantalla
	add a,c			;6ad7
	ld (hl),a			;6ad8
	inc hl			;6ad9
	ld a,(0d4c2h)		;6ada   ; su linea
	ld (hl),a			;6add
	pop bc			;6ade   ; y los deja como estaban
	pop de			;6adf
	pop hl			;6ae0
	ret			;6ae1
pinta_paso:		; Pinta el heroe solo y espera al cuadro siguiente
	push hl			;6ae2   ; guarda los registros que va a usar
	push de			;6ae3
	push bc			;6ae4
L_6AE5:
	ld a,(0d28fh)		;6ae5   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 001h		;6ae8   ; queda cambio de pagina por hacer?
	jp nz,L_6AF0		;6aea   ; queda cambio de pagina por hacer: si
	jp L_6AF3		;6aed
L_6AF0:
	jp L_6AE5		;6af0   ; otra vuelta
L_6AF3:
	call 043c2h		;6af3   ; Copia el fondo limpio a la pagina que se pinta
	call apunta_heroe		;6af6   ; Mete al heroe en la lista de lo que hay que pintar
	call 0cadfh		;6af9   ; Pinta todos los dibujos de la lista, del ultimo al primero
	ld a,(0d28fh)		;6afc   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;6aff   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;6b01   ; 0: cambiar de pagina; 1: la pagina que se pinta
	pop bc			;6b04   ; y los deja como estaban
	pop de			;6b05
	pop hl			;6b06
	ret			;6b07
lee_teclas:		; Teclas y mando, a 0xD475
	xor a			;6b08
	exx			;6b09   ; llamada a otra pagina, sin tocar los registros
	push hl			;6b0a   ; guarda los de repuesto
	push de			;6b0b
	ld de,00017h		;6b0c   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0803ch		;6b0f   ; b2E:803C: La direccion de los cursores, el teclado numerico o el mando
	exx			;6b12
	call 0c039h		;6b13   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;6b16   ; los de repuesto, como estaban
	pop de			;6b17
	pop hl			;6b18
	exx			;6b19
	ld e,a			;6b1a
	ld d,000h		;6b1b
	ld hl,09a0dh		;6b1d   ; De 0 a 8 a bits
	add hl,de			;6b20
	ld a,(0d475h)		;6b21   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	and 0e0h		;6b24   ; sin las teclas: a donde mira
	or (hl)			;6b26   ; a donde mira, y las teclas de ahora
	ld e,a			;6b27
	xor a			;6b28
	exx			;6b29   ; llamada a otra pagina, sin tocar los registros
	push hl			;6b2a   ; guarda los de repuesto
	push de			;6b2b
	ld de,00017h		;6b2c   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0803fh		;6b2f   ; b2E:803F: 0 si se aprieta el espacio o el boton 1
	exx			;6b32
	call 0c039h		;6b33   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;6b36   ; los de repuesto, como estaban
	pop de			;6b37
	pop hl			;6b38
	exx			;6b39
	or a			;6b3a
	jp z,L_6B40		;6b3b
	ld a,010h		;6b3e   ; el disparo
L_6B40:
	or e			;6b40
	ld (0d475h),a		;6b41   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ret			;6b44
se_ve:		; A = 0xFF si algo del monstruo cae en pantalla
	ld a,(0d266h)		;6b45   ; la camara: la primera casilla que se ve
	add a,027h		;6b48
	cp c			;6b4a
	jp c,L_6B5D		;6b4b
	sub 027h		;6b4e
	cp b			;6b50
	jp nc,L_6B59		;6b51
	ld a,0ffh		;6b54
	jp L_6B5A		;6b56
L_6B59:
	xor a			;6b59
L_6B5A:
	jp L_6B5E		;6b5a
L_6B5D:
	xor a			;6b5d
L_6B5E:
	ret			;6b5e
reparte_monstruos:		; Pone los 102 monstruos en su sitio, con la vida al azar
	ld hl,09a16h		;6b5f   ; los monstruos
	ld de,(0d283h)		;6b62   ; los 102 monstruos: vida, casilla, estado y cuenta
L_6B66:
	ld a,(hl)			;6b66   ; el dato de esa tabla
	cp 0ffh		;6b67   ; 0xFF: el final o nada
	jr z,L_6B8B		;6b69   ; a: la lista se acaba con 0xFF
	exx			;6b6b
	ld e,a			;6b6c
	ld d,000h		;6b6d
	ld hl,0a4ebh		;6b6f   ; La vida de cada clase
	add hl,de			;6b72
	ld a,(hl)			;6b73   ; el dato de esa tabla
	exx			;6b74
	srl a		;6b75   ; la mitad
	ld c,a			;6b77
	call 0564eh		;6b78   ; entre la mitad y vez y media de la de su clase
	add a,c			;6b7b
	ld (de),a			;6b7c
	inc de			;6b7d
	inc hl			;6b7e
	inc hl			;6b7f
	ld a,(hl)			;6b80   ; el dato de esa tabla
	ld (de),a			;6b81
	inc de			;6b82
	inc hl			;6b83
	xor a			;6b84
	ld (de),a			;6b85   ; estado y cuenta, a cero
	inc de			;6b86
	ld (de),a			;6b87
	inc de			;6b88
	jr L_6B66		;6b89   ; otra vuelta
L_6B8B:
	ld a,0ffh		;6b8b   ; la lista se acaba con 0xFF
	ld (de),a			;6b8d
	inc de			;6b8e
	ld (de),a			;6b8f
	ld hl,(0d287h)		;6b90   ; los once que se mueven: cinco bytes cada uno
	ld b,037h		;6b93   ; 55 veces
	ld a,0ffh		;6b95
L_6B97:
	ld (hl),a			;6b97
	inc hl			;6b98
	djnz L_6B97		;6b99   ; otra vuelta
	ld (0d58ah),a		;6b9b   ; su final de lista
	ret			;6b9e
mueve_monstruos:		; Da un paso a los monstruos de la sala
	ld hl,(0d283h)		;6b9f   ; los 102 monstruos: vida, casilla, estado y cuenta
	exx			;6ba2
	ld hl,09a16h		;6ba3   ; los monstruos
	xor a			;6ba6   ; desde el primero
	ld (0d575h),a		;6ba7   ; que monstruo se mira
	ld e,(hl)			;6baa
	ld a,e			;6bab
L_6BAC:
	cp 0ffh		;6bac   ; 0xFF: el final o nada
	jp z,L_6C43		;6bae
	ld a,(0d575h)		;6bb1   ; el 101 es el de paso
	cp 065h		;6bb4   ; el de paso?
	jp nz,L_6BBE		;6bb6   ; el de paso: no
	ld hl,0d587h		;6bb9   ; el monstruo de paso: clase, sala y casilla
	ld e,(hl)			;6bbc
	ld a,e			;6bbd
L_6BBE:
	exx			;6bbe
	ld (0d20dh),hl		;6bbf   ; un hueco para apuntar: la VRAM, una ficha
	push hl			;6bc2
	ld de,0d57ch		;6bc3   ; su vida
	ld bc,00004h		;6bc6   ; 4 bytes
	ldir		;6bc9   ; sus cuatro bytes, a mano
	exx			;6bcb
	inc hl			;6bcc
	ld b,(hl)			;6bcd   ; la sala
	inc hl			;6bce
	ld a,(0d57dh)		;6bcf   ; su casilla
	ld c,a			;6bd2
	ld a,e			;6bd3
	inc hl			;6bd4
	push hl			;6bd5
	ld d,000h		;6bd6
	ld hl,0a177h		;6bd8   ; el ancho de cada clase
	add hl,de			;6bdb
	add hl,de			;6bdc   ; dos bytes por clase
	ld e,a			;6bdd
	ld a,c			;6bde
	add a,(hl)			;6bdf   ; donde acaba
	ld d,b			;6be0
	ld b,a			;6be1
	pop hl			;6be2
	ld a,(0d57eh)		;6be3   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 007h		;6be6   ; parado?
	cp 005h		;6be8   ; muerto?
	jp z,L_6C2B		;6bea   ; muerto: si
	cp 004h		;6bed   ; acaba de morir?
	jp z,L_6C07		;6bef   ; acaba de morir: si
	or a			;6bf2   ; despierto?
	jp z,L_6C07		;6bf3   ; despierto: si
	push hl			;6bf6   ; el conjuro se va gastando
	ld hl,0d57fh		;6bf7   ; lo que le queda al conjuro
	dec (hl)			;6bfa   ; uno menos
	jp nz,L_6C06		;6bfb   ; despierto: si
	ld a,(0d57eh)		;6bfe   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 0f8h		;6c01   ; ya no esta parado
	ld (0d57eh),a		;6c03   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
L_6C06:
	pop hl			;6c06
L_6C07:
	ld a,(0d254h)		;6c07   ; los de esta sala
	cp d			;6c0a
	jp nz,L_6C2B		;6c0b
	ld a,(0d57eh)		;6c0e   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 080h		;6c11   ; en marcha
	jp z,L_6C1C		;6c13   ; a: empieza a moverse en cuanto se ve
	call mueve_monstruo		;6c16   ; Un paso de un monstruo en marcha
	jp L_6C2B		;6c19
L_6C1C:
	ld a,(0d266h)		;6c1c   ; empieza a moverse en cuanto se ve
	add a,027h		;6c1f
	cp c			;6c21
	jp c,L_6C2B		;6c22
	sub 027h		;6c25
	cp b			;6c27
	call c,entra_monstruo		;6c28   ; El monstruo de una clase entra en marcha, en el sitio de su clase
L_6C2B:
	exx			;6c2b
	pop de			;6c2c
	ld hl,0d57ch		;6c2d   ; su vida
	ld bc,00004h		;6c30   ; 4 bytes
	ldir		;6c33
	ex de,hl			;6c35
	exx			;6c36
	ld a,(0d575h)		;6c37   ; que monstruo se mira
	inc a			;6c3a
	ld (0d575h),a		;6c3b   ; que monstruo se mira
	ld e,(hl)			;6c3e
	ld a,e			;6c3f
	jp L_6BAC		;6c40   ; otra vuelta
L_6C43:
	ret			;6c43
mueve_monstruo:		; Un paso de un monstruo en marcha
	push hl			;6c44
	push de			;6c45
	ld a,e			;6c46
	ld (0d576h),a		;6c47   ; su clase
	push bc			;6c4a
	dec e			;6c4b
	ld a,e			;6c4c
	add a,a			;6c4d
	add a,a			;6c4e   ; por 4
	add a,e			;6c4f   ; por cinco
	ld e,a			;6c50   ; cinco bytes por sitio
	ld d,000h		;6c51
	ld hl,(0d287h)		;6c53   ; los once que se mueven: cinco bytes cada uno
	add hl,de			;6c56
	ld (0d20dh),hl		;6c57   ; un hueco para apuntar: la VRAM, una ficha
	ld de,0d577h		;6c5a   ; ficha: el ataque y por donde va
	ld bc,00005h		;6c5d   ; su ficha
	ldir		;6c60
	pop bc			;6c62
	ld a,(0d57eh)		;6c63   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 007h		;6c66   ; parado?
	cp 004h		;6c68   ; acaba de morir?
	jr z,L_6C72		;6c6a   ; acaba de morir: si
	call se_ve		;6c6c   ; A = 0xFF si algo del monstruo cae en pantalla
	or a			;6c6f
	jr nz,L_6C8D		;6c70
L_6C72:
	ld a,028h		;6c72   ; muerto, o fuera de la pantalla: deja su sitio
	ld (0d578h),a		;6c74   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	ld a,(0d57eh)		;6c77   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 007h		;6c7a   ; parado?
	cp 004h		;6c7c   ; acaba de morir?
	jp nz,L_6C8A		;6c7e   ; acaba de morir: no
	ld a,005h		;6c81
	ld (0d57eh),a		;6c83   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	xor a			;6c86   ; a cero
	ld (0d577h),a		;6c87   ; ficha: el ataque y por donde va
L_6C8A:
	jp L_70CF		;6c8a
L_6C8D:
	ld a,(0d57dh)		;6c8d   ; su casilla
	ld d,a			;6c90
	ld a,(0d4c1h)		;6c91   ; la casilla del heroe
	inc a			;6c94
	sub d			;6c95   ; el heroe esta a menos de tres casillas?
	cp 003h		;6c96
	jr nc,L_6CBC		;6c98   ; a: a que distancia esta, y a que lado
	ld a,(0d57eh)		;6c9a   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 007h		;6c9d   ; parado?
	jr nz,L_6CBC		;6c9f   ; parado: si
	ld a,(0d57ch)		;6ca1   ; su vida
	or a			;6ca4   ; y vivo
	jr z,L_6CBC		;6ca5   ; a: a que distancia esta, y a que lado
	ld a,014h		;6ca7   ; de 0 a eso menos uno: 20
	call 0564eh		;6ca9   ; Un numero al azar de 0 a A - 1
	ld c,a			;6cac
	ld a,(0d576h)		;6cad   ; con el heroe encima le hiere si la tirada llega a la de su clase
	ld e,a			;6cb0
	ld d,000h		;6cb1
	ld hl,0a4dfh		;6cb3   ; cuando hiere cada clase al que tiene encima
	add hl,de			;6cb6
	ld a,c			;6cb7
	cp (hl)			;6cb8   ; llega a la tirada de su clase?
	call nc,roza		;6cb9   ; Hiere al heroe con solo estar cerca, si hay pelea
L_6CBC:
	ld a,(0d57dh)		;6cbc   ; a que distancia esta, y a que lado
	ld d,a			;6cbf
	ld a,(0d4c1h)		;6cc0   ; la casilla del heroe
	cp d			;6cc3
	jp c,L_6CCE		;6cc4
	sub d			;6cc7
	ld (0d578h),a		;6cc8   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	jp L_6CD6		;6ccb   ; a: parado por un conjuro
L_6CCE:
	ld e,a			;6cce
	ld a,d			;6ccf
	sub e			;6cd0
	or 080h		;6cd1
	ld (0d578h),a		;6cd3   ; ficha: a que distancia del heroe; bit 7, a su izquierda
L_6CD6:
	ld a,(0d57eh)		;6cd6   ; parado por un conjuro
	and 047h		;6cd9   ; parado o golpeado
	jp z,L_6D88		;6cdb   ; a: en pleno ataque
	ld a,(0d57eh)		;6cde   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 040h		;6ce1   ; golpeado
	jp nz,L_6CED		;6ce3   ; a: golpeado
	xor a			;6ce6   ; a cero
	ld (0d579h),a		;6ce7   ; ficha: el dibujo
	jp L_7090		;6cea   ; a: a la lista de lo que hay que pintar
L_6CED:
	ld a,(0d57ch)		;6ced   ; golpeado
	or a			;6cf0
	jr z,L_6D24		;6cf1   ; a: se muere: los dibujos de la muerte
	ld hl,0d577h		;6cf3   ; ficha: el ataque y por donde va
	ld a,(hl)			;6cf6
	and 01fh		;6cf7
	jr z,L_6D0D		;6cf9
	dec (hl)			;6cfb
	ld a,(0d576h)		;6cfc   ; su clase
	ld e,a			;6cff
	ld d,000h		;6d00
	ld hl,0a503h		;6d02   ; el dibujo del golpeado
	add hl,de			;6d05
	ld a,(hl)			;6d06   ; el dato de esa tabla
	ld (0d579h),a		;6d07   ; ficha: el dibujo
	jp L_7090		;6d0a   ; a: a la lista de lo que hay que pintar
L_6D0D:
	ld a,(0d57eh)		;6d0d   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 0bfh		;6d10   ; se acabo el golpe
	or 020h		;6d12
	ld (0d57eh),a		;6d14   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	ld a,(hl)			;6d17
	and 0e0h		;6d18
	or 006h		;6d1a
	ld (hl),a			;6d1c
	xor a			;6d1d   ; a cero
	ld (0d579h),a		;6d1e   ; ficha: el dibujo
	jp L_7090		;6d21   ; a: a la lista de lo que hay que pintar
L_6D24:
	ld hl,0d577h		;6d24   ; se muere: los dibujos de la muerte
	ld a,(hl)			;6d27
	and 01fh		;6d28
	or a			;6d2a
	call z,apunta_muerto		;6d2b   ; Un muerto mas de su clase, y su experiencia al que va delante
	ld c,a			;6d2e
	ld b,000h		;6d2f
	inc (hl)			;6d31   ; el dibujo siguiente de la muerte
	ld a,(0d576h)		;6d32   ; su clase
	add a,a			;6d35   ; dos bytes por entrada
	ld e,a			;6d36
	ld d,000h		;6d37
	ld hl,0a438h		;6d39
	add hl,de			;6d3c
	ld e,(hl)			;6d3d
	inc hl			;6d3e
	ld d,(hl)			;6d3f   ; una palabra, a DE
	ex de,hl			;6d40   ; la palabra que habia en la tabla
	add hl,bc			;6d41
	ld a,(hl)			;6d42
	cp 0ffh		;6d43   ; 0xFF: el final o nada
	jr z,L_6D6D		;6d45   ; a: ya esta muerto
	and 080h		;6d47   ; bit 7: explota y quita vida al que este cerca
	push hl			;6d49
	call nz,nube		;6d4a   ; Empieza una nube de humo donde esta el monstruo
	pop hl			;6d4d
	ld a,(hl)			;6d4e
	and 040h		;6d4f   ; bit 6: con efecto
	jr z,L_6D64		;6d51
	push hl			;6d53
	ld hl,0a4f7h		;6d54   ; el ruido de cada clase
	ld a,(0d576h)		;6d57   ; su clase
	ld e,a			;6d5a
	ld d,000h		;6d5b
	add hl,de			;6d5d
	ld a,(hl)			;6d5e
	inc a			;6d5f   ; el efecto de esa clase
	call 0c633h		;6d60   ; Orden 3
	pop hl			;6d63
L_6D64:
	ld a,(hl)			;6d64
	and 03fh		;6d65
	ld (0d579h),a		;6d67   ; ficha: el dibujo
	jp L_7090		;6d6a   ; a: a la lista de lo que hay que pintar
L_6D6D:
	ld a,(0d37ch)		;6d6d   ; ya esta muerto
	ld (0d57dh),a		;6d70   ; su casilla
	ld a,(0d57eh)		;6d73   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 0f8h		;6d76   ; ya no esta parado
	or 004h		;6d78
	ld (0d57eh),a		;6d7a   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	ld a,(0d576h)		;6d7d   ; su clase
	cp 002h		;6d80   ; Bozak?
	call z,roza		;6d82   ; Hiere al heroe con solo estar cerca, si hay pelea
	jp L_70CF		;6d85
L_6D88:
	ld a,(0d577h)		;6d88   ; en pleno ataque?
	and 080h		;6d8b   ; en pleno ataque
	jp nz,L_6ED3		;6d8d   ; a: los dibujos del ataque
	ld a,(0d57eh)		;6d90   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 020h		;6d93   ; recula
	jr z,L_6DAC		;6d95   ; a: se acerca hasta la distancia de su clase
	ld hl,0d577h		;6d97   ; ficha: el ataque y por donde va
	dec (hl)			;6d9a   ; uno menos
	ld a,(hl)			;6d9b
	and 01fh		;6d9c
	jp nz,L_6DA9		;6d9e
	ld a,(0d57eh)		;6da1   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 0dfh		;6da4   ; deja de recular
	ld (0d57eh),a		;6da6   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
L_6DA9:
	jp L_6E3E		;6da9
L_6DAC:
	ld a,(0d576h)		;6dac   ; se acerca hasta la distancia de su clase
	ld e,a			;6daf
	ld d,000h		;6db0
	ld hl,0a50fh		;6db2   ; a que distancia ataca cada clase
	add hl,de			;6db5
	ld a,(0d578h)		;6db6   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	and 07fh		;6db9   ; la distancia, sin el lado
	cp (hl)			;6dbb   ; ha llegado a su distancia?
	jr c,L_6DFD		;6dbc   ; a: ya esta cerca
	jp z,L_6EC0		;6dbe   ; a: empieza un ataque, de tres al azar
	ld a,(0d57eh)		;6dc1   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 0efh		;6dc4   ; ya no esta cerca
	ld (0d57eh),a		;6dc6   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	ld a,(0d579h)		;6dc9   ; ficha: el dibujo
	inc a			;6dcc
	and 007h		;6dcd   ; ocho dibujos de andar
	ld c,a			;6dcf
	ld a,(0d576h)		;6dd0   ; su clase
	cp 004h		;6dd3   ; Wraith?
	jr nz,L_6DDE		;6dd5   ; Wraith: no
	ld a,c			;6dd7
	cp 006h		;6dd8   ; el Wraith solo tiene seis
	jr c,L_6DDE		;6dda   ; a: anda una casilla cada dos dibujos
	ld c,000h		;6ddc
L_6DDE:
	ld a,c			;6dde   ; anda una casilla cada dos dibujos
	and 001h		;6ddf
	xor 001h		;6de1
	ld d,a			;6de3
	ld a,(0d576h)		;6de4   ; su clase
	cp 00ah		;6de7   ; Hatchling?
	jr nz,L_6DED		;6de9   ; Hatchling: no
	ld d,001h		;6deb   ; el Hatchling, en todos
L_6DED:
	ld a,(0d578h)		;6ded   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	and 080h		;6df0   ; a la izquierda del heroe
	ld a,(0d57dh)		;6df2   ; su casilla
	jr z,L_6DFA		;6df5
	sub d			;6df7
	jr L_6E65		;6df8
L_6DFA:
	add a,d			;6dfa
	jr L_6E65		;6dfb
L_6DFD:
	ld a,(0d57eh)		;6dfd   ; ya esta cerca
	or 010h		;6e00
	ld (0d57eh),a		;6e02   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	ld a,(0d576h)		;6e05   ; Khisanth no deja pasar: empuja dos casillas hacia atras
	cp 00bh		;6e08   ; Khisanth?
	jr nz,L_6E27		;6e0a   ; Khisanth: no
	ld a,(0d584h)		;6e0c   ; pasos de `Deflect dragon breath`
	cp 002h		;6e0f
	jr c,L_6E18		;6e11   ; y gasta de golpe el conjuro que desvia el aliento
	ld a,001h		;6e13
	ld (0d584h),a		;6e15   ; pasos de `Deflect dragon breath`
L_6E18:
	ld a,(0d4c1h)		;6e18   ; la casilla del heroe
	sub 002h		;6e1b
	ld (0d4c1h),a		;6e1d   ; la casilla del heroe
	ld a,024h		;6e20   ; aturdido
	ld (0d4c0h),a		;6e22   ; el dibujo del heroe
	jr L_6E3E		;6e25
L_6E27:
	ld a,(0d576h)		;6e27   ; y ya a tiro, tambien en un tanto por ciento de los pasos
	ld e,a			;6e2a
	ld d,000h		;6e2b
	ld hl,0a4bbh		;6e2d   ; cuando hiere cada clase al que tiene a tiro
	add hl,de			;6e30
	ld a,(hl)			;6e31   ; el dato de esa tabla
	or a			;6e32
	jr z,L_6E3E		;6e33
	ld a,064h		;6e35   ; de 0 a eso menos uno: 100
	call 0564eh		;6e37   ; Un numero al azar de 0 a A - 1
	cp (hl)			;6e3a
	call nc,roza		;6e3b   ; Hiere al heroe con solo estar cerca, si hay pelea
L_6E3E:
	ld a,(0d579h)		;6e3e   ; ficha: el dibujo
	dec a			;6e41
	and 007h		;6e42
	ld c,a			;6e44
	ld a,(0d576h)		;6e45   ; su clase
	cp 004h		;6e48   ; Wraith?
	jr nz,L_6E53		;6e4a   ; Wraith: no
	ld a,c			;6e4c
	cp 006h		;6e4d
	jr c,L_6E53		;6e4f
	ld c,000h		;6e51
L_6E53:
	ld a,c			;6e53
	and 001h		;6e54
	ld d,a			;6e56
	ld a,(0d578h)		;6e57   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	and 080h		;6e5a   ; a la izquierda del heroe
	ld a,(0d57dh)		;6e5c   ; su casilla
	jr z,L_6E64		;6e5f
	add a,d			;6e61
	jr L_6E65		;6e62
L_6E64:
	sub d			;6e64
L_6E65:
	ld e,a			;6e65
	ld hl,(0d258h)		;6e66   ; su lista de simas
L_6E69:
	ld a,(hl)			;6e69   ; no pisa las simas
	or a			;6e6a
	jr z,L_6E78		;6e6b
	cp e			;6e6d
	jr z,L_6EC0		;6e6e   ; a: empieza un ataque, de tres al azar
	inc hl			;6e70
	ld a,(hl)			;6e71
	cp e			;6e72
	jr z,L_6EC0		;6e73   ; a: empieza un ataque, de tres al azar
	inc hl			;6e75
	jr L_6E69		;6e76   ; a: no pisa las simas
L_6E78:
	ld a,(0d576h)		;6e78   ; su clase
	cp 00bh		;6e7b   ; Khisanth?
	jr z,L_6E9F		;6e7d   ; Khisanth: si
	ld a,(0d57eh)		;6e7f   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
	and 010h		;6e82   ; ya esta cerca
	jr z,L_6E9F		;6e84
	ld a,e			;6e86
	cp 0f0h		;6e87   ; se saldria por la izquierda de la sala
	jp nc,L_6EC0		;6e89   ; a: empieza un ataque, de tres al azar
	ld a,(0d266h)		;6e8c   ; ni se sale de la pantalla
	ld d,a			;6e8f
	ld a,e			;6e90
	cp d			;6e91   ; o de la pantalla
	jr c,L_6EC0		;6e92   ; a: empieza un ataque, de tres al azar
	ld a,(0d255h)		;6e94   ; su ancho, en trozos de 12 puntos
	add a,a			;6e97
	sub 004h		;6e98
	ld d,a			;6e9a
	ld a,e			;6e9b
	cp d			;6e9c   ; o por la derecha
	jr nc,L_6EC0		;6e9d   ; a: empieza un ataque, de tres al azar
L_6E9F:
	ld a,e			;6e9f
	ld (0d57dh),a		;6ea0   ; su casilla
	ld a,c			;6ea3
	ld (0d579h),a		;6ea4   ; ficha: el dibujo
	cp 001h		;6ea7
	jr z,L_6EB0		;6ea9
	cp 005h		;6eab
	jp nz,L_7090		;6ead   ; a: a la lista de lo que hay que pintar
L_6EB0:
	ld a,(0d576h)		;6eb0   ; su clase
	cp 004h		;6eb3   ; Wraith?
	jp z,L_7090		;6eb5   ; Wraith: si
	ld a,002h		;6eb8
	call 0c633h		;6eba   ; Orden 3
	jp L_7090		;6ebd   ; a: a la lista de lo que hay que pintar
L_6EC0:
	ld a,003h		;6ec0   ; empieza un ataque, de tres al azar
	call 0564eh		;6ec2   ; Un numero al azar de 0 a A - 1
	cp 003h		;6ec5
	jr nc,L_6EC0		;6ec7   ; a: empieza un ataque, de tres al azar
	rrca			;6ec9
	rrca			;6eca
	rrca			;6ecb   ; 3 bits a la derecha
	or 080h		;6ecc
	and 0e0h		;6ece
	ld (0d577h),a		;6ed0   ; ficha: el ataque y por donde va
L_6ED3:
	ld a,(0d576h)		;6ed3   ; los dibujos del ataque
	dec a			;6ed6
	add a,a			;6ed7
	ld e,a			;6ed8
	add a,a			;6ed9   ; seis bytes por clase
	add a,e			;6eda   ; por tres
	ld e,a			;6edb
	ld d,000h		;6edc
	ld hl,0a51bh		;6ede   ; Tres ataques de cada clase
	add hl,de			;6ee1
	ld a,(0d577h)		;6ee2   ; ficha: el ataque y por donde va
	and 060h		;6ee5   ; cual de los tres
	rrca			;6ee7
	rrca			;6ee8
	rrca			;6ee9
	rrca			;6eea   ; dos por ataque
	ld e,a			;6eeb
	ld d,000h		;6eec
	add hl,de			;6eee
	ld e,(hl)			;6eef
	inc hl			;6ef0
	ld d,(hl)			;6ef1   ; una palabra, a DE
	ld a,(0d577h)		;6ef2   ; ficha: el ataque y por donde va
	and 01fh		;6ef5   ; por donde va
	ld l,a			;6ef7
	ld h,000h		;6ef8
	ld c,a			;6efa
	inc c			;6efb
	add hl,de			;6efc
	ld a,(hl)			;6efd   ; el dibujo del ataque
	cp 0ffh		;6efe   ; 0xFF: el final o nada
	jr z,L_6F11		;6f00   ; a: el Bozak, el dragon y el Hatchling atacan de otra manera
	ld (0d579h),a		;6f02   ; ficha: el dibujo
	ld a,(0d577h)		;6f05   ; ficha: el ataque y por donde va
	and 0e0h		;6f08   ; desde el principio
	or c			;6f0a
	ld (0d577h),a		;6f0b   ; ficha: el ataque y por donde va
	jp L_7090		;6f0e   ; a: a la lista de lo que hay que pintar
L_6F11:
	ld a,(0d576h)		;6f11   ; el Bozak, el dragon y el Hatchling atacan de otra manera
	cp 002h		;6f14   ; Bozak?
	jp z,L_7005		;6f16   ; Bozak: si
	cp 00bh		;6f19   ; Khisanth?
	jp z,L_6FFE		;6f1b   ; Khisanth: si
	cp 00ah		;6f1e   ; Hatchling?
	call z,gana_cargas		;6f20   ; Cada golpe de un ser magico recarga
	dec a			;6f23
	add a,a			;6f24   ; doce bytes por clase
	add a,a			;6f25   ; por 4
	ld e,a			;6f26
	add a,a			;6f27
	add a,e			;6f28   ; por tres
	ld e,a			;6f29
	ld d,000h		;6f2a   ; a que casilla y altura llega el ataque
	ld hl,0a6cah		;6f2c   ; De cada clase y ataque, lo mismo
	add hl,de			;6f2f
	ld a,(0d577h)		;6f30   ; ficha: el ataque y por donde va
	and 060h		;6f33   ; cual de los tres
	rrca			;6f35
	rrca			;6f36
	rrca			;6f37   ; cuatro por ataque
	ld e,a			;6f38
	ld d,000h		;6f39
	add hl,de			;6f3b
	ld a,(0d578h)		;6f3c   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	and 080h		;6f3f   ; a la izquierda del heroe
	jr z,L_6F45		;6f41
	inc hl			;6f43   ; el heroe, a su izquierda: los otros dos
	inc hl			;6f44
L_6F45:
	ld a,(hl)			;6f45
	ld e,a			;6f46
	ld a,(0d57dh)		;6f47   ; su casilla
	add a,e			;6f4a
	ld (0d580h),a		;6f4b   ; la casilla del golpe
	ld e,a			;6f4e
	inc hl			;6f4f
	ld a,(hl)			;6f50
	ld (0d581h),a		;6f51   ; su altura
	ld a,(0d4c1h)		;6f54   ; la casilla del heroe
	cp e			;6f57
	jp nc,L_6FEF		;6f58
	add a,004h		;6f5b
	cp e			;6f5d
	jr nc,L_6F63		;6f5e   ; a: agachado, el golpe pasa por encima si es alto
L_6F60:
	jp L_6FEF		;6f60
L_6F63:
	ld a,(0d474h)		;6f63   ; agachado, el golpe pasa por encima si es alto
	cp 007h		;6f66   ; agachado?
	ld a,057h		;6f68
	jr z,L_6F77		;6f6a
	ld a,(0d37ch)		;6f6c   ; el heroe que va delante, y detras los demas
	ld e,a			;6f6f
	ld d,000h		;6f70
	ld hl,0a487h		;6f72   ; A que altura se le da a cada heroe
	add hl,de			;6f75
	ld a,(hl)			;6f76   ; el dato de esa tabla
L_6F77:
	ld e,a			;6f77
	ld a,(0d581h)		;6f78   ; su altura
	cp e			;6f7b
	jr c,L_6FEF		;6f7c
	ld a,(0d576h)		;6f7e   ; su clase
	cp 00ah		;6f81   ; Hatchling?
	jr nz,L_6F8B		;6f83   ; Hatchling: no
	ld a,(0d584h)		;6f85   ; con el aliento desviado, el Hatchling no hace nada
	or a			;6f88   ; sin escudo?
	jr nz,L_6FEF		;6f89   ; sin escudo: no
L_6F8B:
	ld a,006h		;6f8b   ; el efecto del golpe
	call 0c633h		;6f8d   ; Orden 3
	ld hl,0a762h		;6f90   ; Lo que hay que sacar para darle a cada heroe
	ld a,(0d37ch)		;6f93   ; el heroe que va delante, y detras los demas
	ld e,a			;6f96
	ld d,000h		;6f97
	add hl,de			;6f99
	ld c,(hl)			;6f9a
	ld a,(0d576h)		;6f9b   ; lo que se defiende el heroe mas lo que pega la clase
	ld e,a			;6f9e
	ld d,000h		;6f9f
	ld hl,0a76ah		;6fa1   ; la punteria de cada clase
	add hl,de			;6fa4
	ld a,c			;6fa5
	add a,(hl)			;6fa6   ; lo del heroe mas lo de la clase
	ld c,a			;6fa7
	ld a,014h		;6fa8   ; un dado de 20
	call 0564eh		;6faa   ; Un numero al azar de 0 a A - 1
	inc a			;6fad
	cp c			;6fae   ; la tirada no llega
	jr c,L_6F60		;6faf   ; otra vuelta
	ld a,(0d47ch)		;6fb1   ; bit 7: la marca del golpe; el resto, su cuenta
	ld e,a			;6fb4
	and 080h		;6fb5   ; hay marca?
	jr nz,L_6FD7		;6fb7   ; hay marca: si
	ld de,002efh		;6fb9
	ld hl,(0d28bh)		;6fbc   ; los objetos: siete bytes cada uno
	add hl,de			;6fbf
	ld a,(0d254h)		;6fc0   ; la sala
	ld (hl),a			;6fc3
	inc hl			;6fc4
	ld a,(0d580h)		;6fc5   ; la casilla del golpe
	ld (hl),a			;6fc8
	inc hl			;6fc9
	ld a,(0d581h)		;6fca   ; su altura
	ld e,a			;6fcd
	ld a,073h		;6fce   ; la altura, desde abajo
	sub e			;6fd0
	ld (hl),a			;6fd1
	ld a,080h		;6fd2
	ld (0d47ch),a		;6fd4   ; bit 7: la marca del golpe; el resto, su cuenta
L_6FD7:
	call 0587bh		;6fd7   ; le ha dado
	ld a,(0d576h)		;6fda   ; su clase
	add a,a			;6fdd   ; dos bytes por entrada
	ld e,a			;6fde
	ld d,000h		;6fdf
	ld hl,0a7a4h		;6fe1   ; lo que quita cada clase
	add hl,de			;6fe4
	ld a,(hl)			;6fe5   ; el dato de esa tabla
	ld (0d4bbh),a		;6fe6   ; lo que quita: como poco, y la tirada
	inc hl			;6fe9
	ld a,(hl)			;6fea   ; el dato de esa tabla
	inc a			;6feb
	call 058d6h		;6fec   ; Quita al que va delante 0xD4BB decimas mas una tirada de A, y una decima parte a los de de
L_6FEF:
	xor a			;6fef   ; a cero
	ld (0d579h),a		;6ff0   ; ficha: el dibujo
L_6FF3:
	ld a,(0d577h)		;6ff3   ; ficha: el ataque y por donde va
	and 07fh		;6ff6   ; acaba el ataque
	ld (0d577h),a		;6ff8   ; ficha: el ataque y por donde va
	jp L_7090		;6ffb   ; a: a la lista de lo que hay que pintar
L_6FFE:
	ld a,080h		;6ffe   ; Khisanth echa el aliento
	ld (0d582h),a		;7000   ; el aliento del dragon
	jr L_6FF3		;7003   ; otra vuelta
L_7005:
	call gana_cargas		;7005   ; un conjuro del Bozak: uno de los cinco proyectiles
	ld a,00bh		;7008
	ld (0d579h),a		;700a   ; ficha: el dibujo
	ld a,07ch		;700d   ; el objeto 0x7C
	call 05a2fh		;700f   ; Z si el objeto A esta en uso
	jr nz,L_7032		;7012   ; uno libre: lo suelta
	ld a,07dh		;7014   ; el objeto 0x7D
	call 05a2fh		;7016   ; Z si el objeto A esta en uso
	jr nz,L_7032		;7019
	ld a,07eh		;701b   ; el objeto 0x7E
	call 05a2fh		;701d   ; Z si el objeto A esta en uso
	jr nz,L_7032		;7020
	ld a,07fh		;7022   ; el objeto 0x7F
	call 05a2fh		;7024   ; Z si el objeto A esta en uso
	jr nz,L_7032		;7027
	ld a,080h		;7029   ; el objeto 0x80
	call 05a2fh		;702b   ; Z si el objeto A esta en uso
	jr nz,L_7032		;702e
	jr L_6FF3		;7030   ; otra vuelta
L_7032:
	ex af,af'			;7032
	push hl			;7033
	ld de,0d58ch		;7034   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld bc,00005h		;7037   ; 5 bytes
	ldir		;703a
	ld a,(0d254h)		;703c   ; la sala
	ld (0d58eh),a		;703f   ; su sala
	ld a,(0d57dh)		;7042   ; a la altura 0x1A
	ld e,a			;7045
	ld d,005h		;7046
	ld a,(0d578h)		;7048   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	and 080h		;704b   ; a la izquierda del heroe
	ld a,085h		;704d
	jr z,L_7055		;704f
	ld d,0feh		;7051
	or 040h		;7053
L_7055:
	ld (0d58ch),a		;7055   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld a,e			;7058
	add a,d			;7059
	ld (0d58fh),a		;705a   ; su casilla o su dueño
	ld a,01ah		;705d
	ld (0d590h),a		;705f   ; su altura
	ex af,af'			;7062
	sub 05fh		;7063
	add a,a			;7065   ; dos bytes por entrada
	ld e,a			;7066
	ld d,000h		;7067
	ld hl,0d59fh		;7069   ; lo que sube o baja cada proyectil
	add hl,de			;706c
	ld c,000h		;706d
	ld a,064h		;706f   ; de 0 a eso menos uno: 100
	call 0564eh		;7071   ; Un numero al azar de 0 a A - 1
	cp 050h		;7074   ; uno de cada cinco va hacia abajo
	jr c,L_707A		;7076
	ld c,002h		;7078
L_707A:
	ld (hl),c			;707a
	inc hl			;707b
	xor a			;707c
	ld (hl),a			;707d
	ld hl,0d5e8h		;707e   ; lo que corre y a donde llega
	add hl,de			;7081
	ld (hl),01fh		;7082
	pop de			;7084
	ld hl,0d58ch		;7085   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld bc,00005h		;7088   ; 5 bytes
	ldir		;708b
	jp L_6FEF		;708d   ; otra vuelta
L_7090:
	ld a,(0d576h)		;7090   ; a la lista de lo que hay que pintar
	add a,a			;7093   ; dos bytes por entrada
	ld e,a			;7094
	ld d,000h		;7095
	ld a,(0d266h)		;7097   ; la camara: la primera casilla que se ve
	ld c,a			;709a
	ld a,(0d57dh)		;709b   ; su casilla
	sub c			;709e
	ld c,a			;709f
	ld a,(0d578h)		;70a0   ; ficha: a que distancia del heroe; bit 7, a su izquierda
	and 080h		;70a3   ; a la izquierda del heroe
	ld b,a			;70a5
	jp z,L_70B0		;70a6
	ld hl,0a177h		;70a9   ; el ancho de cada clase
	add hl,de			;70ac
	ld a,c			;70ad
	add a,(hl)			;70ae
	ld c,a			;70af
L_70B0:
	ld hl,0401ch		;70b0
	add hl,de			;70b3
	ld d,c			;70b4
	push hl			;70b5
	push de			;70b6
	ld a,(0d576h)		;70b7   ; su clase
	add a,a			;70ba   ; dos bytes por entrada
	ld e,a			;70bb
	ld d,000h		;70bc
	ld hl,0a178h		;70be   ; el alto de cada clase
	add hl,de			;70c1
	ld a,073h		;70c2
	sub (hl)			;70c4
	pop de			;70c5
	pop hl			;70c6
	ld e,a			;70c7
	ld a,(0d579h)		;70c8   ; ficha: el dibujo
	or b			;70cb
	call 0cac2h		;70cc   ; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
L_70CF:
	ld hl,(0d20dh)		;70cf   ; un hueco para apuntar: la VRAM, una ficha
	ld de,0d577h		;70d2   ; ficha: el ataque y por donde va
	ex de,hl			;70d5
	ld bc,00005h		;70d6   ; 5 bytes
	ldir		;70d9
	pop de			;70db
	pop hl			;70dc
	ret			;70dd
gana_cargas:		; Cada golpe de un ser magico recarga: al baculo azul si va Goldmoon delante, al de Magius si va Raistlin
	push af			;70de
	ld a,(0d37ch)		;70df   ; el heroe que va delante, y detras los demas
	or a			;70e2   ; Goldmoon?
	jr nz,L_70F3		;70e3   ; Goldmoon: no
	ld a,(0d4a6h)		;70e5   ; las que puede tener
	ld e,a			;70e8
	ld a,(0d4a5h)		;70e9   ; cargas del baculo azul
	cp e			;70ec
	jr z,L_70F3		;70ed
	inc a			;70ef
	ld (0d4a5h),a		;70f0   ; cargas del baculo azul
L_70F3:
	ld a,(0d37ch)		;70f3   ; el heroe que va delante, y detras los demas
	cp 003h		;70f6   ; Raistlin?
	jr nz,L_7105		;70f8   ; Raistlin: no
	ld a,(0d4a3h)		;70fa   ; cargas del baculo de Magius
	cp 064h		;70fd
	jr z,L_7105		;70ff
	inc a			;7101
	ld (0d4a3h),a		;7102   ; cargas del baculo de Magius
L_7105:
	pop af			;7105
	ret			;7106
apunta_muerto:		; Un muerto mas de su clase, y su experiencia al que va delante
	push hl			;7107   ; guarda los registros que va a usar
	push de			;7108
	push bc			;7109
	push af			;710a
	ld a,(0d576h)		;710b   ; su clase
	ld e,a			;710e
	ld d,000h		;710f
	ld hl,0d4c6h		;7111   ; muertos de cada clase
	add hl,de			;7114
	inc (hl)			;7115   ; uno mas
	ld a,(0d575h)		;7116   ; que monstruo se mira
	cp 065h		;7119   ; el de paso?
	jr nz,L_713D		;711b   ; solo cuentan los de paso
	sla e		;711d   ; dos bytes por clase
	ld hl,0a4c7h		;711f   ; La experiencia que da cada clase
	add hl,de			;7122
	ld e,(hl)			;7123
	inc hl			;7124
	ld d,(hl)			;7125   ; una palabra, a DE
	push de			;7126
	ld a,(0d37ch)		;7127   ; el heroe que va delante, y detras los demas
	add a,a			;712a   ; dos bytes por entrada
	ld e,a			;712b
	ld d,000h		;712c
	ld hl,0d4d2h		;712e   ; la experiencia de cada heroe
	add hl,de			;7131
	ld c,(hl)			;7132
	inc hl			;7133
	ld b,(hl)			;7134   ; una palabra, a BC
	dec hl			;7135
	ex de,hl			;7136
	pop hl			;7137
	add hl,bc			;7138   ; se suma a la del que va delante
	ex de,hl			;7139
	ld (hl),e			;713a
	inc hl			;713b
	ld (hl),d			;713c   ; y guardada la palabra
L_713D:
	pop af			;713d   ; y los deja como estaban
	pop bc			;713e
	pop de			;713f
	pop hl			;7140
	ret			;7141
roza:		; Hiere al heroe con solo estar cerca, si hay pelea: 10 decimas mas una tirada de 50
	ld a,(0d47bh)		;7142   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	and 020h		;7145   ; hay pelea?
	ret z			;7147   ; hay pelea: no
	call 0587bh		;7148   ; El heroe recibe un golpe
	ld a,00ah		;714b
	ld (0d4bbh),a		;714d   ; lo que quita como poco
	ld a,032h		;7150
	jp 058d6h		;7152   ; Quita al que va delante 0xD4BB decimas mas una tirada de A, y una decima parte a los de de
nube:		; Empieza una nube de humo donde esta el monstruo
	ld a,00fh		;7155
	call 0c633h		;7157   ; Orden 3
	ld a,(0d57dh)		;715a   ; su casilla
	ld e,a			;715d
nube_en:		; Empieza una de las tres nubes en la casilla E
	ld hl,0d593h		;715e   ; nubes de los Bozak que revientan
	bit 7,(hl)		;7161   ; la primera
	jr nz,L_7170		;7163
	set 7,(hl)		;7165   ; la primera: si
	xor a			;7167   ; a cero
	ld (0d594h),a		;7168   ; la primera
	ld a,e			;716b
	ld (0d597h),a		;716c   ; su casilla
	ret			;716f
L_7170:
	bit 6,(hl)		;7170
	jr nz,L_717F		;7172
	set 6,(hl)		;7174
	xor a			;7176   ; a cero
	ld (0d595h),a		;7177   ; la segunda
	ld a,e			;717a
	ld (0d598h),a		;717b   ; la de la segunda
	ret			;717e
L_717F:
	bit 5,(hl)		;717f
	ret nz			;7181
	set 5,(hl)		;7182
	xor a			;7184   ; a cero
	ld (0d596h),a		;7185   ; la tercera
	ld a,e			;7188
	ld (0d599h),a		;7189   ; la de la tercera
	ret			;718c
entra_monstruo:		; El monstruo de una clase entra en marcha, en el sitio de su clase
	push hl			;718d   ; guarda los registros que va a usar
	push de			;718e
	push bc			;718f
	ld a,e			;7190
	dec e			;7191
	cp 00bh		;7192
	jp nz,L_719E		;7194
	ld a,(0d586h)		;7197   ; 1: Khisanth ha muerto
	or a			;719a   ; Khisanth, solo si no ha muerto
	jp nz,L_71C5		;719b   ; Khisanth vive: no
L_719E:
	ld a,e			;719e
	add a,a			;719f
	add a,a			;71a0   ; por 4
	add a,e			;71a1   ; por cinco
	ld e,a			;71a2
	ld d,000h		;71a3
	ld hl,(0d287h)		;71a5   ; los once que se mueven: cinco bytes cada uno
	add hl,de			;71a8
	xor a			;71a9
	ld (hl),a			;71aa   ; sin ataque
	inc hl			;71ab
	ld (hl),028h		;71ac   ; la distancia, por poner algo
	inc hl			;71ae
	ld (hl),a			;71af
	inc hl			;71b0
	ld de,(0d20dh)		;71b1   ; un hueco para apuntar: la VRAM, una ficha
	ld (hl),e			;71b5
	inc hl			;71b6
	ld (hl),d			;71b7   ; y guardada la palabra
	ld a,(0d266h)		;71b8   ; la camara: la primera casilla que se ve
	ld b,a			;71bb
	ld a,c			;71bc
	ld (0d57dh),a		;71bd   ; su casilla
	ld a,080h		;71c0   ; en marcha y despierto
	ld (0d57eh),a		;71c2   ; su estado: 0, despierto; 1, Web; 2, Sleep; 3, pocion roja; 4 y 5, muerto; 6, Charm
L_71C5:
	pop bc			;71c5   ; y los deja como estaban
	pop de			;71c6
	pop hl			;71c7
	ret			;71c8
reparte_objetos:		; Copia las fichas de los objetos: siete bytes de cada nueve
	ld hl,09c1fh		;71c9   ; Los objetos, los cuerpos y los proyectiles
	ld de,(0d28bh)		;71cc   ; los objetos: siete bytes cada uno
	ld a,(hl)			;71d0   ; el dato de esa tabla
L_71D1:
	cp 0ffh		;71d1   ; 0xFF: el final o nada
	jp z,L_71E1		;71d3
	ld bc,00007h		;71d6   ; 7 bytes
	ldir		;71d9
	inc hl			;71db
	inc hl			;71dc
	ld a,(hl)			;71dd   ; el dato de esa tabla
	jp L_71D1		;71de   ; otra vuelta
L_71E1:
	ld a,0ffh		;71e1
	ld (de),a			;71e3
	inc de			;71e4
	ld (de),a			;71e5
	ret			;71e6
mueve_objetos:		; Mueve los proyectiles y mete en la lista los objetos que se ven
	xor a			;71e7   ; el baculo de Magius
	ld (0d58bh),a		;71e8   ; que objeto se mira
	ld hl,(0d28bh)		;71eb   ; los objetos: siete bytes cada uno
L_71EE:
	push hl			;71ee
	ld de,0d58ch		;71ef   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld bc,00007h		;71f2   ; 7 bytes
	ldir		;71f5
	ld a,(0d58ch)		;71f7   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 007h		;71fa   ; la clase
	cp 002h		;71fc   ; volando?
	jr z,L_7209		;71fe   ; volando: si
	cp 004h		;7200   ; en el suelo?
	jr z,L_7209		;7202   ; en el suelo: si
	cp 005h		;7204   ; cayendo o brillando?
	jp nz,L_7406		;7206   ; cayendo o brillando: no
L_7209:
	ld a,(0d58eh)		;7209   ; su sala
	bit 7,a		;720c
	jp nz,L_7376		;720e   ; a: un objeto recien cogido: sala 0, y su dueño
	and 07fh		;7211
	ld e,a			;7213
	ld a,(0d254h)		;7214   ; la sala
	cp e			;7217
	jp z,L_7226		;7218
	ld a,(0d58ch)		;721b   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 07fh		;721e   ; deja de verse
	ld (0d58ch),a		;7220   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	jp L_7406		;7223
L_7226:
	ld a,(0d592h)		;7226   ; sus banderas
	and 020h		;7229   ; escondido
	jp nz,L_7406		;722b
	ld a,(0d591h)		;722e   ; su dibujo
	ld l,a			;7231
	ld h,000h		;7232
	add hl,hl			;7234
	ld de,0a18fh		;7235   ; De cada dibujo de objeto
	add hl,de			;7238
	ld a,(0d58fh)		;7239   ; su casilla o su dueño
	ld c,a			;723c
	add a,(hl)			;723d   ; donde acaba
	ld b,a			;723e
	call se_ve		;723f   ; A = 0xFF si algo del monstruo cae en pantalla
	or a			;7242
	jp nz,L_7251		;7243
	ld a,(0d58ch)		;7246   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 080h		;7249   ; ya se ha visto
	jp nz,L_7383		;724b
	jp L_7406		;724e
L_7251:
	ld a,(0d58bh)		;7251   ; que objeto se mira
	cp 067h		;7254   ; el hacha de Flint?
	jp nz,L_727D		;7256   ; el hacha de Flint: no
	ld a,(0d58ch)		;7259   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 007h		;725c   ; la clase
	cp 002h		;725e   ; volando?
	jp z,L_727D		;7260   ; volando: si
	ld a,(0d58fh)		;7263   ; su casilla o su dueño
	ex af,af'			;7266   ; el baculo que se cae fuera...
	ld a,0f0h		;7267
	ld (0d58fh),a		;7269   ; su casilla o su dueño
	ld hl,(0d28bh)		;726c   ; los objetos: siete bytes cada uno
	ld de,0002dh		;726f   ; objeto 0x06: la casilla o el dueño
	add hl,de			;7272
	ex af,af'			;7273
	ld (hl),a			;7274   ; ...vuelve a ser el objeto 0x5F
	ld a,(0d254h)		;7275   ; la sala
	dec hl			;7278
	ld (hl),a			;7279
	jp L_7209		;727a   ; otra vuelta
L_727D:
	ld a,(0d58ch)		;727d   ; bit 7: ya se ha visto
	or 080h		;7280
	ld (0d58ch),a		;7282   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 007h		;7285   ; la clase
	cp 002h		;7287   ; volando?
	jp z,L_72E2		;7289   ; volando: si
	cp 005h		;728c   ; cayendo o brillando?
	jp z,L_72E2		;728e   ; cayendo o brillando: si
L_7291:
	ld hl,0a190h		;7291   ; su dibujo, y a que altura
	ld a,(0d591h)		;7294   ; su dibujo
	ld c,a			;7297
	ld b,000h		;7298
	add hl,bc			;729a
	add hl,bc			;729b
	ld a,(0d590h)		;729c   ; su altura
	ld e,a			;729f
	ld a,073h		;72a0
	sub e			;72a2   ; la altura, desde abajo
	sub (hl)			;72a3
	ld e,a			;72a4
	ld a,(0d266h)		;72a5   ; la camara: la primera casilla que se ve
	ld d,a			;72a8
	ld a,(0d58fh)		;72a9   ; su casilla o su dueño
	sub d			;72ac
	ld d,a			;72ad
	ld a,(0d591h)		;72ae   ; su dibujo
	ld hl,04036h		;72b1   ; los dibujos de 0 a 0x7F
	or a			;72b4
	jp p,L_72BD		;72b5
	ld hl,04038h		;72b8   ; y de 0x80 en adelante
	and 07fh		;72bb
L_72BD:
	ex af,af'			;72bd
	ld b,000h		;72be
	ld a,(0d58ch)		;72c0   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 040h		;72c3   ; a la izquierda
	jp z,L_72DA		;72c5
	push hl			;72c8
	ld hl,0a18fh		;72c9   ; De cada dibujo de objeto
	ld a,(0d591h)		;72cc   ; su dibujo
	ld c,a			;72cf
	ld b,000h		;72d0
	add hl,bc			;72d2
	add hl,bc			;72d3
	ld a,d			;72d4
	add a,(hl)			;72d5
	ld d,a			;72d6
	ld b,080h		;72d7
	pop hl			;72d9
L_72DA:
	ex af,af'			;72da
	or b			;72db
	call 0cac2h		;72dc   ; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
	jp L_7406		;72df
L_72E2:
	ld a,(0d58bh)		;72e2   ; proyectil: corre
	sub 05fh		;72e5   ; el primer proyectil es el 0x5F
	add a,a			;72e7
	exx			;72e8
	ld e,a			;72e9
	ld d,000h		;72ea
	ld hl,0d5e8h		;72ec   ; lo que corre y a donde llega
	add hl,de			;72ef
	ld a,(hl)			;72f0
	exx			;72f1
	and 0f0h		;72f2   ; el medio byte alto: lo que corre
	rrca			;72f4
	rrca			;72f5
	rrca			;72f6   ; 3 bits a la derecha
	ld c,a			;72f7
	ld a,(0d58fh)		;72f8   ; su casilla o su dueño
	ld b,a			;72fb
	ld a,(0d58ch)		;72fc   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 040h		;72ff   ; a la izquierda
	jp nz,L_7309		;7301   ; a: a la izquierda
	ld a,b			;7304
	add a,c			;7305   ; a la derecha
	jp L_730B		;7306   ; a: y sube o baja
L_7309:
	ld a,b			;7309   ; a la izquierda
	sub c			;730a
L_730B:
	ld (0d58fh),a		;730b   ; y sube o baja
	exx			;730e
	ex de,hl			;730f
	ld bc,0d59fh		;7310   ; lo que sube o baja cada proyectil
	add hl,bc			;7313
	ld a,(0d590h)		;7314   ; su altura
	sub (hl)			;7317
	exx			;7318
	cp 073h		;7319   ; ha llegado al suelo, o arriba del todo
	jp nc,L_7383		;731b
	ld (0d590h),a		;731e   ; su altura
	ld a,(0d58bh)		;7321   ; que objeto se mira
	ld l,a			;7324
	ld h,000h		;7325
	ld e,l			;7327
	ld d,h			;7328
	add hl,hl			;7329   ; el dibujo siguiente
	add hl,hl			;732a
	add hl,hl			;732b   ; por 8
	add hl,de			;732c
	ld de,09c24h		;732d   ; la ficha del objeto: su dibujo de fabrica
	add hl,de			;7330
	ld a,(0d592h)		;7331   ; sus banderas
	and 00fh		;7334   ; cuantos dibujos
	add a,(hl)			;7336
	ld e,a			;7337
	ld a,(0d591h)		;7338   ; su dibujo
	inc a			;733b
	cp e			;733c   ; tras el ultimo dibujo, el primero
	jp c,L_7341		;733d   ; a: llega a donde caia
	ld a,(hl)			;7340
L_7341:
	ld (0d591h),a		;7341   ; llega a donde caia?
	exx			;7344
	ld a,(de)			;7345
	and 00fh		;7346
	cp 00fh		;7348
	jp z,L_736C		;734a
	inc hl			;734d
	ld a,(hl)			;734e
	cp 0ffh		;734f   ; 0xFF: el final o nada
	jp z,L_735B		;7351   ; a: se queda en el suelo
	ld a,(0d58fh)		;7354   ; su casilla o su dueño
	cp (hl)			;7357
	jp nz,L_7291		;7358   ; a: su dibujo, y a que altura
L_735B:
	ld a,(0d58ch)		;735b   ; se queda en el suelo
	and 040h		;735e   ; a la izquierda
	or 004h		;7360
	ld (0d58ch),a		;7362   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	xor a			;7365   ; a cero
	ld (0d590h),a		;7366   ; su altura
	jp L_7291		;7369   ; a: su dibujo, y a que altura
L_736C:
	inc hl			;736c
	ld a,(hl)			;736d
	cp 0ffh		;736e   ; 0xFF: el final o nada
	jp nz,L_7291		;7370   ; a: su dibujo, y a que altura
	jp L_7383		;7373
L_7376:
	ld a,(0d58fh)		;7376   ; un objeto recien cogido: sala 0, y su dueño
	cp 0ffh		;7379
	ld a,07fh		;737b
	jr z,L_7380		;737d
	xor a			;737f   ; a cero
L_7380:
	ld (0d58eh),a		;7380   ; su sala
L_7383:
	ld a,(0d58ch)		;7383   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 07fh		;7386   ; deja de verse
	ld (0d58ch),a		;7388   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 007h		;738b
	cp 002h		;738d
	jr z,L_7398		;738f   ; a: el que se va de la pantalla se pierde
	cp 005h		;7391
	jr z,L_7398		;7393   ; a: el que se va de la pantalla se pierde
	jp L_7406		;7395
L_7398:
	ld a,(0d58bh)		;7398   ; el que se va de la pantalla se pierde
	sub 05fh		;739b
	add a,a			;739d   ; dos bytes por entrada
	ld e,a			;739e
	ld d,000h		;739f
	ld hl,0d5e8h		;73a1   ; lo que corre y a donde llega
	add hl,de			;73a4
	ld a,(hl)			;73a5
	and 00fh		;73a6
	cp 00fh		;73a8   ; 0x0F: era de los que se salen
	jp z,L_73CC		;73aa
	ld hl,0d5a0h		;73ad   ; la casilla donde cae
	add hl,de			;73b0
	ld a,(hl)			;73b1
	ld (0d58fh),a		;73b2   ; su casilla o su dueño
	xor a			;73b5   ; a cero
	ld (0d590h),a		;73b6   ; su altura
	ld hl,00000h		;73b9
	ld a,(0d58ch)		;73bc   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 040h		;73bf   ; a la izquierda
	or 004h		;73c1
	ld l,a			;73c3
	ld h,000h		;73c4
	ld (0d58ch),hl		;73c6   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	jp L_7406		;73c9
L_73CC:
	ld a,0f0h		;73cc
	ld (0d58fh),a		;73ce   ; el baculo azul que sale por la derecha acaba con Khisanth, este donde este
	ld a,(0d58bh)		;73d1   ; que objeto se mira
	cp 05fh		;73d4   ; el baculo azul?
	jp nz,L_7406		;73d6   ; el baculo azul: no
	ld a,(0d58ch)		;73d9   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	bit 6,a		;73dc
	jr nz,L_7406		;73de
	ld hl,(0d283h)		;73e0   ; los 102 monstruos: vida, casilla, estado y cuenta
	ld de,000d0h		;73e3   ; monstruo 0x34: la vida
	add hl,de			;73e6
	ld (hl),000h		;73e7   ; la vida de Khisanth, a cero
	inc hl			;73e9
	inc hl			;73ea
	bit 6,(hl)		;73eb   ; y las rocas del final, alrededor del heroe
	ld a,001h		;73ed   ; Khisanth ha muerto
	ld (0d586h),a		;73ef   ; 1: Khisanth ha muerto
	ld a,(0d4c1h)		;73f2   ; la casilla del heroe
	add a,002h		;73f5   ; cinco rocas, una cada dos casillas
	srl a		;73f7
	ld hl,0d693h		;73f9   ; sus casillas
	ld b,005h		;73fc   ; 5 veces
L_73FE:
	ld (hl),a			;73fe
	inc hl			;73ff
	inc hl			;7400
	inc hl			;7401
	add a,002h		;7402
	djnz L_73FE		;7404   ; otra vuelta
L_7406:
	pop de			;7406
	ld hl,0d58ch		;7407   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld bc,00007h		;740a   ; 7 bytes
	ldir		;740d
	ex de,hl			;740f
	ld a,(0d58bh)		;7410   ; que objeto se mira
	inc a			;7413
	ld (0d58bh),a		;7414   ; que objeto se mira
	cp 091h		;7417
	jp nz,L_741F		;7419
	jp L_7422		;741c
L_741F:
	jp L_71EE		;741f
L_7422:
	ret			;7422

; ----------------------------------------------------------------------
; DATOS tabla_trampas: De cada clase de trampa, la rutina que la suelta y la
;   que la sigue
;   0x7423..0x742f  (12 bytes)
DATA_tabla_trampas:
	defw 07808h,07826h	; 7423  -> tr_piedra tr_piedra_sigue
	defw 07849h,0788bh	; 7427  -> tr_derrumbe tr_derrumbe_sigue
	defw 078beh,0788bh	; 742b  -> tr_derrumbe_2 tr_derrumbe_sigue

; ======================================================================
; CODIGO 0x742f..0x7751  (802 bytes)
; ======================================================================


pinta_nubes:		; Las tres nubes, un dibujo mas cada paso
	ld hl,0d593h		;742f   ; nubes de los Bozak que revientan
	bit 7,(hl)		;7432   ; la primera
	jr z,L_744E		;7434
	ld a,(0d597h)		;7436   ; su casilla
	ld d,a			;7439
	ld a,(0d594h)		;743a   ; la primera
	cp 003h		;743d
	jr c,L_7445		;743f
	res 7,(hl)		;7441
	jr L_744E		;7443
L_7445:
	add a,04dh		;7445
	call pinta_nube		;7447   ; Una nube
	ld hl,0d594h		;744a   ; la primera
	inc (hl)			;744d   ; uno mas
L_744E:
	ld hl,0d593h		;744e   ; nubes de los Bozak que revientan
	bit 6,(hl)		;7451   ; la segunda
	jr z,L_746D		;7453
	ld a,(0d598h)		;7455   ; la de la segunda
	ld d,a			;7458
	ld a,(0d595h)		;7459   ; la segunda
	cp 003h		;745c
	jr c,L_7464		;745e
	res 6,(hl)		;7460
	jr L_746D		;7462
L_7464:
	add a,050h		;7464
	call pinta_nube		;7466   ; Una nube
	ld hl,0d595h		;7469   ; la segunda
	inc (hl)			;746c   ; uno mas
L_746D:
	ld hl,0d593h		;746d   ; nubes de los Bozak que revientan
	bit 5,(hl)		;7470   ; la tercera
	ret z			;7472
	ld a,(0d599h)		;7473   ; la de la tercera
	ld d,a			;7476
	ld a,(0d596h)		;7477   ; la tercera
	cp 003h		;747a
	jr c,L_7481		;747c
	res 5,(hl)		;747e
	ret			;7480
L_7481:
	add a,053h		;7481
	call pinta_nube		;7483   ; Una nube
	ld hl,0d596h		;7486   ; la tercera
	inc (hl)			;7489   ; uno mas
	ret			;748a
pinta_nube:		; Una nube; en el final, bailando al azar
	cp 056h		;748b
	ret nc			;748d
	ld c,a			;748e
	ld hl,0d266h		;748f   ; la camara: la primera casilla que se ve
	ld a,d			;7492
	sub (hl)			;7493
	ld d,a			;7494
	ld a,(0d586h)		;7495   ; 1: Khisanth ha muerto
	or a			;7498   ; Khisanth vive?
	jp z,L_74B1		;7499   ; Khisanth vive: si
	ld a,008h		;749c   ; de 0 a eso menos uno: 8
	call 0564eh		;749e   ; Un numero al azar de 0 a A - 1
	ld b,a			;74a1
	ld a,00ah		;74a2   ; de 0 a eso menos uno: 10
	call 0564eh		;74a4   ; Un numero al azar de 0 a A - 1
	cp 005h		;74a7
	ld a,b			;74a9
	jp c,L_74AF		;74aa
	xor 0ffh		;74ad
L_74AF:
	add a,d			;74af
	ld d,a			;74b0
L_74B1:
	ld e,041h		;74b1
	ld a,(0d586h)		;74b3   ; 1: Khisanth ha muerto
	or a			;74b6   ; Khisanth vive?
	jp z,L_74C3		;74b7   ; Khisanth vive: si
	ld a,028h		;74ba   ; de 0 a eso menos uno: 40
	call 0564eh		;74bc   ; Un numero al azar de 0 a A - 1
	ld b,a			;74bf
	ld a,e			;74c0
	sub b			;74c1
	ld e,a			;74c2
L_74C3:
	ld hl,04038h		;74c3   ; la lista de dibujos
	ld a,c			;74c6
	jp 0cac2h		;74c7   ; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
pinta_parados:		; Las estrellas de los que estan parados por un conjuro
	ld iy,(0d287h)		;74ca   ; los once que se mueven: cinco bytes cada uno
	ld hl,0d576h		;74ce   ; su clase
	ld (hl),001h		;74d1
L_74D3:
	ld a,(hl)			;74d3
	cp 00ch		;74d4
	jr c,L_74E4		;74d6
	ret			;74d8
L_74D9:
	ld de,00005h		;74d9
	add iy,de		;74dc
	ld hl,0d576h		;74de   ; su clase
	inc (hl)			;74e1   ; uno mas
	jr L_74D3		;74e2   ; otra vuelta
L_74E4:
	ld e,(iy+003h)		;74e4
	ld d,(iy+004h)		;74e7
	ld a,e			;74ea
	and d			;74eb   ; sitio libre
	cp 0ffh		;74ec   ; 0xFF: el final o nada
	jr z,L_74D9		;74ee   ; otra vuelta
	push de			;74f0
	pop ix		;74f1   ; su ficha
	ld a,(ix+002h)		;74f3   ; el estado
	bit 7,a		;74f6
	jr z,L_74D9		;74f8   ; otra vuelta
	and 007h		;74fa
	cp 001h		;74fc   ; solo los de Web
	jr nz,L_74D9		;74fe   ; otra vuelta
	ld a,(0d266h)		;7500   ; la camara: la primera casilla que se ve
	ld e,a			;7503
	ld a,(ix+001h)		;7504   ; la casilla
	sub e			;7507
	ld d,a			;7508
	ld e,041h		;7509   ; a la altura 0x41
	ld a,071h		;750b   ; la telaraña
	ld hl,04038h		;750d   ; la lista de dibujos
	call 0cac2h		;7510   ; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
	jr L_74D9		;7513   ; otra vuelta
pinta_marca:		; La marca del ultimo golpe: tres pasos
	ld a,(0d47ch)		;7515   ; bit 7: la marca del golpe; el resto, su cuenta
	ld e,a			;7518
	and 080h		;7519   ; hay marca?
	ret z			;751b   ; hay marca: no
	ld bc,002edh		;751c
	ld hl,(0d28bh)		;751f   ; los objetos: siete bytes cada uno
	add hl,bc			;7522
	ld a,e			;7523
	and 07fh		;7524
	ld d,a			;7526
	cp 003h		;7527   ; tres pasos
	jr nz,L_753D		;7529
	ld a,(hl)			;752b
	and 07fh		;752c
	ld (hl),a			;752e
	inc hl			;752f
	inc hl			;7530
	ld (hl),000h		;7531   ; la marca, fuera
	inc hl			;7533
	inc hl			;7534
	inc hl			;7535
	ld (hl),07ah		;7536
	xor a			;7538   ; a cero
	ld (0d47ch),a		;7539   ; bit 7: la marca del golpe; el resto, su cuenta
	ret			;753c
L_753D:
	ld a,(hl)			;753d
	or 080h		;753e
	ld (hl),a			;7540
	ld bc,00005h		;7541
	add hl,bc			;7544
	inc (hl)			;7545
	ld a,d			;7546
	inc a			;7547
	or 080h		;7548
	ld (0d47ch),a		;754a   ; bit 7: la marca del golpe; el resto, su cuenta
	ret			;754d
apaga_destellos:		; Los destellos de `Detect magic`, cuando se acaban
	ld hl,0d59bh		;754e   ; lo que le queda al primero
	ld a,(hl)			;7551
	or a			;7552
	jr z,L_7568		;7553
	dec (hl)			;7555
	jr nz,L_7568		;7556
	ld hl,(0d28bh)		;7558   ; los objetos: siete bytes cada uno
	ld de,00348h		;755b   ; objeto 0x78: la clase
	add hl,de			;755e
	ld (hl),005h		;755f
	inc hl			;7561
	inc hl			;7562
	ld (hl),0ffh		;7563
	inc hl			;7565
	ld (hl),0f0h		;7566
L_7568:
	ld hl,0d59ch		;7568   ; lo que le queda al segundo
	ld a,(hl)			;756b
	or a			;756c
	ret z			;756d
	dec (hl)			;756e
	ret nz			;756f
	ld hl,(0d28bh)		;7570   ; los objetos: siete bytes cada uno
	ld de,0034fh		;7573   ; objeto 0x79: la clase
	add hl,de			;7576
	ld (hl),005h		;7577
	inc hl			;7579
	inc hl			;757a
	ld (hl),0ffh		;757b
	inc hl			;757d
	ld (hl),0f0h		;757e
	ret			;7580
mira_pelea:		; Enciende COMBAT si hay un monstruo a menos de diez casillas, y lo apaga si no
	ld hl,(0d287h)		;7581   ; los once que se mueven: cinco bytes cada uno
	inc hl			;7584
	ld b,00bh		;7585   ; 11 veces
L_7587:
	ld a,(hl)			;7587
	inc hl			;7588
	inc hl			;7589
	and 07fh		;758a
	cp 00ah		;758c
	jr nc,L_759B		;758e
	ld e,(hl)			;7590
	inc hl			;7591
	ld d,(hl)			;7592   ; una palabra, a DE
	dec hl			;7593
	inc de			;7594
	inc de			;7595
	ld a,(de)			;7596
	and 080h		;7597
	jr nz,L_75A9		;7599
L_759B:
	inc hl			;759b
	inc hl			;759c
	inc hl			;759d
	djnz L_7587		;759e   ; otra vuelta
	ld a,(0d47bh)		;75a0   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	bit 5,a		;75a3
	call nz,05b08h		;75a5   ; Ya no lo hay
	ret			;75a8
L_75A9:
	ld a,(0d47bh)		;75a9   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	bit 5,a		;75ac
	call z,05af1h		;75ae   ; Hay un monstruo cerca
	ret			;75b1
trampas_fijas:		; Los pinchos de la sala 0x35 y las rocas de las salas 0x18 y 9
	ld a,(0d254h)		;75b2   ; la sala
	cp 035h		;75b5   ; la sala de los pinchos?
	jr z,L_75BB		;75b7   ; la sala de los pinchos: si
L_75B9:
	jr L_761F		;75b9   ; a: las rocas que ruedan, por la izquierda de la sala
L_75BB:
	ld a,(0d6a3h)		;75bb   ; cambia los pinchos cada dos pasos
	xor 001h		;75be   ; cambia en cada vuelta
	ld (0d6a3h),a		;75c0   ; cambia los pinchos cada dos pasos
	jr z,L_75B9		;75c3   ; otra vuelta
	ld ix,(0d28bh)		;75c5   ; los objetos: siete bytes cada uno
	ld de,0027dh		;75c9   ; objeto 0x5B: la clase
	add ix,de		;75cc   ; los cuatro objetos de pinchos
	ld a,(ix+003h)		;75ce   ; la casilla o el dueño
	ex af,af'			;75d1   ; los cuatro dibujos de los pinchos, por turno
	ld a,(ix+00ah)		;75d2
	ld (ix+003h),a		;75d5   ; la casilla o el dueño
	ld a,(ix+011h)		;75d8
	ld (ix+00ah),a		;75db
	ld a,(ix+018h)		;75de
	ld (ix+011h),a		;75e1
	ex af,af'			;75e4
	ld (ix+018h),a		;75e5
	ld a,(0d4c1h)		;75e8   ; la casilla del heroe
	cp (ix+003h)		;75eb   ; el heroe esta encima?
	jr z,L_75F6		;75ee
	inc a			;75f0
	cp (ix+003h)		;75f1   ; en su casilla o en la de al lado
	jr nz,L_761F		;75f4   ; a: las rocas que ruedan, por la izquierda de la sala
L_75F6:
	ld c,028h		;75f6
	ld a,(0d474h)		;75f8   ; saltando se libra de casi todos
	cp 003h		;75fb   ; salta?
	jr z,L_7601		;75fd   ; salta: si
	ld c,001h		;75ff
L_7601:
	ld l,(ix+005h)		;7601   ; el dibujo
	ld h,000h		;7604
	add hl,hl			;7606
	ld de,0a190h		;7607   ; el alto de cada dibujo de objeto
	add hl,de			;760a
	ld a,c			;760b
	cp (hl)			;760c
	jr nc,L_761F		;760d   ; a: las rocas que ruedan, por la izquierda de la sala
	push hl			;760f   ; 10 decimas de cada, segun lo que asomen
	call 0587bh		;7610   ; El heroe recibe un golpe
	pop hl			;7613
	ld a,064h		;7614
	ld (0d4bbh),a		;7616   ; lo que quita como poco
	ld a,(hl)			;7619
	add a,a			;761a
	add a,a			;761b   ; por 4
	call 058d6h		;761c   ; Quita al que va delante 0xD4BB decimas mas una tirada de A, y una decima parte a los de de
L_761F:
	ld a,(0d254h)		;761f   ; las rocas que ruedan, por la izquierda de la sala
	cp 018h		;7622   ; la sala 0x18, la de las rocas?
	jr z,L_765E		;7624   ; la sala 0x18, la de las rocas: si
	cp 009h		;7626   ; la sala 9, la de la cascada?
	jp nz,L_76BB		;7628   ; la sala 9, la de la cascada: no
	ld a,064h		;762b
	ld (0d6a1h),a		;762d   ; a donde van
	ld a,(0d266h)		;7630   ; la camara: la primera casilla que se ve
	cp 064h		;7633
	jp nc,L_76BB		;7635   ; a: gotas de fuego
	cp 03eh		;7638
	jr c,L_76BB		;763a   ; a: gotas de fuego
L_763C:
	ld a,(0d6a2h)		;763c   ; la cuenta de las rocas
	inc a			;763f
	and 03fh		;7640
	ld (0d6a2h),a		;7642   ; la cuenta de las rocas
	or a			;7645
	jr z,L_766C		;7646
	cp 004h		;7648
	jr z,L_766C		;764a
	cp 008h		;764c   ; en seis de cada 64 pasos
	jr z,L_766C		;764e
	cp 014h		;7650
	jr z,L_766C		;7652
	cp 018h		;7654
	jr z,L_766C		;7656
	cp 028h		;7658
	jr z,L_766C		;765a
	jr L_76BB		;765c   ; a: gotas de fuego
L_765E:
	ld a,00ah		;765e
	ld (0d6a1h),a		;7660   ; a donde van
	ld a,(0d266h)		;7663   ; la camara: la primera casilla que se ve
	cp 006h		;7666
	jr c,L_763C		;7668   ; otra vuelta
	jr L_76BB		;766a   ; a: gotas de fuego
L_766C:
	call suelta_roca		;766c   ; Una de las tres rocas, si queda libre
	jr L_76BB		;766f   ; a: gotas de fuego
suelta_roca:		; Una de las tres rocas, si queda libre
	ld a,07ch		;7671   ; el objeto 0x7C
	call 05a2fh		;7673   ; Z si el objeto A esta en uso
	jr nz,L_7685		;7676
	ld a,07dh		;7678   ; el objeto 0x7D
	call 05a2fh		;767a   ; Z si el objeto A esta en uso
	jr nz,L_7685		;767d
	ld a,07eh		;767f   ; el objeto 0x7E
	call 05a2fh		;7681   ; Z si el objeto A esta en uso
	ret z			;7684
L_7685:
	push hl			;7685
	pop iy		;7686   ; su ficha
	ex af,af'			;7688
	ld a,(0d254h)		;7689   ; la sala
	ld (iy+002h),a		;768c   ; la sala
	ld (iy+000h),005h		;768f   ; la clase
	ld a,(0d6a1h)		;7693   ; a donde van
	ld (iy+003h),a		;7696   ; la casilla o el dueño
	ld a,0f8h		;7699
	ld (iy+004h),a		;769b   ; la altura
	ld (iy+005h),0beh		;769e   ; el dibujo
	ex af,af'			;76a2
	sub 05fh		;76a3
	add a,a			;76a5
	ld c,a			;76a6
	ld b,000h		;76a7
	ld hl,0d5e8h		;76a9   ; lo que corre y a donde llega
	add hl,bc			;76ac
	ex de,hl			;76ad
	ld hl,0d59fh		;76ae   ; lo que sube o baja cada proyectil
	add hl,bc			;76b1
	ld a,00fh		;76b2   ; se sale por la izquierda
	ld (de),a			;76b4
	ld (hl),0f6h		;76b5   ; y baja diez
	inc hl			;76b7
	ld (hl),000h		;76b8
	ret			;76ba
L_76BB:
	ld a,(0d254h)		;76bb   ; gotas de fuego
	cp 00ch		;76be   ; la sala 0x0C, la de las gotas?
	jr z,L_76D5		;76c0   ; la sala 0x0C, la de las gotas: si
	cp 035h		;76c2   ; la sala de los pinchos?
	ret nz			;76c4   ; la sala de los pinchos: no
	ld a,(0d4c1h)		;76c5   ; la casilla del heroe
	cp 020h		;76c8
	jr z,suelta_gota		;76ca   ; en la sala 0x35, en tres casillas
	cp 028h		;76cc
	jr z,suelta_gota		;76ce   ; Una de las tres gotas, seis de cada diez veces
	cp 030h		;76d0
	jr z,suelta_gota		;76d2   ; Una de las tres gotas, seis de cada diez veces
	ret			;76d4
L_76D5:
	ld a,(0d4c1h)		;76d5   ; en la sala 0x0C, en la 0x7C
	cp 07ch		;76d8
	ret nz			;76da
suelta_gota:		; Una de las tres gotas, seis de cada diez veces
	ld a,063h		;76db   ; el objeto 0x63
	call 05a2fh		;76dd   ; Z si el objeto A esta en uso
	jr nz,L_76EF		;76e0
	ld a,064h		;76e2   ; el objeto 0x64
	call 05a2fh		;76e4   ; Z si el objeto A esta en uso
	jr nz,L_76EF		;76e7
	ld a,065h		;76e9   ; el objeto 0x65
	call 05a2fh		;76eb   ; Z si el objeto A esta en uso
	ret z			;76ee
L_76EF:
	push hl			;76ef
	pop iy		;76f0   ; su ficha
	ld c,a			;76f2
	ld a,064h		;76f3   ; de 0 a eso menos uno: 100
	call 0564eh		;76f5   ; Un numero al azar de 0 a A - 1
	cp 03ch		;76f8
	ret nc			;76fa   ; cuatro de cada diez, no
	ld a,(0d254h)		;76fb   ; la sala
	ld (iy+002h),a		;76fe   ; la sala
	ld (iy+000h),005h		;7701   ; la clase
	ld a,004h		;7705   ; de 0 a eso menos uno: 4
	call 0564eh		;7707   ; Un numero al azar de 0 a A - 1
	add a,002h		;770a   ; dos a cinco casillas por delante
	ld e,a			;770c
	ld a,(0d266h)		;770d   ; la camara: la primera casilla que se ve
	add a,e			;7710
	ld (iy+003h),a		;7711   ; la casilla o el dueño
	ld a,014h		;7714   ; de 0 a eso menos uno: 20
	call 0564eh		;7716   ; Un numero al azar de 0 a A - 1
	add a,018h		;7719   ; y a una altura entre 0x18 y 0x2B
	ld (iy+004h),a		;771b   ; la altura
	ld a,c			;771e
	sub 05fh		;771f
	add a,a			;7721
	ld c,a			;7722
	ld b,000h		;7723
	ld hl,0d5e8h		;7725   ; lo que corre y a donde llega
	add hl,bc			;7728
	ex de,hl			;7729
	ld hl,0d59fh		;772a   ; lo que sube o baja cada proyectil
	add hl,bc			;772d
	ld a,02fh		;772e
	ld (de),a			;7730
	ld (hl),000h		;7731
	inc hl			;7733
	ld (hl),000h		;7734
	ret			;7736
trampas:		; Las trampas de la sala: saltan al pisar su casilla
	call caen_piedras		;7737   ; Las piedras de las trampas caen un poco mas
	ld ix,0a38bh		;773a
	ld de,0d62fh		;773e   ; como esta cada trampa
tr_siguiente:
	ld a,(ix+000h)		;7741   ; que trampa
	cp 0ffh		;7744   ; 0xFF: el final o nada
	ret z			;7746
	cp 080h		;7747
	jr nz,$+17		;7749
	ld ix,0d691h		;774b   ; los derrumbes del final
	jr $+11		;774f

; ----------------------------------------------------------------------
; DATOS ret_suelto: Un `ret` al que no llega nadie
;   0x7751..0x7752  (1 bytes)
DATA_ret_suelto:
	defb 0c9h	; 7751

; ======================================================================
; CODIGO 0x7752..0x7c75  (1315 bytes)
; ======================================================================


L_7752:
	ld bc,00003h		;7752
	add ix,bc		;7755
	inc de			;7757
	jr $-23		;7758   ; otra vuelta
L_775A:
	ld a,(de)			;775a
	cp 001h		;775b   ; 1: ya ha saltado
	jp z,L_77EC		;775d
	cp 0ffh		;7760   ; 0xFF: el final o nada
	jr z,L_7752		;7762   ; otra vuelta
	ld hl,0d686h		;7764   ; que trampa cae
	ld c,(ix+000h)		;7767   ; que trampa
	ld b,000h		;776a
	add hl,bc			;776c
	ld a,(hl)			;776d
	bit 0,a		;776e   ; y no hay otra igual cayendo
	jr nz,L_7752		;7770   ; otra vuelta
	ld c,(ix+001h)		;7772   ; la sala
	ld a,(0d254h)		;7775   ; la sala
	cp c			;7778   ; esta sala?
	jr nz,L_7752		;7779   ; otra vuelta
	ld a,(0d474h)		;777b   ; saltando no salta
	cp 003h		;777e   ; salta?
	jr z,L_7752		;7780   ; salta: si
	ld a,(ix+002h)		;7782   ; la columna
	add a,a			;7785
	ld c,a			;7786
	ld a,(0d4c1h)		;7787   ; la casilla del heroe
	add a,002h		;778a
	cp c			;778c   ; esta casilla?
	jr nz,L_7752		;778d   ; otra vuelta
	ld a,(0d37ch)		;778f   ; el heroe que va delante, y detras los demas
	cp 005h		;7792   ; va Tasslehoff delante?
	jr nz,L_77C3		;7794   ; Tasslehoff: no
	ld a,(0d254h)		;7796   ; la sala
	cp 028h		;7799   ; la guarida de Khisanth?
	jr z,L_77C3		;779b   ; la guarida de Khisanth: si
	ld a,064h		;779d   ; de 0 a eso menos uno: 100
	call 0564eh		;779f   ; Un numero al azar de 0 a A - 1
	cp 042h		;77a2   ; dos de cada tres veces la encuentra y la quita
	jr nc,L_77C3		;77a4   ; a: salta la trampa
	push de			;77a6
	call 056c4h		;77a7   ; Abre el pergamino en la pagina que se ve
	ld hl,0a9b5h		;77aa   ; «Tasslehoff encuentra / y quita una trampa»
	call 0c8c2h		;77ad   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;77b0   ; Espera el disparo o ESC
	call 05745h		;77b3   ; Quita el pergamino y vuelve a pintar la sala
	call pinta_paso		;77b6   ; Pinta el heroe solo y espera al cuadro siguiente
	pop de			;77b9
	xor a			;77ba   ; quieto
	ld (0d474h),a		;77bb   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld a,0ffh		;77be
	ld (de),a			;77c0   ; 0xFF: ya no salta mas
	jr L_7752		;77c1   ; otra vuelta
L_77C3:
	ld a,(ix+002h)		;77c3   ; salta la trampa
	add a,a			;77c6
	ld (0d690h),a		;77c7   ; la casilla de la trampa
	push de			;77ca
	ld hl,0d686h		;77cb   ; que trampa cae
	ld e,(ix+000h)		;77ce   ; que trampa
	ld d,000h		;77d1
	add hl,de			;77d3
	pop de			;77d4
	ld a,001h		;77d5
	ld (hl),a			;77d7   ; cayendo
	ld (de),a			;77d8
	ld hl,07423h		;77d9   ; De cada clase de trampa, la rutina que la suelta y la que la sigue
	ld a,(ix+000h)		;77dc   ; que trampa
	add a,a			;77df
	add a,a			;77e0   ; por 4
	push de			;77e1
	ld e,a			;77e2
	ld d,000h		;77e3
	add hl,de			;77e5
	ld e,(hl)			;77e6
	inc hl			;77e7
	ld d,(hl)			;77e8   ; una palabra, a DE
	ex de,hl			;77e9   ; la palabra que habia en la tabla
	pop de			;77ea
	jp (hl)			;77eb
L_77EC:
	ld a,(ix+000h)		;77ec   ; que trampa
	ld hl,07423h		;77ef   ; De cada clase de trampa, la rutina que la suelta y la que la sigue
	add a,a			;77f2
	add a,a			;77f3   ; por 4
	push de			;77f4
	ld e,a			;77f5
	ld d,000h		;77f6
	add hl,de			;77f8
	inc hl			;77f9
	inc hl			;77fa
	ld e,(hl)			;77fb
	inc hl			;77fc
	ld d,(hl)			;77fd   ; una palabra, a DE
	ex de,hl			;77fe   ; la palabra que habia en la tabla
	pop de			;77ff
	ld a,(ix+002h)		;7800   ; la columna
	add a,a			;7803
	ld (0d690h),a		;7804   ; la casilla de la trampa
	jp (hl)			;7807
tr_piedra:		; Suelta la piedra
	ld a,00dh		;7808
	call 0c633h		;780a   ; Orden 3
	ld iy,0d643h		;780d   ; la piedra de las trampas
	ld a,(0d254h)		;7811   ; la sala
	ld (iy+001h),a		;7814
	ld a,(0d690h)		;7817   ; la casilla de la trampa
	sub 004h		;781a
	ld (iy+002h),a		;781c   ; la casilla
	ld (iy+003h),000h		;781f   ; la altura
	jp L_7752		;7823   ; otra vuelta
tr_piedra_sigue:
	ld iy,0d643h		;7826   ; la piedra de las trampas
	ld a,(iy+002h)		;782a   ; la casilla
	and (iy+003h)		;782d   ; la altura
	cp 0ffh		;7830   ; 0xFF: el final o nada
	jp nz,L_7752		;7832   ; otra vuelta
L_7835:
	ld a,0ffh		;7835
	ld (de),a			;7837
	ld a,(ix+000h)		;7838   ; que trampa
	ld hl,0d686h		;783b   ; que trampa cae
	push de			;783e
	ld e,a			;783f
	ld d,000h		;7840
	add hl,de			;7842
	pop de			;7843
	ld (hl),000h		;7844
	jp L_7752		;7846   ; otra vuelta
tr_derrumbe:		; Suelta las cuatro, cada una a su altura
	ld a,018h		;7849
	call 0c633h		;784b   ; Orden 3
	ld iy,0d650h		;784e   ; las cuatro de los derrumbes
	ld a,(0d254h)		;7852   ; la sala
	ld (iy+001h),a		;7855
	ld (iy+00eh),a		;7858   ; la segunda
	ld (iy+01bh),a		;785b   ; la tercera
	ld (iy+028h),a		;785e   ; la cuarta
	ld a,(0d690h)		;7861   ; la casilla de la trampa
	sub 006h		;7864   ; seis casillas antes
	ld (iy+002h),a		;7866   ; la casilla
	add a,004h		;7869
	ld (iy+00fh),a		;786b   ; la casilla de la segunda
	add a,003h		;786e
	ld (iy+01ch),a		;7870   ; la casilla de la tercera
	add a,001h		;7873
	ld (iy+029h),a		;7875   ; la casilla de la cuarta
	ld (iy+003h),000h		;7878   ; la altura
	ld (iy+010h),004h		;787c   ; su altura
	ld (iy+01dh),010h		;7880   ; su altura
	ld (iy+02ah),018h		;7884   ; su altura
	jp L_7752		;7888   ; otra vuelta
tr_derrumbe_sigue:
	ld iy,0d650h		;788b   ; las cuatro de los derrumbes
	ld a,(iy+002h)		;788f   ; la casilla
	and (iy+003h)		;7892   ; la altura
	cp 0ffh		;7895   ; 0xFF: el final o nada
	jp nz,L_7752		;7897   ; otra vuelta
	ld a,(iy+00fh)		;789a   ; la casilla de la segunda
	and (iy+010h)		;789d   ; su altura
	cp 0ffh		;78a0   ; 0xFF: el final o nada
	jp nz,L_7752		;78a2   ; otra vuelta
	ld a,(iy+01ch)		;78a5   ; la casilla de la tercera
	and (iy+01dh)		;78a8   ; su altura
	cp 0ffh		;78ab   ; 0xFF: el final o nada
	jp nz,L_7752		;78ad   ; otra vuelta
	ld a,(iy+029h)		;78b0   ; la casilla de la cuarta
	and (iy+02ah)		;78b3   ; su altura
	cp 0ffh		;78b6   ; 0xFF: el final o nada
	jp z,L_7835		;78b8   ; otra vuelta
	jp L_7752		;78bb   ; otra vuelta
tr_derrumbe_2:		; Lo mismo, mas atras
	ld a,00dh		;78be
	call 0c633h		;78c0   ; Orden 3
	ld iy,0d650h		;78c3   ; las cuatro de los derrumbes
	ld a,(0d254h)		;78c7   ; la sala
	ld (iy+001h),a		;78ca
	ld (iy+00eh),a		;78cd   ; la segunda
	ld (iy+01bh),a		;78d0   ; la tercera
	ld (iy+028h),a		;78d3   ; la cuarta
	ld a,(0d690h)		;78d6   ; la casilla de la trampa
	sub 009h		;78d9   ; nueve casillas antes
	ld (iy+002h),a		;78db   ; la casilla
	add a,004h		;78de
	ld (iy+00fh),a		;78e0   ; la casilla de la segunda
	add a,003h		;78e3
	ld (iy+01ch),a		;78e5   ; la casilla de la tercera
	add a,001h		;78e8
	ld (iy+029h),a		;78ea   ; la casilla de la cuarta
	ld (iy+003h),000h		;78ed   ; la altura
	ld (iy+010h),004h		;78f1   ; su altura
	ld (iy+01dh),010h		;78f5   ; su altura
	ld (iy+02ah),018h		;78f9   ; su altura
	jp L_7752		;78fd
caen_piedras:		; Las piedras de las trampas caen un poco mas
	ld iy,0d643h		;7900   ; la piedra de las trampas
L_7904:
	ld a,(iy+000h)		;7904   ; su objeto
	and (iy+001h)		;7907
	cp 0ffh		;790a
	jr nz,L_7916		;790c
	ret			;790e
L_790F:
	ld de,0000dh		;790f
	add iy,de		;7912
	jr L_7904		;7914   ; otra vuelta
L_7916:
	ld a,(iy+002h)		;7916   ; la casilla
	and (iy+003h)		;7919   ; la altura
	cp 0ffh		;791c   ; 0xFF: el final o nada
	jr z,L_790F		;791e   ; otra vuelta
	ld a,(iy+000h)		;7920   ; su objeto
	sub 010h		;7923   ; siete bytes por objeto
	ld l,a			;7925
	ld h,000h		;7926
	ld e,l			;7928
	ld d,h			;7929
	add hl,hl			;792a
	add hl,hl			;792b
	add hl,hl			;792c   ; por 8
	or a			;792d
	sbc hl,de		;792e   ; menos uno: siete bytes por ficha
	ld de,(0d28bh)		;7930   ; los objetos: siete bytes cada uno
	add hl,de			;7934
	push hl			;7935
	pop ix		;7936   ; su ficha
	ld a,(iy+002h)		;7938   ; la casilla
	add a,(iy+004h)		;793b   ; lo que se mueve
	ld (iy+002h),a		;793e   ; la casilla
	ld (ix+003h),a		;7941   ; la casilla o el dueño
	ld a,(ix+005h)		;7944   ; el dibujo
	ld l,a			;7947
	ld h,000h		;7948
	ld de,0a190h		;794a   ; el alto de cada dibujo de objeto
	add hl,hl			;794d
	add hl,de			;794e
	ld a,(iy+003h)		;794f   ; la altura
	add a,(iy+005h)		;7952   ; lo que cae
	ld (iy+003h),a		;7955   ; la altura
	ld c,a			;7958
	ld a,073h		;7959
	sub c			;795b   ; la altura, desde abajo
	sub (hl)			;795c
	ld (ix+004h),a		;795d   ; la altura
	ld a,(ix+005h)		;7960   ; el dibujo
	inc a			;7963
	cp (iy+008h)		;7964   ; el ultimo dibujo
	jr nz,L_796C		;7967
	ld a,(iy+00ch)		;7969   ; choca con el suelo o se sale
L_796C:
	ld (ix+005h),a		;796c   ; el dibujo
	ld a,(iy+003h)		;796f   ; la altura
	bit 7,a		;7972
	jp nz,L_79A2		;7974   ; a: y si es de las que dejan cascotes, se quedan
	bit 7,(iy+005h)		;7977   ; lo que cae
	jr nz,L_798F		;797b
	add a,(iy+00ah)		;797d   ; lo alta que es
	ld e,a			;7980
	ld c,07ch		;7981
	ld a,(iy+006h)		;7983   ; 1: es de las que dejan cascotes
	or a			;7986
	jr z,L_798B		;7987
	ld c,070h		;7989
L_798B:
	ld a,e			;798b
	cp c			;798c
	jr nc,L_79A2		;798d   ; a: y si es de las que dejan cascotes, se quedan
L_798F:
	ld a,(0d266h)		;798f   ; la camara: la primera casilla que se ve
	ld c,a			;7992
	ld a,(iy+002h)		;7993   ; la casilla
	cp c			;7996
	jr c,L_79A2		;7997   ; a: y si es de las que dejan cascotes, se quedan
	ld b,a			;7999
	ld a,c			;799a
	add a,028h		;799b
	ld c,a			;799d
	ld a,b			;799e
	cp c			;799f
	jr c,L_79C7		;79a0   ; a: le cae encima
L_79A2:
	ld a,(iy+006h)		;79a2   ; y si es de las que dejan cascotes, se quedan
	or a			;79a5
	jr z,L_79BC		;79a6
	ld (ix+000h),004h		;79a8   ; la clase
	ld a,(0d254h)		;79ac   ; la sala
	ld (ix+002h),a		;79af   ; la sala
	ld a,(iy+002h)		;79b2   ; la casilla
	ld (ix+003h),a		;79b5   ; la casilla o el dueño
	ld (ix+004h),000h		;79b8   ; la altura
L_79BC:
	ld (iy+002h),0ffh		;79bc   ; la casilla
	ld (iy+003h),0ffh		;79c0   ; la altura
	jp L_790F		;79c4   ; otra vuelta
L_79C7:
	ld c,(ix+003h)		;79c7   ; le cae encima?
	ld a,(0d4c1h)		;79ca   ; la casilla del heroe
	cp c			;79cd
	jr c,L_7A16		;79ce   ; esta mas a la izquierda
	ld b,a			;79d0
	ld a,c			;79d1
	add a,(iy+009h)		;79d2   ; lo ancha que es
	cp b			;79d5
	jr c,L_7A16		;79d6   ; o mas a la derecha
	ld a,073h		;79d8
	sub (ix+004h)		;79da   ; la altura
	ld c,a			;79dd
	ld a,(0d4c2h)		;79de   ; su linea
	cp c			;79e1
	jr nc,L_7A16		;79e2   ; o ya paso por el
	ld hl,0d47bh		;79e4   ; bit 5, hay pelea; bit 6, golpe recibido; bit 7, le ha dado una piedra
	bit 7,(hl)		;79e7   ; el golpe, contado una vez
	jr nz,L_7A05		;79e9
	set 7,(hl)		;79eb   ; la piedra ya le dio: si
	ld a,(0d4c2h)		;79ed   ; su linea
	ld c,a			;79f0
	ld a,063h		;79f1   ; la marca del golpe, en la cabeza
	sub c			;79f3
	ld hl,(0d28bh)		;79f4   ; los objetos: siete bytes cada uno
	ld de,002f1h		;79f7   ; objeto 0x6B: la altura
	add hl,de			;79fa
	ld (hl),a			;79fb
	xor a			;79fc   ; a cero
	ld (0d47ch),a		;79fd   ; bit 7: la marca del golpe; el resto, su cuenta
	ld a,(0d4c1h)		;7a00   ; la casilla del heroe
	dec hl			;7a03
	ld (hl),a			;7a04
L_7A05:
	call 0587bh		;7a05   ; El heroe recibe un golpe
	ld a,00ah		;7a08
	ld (0d4bbh),a		;7a0a   ; lo que quita como poco
	ld a,(iy+007h)		;7a0d   ; lo que quita
	call 058d6h		;7a10   ; Quita al que va delante 0xD4BB decimas mas una tirada de A, y una decima parte a los de de
	jp L_79A2		;7a13   ; a: y si es de las que dejan cascotes, se quedan
L_7A16:
	ld a,(0d266h)		;7a16   ; la camara: la primera casilla que se ve
	ld c,a			;7a19
	ld a,(ix+003h)		;7a1a   ; la casilla o el dueño
	sub c			;7a1d
	ld d,a			;7a1e
	ld a,073h		;7a1f
	sub (ix+004h)		;7a21   ; la altura
	ld e,a			;7a24
	ld a,(ix+005h)		;7a25   ; el dibujo
	and 07fh		;7a28
	ld hl,04038h		;7a2a   ; la lista de dibujos
	call 0cac2h		;7a2d   ; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
	jp L_790F		;7a30   ; otra vuelta
choca_proyectiles:		; Lo que da cada proyectil: a los monstruos los del heroe, y al heroe los demas
	ld hl,(0d28bh)		;7a33   ; los objetos: siete bytes cada uno
	ld de,00292h		;7a36   ; objeto 0x5E: la clase
	add hl,de			;7a39
	ld a,063h		;7a3a
	ld (0d58bh),a		;7a3c   ; que objeto se mira
	push hl			;7a3f
L_7A40:
	pop hl			;7a40
	ld de,00007h		;7a41
	add hl,de			;7a44
	ld a,(0d58bh)		;7a45   ; que objeto se mira
	inc a			;7a48
	ld (0d58bh),a		;7a49   ; que objeto se mira
	cp 088h		;7a4c
	ret nc			;7a4e
	push hl			;7a4f
	ld a,(hl)			;7a50
	bit 7,a		;7a51
	jr z,L_7A40		;7a53   ; otra vuelta
	and 007h		;7a55
	cp 002h		;7a57
	jr z,L_7A5F		;7a59
	cp 005h		;7a5b
	jr nz,L_7A40		;7a5d   ; otra vuelta
L_7A5F:
	ld a,(0d58bh)		;7a5f   ; que objeto se mira
	cp 07dh		;7a62
	jr z,L_7A40		;7a64   ; otra vuelta
	cp 07eh		;7a66
	jr z,L_7A40		;7a68   ; otra vuelta
	ld de,0d58ch		;7a6a   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	ld bc,00007h		;7a6d   ; 7 bytes
	ldir		;7a70
	ld ix,(0d287h)		;7a72   ; los once que se mueven: cinco bytes cada uno
	ld de,0fffbh		;7a76   ; sitio 0x3332: la distancia
	add ix,de		;7a79   ; los once monstruos en marcha
	xor a			;7a7b   ; a cero
	ld (0d576h),a		;7a7c   ; su clase
L_7A7F:
	ld a,(0d576h)		;7a7f   ; su clase
	inc a			;7a82
	ld (0d576h),a		;7a83   ; su clase
	ld de,00005h		;7a86
	add ix,de		;7a89
	cp 00ch		;7a8b   ; los once
	jp nc,cp_al_heroe		;7a8d   ; Y al heroe
	ld l,(ix+003h)		;7a90
	ld h,(ix+004h)		;7a93
	ld a,l			;7a96
	and h			;7a97   ; sitio libre
	cp 0ffh		;7a98   ; 0xFF: el final o nada
	jr z,L_7A7F		;7a9a   ; otra vuelta
	push hl			;7a9c
	pop iy		;7a9d   ; su ficha
	ld a,(iy+002h)		;7a9f   ; el estado
	and 080h		;7aa2   ; en marcha?
	jr z,L_7A7F		;7aa4   ; otra vuelta
	ld a,(0d58bh)		;7aa6   ; que objeto se mira
	cp 066h		;7aa9   ; el objeto 0x61, una flecha, contado desde 5?
	jr nz,L_7AB8		;7aab   ; el objeto 0x61, una flecha, contado desde 5: no
	ld a,(0d576h)		;7aad   ; su clase
	cp 004h		;7ab0   ; Wraith?
	jr z,L_7A7F		;7ab2   ; Wraith: si
	cp 005h		;7ab4   ; Spectral minion?
	jr z,L_7A7F		;7ab6   ; Spectral minion: si
L_7AB8:
	ld a,(iy+001h)		;7ab8   ; la primera de las dos flechas no hace nada a un Wraith ni a un Spectral minion; la segunda, si
	add a,002h		;7abb
	ld (0d580h),a		;7abd   ; la casilla del golpe
	ld a,(0d576h)		;7ac0   ; su clase
	ld e,a			;7ac3
	ld d,000h		;7ac4
	ld hl,0a4a3h		;7ac6   ; el golpe mas alto que le da a cada clase
	add hl,de			;7ac9
	ld a,(hl)			;7aca   ; el dato de esa tabla
	ld (0d581h),a		;7acb   ; su altura
	ld a,(0d58ch)		;7ace   ; la clase; bit 6, a la izquierda; bit 7, a la vista
	and 040h		;7ad1   ; a la izquierda
	ld a,000h		;7ad3
	jp z,L_7AE4		;7ad5
	ld a,(0d591h)		;7ad8   ; su dibujo
	ld e,a			;7adb
	ld d,000h		;7adc
	ld hl,0a18fh		;7ade   ; De cada dibujo de objeto
	add hl,de			;7ae1
	add hl,de			;7ae2
	ld a,(hl)			;7ae3   ; el dato de esa tabla
L_7AE4:
	ld e,a			;7ae4
	ld a,(0d58fh)		;7ae5   ; su casilla o su dueño
	add a,e			;7ae8
	ld hl,0d580h		;7ae9   ; la casilla del golpe
	cp (hl)			;7aec
	jr z,L_7AF4		;7aed
	dec a			;7aef
	cp (hl)			;7af0
	jp nz,L_7A7F		;7af1   ; otra vuelta
L_7AF4:
	ld (0d580h),a		;7af4   ; la casilla del golpe
	ld a,(0d590h)		;7af7   ; su altura
	ld c,a			;7afa
	ld a,073h		;7afb
	sub c			;7afd
	ld hl,0d581h		;7afe   ; su altura
	cp (hl)			;7b01
	jp c,L_7A7F		;7b02   ; otra vuelta
	ld a,(0d576h)		;7b05   ; Khisanth solo hace caso del baculo azul
	cp 00bh		;7b08   ; Khisanth?
	jr nz,L_7B14		;7b0a   ; Khisanth: no
	ld a,(0d58bh)		;7b0c   ; que objeto se mira
	cp 064h		;7b0f   ; el baculo azul, contado desde 5?
	jp nz,L_7A7F		;7b11   ; el baculo azul, contado desde 5: no
L_7B14:
	ld hl,07c75h		;7b14   ; segun el proyectil
L_7B17:
	ld a,(hl)			;7b17   ; el dato de esa tabla
	inc hl			;7b18
	cp 0ffh		;7b19   ; 0xFF: el final o nada
	jr z,L_7B40		;7b1b
	sub 00bh		;7b1d
	ld e,a			;7b1f
	ld a,(0d58bh)		;7b20   ; que objeto se mira
	cp e			;7b23
	jr z,L_7B2A		;7b24
	inc hl			;7b26
	inc hl			;7b27
	jr L_7B17		;7b28   ; otra vuelta
L_7B2A:
	ld e,(hl)			;7b2a
	inc hl			;7b2b
	ld d,(hl)			;7b2c   ; una palabra, a DE
	ld (0d4aeh),de		;7b2d   ; a donde se salta al dar
	call ficha_proyectil		;7b31   ; HL = donde cae el proyectil
	ld a,(hl)			;7b34
	cp 0ffh		;7b35   ; 0xFF: el final o nada
	jp z,L_7A7F		;7b37   ; otra vuelta
	ld (hl),0ffh		;7b3a
	ld hl,(0d4aeh)		;7b3c   ; a donde se salta al dar
	jp (hl)			;7b3f
L_7B40:
	ld a,(0d58bh)		;7b40   ; que objeto se mira
	cp 064h		;7b43   ; el baculo azul, contado desde 5?
	jr z,L_7B5E		;7b45   ; el baculo azul, contado desde 5: si
	cp 065h		;7b47
	jr z,cp_quita		;7b49   ; Le quita vida
	cp 066h		;7b4b   ; el objeto 0x61, una flecha, contado desde 5?
	jr z,cp_quita		;7b4d   ; Le quita vida
	cp 067h		;7b4f   ; el hacha de Flint?
	jr z,cp_quita		;7b51   ; Le quita vida
	cp 06bh		;7b53
	jr z,cp_quita		;7b55   ; Le quita vida
	cp 06ch		;7b57
	jr z,cp_quita		;7b59   ; Le quita vida
	jp L_7A7F		;7b5b   ; otra vuelta
L_7B5E:
	ld a,001h		;7b5e   ; Khisanth ha muerto
	ld (0d586h),a		;7b60   ; 1: Khisanth ha muerto
cp_quita:		; Le quita vida
	call ficha_proyectil		;7b63   ; HL = donde cae el proyectil
	ld a,(hl)			;7b66
	cp 0ffh		;7b67   ; 0xFF: el final o nada
	jp z,L_7A7F		;7b69   ; otra vuelta
	ld (hl),0ffh		;7b6c
cp_hiere:		; El proyectil le quita vida al azar, hasta lo de su clase
	ld a,(iy+000h)		;7b6e   ; la vida
	or a			;7b71
	jr z,L_7BBA		;7b72
	ld a,(0d47ch)		;7b74   ; bit 7: la marca del golpe; el resto, su cuenta
	and 080h		;7b77   ; hay marca?
	jr nz,L_7B95		;7b79   ; hay marca: si
	ld a,080h		;7b7b
	ld (0d47ch),a		;7b7d   ; bit 7: la marca del golpe; el resto, su cuenta
	ld de,002efh		;7b80   ; la marca del golpe
	ld hl,(0d28bh)		;7b83   ; los objetos: siete bytes cada uno
	add hl,de			;7b86
	ld a,(0d254h)		;7b87   ; la sala
	ld (hl),a			;7b8a
	inc hl			;7b8b
	ld a,(0d580h)		;7b8c   ; la casilla del golpe
	ld (hl),a			;7b8f
	inc hl			;7b90
	ld a,(0d590h)		;7b91   ; su altura
	ld (hl),a			;7b94
L_7B95:
	ld a,(iy+002h)		;7b95   ; el estado
	or 040h		;7b98
	ld (iy+002h),a		;7b9a   ; el estado
	ld d,003h		;7b9d
	ld a,(0d6ach)		;7b9f   ; columna, en bytes
	call 0564eh		;7ba2   ; Un numero al azar de 0 a A - 1
	ld e,a			;7ba5
	ld a,(iy+000h)		;7ba6   ; la vida
	sub e			;7ba9
	jr nc,L_7BAE		;7baa
	xor a			;7bac
	ld d,a			;7bad
L_7BAE:
	ld (iy+000h),a		;7bae   ; la vida
	ld a,(ix+000h)		;7bb1
	and 0e0h		;7bb4
	or d			;7bb6
	ld (ix+000h),a		;7bb7
L_7BBA:
	pop de			;7bba
	ret			;7bbb
cp_duerme:		; Sleep: 2
	ld c,002h		;7bbc
	jr L_7BC6		;7bbe
cp_ata:		; Web: 1
	ld c,001h		;7bc0
	jr L_7BC6		;7bc2
cp_hechiza:		; Charm y Hold person: 6
	ld c,006h		;7bc4
L_7BC6:
	ld a,(iy+002h)		;7bc6   ; el estado
	and 0f8h		;7bc9
	or c			;7bcb
	ld (iy+002h),a		;7bcc   ; el estado
	ld a,(0d576h)		;7bcf   ; su clase
	ld e,a			;7bd2
	ld d,000h		;7bd3
	ld hl,0a4afh		;7bd5   ; lo que dura, segun la clase del monstruo; 0 es 256 pasos
	add hl,de			;7bd8
	ld a,(hl)			;7bd9   ; el dato de esa tabla
	ld (iy+003h),a		;7bda   ; la cuenta
	xor a			;7bdd
	ld (ix+002h),a		;7bde
	pop de			;7be1
	ret			;7be2
ficha_proyectil:		; HL = donde cae el proyectil; 0xD6AC = lo que quita
	ld a,(0d58bh)		;7be3   ; que objeto se mira
	sub 064h		;7be6
	add a,a			;7be8   ; dos bytes por entrada
	ld e,a			;7be9
	ld d,000h		;7bea
	ld hl,0d5e7h		;7bec   ; lo que quita cada proyectil
	add hl,de			;7bef
	ld a,(hl)			;7bf0   ; el dato de esa tabla
	ld (0d6ach),a		;7bf1   ; columna, en bytes
	ld hl,0d5a0h		;7bf4   ; la casilla donde cae
	add hl,de			;7bf7
	ret			;7bf8
cp_al_heroe:		; Y al heroe
	ld a,(0d4c1h)		;7bf9   ; la casilla del heroe
	add a,002h		;7bfc
	ld e,a			;7bfe
	ld a,(0d58fh)		;7bff   ; su casilla o su dueño
	cp e			;7c02
	jr z,L_7C0A		;7c03
	inc e			;7c05
	cp e			;7c06
	jp nz,L_7A40		;7c07
L_7C0A:
	ld a,(0d474h)		;7c0a   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	cp 007h		;7c0d   ; agachado?
	ld e,057h		;7c0f
	jr z,L_7C1E		;7c11   ; agachado: no
	ld a,(0d37ch)		;7c13   ; el heroe que va delante, y detras los demas
	ld e,a			;7c16
	ld d,000h		;7c17
	ld hl,0a487h		;7c19   ; A que altura se le da a cada heroe
	add hl,de			;7c1c
	ld e,(hl)			;7c1d
L_7C1E:
	ld a,(0d591h)		;7c1e   ; agachado se libra de los altos
	ld c,a			;7c21
	ld b,000h		;7c22
	ld hl,0a190h		;7c24   ; el alto de cada dibujo de objeto
	add hl,bc			;7c27
	add hl,bc			;7c28
	ld a,073h		;7c29
	sub (hl)			;7c2b   ; lo que mide
	ld hl,0d590h		;7c2c   ; su altura
	sub (hl)			;7c2f
	cp e			;7c30   ; pasa por encima
	jp c,L_7A40		;7c31
	ld a,(0d37ch)		;7c34   ; el heroe que va delante, y detras los demas
	cp 001h		;7c37   ; un golpe en el aire, encima de una sima, y cae
	jr z,L_7C53		;7c39   ; Sturm: si
	ld a,(0d4c1h)		;7c3b   ; la casilla del heroe
	call 05679h		;7c3e   ; A = 1 si la casilla A cae en una sima
	or a			;7c41
	jr z,L_7C53		;7c42   ; no hay sima debajo
	ld a,004h		;7c44   ; cae
	ld (0d474h),a		;7c46   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld a,(0d475h)		;7c49   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	or 040h		;7c4c
	ld (0d475h),a		;7c4e   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	pop de			;7c51
	ret			;7c52
L_7C53:
	call ficha_proyectil		;7c53   ; HL = donde cae el proyectil
	ld (hl),0ffh		;7c56
	ld a,(0d47ch)		;7c58   ; bit 7: la marca del golpe; el resto, su cuenta
	and 080h		;7c5b   ; hay marca?
	jp nz,L_7C65		;7c5d   ; hay marca: si
	ld a,080h		;7c60
	ld (0d47ch),a		;7c62   ; bit 7: la marca del golpe; el resto, su cuenta
L_7C65:
	call 0587bh		;7c65   ; El heroe recibe un golpe
	ld a,014h		;7c68   ; 20 decimas mas una tirada de 100
	ld (0d4bbh),a		;7c6a   ; lo que quita como poco
	ld a,064h		;7c6d
	call 058d6h		;7c6f   ; Quita al que va delante 0xD4BB decimas mas una tirada de A, y una decima parte a los de de
	jp L_7A40		;7c72

; ----------------------------------------------------------------------
; DATOS tabla_impactos: De cada proyectil (mas 11), la rutina de cuando da;
;   0xFF, el final
;   0x7c75..0x7caf  (58 bytes)
DATA_tabla_impactos:
	defb 078h,06eh,07bh	; 7c75
	defb 079h,06eh,07bh	; 7c78
	defb 07ch,06eh,07bh	; 7c7b
	defb 07dh,06eh,07bh	; 7c7e
	defb 07eh,06eh,07bh	; 7c81
	defb 07fh,06eh,07bh	; 7c84
	defb 082h,06eh,07bh	; 7c87
	defb 083h,06eh,07bh	; 7c8a
	defb 084h,0c4h,07bh	; 7c8d
	defb 085h,0c4h,07bh	; 7c90
	defb 086h,0bch,07bh	; 7c93
	defb 087h,0bch,07bh	; 7c96
	defb 08ah,0c0h,07bh	; 7c99
	defb 08bh,0c0h,07bh	; 7c9c
	defb 08ch,06eh,07bh	; 7c9f
	defb 08dh,06eh,07bh	; 7ca2
	defb 08eh,06eh,07bh	; 7ca5
	defb 08fh,06eh,07bh	; 7ca8
	defb 090h,06eh,07bh	; 7cab
	defb 0ffh	; 7cae

; ======================================================================
; CODIGO 0x7caf..0x7f1d  (622 bytes)
; ======================================================================


aliento:		; El aliento de Khisanth: cuatro dibujos, y quita 255 decimas mas otras tantas
	ld a,(0d582h)		;7caf   ; el aliento del dragon
	bit 7,a		;7cb2
	ret z			;7cb4   ; no
	ld ix,(0d28bh)		;7cb5   ; los objetos: siete bytes cada uno
	ld de,003e9h		;7cb9   ; objeto 0x8F: la clase
	add ix,de		;7cbc
	and 07fh		;7cbe   ; que dibujo
	jr nz,L_7D0F		;7cc0   ; a: con el aliento desviado no quita nada
	ld a,00ch		;7cc2
	call 0c633h		;7cc4   ; Orden 3
	ld hl,(0d287h)		;7cc7   ; los once que se mueven: cinco bytes cada uno
	ld de,00035h		;7cca   ; sitio 0x0A: su ficha
	add hl,de			;7ccd
	ld e,(hl)			;7cce   ; donde esta Khisanth
	inc hl			;7ccf
	ld d,(hl)			;7cd0   ; una palabra, a DE
	ex de,hl			;7cd1   ; la palabra que habia en la tabla
	inc hl			;7cd2
	ld a,(hl)			;7cd3
	inc a			;7cd4   ; una casilla por delante
	ld (ix+000h),0c6h		;7cd5   ; la clase
	ld (ix+002h),028h		;7cd9   ; la sala
	ld (ix+003h),a		;7cdd   ; la casilla o el dueño
	ld (ix+004h),016h		;7ce0   ; la altura
	ld (ix+005h),0fah		;7ce4   ; el dibujo
L_7CE8:
	ld hl,0d582h		;7ce8   ; el aliento del dragon
	inc (hl)			;7ceb   ; uno mas
	ld a,(ix+005h)		;7cec   ; el dibujo
	ld b,a			;7cef
	ld l,a			;7cf0
	ld h,000h		;7cf1
	ld de,0a190h		;7cf3   ; el alto de cada dibujo de objeto
	add hl,hl			;7cf6
	add hl,de			;7cf7
	ld a,073h		;7cf8
	sub (ix+004h)		;7cfa   ; la altura
	sub (hl)			;7cfd
	ld e,a			;7cfe
	ld a,(0d266h)		;7cff   ; la camara: la primera casilla que se ve
	ld c,a			;7d02
	ld a,(ix+003h)		;7d03   ; la casilla o el dueño
	sub c			;7d06
	ld d,a			;7d07
	ld a,b			;7d08
	ld hl,04038h		;7d09   ; la lista de dibujos
	jp 0cac2h		;7d0c   ; Mete en la lista el dibujo A de la lista HL, en la columna D y linea E
L_7D0F:
	ld a,(0d584h)		;7d0f   ; con el aliento desviado no quita nada
	or a			;7d12   ; sin escudo?
	jr nz,L_7D22		;7d13   ; sin escudo: no
	call 0587bh		;7d15   ; El heroe recibe un golpe
	ld a,0ffh		;7d18
	ld (0d4bbh),a		;7d1a   ; lo que quita como poco
	ld a,0ffh		;7d1d
	call 058d6h		;7d1f   ; Quita al que va delante 0xD4BB decimas mas una tirada de A, y una decima parte a los de de
L_7D22:
	ld a,(0d582h)		;7d22   ; el aliento del dragon
	and 07fh		;7d25   ; que dibujo
	cp 001h		;7d27   ; el segundo?
	jr nz,L_7D34		;7d29   ; el segundo: no
	ld (ix+004h),000h		;7d2b   ; la altura
	inc (ix+005h)		;7d2f   ; el dibujo
	jr L_7CE8		;7d32   ; otra vuelta
L_7D34:
	cp 002h		;7d34   ; el tercero?
	jr nz,L_7D45		;7d36   ; el tercero: no
	ld a,(ix+003h)		;7d38   ; la casilla o el dueño
	sub 004h		;7d3b
	ld (ix+003h),a		;7d3d   ; la casilla o el dueño
	inc (ix+005h)		;7d40   ; el dibujo
	jr L_7CE8		;7d43   ; otra vuelta
L_7D45:
	cp 003h		;7d45
	jr nz,L_7D56		;7d47
	ld a,(ix+003h)		;7d49   ; la casilla o el dueño
	sub 002h		;7d4c
	ld (ix+003h),a		;7d4e   ; la casilla o el dueño
	inc (ix+005h)		;7d51   ; el dibujo
	jr L_7CE8		;7d54   ; otra vuelta
L_7D56:
	xor a			;7d56   ; a cero
	ld (0d582h),a		;7d57   ; el aliento del dragon
	ld (ix+003h),0f0h		;7d5a   ; la casilla o el dueño
	ld (ix+002h),0ffh		;7d5e   ; la sala
	ret			;7d62
muertos_y_dibujos:		; Revisa los muertos y busca los dibujos del que va delante
	call revisa_muertos		;7d63   ; Redondea la vida a puntos enteros, y el que se queda a cero muere
	jp 0c4f4h		;7d66   ; La lista de dibujos del que va delante, y a que altura van sus pies
revisa_muertos:		; Redondea la vida a puntos enteros, y el que se queda a cero muere
	ld iy,0d37ch		;7d69   ; el heroe que va delante, y detras los demas
	ld b,008h		;7d6d   ; 8 veces
L_7D6F:
	push bc			;7d6f
	ld l,(iy+000h)		;7d70
	ld h,000h		;7d73
	add hl,hl			;7d75
	ld e,l			;7d76
	ld d,h			;7d77
	add hl,hl			;7d78
	add hl,hl			;7d79
	add hl,hl			;7d7a
	add hl,hl			;7d7b   ; por 16
	or a			;7d7c
	sbc hl,de		;7d7d   ; menos dos: 30 bytes por ficha
	ex de,hl			;7d7f   ; 30 bytes por heroe
	ld ix,0d384h		;7d80   ; las fichas de los heroes: 30 bytes cada una
	add ix,de		;7d84
	ld l,(ix+018h)		;7d86   ; los puntos de golpe
	ld h,(ix+019h)		;7d89   ; y su parte alta
	ld de,0000ah		;7d8c   ; fuera las decimas
	call 05548h		;7d8f   ; HL / DE
	add hl,hl			;7d92   ; por diez
	ld e,l			;7d93
	ld d,h			;7d94
	add hl,hl			;7d95
	add hl,hl			;7d96   ; por 4
	add hl,de			;7d97
	ld (ix+018h),l		;7d98   ; los puntos de golpe
	ld (ix+019h),h		;7d9b   ; y su parte alta
	ld a,l			;7d9e   ; es cero?
	or h			;7d9f   ; sigue vivo?
	jr nz,L_7DCF		;7da0
	push ix		;7da2   ; sobre una sima?
	call 05ea9h		;7da4   ; Si la casilla del heroe es una sima, empieza a caer
	pop ix		;7da7
	ld a,(iy+000h)		;7da9
	ld (0d4b6h),a		;7dac   ; el que acaba de morir
	ld hl,0d36ch		;7daf   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ld e,a			;7db2
	ld d,000h		;7db3
	add hl,de			;7db5   ; muerto, y se le puede resucitar
	ld a,(hl)			;7db6
	cp 0ffh		;7db7   ; 0xFF: el final o nada
	jr z,L_7DCF		;7db9
	cp 080h		;7dbb   ; ya lo estaba
	jr z,L_7DCF		;7dbd
	ld (hl),080h		;7dbf   ; 0x80: muerto en esta sala
	ld a,(0d474h)		;7dc1   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	cp 004h		;7dc4   ; cayendo, perdido
	jr nz,L_7DCC		;7dc6   ; cae: no
	ld (hl),0ffh		;7dc8
	jr L_7DCF		;7dca
L_7DCC:
	call deja_sus_cosas		;7dcc   ; El muerto se queda en la sala, con lo que llevaba
L_7DCF:
	inc iy		;7dcf
	pop bc			;7dd1
	djnz L_7D6F		;7dd2   ; los vivos delante, luego los muertos y al final los perdidos
	ld de,0d374h		;7dd4   ; el orden nuevo
	ld c,000h		;7dd7   ; los que estan como 0x00
	call junta_los		;7dd9   ; Apunta en el orden nuevo a los que estan como C
	ld c,080h		;7ddc   ; los que estan como 0x80
	call junta_los		;7dde   ; Apunta en el orden nuevo a los que estan como C
	ld c,0ffh		;7de1   ; los que estan como 0xFF
	call junta_los		;7de3   ; Apunta en el orden nuevo a los que estan como C
	ld de,0d37ch		;7de6   ; el heroe que va delante, y detras los demas
	ld hl,0d374h		;7de9   ; el orden nuevo
	ld bc,00008h		;7dec   ; 8 bytes
	ldir		;7def
	call 05b1fh		;7df1   ; Pinta los ocho retratos y sus barras
	call queda_alguien		;7df4   ; Z si queda alguien vivo
	jr z,L_7DFA		;7df7   ; a: va Goldmoon delante y le quedan menos de 3,8 puntos
	ret			;7df9
L_7DFA:
	ld a,(0d37ch)		;7dfa   ; va Goldmoon delante y le quedan menos de 3,8 puntos?
	or a			;7dfd   ; Goldmoon?
	ret nz			;7dfe   ; Goldmoon: no
	ld hl,(0d39ch)		;7dff   ; los puntos de golpe del primero, en decimas
	ld a,h			;7e02   ; es cero?
	or l			;7e03
	ret z			;7e04
	ld a,h			;7e05
	or a			;7e06
	ret nz			;7e07
	ld a,l			;7e08
	cp 026h		;7e09
	ret nc			;7e0b
	ld a,(0d372h)		;7e0c   ; como esta Riverwind
	or a			;7e0f   ; vivo?
	ret nz			;7e10   ; vivo: no
	ld hl,0d37ch		;7e11   ; el heroe que va delante, y detras los demas
L_7E14:
	ld a,(hl)			;7e14   ; y Riverwind esta bien: se pone en su sitio
	cp 006h		;7e15
	jr z,L_7E1C		;7e17
	inc hl			;7e19
	jr L_7E14		;7e1a   ; a: y Riverwind esta bien: se pone en su sitio
L_7E1C:
	ld (hl),000h		;7e1c
	ld a,006h		;7e1e   ; Riverwind
	ld (0d37ch),a		;7e20   ; el heroe que va delante, y detras los demas
	call 056c4h		;7e23   ; Abre el pergamino en la pagina que se ve
	ld hl,0a9b6h		;7e26   ; «Riverwind pasa delante / para proteger a Goldmoon»
	call 0c8c2h		;7e29   ; Escribe el texto cuyo numero hay en
	call 05a4ah		;7e2c   ; Espera el disparo o ESC
	call 05745h		;7e2f   ; Quita el pergamino y vuelve a pintar la sala
	call 05b1fh		;7e32   ; Pinta los ocho retratos y sus barras
	ret			;7e35
deja_sus_cosas:		; El muerto se queda en la sala, con lo que llevaba
	ld a,(0d4b6h)		;7e36   ; el que acaba de morir
	or a			;7e39   ; Goldmoon?
	jr nz,L_7E4D		;7e3a   ; Goldmoon: no
	ld a,001h		;7e3c   ; sin Goldmoon no hay `Raise dead` ni otros cuatro conjuros
	ld (0d543h),a		;7e3e   ; quita del menu un conjuro, sin Goldmoon
	ld (0d54fh),a		;7e41   ; quita otro
	ld (0d555h),a		;7e44   ; quita otro
	ld (0d55bh),a		;7e47   ; quita otro
	ld (0d567h),a		;7e4a   ; quita otro
L_7E4D:
	ld ix,(0d28bh)		;7e4d   ; los objetos: siete bytes cada uno
	ld de,00245h		;7e51   ; objeto 0x53: la clase
	add ix,de		;7e54   ; los cuerpos: del 0x53 al 0x5A
	ld a,(0d4b6h)		;7e56   ; el que acaba de morir
	add a,053h		;7e59
	ld (0d58bh),a		;7e5b   ; que objeto se mira
	sub 053h		;7e5e
	ld e,a			;7e60
	add a,a			;7e61
	add a,a			;7e62
	add a,a			;7e63   ; por 8
	sub e			;7e64
	ld e,a			;7e65
	ld d,000h		;7e66
	add ix,de		;7e68
	ld a,(0d254h)		;7e6a   ; la sala
	ld (ix+002h),a		;7e6d   ; la sala
	ld a,(0d4c1h)		;7e70   ; la casilla del heroe
	ld (ix+003h),a		;7e73   ; la casilla o el dueño
	ld ix,(0d28bh)		;7e76   ; los objetos: siete bytes cada uno
	xor a			;7e7a   ; el baculo de Magius
	ld (0d58bh),a		;7e7b   ; que objeto se mira
L_7E7E:
	ld a,(ix+000h)		;7e7e   ; la clase
	cp 0ffh		;7e81
	jr nz,L_7E91		;7e83
	ret			;7e85
L_7E86:
	ld de,00007h		;7e86
	add ix,de		;7e89
	ld hl,0d58bh		;7e8b   ; que objeto se mira
	inc (hl)			;7e8e   ; uno mas
	jr L_7E7E		;7e8f   ; otra vuelta
L_7E91:
	ld a,(ix+002h)		;7e91   ; la sala
	or a			;7e94
	jr nz,L_7E86		;7e95   ; otra vuelta
	ld a,(0d4b6h)		;7e97   ; el que acaba de morir
	cp (ix+003h)		;7e9a   ; la casilla o el dueño
	jr nz,L_7E86		;7e9d   ; otra vuelta
	ld a,(0d58bh)		;7e9f   ; que objeto se mira
	or a			;7ea2   ; el baculo de Magius?
	jr nz,L_7EAC		;7ea3   ; el baculo de Magius: no
	ld a,(0d4b6h)		;7ea5   ; el que acaba de morir
	cp 003h		;7ea8   ; Raistlin?
	jr z,L_7E86		;7eaa   ; Raistlin: si
L_7EAC:
	ld a,(0d254h)		;7eac   ; la sala
	ld (ix+002h),a		;7eaf   ; la sala
	call 05ac3h		;7eb2   ; Si lo que se va era lo que llevaba puesto, se queda sin nada
	ld a,(0d4c1h)		;7eb5   ; la casilla del heroe
	ld (ix+003h),a		;7eb8   ; la casilla o el dueño
	ld (ix+004h),000h		;7ebb   ; la altura
	ld a,(0d58bh)		;7ebf   ; que objeto se mira
	cp 05fh		;7ec2   ; el baculo azul?
	jr nz,L_7E86		;7ec4   ; el baculo azul: no
	call 08ee8h		;7ec6   ; Nadie mas tiene el baculo para lanzarlo
	jr L_7E86		;7ec9   ; otra vuelta
queda_alguien:		; Z si queda alguien vivo
	ld hl,0d36ch		;7ecb   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ld b,008h		;7ece   ; 8 veces
L_7ED0:
	ld a,(hl)			;7ed0
	or a			;7ed1
	ret z			;7ed2
	inc hl			;7ed3
	djnz L_7ED0		;7ed4   ; otra vuelta
	ld a,001h		;7ed6
	or a			;7ed8
	ret			;7ed9
junta_los:		; Apunta en el orden nuevo a los que estan como C
	ld hl,0d37ch		;7eda   ; el heroe que va delante, y detras los demas
	ld b,008h		;7edd   ; 8 veces
L_7EDF:
	ld a,(hl)			;7edf
	exx			;7ee0
	ld hl,0d36ch		;7ee1   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ld e,a			;7ee4
	ld d,000h		;7ee5
	add hl,de			;7ee7
	ld a,(hl)			;7ee8
	exx			;7ee9
	cp c			;7eea
	jr nz,L_7EF0		;7eeb
	ld a,(hl)			;7eed
	ld (de),a			;7eee
	inc de			;7eef
L_7EF0:
	inc hl			;7ef0
	djnz L_7EDF		;7ef1   ; otra vuelta
	ret			;7ef3
pinta_desvio:		; El escudo de `Deflect dragon breath`, que parpadea delante del heroe
	ld bc,0d584h		;7ef4
	ld a,(bc)			;7ef7
	or a			;7ef8
	ret z			;7ef9
	ld hl,(0d28bh)		;7efa   ; los objetos: siete bytes cada uno
	ld de,003e2h		;7efd   ; objeto 0x8E: la clase
	add hl,de			;7f00
	dec a			;7f01
	ld (bc),a			;7f02
	jr nz,L_7F0D		;7f03
	inc hl			;7f05
	inc hl			;7f06
	ld (hl),07fh		;7f07
	inc hl			;7f09
	ld (hl),0f0h		;7f0a
	ret			;7f0c
L_7F0D:
	ld a,(hl)			;7f0d
	xor 040h		;7f0e
	ld (hl),a			;7f10
	inc hl			;7f11
	inc hl			;7f12
	ld a,(0d254h)		;7f13   ; la sala
	ld (hl),a			;7f16
	inc hl			;7f17
	ld a,(0d4c1h)		;7f18   ; la casilla del heroe
	ld (hl),a			;7f1b
	ret			;7f1c

; ----------------------------------------------------------------------
; DATOS tabla_menu: Las once rutinas del menu, por el orden de sus letras: H M
;   C U T G D S R P E
;   0x7f1d..0x7f33  (22 bytes)
DATA_tabla_menu:
	defw 081b7h,08449h,08833h,08bdfh,08f5dh,09160h,0943bh,0969eh,096d2h,09606h,080beh	; 7f1d

; ======================================================================
; CODIGO 0x7f33..0x7f7b  (72 bytes)
; ======================================================================


escribe_lineas:		; Escribe B textos seguidos desde HL
	xor a			;7f33   ; negro
	ld (0d6b2h),a		;7f34   ; el color del texto
	ld (0d6a4h),hl		;7f37   ; la lista del menu
L_7F3A:
	push bc			;7f3a
	call 0c8c2h		;7f3b   ; Escribe el texto cuyo numero hay en
	pop bc			;7f3e
	djnz L_7F3A		;7f3f   ; otra vuelta
	ret			;7f41
ventana:		; Pinta el pergamino vacio
	call 0c4b6h		;7f42   ; Espera a que el VDP acabe
	ld de,(0d26fh)		;7f45   ; bufer de 16 bytes: ordenes del VDP y musica
	ld hl,07f7bh		;7f49   ; La copia del pergamino, que esta en la pagina 3
	ld bc,00003h		;7f4c   ; 3 bytes
	ldir		;7f4f
	ld a,(0d28fh)		;7f51   ; 0: cambiar de pagina; 1: la pagina que se pinta
	and 002h		;7f54   ; la pagina que se pinta
	rrca			;7f56
	inc a			;7f57   ; la pagina 1 o la 2
	ld (de),a			;7f58
	inc de			;7f59
	ld bc,00006h		;7f5a   ; 6 bytes
	ldir		;7f5d
	ld hl,(0d26fh)		;7f5f   ; bufer de 16 bytes: ordenes del VDP y musica
	exx			;7f62   ; llamada a otra pagina, sin tocar los registros
	push hl			;7f63   ; guarda los de repuesto
	push de			;7f64
	ld de,00017h		;7f65   ; la pagina de 0x4000 y la de 0x8000
	ld hl,0801eh		;7f68   ; b2E:801E: HMMV con los once bytes de HL
	exx			;7f6b
	call 0c039h		;7f6c   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
	exx			;7f6f   ; los de repuesto, como estaban
	pop de			;7f70
	pop hl			;7f71
	exx			;7f72
	xor a			;7f73   ; a cero
	ld (0d6a8h),a		;7f74   ; la elegida antes
	ld (0d6a7h),a		;7f77   ; la linea elegida
	ret			;7f7a

; ----------------------------------------------------------------------
; DATOS orden_ventana: La copia del pergamino, que esta en la pagina 3
;   0x7f7b..0x7f84  (9 bytes)
DATA_orden_ventana:
	defb 020h,000h,010h,0c0h,000h,06bh,000h,099h,000h	; 7f7b   ....k...

; ======================================================================
; CODIGO 0x7f84..0x8000  (124 bytes)
; ======================================================================


empieza_lista:		; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	exx			;7f84
	ld hl,(0d277h)		;7f85   ; bufer grande
	ld de,00400h		;7f88
	add hl,de			;7f8b
	ld (0d6a4h),hl		;7f8c   ; la lista del menu
	exx			;7f8f
	ret			;7f90
mete_texto:		; Mete el texto en la lista
	jp 0c8cch		;7f91   ; Lo copia al bufer en lugar de escribirlo
mete_byte:		; Mete A en la lista
	exx			;7f94
	ld hl,(0d6a4h)		;7f95   ; la lista del menu
	ld (hl),a			;7f98
	inc hl			;7f99
	ld (0d6a4h),hl		;7f9a   ; la lista del menu
	exx			;7f9d
	ret			;7f9e
mete_sitio:		; Mete la columna y la linea
	ld a,(0d6b0h)		;7f9f   ; la columna del texto
	call mete_byte		;7fa2   ; Mete A en la lista
	ld a,(0d6afh)		;7fa5   ; la linea del texto
	jr mete_byte		;7fa8
escribe_lista:		; Escribe la lista entera
	call empieza_lista		;7faa   ; Las listas de los menus se escriben a partir de 0x400 del bufer grande
	ld hl,(0d6a4h)		;7fad   ; la lista del menu
	ld a,(0d6a6h)		;7fb0   ; cuantas lineas tiene
	ld b,a			;7fb3
	xor a			;7fb4   ; negro
	ld (0d6b2h),a		;7fb5   ; el color del texto
	ld (0d6a4h),hl		;7fb8   ; la lista del menu
L_7FBB:
	push bc			;7fbb
	call 0c905h		;7fbc   ; Los dos primeros bytes
	pop bc			;7fbf
	djnz L_7FBB		;7fc0   ; otra vuelta
	ret			;7fc2
menu:		; Abre el menu principal
	ld hl,0d475h		;7fc3   ; las teclas: 1, arriba; 2, derecha; 4, abajo; 8, izquierda; 0x10, disparo; 0x20, mira a la izquierda; 0x40, acaba de empezar
	ld a,(hl)			;7fc6
	and 020h		;7fc7
	ld (hl),a			;7fc9
	ld a,016h		;7fca   ; de pie
	ld (0d4c0h),a		;7fcc   ; el dibujo del heroe
	xor a			;7fcf   ; quieto
	ld (0d474h),a		;7fd0   ; lo que hace: 0, quieto; 1, anda; 2, corre; 3, salta; 4, cae; 5, dispara; 6, pega; 7, agachado
	ld (0d4edh),a		;7fd3   ; 1: conjuro de Raistlin al cerrar el menu
	ld (0d4eeh),a		;7fd6   ; 1: conjuro del baculo al cerrar el menu
	ld (0d4efh),a		;7fd9   ; 1: revisar los muertos al cerrar el menu
	call 056c4h		;7fdc   ; Abre el pergamino en la pagina que se ve
menu_otra_vez:		; Vuelve al menu
	call 05a75h		;7fdf   ; Espera a que se suelte el disparo
	call ventana		;7fe2   ; Pinta el pergamino vacio
	ld a,007h		;7fe5   ; verde
	ld (0d6b2h),a		;7fe7   ; el color del texto
	ld hl,0a9bfh		;7fea   ; «MENÚ PRINCIPAL»
	call 0c8c2h		;7fed   ; Escribe el texto cuyo numero hay en
	ld a,00eh		;7ff0   ; blanco
	ld (0d6b2h),a		;7ff2   ; el color del texto
	ld hl,0a9c0h		;7ff5   ; «Elegir héroe»
	call 0c8c2h		;7ff8   ; Escribe el texto cuyo numero hay en
	ld hl,0a9c1h		;7ffb   ; diez lineas mas; sigue en el banco 0x3E
	ld b,00ah		;7ffe
