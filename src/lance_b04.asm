; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x04
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS decorado_51_2: Decorado de la sala 0x51: columna y lista de piezas
;   (sigue)
;   0x8000..0x80eb  (235 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 4: sigue el decorado de las salas, y la tabla de piezas de decorado =====
; ----------------------------------------------------------------------
DATA_decorado_51_2:
	defb 028h,0bah,09ch,028h,0efh,09ah,02ch,032h,09bh,02ch,099h,09ch,02ch,0f6h,09ah,02fh	; 8000  (..(..,2.,..,../
	defb 0bah,09ch,030h,032h,09bh,030h,06ah,09ch,030h,0bah,09ch,030h,0efh,09ah,034h,032h	; 8010  ..02.0j.0..0..42
	defb 09bh,034h,099h,09ch,034h,0f6h,09ah,037h,0bah,09ch,038h,032h,09bh,038h,06ah,09ch	; 8020  .4..4..7..82.8j.
	defb 038h,0bah,09ch,038h,0efh,09ah,03ch,032h,09bh,03ch,099h,09ch,03ch,0ech,09ah,03fh	; 8030  8..8..<2.<..<..?
	defb 0bah,09ch,040h,032h,09bh,040h,06ah,09ch,040h,0bah,09ch,040h,0e2h,09bh,044h,032h	; 8040  ..@2.@j.@..@..D2
	defb 09bh,044h,099h,09ch,044h,0ech,09ah,047h,0bah,09ch,048h,032h,09bh,048h,06ah,09ch	; 8050  .D..D..G..H2.Hj.
	defb 048h,0bah,09ch,048h,0e2h,09bh,04ch,032h,09bh,04ch,099h,09ch,04ch,0ech,09ah,04fh	; 8060  H..H..L2.L..L..O
	defb 0bah,09ch,050h,032h,09bh,050h,06ah,09ch,050h,0bah,09ch,050h,0e2h,09bh,054h,032h	; 8070  ..P2.Pj.P..P..T2
	defb 09bh,054h,099h,09ch,054h,0f6h,09ah,057h,0bah,09ch,058h,032h,09bh,058h,06ah,09ch	; 8080  .T..T..W..X2.Xj.
	defb 058h,0bah,09ch,058h,0efh,09ah,05ch,032h,09bh,05ch,099h,09ch,05ch,0f6h,09ah,05fh	; 8090  X..X..\2.\..\.._
	defb 0bah,09ch,060h,032h,09bh,060h,06ah,09ch,060h,0bah,09ch,060h,0efh,09ah,064h,032h	; 80a0  ..`2.`j.`..`..d2
	defb 09bh,064h,099h,09ch,064h,0ech,09ah,067h,0bah,09ch,068h,032h,09bh,068h,06ah,09ch	; 80b0  .d..d..g..h2.hj.
	defb 068h,0bah,09ch,068h,0e2h,09bh,06ch,032h,09bh,06ch,099h,09ch,06ch,0ech,09ah,06fh	; 80c0  h..h..l2.l..l..o
	defb 0bah,09ch,070h,032h,09bh,070h,06ah,09ch,070h,0bah,09ch,070h,0e2h,09bh,074h,032h	; 80d0  ..p2.pj.p..p..t2
	defb 09bh,074h,099h,09ch,074h,0f6h,09ah,077h,0bah,09ch,0ffh	; 80e0  .t..t..w...

; ----------------------------------------------------------------------
; DATOS decorado_52: Decorado de la sala 0x52: columna y lista de piezas
;   0x80eb..0x8254  (361 bytes)
DATA_decorado_52:
	defb 000h,032h,09bh	; 80eb
	defb 000h,06ah,09ch	; 80ee
	defb 000h,0bah,09ch	; 80f1
	defb 000h,0efh,09ah	; 80f4
	defb 004h,032h,09bh	; 80f7
	defb 004h,099h,09ch	; 80fa
	defb 004h,0ech,09ah	; 80fd
	defb 007h,0bah,09ch	; 8100
	defb 008h,032h,09bh	; 8103
	defb 008h,06ah,09ch	; 8106
	defb 008h,0bah,09ch	; 8109
	defb 008h,0e2h,09bh	; 810c
	defb 00ch,032h,09bh	; 810f
	defb 00ch,099h,09ch	; 8112
	defb 00ch,0f6h,09ah	; 8115
	defb 00fh,0bah,09ch	; 8118
	defb 010h,032h,09bh	; 811b
	defb 010h,06ah,09ch	; 811e
	defb 010h,0bah,09ch	; 8121
	defb 010h,0efh,09ah	; 8124
	defb 014h,032h,09bh	; 8127
	defb 014h,099h,09ch	; 812a
	defb 014h,0ech,09ah	; 812d
	defb 017h,0bah,09ch	; 8130
	defb 018h,032h,09bh	; 8133
	defb 018h,06ah,09ch	; 8136
	defb 018h,0bah,09ch	; 8139
	defb 018h,0e2h,09bh	; 813c
	defb 01ch,032h,09bh	; 813f
	defb 01ch,099h,09ch	; 8142
	defb 01ch,0ech,09ah	; 8145
	defb 01fh,0bah,09ch	; 8148
	defb 020h,032h,09bh	; 814b
	defb 020h,06ah,09ch	; 814e
	defb 020h,0bah,09ch	; 8151
	defb 020h,0e2h,09bh	; 8154
	defb 024h,032h,09bh	; 8157
	defb 024h,099h,09ch	; 815a
	defb 024h,0ech,09ah	; 815d
	defb 027h,0bah,09ch	; 8160
	defb 028h,032h,09bh	; 8163
	defb 028h,06ah,09ch	; 8166
	defb 028h,0bah,09ch	; 8169
	defb 028h,0e2h,09bh	; 816c
	defb 02ch,032h,09bh	; 816f
	defb 02ch,099h,09ch	; 8172
	defb 02ch,0f6h,09ah	; 8175
	defb 02fh,0bah,09ch	; 8178
	defb 030h,032h,09bh	; 817b
	defb 030h,06ah,09ch	; 817e
	defb 030h,0bah,09ch	; 8181
	defb 030h,0efh,09ah	; 8184
	defb 034h,032h,09bh	; 8187
	defb 034h,099h,09ch	; 818a
	defb 034h,0f6h,09ah	; 818d
	defb 037h,0bah,09ch	; 8190
	defb 038h,032h,09bh	; 8193
	defb 038h,06ah,09ch	; 8196
	defb 038h,0bah,09ch	; 8199
	defb 038h,0efh,09ah	; 819c
	defb 03ch,032h,09bh	; 819f
	defb 03ch,099h,09ch	; 81a2
	defb 03ch,0f6h,09ah	; 81a5
	defb 03fh,0bah,09ch	; 81a8
	defb 040h,032h,09bh	; 81ab
	defb 040h,06ah,09ch	; 81ae
	defb 040h,0bah,09ch	; 81b1
	defb 040h,0efh,09ah	; 81b4
	defb 044h,032h,09bh	; 81b7
	defb 044h,099h,09ch	; 81ba
	defb 044h,0ech,09ah	; 81bd
	defb 047h,0bah,09ch	; 81c0
	defb 048h,032h,09bh	; 81c3
	defb 048h,06ah,09ch	; 81c6
	defb 048h,0bah,09ch	; 81c9
	defb 048h,0e2h,09bh	; 81cc
	defb 04ch,032h,09bh	; 81cf
	defb 04ch,099h,09ch	; 81d2
	defb 04ch,0ech,09ah	; 81d5
	defb 04fh,0bah,09ch	; 81d8
	defb 050h,032h,09bh	; 81db
	defb 050h,06ah,09ch	; 81de
	defb 050h,0bah,09ch	; 81e1
	defb 050h,0e2h,09bh	; 81e4
	defb 054h,032h,09bh	; 81e7
	defb 054h,099h,09ch	; 81ea
	defb 054h,0f6h,09ah	; 81ed
	defb 057h,0bah,09ch	; 81f0
	defb 058h,032h,09bh	; 81f3
	defb 058h,06ah,09ch	; 81f6
	defb 058h,0bah,09ch	; 81f9
	defb 058h,0efh,09ah	; 81fc
	defb 05ch,032h,09bh	; 81ff
	defb 05ch,099h,09ch	; 8202
	defb 05ch,0f6h,09ah	; 8205
	defb 05fh,0bah,09ch	; 8208
	defb 060h,032h,09bh	; 820b
	defb 060h,06ah,09ch	; 820e
	defb 060h,0bah,09ch	; 8211
	defb 060h,0efh,09ah	; 8214
	defb 064h,032h,09bh	; 8217
	defb 064h,099h,09ch	; 821a
	defb 064h,0f6h,09ah	; 821d
	defb 067h,0bah,09ch	; 8220
	defb 068h,032h,09bh	; 8223
	defb 068h,06ah,09ch	; 8226
	defb 068h,0bah,09ch	; 8229
	defb 068h,0efh,09ah	; 822c
	defb 06ch,032h,09bh	; 822f
	defb 06ch,099h,09ch	; 8232
	defb 06ch,0ech,09ah	; 8235
	defb 06fh,0bah,09ch	; 8238
	defb 070h,032h,09bh	; 823b
	defb 070h,06ah,09ch	; 823e
	defb 070h,0bah,09ch	; 8241
	defb 070h,0e2h,09bh	; 8244
	defb 074h,032h,09bh	; 8247
	defb 074h,099h,09ch	; 824a
	defb 074h,0f6h,09ah	; 824d
	defb 077h,0bah,09ch	; 8250
	defb 0ffh	; 8253

; ----------------------------------------------------------------------
; DATOS decorado_53: Decorado de la sala 0x53: columna y lista de piezas
;   0x8254..0x83bd  (361 bytes)
DATA_decorado_53:
	defb 000h,032h,09bh	; 8254
	defb 000h,06ah,09ch	; 8257
	defb 000h,0bah,09ch	; 825a
	defb 000h,0efh,09ah	; 825d
	defb 004h,032h,09bh	; 8260
	defb 004h,099h,09ch	; 8263
	defb 004h,0ech,09ah	; 8266
	defb 007h,0bah,09ch	; 8269
	defb 008h,032h,09bh	; 826c
	defb 008h,06ah,09ch	; 826f
	defb 008h,0bah,09ch	; 8272
	defb 008h,0e2h,09bh	; 8275
	defb 00ch,032h,09bh	; 8278
	defb 00ch,099h,09ch	; 827b
	defb 00ch,0ech,09ah	; 827e
	defb 00fh,0bah,09ch	; 8281
	defb 010h,032h,09bh	; 8284
	defb 010h,06ah,09ch	; 8287
	defb 010h,0bah,09ch	; 828a
	defb 010h,0e2h,09bh	; 828d
	defb 014h,032h,09bh	; 8290
	defb 014h,099h,09ch	; 8293
	defb 014h,0ech,09ah	; 8296
	defb 017h,0bah,09ch	; 8299
	defb 018h,032h,09bh	; 829c
	defb 018h,06ah,09ch	; 829f
	defb 018h,0bah,09ch	; 82a2
	defb 018h,0e2h,09bh	; 82a5
	defb 01ch,032h,09bh	; 82a8
	defb 01ch,099h,09ch	; 82ab
	defb 01ch,0ech,09ah	; 82ae
	defb 01fh,0bah,09ch	; 82b1
	defb 020h,032h,09bh	; 82b4
	defb 020h,06ah,09ch	; 82b7
	defb 020h,0bah,09ch	; 82ba
	defb 020h,0e2h,09bh	; 82bd
	defb 024h,032h,09bh	; 82c0
	defb 024h,099h,09ch	; 82c3
	defb 024h,0ech,09ah	; 82c6
	defb 027h,0bah,09ch	; 82c9
	defb 028h,032h,09bh	; 82cc
	defb 028h,06ah,09ch	; 82cf
	defb 028h,0bah,09ch	; 82d2
	defb 028h,0e2h,09bh	; 82d5
	defb 02ch,032h,09bh	; 82d8
	defb 02ch,099h,09ch	; 82db
	defb 02ch,0f6h,09ah	; 82de
	defb 02fh,0bah,09ch	; 82e1
	defb 030h,032h,09bh	; 82e4
	defb 030h,06ah,09ch	; 82e7
	defb 030h,0bah,09ch	; 82ea
	defb 030h,0efh,09ah	; 82ed
	defb 034h,032h,09bh	; 82f0
	defb 034h,099h,09ch	; 82f3
	defb 034h,0f6h,09ah	; 82f6
	defb 037h,0bah,09ch	; 82f9
	defb 038h,032h,09bh	; 82fc
	defb 038h,06ah,09ch	; 82ff
	defb 038h,0bah,09ch	; 8302
	defb 038h,0efh,09ah	; 8305
	defb 03ch,032h,09bh	; 8308
	defb 03ch,099h,09ch	; 830b
	defb 03ch,0f6h,09ah	; 830e
	defb 03fh,0bah,09ch	; 8311
	defb 040h,032h,09bh	; 8314
	defb 040h,06ah,09ch	; 8317
	defb 040h,0bah,09ch	; 831a
	defb 040h,0ech,09ah	; 831d
	defb 044h,032h,09bh	; 8320
	defb 044h,099h,09ch	; 8323
	defb 044h,0ech,09ah	; 8326
	defb 047h,0bah,09ch	; 8329
	defb 048h,032h,09bh	; 832c
	defb 048h,06ah,09ch	; 832f
	defb 048h,0bah,09ch	; 8332
	defb 048h,0e2h,09bh	; 8335
	defb 04ch,032h,09bh	; 8338
	defb 04ch,099h,09ch	; 833b
	defb 04ch,0ech,09ah	; 833e
	defb 04fh,0bah,09ch	; 8341
	defb 050h,032h,09bh	; 8344
	defb 050h,06ah,09ch	; 8347
	defb 050h,0bah,09ch	; 834a
	defb 050h,0e2h,09bh	; 834d
	defb 054h,032h,09bh	; 8350
	defb 054h,099h,09ch	; 8353
	defb 054h,0f6h,09ah	; 8356
	defb 057h,0bah,09ch	; 8359
	defb 058h,032h,09bh	; 835c
	defb 058h,06ah,09ch	; 835f
	defb 058h,0bah,09ch	; 8362
	defb 058h,0efh,09ah	; 8365
	defb 05ch,032h,09bh	; 8368
	defb 05ch,099h,09ch	; 836b
	defb 05ch,0f6h,09ah	; 836e
	defb 05fh,0bah,09ch	; 8371
	defb 060h,032h,09bh	; 8374
	defb 060h,06ah,09ch	; 8377
	defb 060h,0bah,09ch	; 837a
	defb 060h,0efh,09ah	; 837d
	defb 064h,032h,09bh	; 8380
	defb 064h,099h,09ch	; 8383
	defb 064h,0f6h,09ah	; 8386
	defb 067h,0bah,09ch	; 8389
	defb 068h,032h,09bh	; 838c
	defb 068h,06ah,09ch	; 838f
	defb 068h,0bah,09ch	; 8392
	defb 068h,0efh,09ah	; 8395
	defb 06ch,032h,09bh	; 8398
	defb 06ch,099h,09ch	; 839b
	defb 06ch,0ech,09ah	; 839e
	defb 06fh,0bah,09ch	; 83a1
	defb 070h,032h,09bh	; 83a4
	defb 070h,06ah,09ch	; 83a7
	defb 070h,0bah,09ch	; 83aa
	defb 070h,0e2h,09bh	; 83ad
	defb 074h,032h,09bh	; 83b0
	defb 074h,099h,09ch	; 83b3
	defb 074h,0f6h,09ah	; 83b6
	defb 077h,0bah,09ch	; 83b9
	defb 0ffh	; 83bc

; ----------------------------------------------------------------------
; DATOS decorado_54: Decorado de la sala 0x54: columna y lista de piezas
;   0x83bd..0x8526  (361 bytes)
DATA_decorado_54:
	defb 000h,032h,09bh	; 83bd
	defb 000h,06ah,09ch	; 83c0
	defb 000h,0bah,09ch	; 83c3
	defb 000h,0efh,09ah	; 83c6
	defb 004h,032h,09bh	; 83c9
	defb 004h,099h,09ch	; 83cc
	defb 004h,0ech,09ah	; 83cf
	defb 007h,0bah,09ch	; 83d2
	defb 008h,032h,09bh	; 83d5
	defb 008h,06ah,09ch	; 83d8
	defb 008h,0bah,09ch	; 83db
	defb 008h,0e2h,09bh	; 83de
	defb 00ch,032h,09bh	; 83e1
	defb 00ch,099h,09ch	; 83e4
	defb 00ch,0f6h,09ah	; 83e7
	defb 00fh,0bah,09ch	; 83ea
	defb 010h,032h,09bh	; 83ed
	defb 010h,06ah,09ch	; 83f0
	defb 010h,0bah,09ch	; 83f3
	defb 010h,0efh,09ah	; 83f6
	defb 014h,032h,09bh	; 83f9
	defb 014h,099h,09ch	; 83fc
	defb 014h,0ech,09ah	; 83ff
	defb 017h,0bah,09ch	; 8402
	defb 018h,032h,09bh	; 8405
	defb 018h,06ah,09ch	; 8408
	defb 018h,0bah,09ch	; 840b
	defb 018h,0e2h,09bh	; 840e
	defb 01ch,032h,09bh	; 8411
	defb 01ch,099h,09ch	; 8414
	defb 01ch,0f6h,09ah	; 8417
	defb 01fh,0bah,09ch	; 841a
	defb 020h,032h,09bh	; 841d
	defb 020h,06ah,09ch	; 8420
	defb 020h,0bah,09ch	; 8423
	defb 020h,0efh,09ah	; 8426
	defb 024h,032h,09bh	; 8429
	defb 024h,099h,09ch	; 842c
	defb 024h,0ech,09ah	; 842f
	defb 027h,0bah,09ch	; 8432
	defb 028h,032h,09bh	; 8435
	defb 028h,06ah,09ch	; 8438
	defb 028h,0bah,09ch	; 843b
	defb 028h,0e2h,09bh	; 843e
	defb 02ch,032h,09bh	; 8441
	defb 02ch,099h,09ch	; 8444
	defb 02ch,0f6h,09ah	; 8447
	defb 02fh,0bah,09ch	; 844a
	defb 030h,032h,09bh	; 844d
	defb 030h,06ah,09ch	; 8450
	defb 030h,0bah,09ch	; 8453
	defb 030h,0efh,09ah	; 8456
	defb 034h,032h,09bh	; 8459
	defb 034h,099h,09ch	; 845c
	defb 034h,0f6h,09ah	; 845f
	defb 037h,0bah,09ch	; 8462
	defb 038h,032h,09bh	; 8465
	defb 038h,06ah,09ch	; 8468
	defb 038h,0bah,09ch	; 846b
	defb 038h,0efh,09ah	; 846e
	defb 03ch,032h,09bh	; 8471
	defb 03ch,099h,09ch	; 8474
	defb 03ch,0f6h,09ah	; 8477
	defb 03fh,0bah,09ch	; 847a
	defb 040h,032h,09bh	; 847d
	defb 040h,06ah,09ch	; 8480
	defb 040h,0bah,09ch	; 8483
	defb 040h,0efh,09ah	; 8486
	defb 044h,032h,09bh	; 8489
	defb 044h,099h,09ch	; 848c
	defb 044h,0ech,09ah	; 848f
	defb 047h,0bah,09ch	; 8492
	defb 048h,032h,09bh	; 8495
	defb 048h,06ah,09ch	; 8498
	defb 048h,0bah,09ch	; 849b
	defb 048h,0e2h,09bh	; 849e
	defb 04ch,032h,09bh	; 84a1
	defb 04ch,099h,09ch	; 84a4
	defb 04ch,0ech,09ah	; 84a7
	defb 04fh,0bah,09ch	; 84aa
	defb 050h,032h,09bh	; 84ad
	defb 050h,06ah,09ch	; 84b0
	defb 050h,0bah,09ch	; 84b3
	defb 050h,0e2h,09bh	; 84b6
	defb 054h,032h,09bh	; 84b9
	defb 054h,099h,09ch	; 84bc
	defb 054h,0f6h,09ah	; 84bf
	defb 057h,0bah,09ch	; 84c2
	defb 058h,032h,09bh	; 84c5
	defb 058h,06ah,09ch	; 84c8
	defb 058h,0bah,09ch	; 84cb
	defb 058h,0efh,09ah	; 84ce
	defb 05ch,032h,09bh	; 84d1
	defb 05ch,099h,09ch	; 84d4
	defb 05ch,0f6h,09ah	; 84d7
	defb 05fh,0bah,09ch	; 84da
	defb 060h,032h,09bh	; 84dd
	defb 060h,06ah,09ch	; 84e0
	defb 060h,0bah,09ch	; 84e3
	defb 060h,0efh,09ah	; 84e6
	defb 064h,032h,09bh	; 84e9
	defb 064h,099h,09ch	; 84ec
	defb 064h,0f6h,09ah	; 84ef
	defb 067h,0bah,09ch	; 84f2
	defb 068h,032h,09bh	; 84f5
	defb 068h,06ah,09ch	; 84f8
	defb 068h,0bah,09ch	; 84fb
	defb 068h,0efh,09ah	; 84fe
	defb 06ch,032h,09bh	; 8501
	defb 06ch,099h,09ch	; 8504
	defb 06ch,0ech,09ah	; 8507
	defb 06fh,0bah,09ch	; 850a
	defb 070h,032h,09bh	; 850d
	defb 070h,06ah,09ch	; 8510
	defb 070h,0bah,09ch	; 8513
	defb 070h,0e2h,09bh	; 8516
	defb 074h,032h,09bh	; 8519
	defb 074h,099h,09ch	; 851c
	defb 074h,0f6h,09ah	; 851f
	defb 077h,0bah,09ch	; 8522
	defb 0ffh	; 8525

; ----------------------------------------------------------------------
; DATOS simas_01: Simas de la sala 0x01: desde y hasta que casilla
;   0x8526..0x8529  (3 bytes)
DATA_simas_01:
	defb 01ah,02eh	; 8526
	defb 000h	; 8528

; ----------------------------------------------------------------------
; DATOS simas_02: Simas de la sala 0x02: desde y hasta que casilla
;   0x8529..0x852c  (3 bytes)
DATA_simas_02:
	defb 05ah,06eh	; 8529
	defb 000h	; 852b

; ----------------------------------------------------------------------
; DATOS simas_03: Simas de la sala 0x03: desde y hasta que casilla
;   0x852c..0x852d  (1 bytes)
DATA_simas_03:
	defb 000h	; 852c

; ----------------------------------------------------------------------
; DATOS simas_04: Simas de la sala 0x04: desde y hasta que casilla
;   0x852d..0x852e  (1 bytes)
DATA_simas_04:
	defb 000h	; 852d

; ----------------------------------------------------------------------
; DATOS simas_05: Simas de la sala 0x05: desde y hasta que casilla
;   0x852e..0x852f  (1 bytes)
DATA_simas_05:
	defb 000h	; 852e

; ----------------------------------------------------------------------
; DATOS simas_06: Simas de la sala 0x06: desde y hasta que casilla
;   0x852f..0x8534  (5 bytes)
DATA_simas_06:
	defb 002h,00eh	; 852f
	defb 052h,066h	; 8531
	defb 000h	; 8533

; ----------------------------------------------------------------------
; DATOS simas_07: Simas de la sala 0x07: desde y hasta que casilla
;   0x8534..0x8535  (1 bytes)
DATA_simas_07:
	defb 000h	; 8534

; ----------------------------------------------------------------------
; DATOS simas_08: Simas de la sala 0x08: desde y hasta que casilla
;   0x8535..0x8536  (1 bytes)
DATA_simas_08:
	defb 000h	; 8535

; ----------------------------------------------------------------------
; DATOS simas_09: Simas de la sala 0x09: desde y hasta que casilla
;   0x8536..0x8539  (3 bytes)
DATA_simas_09:
	defb 061h,06ah	; 8536
	defb 000h	; 8538

; ----------------------------------------------------------------------
; DATOS simas_0A: Simas de la sala 0x0A: desde y hasta que casilla
;   0x8539..0x853a  (1 bytes)
DATA_simas_0A:
	defb 000h	; 8539

; ----------------------------------------------------------------------
; DATOS simas_0B: Simas de la sala 0x0B: desde y hasta que casilla
;   0x853a..0x853b  (1 bytes)
DATA_simas_0B:
	defb 000h	; 853a

; ----------------------------------------------------------------------
; DATOS simas_0C: Simas de la sala 0x0C: desde y hasta que casilla
;   0x853b..0x853c  (1 bytes)
DATA_simas_0C:
	defb 000h	; 853b

; ----------------------------------------------------------------------
; DATOS simas_0D: Simas de la sala 0x0D: desde y hasta que casilla
;   0x853c..0x853d  (1 bytes)
DATA_simas_0D:
	defb 000h	; 853c

; ----------------------------------------------------------------------
; DATOS simas_0E: Simas de la sala 0x0E: desde y hasta que casilla
;   0x853d..0x853e  (1 bytes)
DATA_simas_0E:
	defb 000h	; 853d

; ----------------------------------------------------------------------
; DATOS simas_0F: Simas de la sala 0x0F: desde y hasta que casilla
;   0x853e..0x853f  (1 bytes)
DATA_simas_0F:
	defb 000h	; 853e

; ----------------------------------------------------------------------
; DATOS simas_10: Simas de la sala 0x10: desde y hasta que casilla
;   0x853f..0x8542  (3 bytes)
DATA_simas_10:
	defb 002h,012h	; 853f
	defb 000h	; 8541

; ----------------------------------------------------------------------
; DATOS simas_11: Simas de la sala 0x11: desde y hasta que casilla
;   0x8542..0x8543  (1 bytes)
DATA_simas_11:
	defb 000h	; 8542

; ----------------------------------------------------------------------
; DATOS simas_12: Simas de la sala 0x12: desde y hasta que casilla
;   0x8543..0x8544  (1 bytes)
DATA_simas_12:
	defb 000h	; 8543

; ----------------------------------------------------------------------
; DATOS simas_13: Simas de la sala 0x13: desde y hasta que casilla
;   0x8544..0x8545  (1 bytes)
DATA_simas_13:
	defb 000h	; 8544

; ----------------------------------------------------------------------
; DATOS simas_14: Simas de la sala 0x14: desde y hasta que casilla
;   0x8545..0x8546  (1 bytes)
DATA_simas_14:
	defb 000h	; 8545

; ----------------------------------------------------------------------
; DATOS simas_15: Simas de la sala 0x15: desde y hasta que casilla
;   0x8546..0x8547  (1 bytes)
DATA_simas_15:
	defb 000h	; 8546

; ----------------------------------------------------------------------
; DATOS simas_16: Simas de la sala 0x16: desde y hasta que casilla
;   0x8547..0x8548  (1 bytes)
DATA_simas_16:
	defb 000h	; 8547

; ----------------------------------------------------------------------
; DATOS simas_17: Simas de la sala 0x17: desde y hasta que casilla
;   0x8548..0x8549  (1 bytes)
DATA_simas_17:
	defb 000h	; 8548

; ----------------------------------------------------------------------
; DATOS simas_18: Simas de la sala 0x18: desde y hasta que casilla
;   0x8549..0x854c  (3 bytes)
DATA_simas_18:
	defb 008h,011h	; 8549
	defb 000h	; 854b

; ----------------------------------------------------------------------
; DATOS simas_19: Simas de la sala 0x19: desde y hasta que casilla
;   0x854c..0x854d  (1 bytes)
DATA_simas_19:
	defb 000h	; 854c

; ----------------------------------------------------------------------
; DATOS simas_1A: Simas de la sala 0x1A: desde y hasta que casilla
;   0x854d..0x854e  (1 bytes)
DATA_simas_1A:
	defb 000h	; 854d

; ----------------------------------------------------------------------
; DATOS simas_1B: Simas de la sala 0x1B: desde y hasta que casilla
;   0x854e..0x854f  (1 bytes)
DATA_simas_1B:
	defb 000h	; 854e

; ----------------------------------------------------------------------
; DATOS simas_1C: Simas de la sala 0x1C: desde y hasta que casilla
;   0x854f..0x8550  (1 bytes)
DATA_simas_1C:
	defb 000h	; 854f

; ----------------------------------------------------------------------
; DATOS simas_1D: Simas de la sala 0x1D: desde y hasta que casilla
;   0x8550..0x8551  (1 bytes)
DATA_simas_1D:
	defb 000h	; 8550

; ----------------------------------------------------------------------
; DATOS simas_1E: Simas de la sala 0x1E: desde y hasta que casilla
;   0x8551..0x8552  (1 bytes)
DATA_simas_1E:
	defb 000h	; 8551

; ----------------------------------------------------------------------
; DATOS simas_1F: Simas de la sala 0x1F: desde y hasta que casilla
;   0x8552..0x8553  (1 bytes)
DATA_simas_1F:
	defb 000h	; 8552

; ----------------------------------------------------------------------
; DATOS simas_20: Simas de la sala 0x20: desde y hasta que casilla
;   0x8553..0x8554  (1 bytes)
DATA_simas_20:
	defb 000h	; 8553

; ----------------------------------------------------------------------
; DATOS simas_21: Simas de la sala 0x21: desde y hasta que casilla
;   0x8554..0x8555  (1 bytes)
DATA_simas_21:
	defb 000h	; 8554

; ----------------------------------------------------------------------
; DATOS simas_22: Simas de la sala 0x22: desde y hasta que casilla
;   0x8555..0x8556  (1 bytes)
DATA_simas_22:
	defb 000h	; 8555

; ----------------------------------------------------------------------
; DATOS simas_23: Simas de la sala 0x23: desde y hasta que casilla
;   0x8556..0x8557  (1 bytes)
DATA_simas_23:
	defb 000h	; 8556

; ----------------------------------------------------------------------
; DATOS simas_24: Simas de la sala 0x24: desde y hasta que casilla
;   0x8557..0x8558  (1 bytes)
DATA_simas_24:
	defb 000h	; 8557

; ----------------------------------------------------------------------
; DATOS simas_25: Simas de la sala 0x25: desde y hasta que casilla
;   0x8558..0x8559  (1 bytes)
DATA_simas_25:
	defb 000h	; 8558

; ----------------------------------------------------------------------
; DATOS simas_26: Simas de la sala 0x26: desde y hasta que casilla
;   0x8559..0x855a  (1 bytes)
DATA_simas_26:
	defb 000h	; 8559

; ----------------------------------------------------------------------
; DATOS simas_27: Simas de la sala 0x27: desde y hasta que casilla
;   0x855a..0x8563  (9 bytes)
DATA_simas_27:
	defb 006h,00ah	; 855a
	defb 016h,01ah	; 855c
	defb 026h,02ah	; 855e
	defb 036h,03ah	; 8560
	defb 000h	; 8562

; ----------------------------------------------------------------------
; DATOS simas_28: Simas de la sala 0x28: desde y hasta que casilla
;   0x8563..0x8564  (1 bytes)
DATA_simas_28:
	defb 000h	; 8563

; ----------------------------------------------------------------------
; DATOS simas_29: Simas de la sala 0x29: desde y hasta que casilla
;   0x8564..0x8565  (1 bytes)
DATA_simas_29:
	defb 000h	; 8564

; ----------------------------------------------------------------------
; DATOS simas_2A: Simas de la sala 0x2A: desde y hasta que casilla
;   0x8565..0x8566  (1 bytes)
DATA_simas_2A:
	defb 000h	; 8565

; ----------------------------------------------------------------------
; DATOS simas_2B: Simas de la sala 0x2B: desde y hasta que casilla
;   0x8566..0x8567  (1 bytes)
DATA_simas_2B:
	defb 000h	; 8566

; ----------------------------------------------------------------------
; DATOS simas_2C: Simas de la sala 0x2C: desde y hasta que casilla
;   0x8567..0x8568  (1 bytes)
DATA_simas_2C:
	defb 000h	; 8567

; ----------------------------------------------------------------------
; DATOS simas_2D: Simas de la sala 0x2D: desde y hasta que casilla
;   0x8568..0x8569  (1 bytes)
DATA_simas_2D:
	defb 000h	; 8568

; ----------------------------------------------------------------------
; DATOS simas_2E: Simas de la sala 0x2E: desde y hasta que casilla
;   0x8569..0x856a  (1 bytes)
DATA_simas_2E:
	defb 000h	; 8569

; ----------------------------------------------------------------------
; DATOS simas_2F: Simas de la sala 0x2F: desde y hasta que casilla
;   0x856a..0x856b  (1 bytes)
DATA_simas_2F:
	defb 000h	; 856a

; ----------------------------------------------------------------------
; DATOS simas_30: Simas de la sala 0x30: desde y hasta que casilla
;   0x856b..0x856c  (1 bytes)
DATA_simas_30:
	defb 000h	; 856b

; ----------------------------------------------------------------------
; DATOS simas_31: Simas de la sala 0x31: desde y hasta que casilla
;   0x856c..0x856d  (1 bytes)
DATA_simas_31:
	defb 000h	; 856c

; ----------------------------------------------------------------------
; DATOS simas_32: Simas de la sala 0x32: desde y hasta que casilla
;   0x856d..0x856e  (1 bytes)
DATA_simas_32:
	defb 000h	; 856d

; ----------------------------------------------------------------------
; DATOS simas_33: Simas de la sala 0x33: desde y hasta que casilla
;   0x856e..0x856f  (1 bytes)
DATA_simas_33:
	defb 000h	; 856e

; ----------------------------------------------------------------------
; DATOS simas_34: Simas de la sala 0x34: desde y hasta que casilla
;   0x856f..0x8570  (1 bytes)
DATA_simas_34:
	defb 000h	; 856f

; ----------------------------------------------------------------------
; DATOS simas_35: Simas de la sala 0x35: desde y hasta que casilla
;   0x8570..0x8571  (1 bytes)
DATA_simas_35:
	defb 000h	; 8570

; ----------------------------------------------------------------------
; DATOS simas_36: Simas de la sala 0x36: desde y hasta que casilla
;   0x8571..0x8574  (3 bytes)
DATA_simas_36:
	defb 00ah,016h	; 8571
	defb 000h	; 8573

; ----------------------------------------------------------------------
; DATOS simas_37: Simas de la sala 0x37: desde y hasta que casilla
;   0x8574..0x8577  (3 bytes)
DATA_simas_37:
	defb 07ah,086h	; 8574
	defb 000h	; 8576

; ----------------------------------------------------------------------
; DATOS simas_38: Simas de la sala 0x38: desde y hasta que casilla
;   0x8577..0x857c  (5 bytes)
DATA_simas_38:
	defb 06ah,076h	; 8577
	defb 07ah,086h	; 8579
	defb 000h	; 857b

; ----------------------------------------------------------------------
; DATOS simas_39: Simas de la sala 0x39: desde y hasta que casilla
;   0x857c..0x8581  (5 bytes)
DATA_simas_39:
	defb 06ah,076h	; 857c
	defb 0bah,0c6h	; 857e
	defb 000h	; 8580

; ----------------------------------------------------------------------
; DATOS simas_3A: Simas de la sala 0x3A: desde y hasta que casilla
;   0x8581..0x8584  (3 bytes)
DATA_simas_3A:
	defb 03ah,046h	; 8581
	defb 000h	; 8583

; ----------------------------------------------------------------------
; DATOS simas_3B: Simas de la sala 0x3B: desde y hasta que casilla
;   0x8584..0x858d  (9 bytes)
DATA_simas_3B:
	defb 03ah,046h	; 8584
	defb 06ah,076h	; 8586
	defb 07ah,086h	; 8588
	defb 0aah,0b6h	; 858a
	defb 000h	; 858c

; ----------------------------------------------------------------------
; DATOS simas_3C: Simas de la sala 0x3C: desde y hasta que casilla
;   0x858d..0x8598  (11 bytes)
DATA_simas_3C:
	defb 06ah,076h	; 858d
	defb 07ah,086h	; 858f
	defb 09ah,0a6h	; 8591
	defb 0aah,0b6h	; 8593
	defb 0bah,0c6h	; 8595
	defb 000h	; 8597

; ----------------------------------------------------------------------
; DATOS simas_3D: Simas de la sala 0x3D: desde y hasta que casilla
;   0x8598..0x85a1  (9 bytes)
DATA_simas_3D:
	defb 0aah,0b6h	; 8598
	defb 0bah,0c6h	; 859a
	defb 0cah,0d6h	; 859c
	defb 0dah,0e6h	; 859e
	defb 000h	; 85a0

; ----------------------------------------------------------------------
; DATOS simas_3E: Simas de la sala 0x3E: desde y hasta que casilla
;   0x85a1..0x85ac  (11 bytes)
DATA_simas_3E:
	defb 00ah,016h	; 85a1
	defb 01ah,026h	; 85a3
	defb 0bah,0c6h	; 85a5
	defb 0cah,0d6h	; 85a7
	defb 0dah,0e6h	; 85a9
	defb 000h	; 85ab

; ----------------------------------------------------------------------
; DATOS simas_3F: Simas de la sala 0x3F: desde y hasta que casilla
;   0x85ac..0x85b3  (7 bytes)
DATA_simas_3F:
	defb 00ah,016h	; 85ac
	defb 04ah,056h	; 85ae
	defb 05ah,066h	; 85b0
	defb 000h	; 85b2

; ----------------------------------------------------------------------
; DATOS simas_40: Simas de la sala 0x40: desde y hasta que casilla
;   0x85b3..0x85bc  (9 bytes)
DATA_simas_40:
	defb 00ah,016h	; 85b3
	defb 03ah,046h	; 85b5
	defb 04ah,056h	; 85b7
	defb 05ah,066h	; 85b9
	defb 000h	; 85bb

; ----------------------------------------------------------------------
; DATOS simas_41: Simas de la sala 0x41: desde y hasta que casilla
;   0x85bc..0x85cb  (15 bytes)
DATA_simas_41:
	defb 02ah,036h	; 85bc
	defb 03ah,046h	; 85be
	defb 04ah,056h	; 85c0
	defb 05ah,066h	; 85c2
	defb 07ah,086h	; 85c4
	defb 08ah,096h	; 85c6
	defb 0bah,0c6h	; 85c8
	defb 000h	; 85ca

; ----------------------------------------------------------------------
; DATOS simas_42: Simas de la sala 0x42: desde y hasta que casilla
;   0x85cb..0x85e4  (25 bytes)
DATA_simas_42:
	defb 00ah,016h	; 85cb
	defb 01ah,026h	; 85cd
	defb 02ah,036h	; 85cf
	defb 03ah,046h	; 85d1
	defb 04ah,056h	; 85d3
	defb 05ah,066h	; 85d5
	defb 06ah,076h	; 85d7
	defb 08ah,096h	; 85d9
	defb 09ah,0a6h	; 85db
	defb 0aah,0b6h	; 85dd
	defb 0bah,0c6h	; 85df
	defb 0dah,0e6h	; 85e1
	defb 000h	; 85e3

; ----------------------------------------------------------------------
; DATOS simas_43: Simas de la sala 0x43: desde y hasta que casilla
;   0x85e4..0x85fd  (25 bytes)
DATA_simas_43:
	defb 00ah,016h	; 85e4
	defb 01ah,026h	; 85e6
	defb 02ah,036h	; 85e8
	defb 03ah,046h	; 85ea
	defb 04ah,056h	; 85ec
	defb 05ah,066h	; 85ee
	defb 07ah,086h	; 85f0
	defb 08ah,096h	; 85f2
	defb 09ah,0a6h	; 85f4
	defb 0aah,0b6h	; 85f6
	defb 0bah,0c6h	; 85f8
	defb 0dah,0e6h	; 85fa
	defb 000h	; 85fc

; ----------------------------------------------------------------------
; DATOS simas_44: Simas de la sala 0x44: desde y hasta que casilla
;   0x85fd..0x8608  (11 bytes)
DATA_simas_44:
	defb 02ah,036h	; 85fd
	defb 04ah,056h	; 85ff
	defb 05ah,066h	; 8601
	defb 06ah,076h	; 8603
	defb 07ah,086h	; 8605
	defb 000h	; 8607

; ----------------------------------------------------------------------
; DATOS simas_45: Simas de la sala 0x45: desde y hasta que casilla
;   0x8608..0x8609  (1 bytes)
DATA_simas_45:
	defb 000h	; 8608

; ----------------------------------------------------------------------
; DATOS simas_46: Simas de la sala 0x46: desde y hasta que casilla
;   0x8609..0x8614  (11 bytes)
DATA_simas_46:
	defb 01ah,026h	; 8609
	defb 03ah,046h	; 860b
	defb 05ah,066h	; 860d
	defb 09ah,0a6h	; 860f
	defb 0dah,0e6h	; 8611
	defb 000h	; 8613

; ----------------------------------------------------------------------
; DATOS simas_47: Simas de la sala 0x47: desde y hasta que casilla
;   0x8614..0x8627  (19 bytes)
DATA_simas_47:
	defb 00ah,016h	; 8614
	defb 01ah,026h	; 8616
	defb 02ah,036h	; 8618
	defb 03ah,046h	; 861a
	defb 04ah,056h	; 861c
	defb 05ah,066h	; 861e
	defb 09ah,0a6h	; 8620
	defb 0aah,0b6h	; 8622
	defb 0dah,0e6h	; 8624
	defb 000h	; 8626

; ----------------------------------------------------------------------
; DATOS simas_48: Simas de la sala 0x48: desde y hasta que casilla
;   0x8627..0x863c  (21 bytes)
DATA_simas_48:
	defb 00ah,016h	; 8627
	defb 01ah,026h	; 8629
	defb 02ah,036h	; 862b
	defb 03ah,046h	; 862d
	defb 04ah,056h	; 862f
	defb 05ah,066h	; 8631
	defb 06ah,076h	; 8633
	defb 07ah,086h	; 8635
	defb 08ah,096h	; 8637
	defb 09ah,0a6h	; 8639
	defb 000h	; 863b

; ----------------------------------------------------------------------
; DATOS simas_49: Simas de la sala 0x49: desde y hasta que casilla
;   0x863c..0x864f  (19 bytes)
DATA_simas_49:
	defb 00ah,016h	; 863c
	defb 01ah,026h	; 863e
	defb 02ah,036h	; 8640
	defb 04ah,056h	; 8642
	defb 05ah,066h	; 8644
	defb 06ah,076h	; 8646
	defb 07ah,086h	; 8648
	defb 08ah,096h	; 864a
	defb 0dah,0e6h	; 864c
	defb 000h	; 864e

; ----------------------------------------------------------------------
; DATOS simas_4A: Simas de la sala 0x4A: desde y hasta que casilla
;   0x864f..0x8660  (17 bytes)
DATA_simas_4A:
	defb 00ah,016h	; 864f
	defb 01ah,026h	; 8651
	defb 02ah,036h	; 8653
	defb 04ah,056h	; 8655
	defb 05ah,066h	; 8657
	defb 06ah,076h	; 8659
	defb 07ah,086h	; 865b
	defb 0dah,0e6h	; 865d
	defb 000h	; 865f

; ----------------------------------------------------------------------
; DATOS simas_4B: Simas de la sala 0x4B: desde y hasta que casilla
;   0x8660..0x866f  (15 bytes)
DATA_simas_4B:
	defb 00ah,016h	; 8660
	defb 01ah,026h	; 8662
	defb 02ah,036h	; 8664
	defb 03ah,046h	; 8666
	defb 04ah,056h	; 8668
	defb 05ah,066h	; 866a
	defb 06ah,076h	; 866c
	defb 000h	; 866e

; ----------------------------------------------------------------------
; DATOS simas_4C: Simas de la sala 0x4C: desde y hasta que casilla
;   0x866f..0x867c  (13 bytes)
DATA_simas_4C:
	defb 00ah,016h	; 866f
	defb 02ah,036h	; 8671
	defb 03ah,046h	; 8673
	defb 05ah,066h	; 8675
	defb 06ah,076h	; 8677
	defb 07ah,086h	; 8679
	defb 000h	; 867b

; ----------------------------------------------------------------------
; DATOS simas_4D: Simas de la sala 0x4D: desde y hasta que casilla
;   0x867c..0x868b  (15 bytes)
DATA_simas_4D:
	defb 02ah,036h	; 867c
	defb 06ah,076h	; 867e
	defb 07ah,086h	; 8680
	defb 08ah,096h	; 8682
	defb 09ah,0a6h	; 8684
	defb 0aah,0b6h	; 8686
	defb 0bah,0c6h	; 8688
	defb 000h	; 868a

; ----------------------------------------------------------------------
; DATOS simas_4E: Simas de la sala 0x4E: desde y hasta que casilla
;   0x868b..0x869c  (17 bytes)
DATA_simas_4E:
	defb 01ah,026h	; 868b
	defb 02ah,036h	; 868d
	defb 03ah,046h	; 868f
	defb 05ah,066h	; 8691
	defb 06ah,076h	; 8693
	defb 066h,086h	; 8695
	defb 08ah,096h	; 8697
	defb 0dah,0e6h	; 8699
	defb 000h	; 869b

; ----------------------------------------------------------------------
; DATOS simas_4F: Simas de la sala 0x4F: desde y hasta que casilla
;   0x869c..0x86b3  (23 bytes)
DATA_simas_4F:
	defb 00ah,016h	; 869c
	defb 01ah,026h	; 869e
	defb 02ah,036h	; 86a0
	defb 03ah,046h	; 86a2
	defb 04ah,056h	; 86a4
	defb 05ah,066h	; 86a6
	defb 06ah,076h	; 86a8
	defb 07ah,086h	; 86aa
	defb 08ah,096h	; 86ac
	defb 09ah,0a6h	; 86ae
	defb 0dah,0e6h	; 86b0
	defb 000h	; 86b2

; ----------------------------------------------------------------------
; DATOS simas_50: Simas de la sala 0x50: desde y hasta que casilla
;   0x86b3..0x86c6  (19 bytes)
DATA_simas_50:
	defb 00ah,016h	; 86b3
	defb 01ah,026h	; 86b5
	defb 02ah,036h	; 86b7
	defb 06ah,076h	; 86b9
	defb 07ah,086h	; 86bb
	defb 08ah,096h	; 86bd
	defb 09ah,0a6h	; 86bf
	defb 0aah,0b6h	; 86c1
	defb 0dah,0e6h	; 86c3
	defb 000h	; 86c5

; ----------------------------------------------------------------------
; DATOS simas_51: Simas de la sala 0x51: desde y hasta que casilla
;   0x86c6..0x86d7  (17 bytes)
DATA_simas_51:
	defb 00ah,016h	; 86c6
	defb 02ah,036h	; 86c8
	defb 03ah,046h	; 86ca
	defb 07ah,086h	; 86cc
	defb 08ah,096h	; 86ce
	defb 09ah,0a6h	; 86d0
	defb 0cah,0d6h	; 86d2
	defb 0dah,0e6h	; 86d4
	defb 000h	; 86d6

; ----------------------------------------------------------------------
; DATOS simas_52: Simas de la sala 0x52: desde y hasta que casilla
;   0x86d7..0x86e6  (15 bytes)
DATA_simas_52:
	defb 00ah,016h	; 86d7
	defb 02ah,036h	; 86d9
	defb 03ah,046h	; 86db
	defb 04ah,056h	; 86dd
	defb 08ah,096h	; 86df
	defb 09ah,0a6h	; 86e1
	defb 0dah,0e6h	; 86e3
	defb 000h	; 86e5

; ----------------------------------------------------------------------
; DATOS simas_53: Simas de la sala 0x53: desde y hasta que casilla
;   0x86e6..0x86f7  (17 bytes)
DATA_simas_53:
	defb 00ah,016h	; 86e6
	defb 01ah,026h	; 86e8
	defb 02ah,036h	; 86ea
	defb 03ah,046h	; 86ec
	defb 04ah,056h	; 86ee
	defb 08ah,096h	; 86f0
	defb 09ah,0a6h	; 86f2
	defb 0dah,0e6h	; 86f4
	defb 000h	; 86f6

; ----------------------------------------------------------------------
; DATOS simas_54: Simas de la sala 0x54: desde y hasta que casilla
;   0x86f7..0x8704  (13 bytes)
DATA_simas_54:
	defb 00ah,016h	; 86f7
	defb 02ah,036h	; 86f9
	defb 04ah,056h	; 86fb
	defb 08ah,096h	; 86fd
	defb 09ah,0a6h	; 86ff
	defb 0dah,0e6h	; 8701
	defb 000h	; 8703

; ----------------------------------------------------------------------
; DATOS relleno_8704: Dos ceros
;   0x8704..0x8706  (2 bytes)
DATA_relleno_8704:
	defb 000h,000h	; 8704

; ----------------------------------------------------------------------
; DATOS ultima_01: La ultima lista de la sala 0x01; solo se copia su primer
;   byte
;   0x8706..0x8707  (1 bytes)
DATA_ultima_01:
	defb 000h	; 8706

; ----------------------------------------------------------------------
; DATOS puertas_01: Puertas de la sala 0x01: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8707..0x8730  (41 bytes)
DATA_puertas_01:
	defb 005h,006h,004h,000h,015h	; 8707
	defb 005h,006h,004h,080h,017h	; 870c
	defb 01dh,01eh,005h,000h,019h	; 8711
	defb 01dh,01eh,005h,080h,013h	; 8716
	defb 035h,036h,006h,000h,019h	; 871b
	defb 035h,036h,006h,080h,019h	; 8720
	defb 049h,04ah,007h,000h,013h	; 8725
	defb 049h,04ah,007h,080h,012h	; 872a
	defb 000h	; 872f

; ----------------------------------------------------------------------
; DATOS puertas_02: Puertas de la sala 0x02: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8730..0x8745  (21 bytes)
DATA_puertas_02:
	defb 001h,002h,004h,080h,02ch	; 8730
	defb 019h,01ah,005h,080h,02eh	; 8735
	defb 049h,04ah,007h,000h,023h	; 873a
	defb 049h,04ah,007h,080h,022h	; 873f
	defb 000h	; 8744

; ----------------------------------------------------------------------
; DATOS puertas_03: Puertas de la sala 0x03: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8745..0x8755  (16 bytes)
DATA_puertas_03:
	defb 001h,002h,004h,000h,002h	; 8745
	defb 019h,01ah,005h,000h,005h	; 874a
	defb 031h,03ah,006h,000h,00ah	; 874f
	defb 000h	; 8754

; ----------------------------------------------------------------------
; DATOS puertas_04: Puertas de la sala 0x04: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8755..0x8765  (16 bytes)
DATA_puertas_04:
	defb 001h,002h,003h,080h,002h	; 8755
	defb 015h,01bh,001h,080h,006h	; 875a
	defb 02dh,02eh,002h,080h,002h	; 875f
	defb 000h	; 8764

; ----------------------------------------------------------------------
; DATOS puertas_05: Puertas de la sala 0x05: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8765..0x8784  (31 bytes)
DATA_puertas_05:
	defb 005h,006h,003h,000h,019h	; 8765
	defb 005h,006h,003h,080h,019h	; 876a
	defb 011h,01ah,001h,000h,01dh	; 876f
	defb 011h,01ah,001h,080h,01dh	; 8774
	defb 02dh,02eh,002h,000h,01ah	; 8779
	defb 02dh,02eh,002h,080h,01ah	; 877e
	defb 000h	; 8783

; ----------------------------------------------------------------------
; DATOS puertas_06: Puertas de la sala 0x06: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8784..0x8799  (21 bytes)
DATA_puertas_06:
	defb 009h,00ah,003h,000h,031h	; 8784
	defb 015h,01eh,001h,000h,036h	; 8789
	defb 015h,01eh,001h,080h,036h	; 878e
	defb 039h,03ah,008h,080h,011h	; 8793
	defb 000h	; 8798

; ----------------------------------------------------------------------
; DATOS puertas_07: Puertas de la sala 0x07: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8799..0x87ae  (21 bytes)
DATA_puertas_07:
	defb 011h,012h,001h,000h,04ah	; 8799
	defb 019h,01ah,00ah,010h,002h	; 879e
	defb 022h,023h,002h,000h,04ah	; 87a3
	defb 036h,037h,008h,000h,004h	; 87a8
	defb 000h	; 87ad

; ----------------------------------------------------------------------
; DATOS puertas_08: Puertas de la sala 0x08: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x87ae..0x87b9  (11 bytes)
DATA_puertas_08:
	defb 003h,006h,007h,000h,037h	; 87ae
	defb 00dh,012h,006h,000h,03ah	; 87b3
	defb 000h	; 87b8

; ----------------------------------------------------------------------
; DATOS puertas_09: Puertas de la sala 0x09: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x87b9..0x87d3  (26 bytes)
DATA_puertas_09:
	defb 005h,006h,00ch,040h,052h	; 87b9
	defb 00dh,00eh,00ch,040h,056h	; 87be
	defb 055h,056h,009h,020h,055h	; 87c3
	defb 065h,066h,00bh,080h,022h	; 87c8
	defb 072h,073h,00ah,000h,00fh	; 87cd
	defb 000h	; 87d2

; ----------------------------------------------------------------------
; DATOS puertas_0A: Puertas de la sala 0x0A: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x87d3..0x87d9  (6 bytes)
DATA_puertas_0A:
	defb 011h,013h,009h,080h,072h	; 87d3
	defb 000h	; 87d8

; ----------------------------------------------------------------------
; DATOS puertas_0B: Puertas de la sala 0x0B: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x87d9..0x87df  (6 bytes)
DATA_puertas_0B:
	defb 021h,022h,009h,000h,065h	; 87d9
	defb 000h	; 87de

; ----------------------------------------------------------------------
; DATOS puertas_0C: Puertas de la sala 0x0C: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x87df..0x87f4  (21 bytes)
DATA_puertas_0C:
	defb 02ch,030h,00dh,000h,01dh	; 87df
	defb 02dh,02eh,018h,080h,038h	; 87e4
	defb 052h,053h,009h,041h,006h	; 87e9
	defb 056h,057h,009h,041h,00eh	; 87ee
	defb 000h	; 87f3

; ----------------------------------------------------------------------
; DATOS puertas_0D: Puertas de la sala 0x0D: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x87f4..0x8804  (16 bytes)
DATA_puertas_0D:
	defb 005h,006h,017h,000h,005h	; 87f4
	defb 01dh,01fh,00ch,080h,02eh	; 87f9
	defb 035h,036h,017h,000h,035h	; 87fe
	defb 000h	; 8803

; ----------------------------------------------------------------------
; DATOS puertas_0E: Puertas de la sala 0x0E: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8804..0x880f  (11 bytes)
DATA_puertas_0E:
	defb 02dh,02eh,017h,080h,01ch	; 8804
	defb 051h,057h,036h,003h,001h	; 8809
	defb 000h	; 880e

; ----------------------------------------------------------------------
; DATOS puertas_0F: Puertas de la sala 0x0F: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x880f..0x881a  (11 bytes)
DATA_puertas_0F:
	defb 035h,036h,019h,000h,014h	; 880f
	defb 035h,036h,033h,080h,01eh	; 8814
	defb 000h	; 8819

; ----------------------------------------------------------------------
; DATOS puertas_10: Puertas de la sala 0x10: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x881a..0x882a  (16 bytes)
DATA_puertas_10:
	defb 025h,026h,027h,000h,022h	; 881a
	defb 03dh,03eh,034h,080h,004h	; 881f
	defb 04ch,051h,035h,000h,002h	; 8824
	defb 000h	; 8829

; ----------------------------------------------------------------------
; DATOS puertas_11: Puertas de la sala 0x11: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x882a..0x882b  (1 bytes)
DATA_puertas_11:
	defb 000h	; 882a

; ----------------------------------------------------------------------
; DATOS puertas_12: Puertas de la sala 0x12: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x882b..0x8836  (11 bytes)
DATA_puertas_12:
	defb 011h,012h,016h,080h,006h	; 882b
	defb 051h,053h,026h,080h,025h	; 8830
	defb 000h	; 8835

; ----------------------------------------------------------------------
; DATOS puertas_13: Puertas de la sala 0x13: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8836..0x8846  (16 bytes)
DATA_puertas_13:
	defb 002h,003h,014h,000h,042h	; 8836
	defb 010h,017h,015h,000h,035h	; 883b
	defb 027h,029h,028h,008h,002h	; 8840
	defb 000h	; 8845

; ----------------------------------------------------------------------
; DATOS puertas_14: Puertas de la sala 0x14: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8846..0x8851  (11 bytes)
DATA_puertas_14:
	defb 02dh,02eh,045h,082h,003h	; 8846
	defb 03ch,040h,013h,000h,002h	; 884b
	defb 000h	; 8850

; ----------------------------------------------------------------------
; DATOS puertas_15: Puertas de la sala 0x15: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8851..0x8861  (16 bytes)
DATA_puertas_15:
	defb 005h,006h,016h,080h,016h	; 8851
	defb 033h,037h,013h,080h,014h	; 8856
	defb 033h,037h,013h,000h,014h	; 885b
	defb 000h	; 8860

; ----------------------------------------------------------------------
; DATOS puertas_16: Puertas de la sala 0x16: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8861..0x8871  (16 bytes)
DATA_puertas_16:
	defb 005h,006h,012h,000h,011h	; 8861
	defb 005h,006h,012h,080h,011h	; 8866
	defb 015h,016h,015h,080h,006h	; 886b
	defb 000h	; 8870

; ----------------------------------------------------------------------
; DATOS puertas_17: Puertas de la sala 0x17: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8871..0x8881  (16 bytes)
DATA_puertas_17:
	defb 005h,006h,00dh,080h,005h	; 8871
	defb 01bh,01dh,00eh,000h,02eh	; 8876
	defb 035h,036h,00dh,080h,035h	; 887b
	defb 000h	; 8880

; ----------------------------------------------------------------------
; DATOS puertas_18: Puertas de la sala 0x18: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8881..0x888c  (11 bytes)
DATA_puertas_18:
	defb 001h,003h,037h,000h,074h	; 8881
	defb 035h,039h,00ch,000h,02dh	; 8886
	defb 000h	; 888b

; ----------------------------------------------------------------------
; DATOS puertas_19: Puertas de la sala 0x19: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x888c..0x8892  (6 bytes)
DATA_puertas_19:
	defb 015h,016h,00fh,080h,035h	; 888c
	defb 000h	; 8891

; ----------------------------------------------------------------------
; DATOS puertas_1A: Puertas de la sala 0x1A: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8892..0x889d  (11 bytes)
DATA_puertas_1A:
	defb 011h,012h,01bh,000h,016h	; 8892
	defb 011h,012h,01bh,080h,016h	; 8897
	defb 000h	; 889c

; ----------------------------------------------------------------------
; DATOS puertas_1B: Puertas de la sala 0x1B: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x889d..0x88ad  (16 bytes)
DATA_puertas_1B:
	defb 015h,016h,01ah,080h,012h	; 889d
	defb 02dh,02eh,01ch,000h,00eh	; 88a2
	defb 02dh,02eh,01ch,080h,00eh	; 88a7
	defb 000h	; 88ac

; ----------------------------------------------------------------------
; DATOS puertas_1C: Puertas de la sala 0x1C: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x88ad..0x88bd  (16 bytes)
DATA_puertas_1C:
	defb 001h,002h,01dh,000h,01ah	; 88ad
	defb 001h,002h,01dh,080h,01ah	; 88b2
	defb 00dh,00eh,01bh,000h,02eh	; 88b7
	defb 000h	; 88bc

; ----------------------------------------------------------------------
; DATOS puertas_1D: Puertas de la sala 0x1D: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x88bd..0x88cd  (16 bytes)
DATA_puertas_1D:
	defb 019h,01ah,01ch,000h,002h	; 88bd
	defb 021h,022h,01eh,000h,00ah	; 88c2
	defb 021h,022h,01eh,080h,00ah	; 88c7
	defb 000h	; 88cc

; ----------------------------------------------------------------------
; DATOS puertas_1E: Puertas de la sala 0x1E: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x88cd..0x88dd  (16 bytes)
DATA_puertas_1E:
	defb 009h,00ah,01dh,000h,022h	; 88cd
	defb 015h,016h,01fh,080h,002h	; 88d2
	defb 069h,06bh,02ch,000h,01eh	; 88d7
	defb 000h	; 88dc

; ----------------------------------------------------------------------
; DATOS puertas_1F: Puertas de la sala 0x1F: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x88dd..0x88fc  (31 bytes)
DATA_puertas_1F:
	defb 001h,002h,01eh,000h,016h	; 88dd
	defb 001h,002h,01eh,080h,016h	; 88e2
	defb 009h,00ah,020h,000h,002h	; 88e7
	defb 011h,012h,021h,000h,002h	; 88ec
	defb 019h,01ah,022h,000h,002h	; 88f1
	defb 021h,022h,023h,000h,002h	; 88f6
	defb 000h	; 88fb

; ----------------------------------------------------------------------
; DATOS puertas_20: Puertas de la sala 0x20: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x88fc..0x8907  (11 bytes)
DATA_puertas_20:
	defb 001h,002h,01fh,000h,00ah	; 88fc
	defb 001h,002h,01fh,080h,00ah	; 8901
	defb 000h	; 8906

; ----------------------------------------------------------------------
; DATOS puertas_21: Puertas de la sala 0x21: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8907..0x8912  (11 bytes)
DATA_puertas_21:
	defb 001h,002h,01fh,000h,012h	; 8907
	defb 001h,002h,01fh,080h,012h	; 890c
	defb 000h	; 8911

; ----------------------------------------------------------------------
; DATOS puertas_22: Puertas de la sala 0x22: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8912..0x891d  (11 bytes)
DATA_puertas_22:
	defb 001h,002h,01fh,000h,01ah	; 8912
	defb 001h,002h,01fh,080h,01ah	; 8917
	defb 000h	; 891c

; ----------------------------------------------------------------------
; DATOS puertas_23: Puertas de la sala 0x23: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x891d..0x8932  (21 bytes)
DATA_puertas_23:
	defb 001h,002h,01fh,000h,022h	; 891d
	defb 001h,002h,01fh,080h,022h	; 8922
	defb 019h,01ah,024h,000h,01ah	; 8927
	defb 019h,01ah,024h,080h,01ah	; 892c
	defb 000h	; 8931

; ----------------------------------------------------------------------
; DATOS puertas_24: Puertas de la sala 0x24: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8932..0x893d  (11 bytes)
DATA_puertas_24:
	defb 019h,01ah,023h,080h,01ah	; 8932
	defb 021h,023h,029h,000h,002h	; 8937
	defb 000h	; 893c

; ----------------------------------------------------------------------
; DATOS puertas_25: Puertas de la sala 0x25: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x893d..0x893e  (1 bytes)
DATA_puertas_25:
	defb 000h	; 893d

; ----------------------------------------------------------------------
; DATOS puertas_26: Puertas de la sala 0x26: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x893e..0x8944  (6 bytes)
DATA_puertas_26:
	defb 024h,026h,012h,000h,052h	; 893e
	defb 000h	; 8943

; ----------------------------------------------------------------------
; DATOS puertas_27: Puertas de la sala 0x27: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8944..0x894f  (11 bytes)
DATA_puertas_27:
	defb 001h,002h,01ah,015h,004h	; 8944
	defb 021h,022h,010h,080h,025h	; 8949
	defb 000h	; 894e

; ----------------------------------------------------------------------
; DATOS puertas_28: Puertas de la sala 0x28: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x894f..0x8950  (1 bytes)
DATA_puertas_28:
	defb 000h	; 894f

; ----------------------------------------------------------------------
; DATOS puertas_29: Puertas de la sala 0x29: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8950..0x8960  (16 bytes)
DATA_puertas_29:
	defb 001h,003h,024h,000h,021h	; 8950
	defb 001h,003h,024h,080h,021h	; 8955
	defb 011h,013h,02ah,000h,012h	; 895a
	defb 000h	; 895f

; ----------------------------------------------------------------------
; DATOS puertas_2A: Puertas de la sala 0x2A: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8960..0x8970  (16 bytes)
DATA_puertas_2A:
	defb 009h,00bh,02bh,000h,002h	; 8960
	defb 011h,013h,029h,000h,012h	; 8965
	defb 011h,013h,029h,080h,012h	; 896a
	defb 000h	; 896f

; ----------------------------------------------------------------------
; DATOS puertas_2B: Puertas de la sala 0x2B: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8970..0x8980  (16 bytes)
DATA_puertas_2B:
	defb 001h,003h,02ah,000h,00ah	; 8970
	defb 001h,003h,02ah,080h,00ah	; 8975
	defb 02dh,02fh,02dh,000h,012h	; 897a
	defb 000h	; 897f

; ----------------------------------------------------------------------
; DATOS puertas_2C: Puertas de la sala 0x2C: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8980..0x8990  (16 bytes)
DATA_puertas_2C:
	defb 005h,007h,02eh,000h,002h	; 8980
	defb 01dh,01fh,01eh,000h,06ah	; 8985
	defb 01dh,01fh,01eh,080h,06ah	; 898a
	defb 000h	; 898f

; ----------------------------------------------------------------------
; DATOS puertas_2D: Puertas de la sala 0x2D: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8990..0x89a0  (16 bytes)
DATA_puertas_2D:
	defb 005h,007h,02fh,000h,002h	; 8990
	defb 011h,013h,02bh,000h,02eh	; 8995
	defb 011h,013h,02bh,080h,02eh	; 899a
	defb 000h	; 899f

; ----------------------------------------------------------------------
; DATOS puertas_2E: Puertas de la sala 0x2E: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x89a0..0x89ab  (11 bytes)
DATA_puertas_2E:
	defb 001h,003h,02ch,000h,006h	; 89a0
	defb 001h,003h,02ch,080h,006h	; 89a5
	defb 000h	; 89aa

; ----------------------------------------------------------------------
; DATOS puertas_2F: Puertas de la sala 0x2F: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x89ab..0x89c5  (26 bytes)
DATA_puertas_2F:
	defb 001h,003h,02dh,000h,006h	; 89ab
	defb 001h,003h,02dh,080h,006h	; 89b0
	defb 031h,033h,030h,000h,01eh	; 89b5
	defb 035h,037h,031h,000h,01eh	; 89ba
	defb 039h,03bh,032h,000h,01eh	; 89bf
	defb 000h	; 89c4

; ----------------------------------------------------------------------
; DATOS puertas_30: Puertas de la sala 0x30: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x89c5..0x89d0  (11 bytes)
DATA_puertas_30:
	defb 01dh,01eh,02fh,000h,032h	; 89c5
	defb 01dh,01eh,02fh,080h,032h	; 89ca
	defb 000h	; 89cf

; ----------------------------------------------------------------------
; DATOS puertas_31: Puertas de la sala 0x31: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x89d0..0x89db  (11 bytes)
DATA_puertas_31:
	defb 01dh,01eh,02fh,000h,036h	; 89d0
	defb 01dh,01eh,02fh,080h,036h	; 89d5
	defb 000h	; 89da

; ----------------------------------------------------------------------
; DATOS puertas_32: Puertas de la sala 0x32: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x89db..0x89eb  (16 bytes)
DATA_puertas_32:
	defb 005h,007h,028h,008h,020h	; 89db
	defb 01dh,01eh,02fh,000h,03ah	; 89e0
	defb 01dh,01eh,02fh,080h,03ah	; 89e5
	defb 000h	; 89ea

; ----------------------------------------------------------------------
; DATOS puertas_33: Puertas de la sala 0x33: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x89eb..0x89f6  (11 bytes)
DATA_puertas_33:
	defb 005h,006h,034h,000h,019h	; 89eb
	defb 01dh,01eh,00fh,000h,036h	; 89f0
	defb 000h	; 89f5

; ----------------------------------------------------------------------
; DATOS puertas_34: Puertas de la sala 0x34: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x89f6..0x8a06  (16 bytes)
DATA_puertas_34:
	defb 001h,007h,010h,000h,03eh	; 89f6
	defb 001h,007h,010h,080h,03eh	; 89fb
	defb 019h,01ah,033h,000h,005h	; 8a00
	defb 000h	; 8a05

; ----------------------------------------------------------------------
; DATOS puertas_35: Puertas de la sala 0x35: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8a06..0x8a11  (11 bytes)
DATA_puertas_35:
	defb 001h,008h,010h,000h,050h	; 8a06
	defb 01dh,01fh,036h,080h,05dh	; 8a0b
	defb 000h	; 8a10

; ----------------------------------------------------------------------
; DATOS puertas_36: Puertas de la sala 0x36: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8a11..0x8a1c  (11 bytes)
DATA_puertas_36:
	defb 001h,004h,00eh,002h,054h	; 8a11
	defb 05dh,05eh,035h,000h,01eh	; 8a16
	defb 000h	; 8a1b

; ----------------------------------------------------------------------
; DATOS puertas_37: Puertas de la sala 0x37: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8a1c..0x8a6d  (81 bytes)
DATA_puertas_37:
	defb 001h,007h,046h,080h,004h	; 8a1c
	defb 009h,00fh,047h,080h,004h	; 8a21
	defb 011h,017h,048h,080h,004h	; 8a26
	defb 019h,01fh,049h,080h,004h	; 8a2b
	defb 021h,027h,04ah,080h,004h	; 8a30
	defb 029h,02fh,04bh,080h,004h	; 8a35
	defb 031h,037h,04ch,080h,004h	; 8a3a
	defb 039h,03fh,04dh,080h,004h	; 8a3f
	defb 041h,047h,04eh,080h,004h	; 8a44
	defb 049h,04fh,04fh,080h,004h	; 8a49
	defb 051h,057h,050h,080h,004h	; 8a4e
	defb 059h,05fh,051h,080h,004h	; 8a53
	defb 061h,067h,052h,080h,004h	; 8a58
	defb 069h,06fh,053h,080h,004h	; 8a5d
	defb 071h,077h,054h,080h,004h	; 8a62
	defb 074h,076h,018h,000h,002h	; 8a67
	defb 000h	; 8a6c

; ----------------------------------------------------------------------
; DATOS puertas_38: Puertas de la sala 0x38: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8a6d..0x8b04  (151 bytes)
DATA_puertas_38:
	defb 001h,007h,046h,000h,00ch	; 8a6d
	defb 001h,007h,046h,080h,00ch	; 8a72
	defb 009h,00fh,047h,000h,00ch	; 8a77
	defb 009h,00fh,047h,080h,00ch	; 8a7c
	defb 011h,017h,048h,000h,00ch	; 8a81
	defb 011h,017h,048h,080h,00ch	; 8a86
	defb 019h,01fh,049h,000h,00ch	; 8a8b
	defb 019h,01fh,049h,080h,00ch	; 8a90
	defb 021h,027h,04ah,000h,00ch	; 8a95
	defb 021h,027h,04ah,080h,00ch	; 8a9a
	defb 029h,02fh,04bh,000h,00ch	; 8a9f
	defb 029h,02fh,04bh,080h,00ch	; 8aa4
	defb 031h,037h,04ch,000h,00ch	; 8aa9
	defb 031h,037h,04ch,080h,00ch	; 8aae
	defb 039h,03fh,04dh,000h,00ch	; 8ab3
	defb 039h,03fh,04dh,080h,00ch	; 8ab8
	defb 041h,047h,04eh,000h,00ch	; 8abd
	defb 041h,047h,04eh,080h,00ch	; 8ac2
	defb 049h,04fh,04fh,000h,00ch	; 8ac7
	defb 049h,04fh,04fh,080h,00ch	; 8acc
	defb 051h,057h,050h,000h,00ch	; 8ad1
	defb 051h,057h,050h,080h,00ch	; 8ad6
	defb 059h,05fh,051h,000h,00ch	; 8adb
	defb 059h,05fh,051h,080h,00ch	; 8ae0
	defb 061h,067h,052h,000h,00ch	; 8ae5
	defb 061h,067h,052h,080h,00ch	; 8aea
	defb 069h,06fh,053h,000h,00ch	; 8aef
	defb 069h,06fh,053h,080h,00ch	; 8af4
	defb 071h,077h,054h,000h,00ch	; 8af9
	defb 071h,077h,054h,080h,00ch	; 8afe
	defb 000h	; 8b03

; ----------------------------------------------------------------------
; DATOS puertas_39: Puertas de la sala 0x39: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8b04..0x8b9b  (151 bytes)
DATA_puertas_39:
	defb 001h,007h,046h,000h,014h	; 8b04
	defb 001h,007h,046h,080h,014h	; 8b09
	defb 009h,00fh,047h,000h,014h	; 8b0e
	defb 009h,00fh,047h,080h,014h	; 8b13
	defb 011h,017h,048h,000h,014h	; 8b18
	defb 011h,017h,048h,080h,014h	; 8b1d
	defb 019h,01fh,049h,000h,014h	; 8b22
	defb 019h,01fh,049h,080h,014h	; 8b27
	defb 021h,027h,04ah,000h,014h	; 8b2c
	defb 021h,027h,04ah,080h,014h	; 8b31
	defb 029h,02fh,04bh,000h,014h	; 8b36
	defb 029h,02fh,04bh,080h,014h	; 8b3b
	defb 031h,037h,04ch,000h,014h	; 8b40
	defb 031h,037h,04ch,080h,014h	; 8b45
	defb 039h,03fh,04dh,000h,014h	; 8b4a
	defb 039h,03fh,04dh,080h,014h	; 8b4f
	defb 041h,047h,04eh,000h,014h	; 8b54
	defb 041h,047h,04eh,080h,014h	; 8b59
	defb 049h,04fh,04fh,000h,014h	; 8b5e
	defb 049h,04fh,04fh,080h,014h	; 8b63
	defb 051h,057h,050h,000h,014h	; 8b68
	defb 051h,057h,050h,080h,014h	; 8b6d
	defb 059h,05fh,051h,000h,014h	; 8b72
	defb 059h,05fh,051h,080h,014h	; 8b77
	defb 061h,067h,052h,000h,014h	; 8b7c
	defb 061h,067h,052h,080h,014h	; 8b81
	defb 069h,06fh,053h,000h,014h	; 8b86
	defb 069h,06fh,053h,080h,014h	; 8b8b
	defb 071h,077h,054h,000h,014h	; 8b90
	defb 071h,077h,054h,080h,014h	; 8b95
	defb 000h	; 8b9a

; ----------------------------------------------------------------------
; DATOS puertas_3A: Puertas de la sala 0x3A: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8b9b..0x8c32  (151 bytes)
DATA_puertas_3A:
	defb 001h,007h,046h,000h,01ch	; 8b9b
	defb 001h,007h,046h,080h,01ch	; 8ba0
	defb 009h,00fh,047h,000h,01ch	; 8ba5
	defb 009h,00fh,047h,080h,01ch	; 8baa
	defb 011h,017h,048h,000h,01ch	; 8baf
	defb 011h,017h,048h,080h,01ch	; 8bb4
	defb 019h,01fh,049h,000h,01ch	; 8bb9
	defb 019h,01fh,049h,080h,01ch	; 8bbe
	defb 021h,027h,04ah,000h,01ch	; 8bc3
	defb 021h,027h,04ah,080h,01ch	; 8bc8
	defb 029h,02fh,04bh,000h,01ch	; 8bcd
	defb 029h,02fh,04bh,080h,01ch	; 8bd2
	defb 031h,037h,04ch,000h,01ch	; 8bd7
	defb 031h,037h,04ch,080h,01ch	; 8bdc
	defb 039h,03fh,04dh,000h,01ch	; 8be1
	defb 039h,03fh,04dh,080h,01ch	; 8be6
	defb 041h,047h,04eh,000h,01ch	; 8beb
	defb 041h,047h,04eh,080h,01ch	; 8bf0
	defb 049h,04fh,04fh,000h,01ch	; 8bf5
	defb 049h,04fh,04fh,080h,01ch	; 8bfa
	defb 051h,057h,050h,000h,01ch	; 8bff
	defb 051h,057h,050h,080h,01ch	; 8c04
	defb 059h,05fh,051h,000h,01ch	; 8c09
	defb 059h,05fh,051h,080h,01ch	; 8c0e
	defb 061h,067h,052h,000h,01ch	; 8c13
	defb 061h,067h,052h,080h,01ch	; 8c18
	defb 069h,06fh,053h,000h,01ch	; 8c1d
	defb 069h,06fh,053h,080h,01ch	; 8c22
	defb 071h,077h,054h,000h,01ch	; 8c27
	defb 071h,077h,054h,080h,01ch	; 8c2c
	defb 000h	; 8c31

; ----------------------------------------------------------------------
; DATOS puertas_3B: Puertas de la sala 0x3B: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8c32..0x8cc9  (151 bytes)
DATA_puertas_3B:
	defb 001h,007h,046h,000h,024h	; 8c32
	defb 001h,007h,046h,080h,024h	; 8c37
	defb 009h,00fh,047h,000h,024h	; 8c3c
	defb 009h,00fh,047h,080h,024h	; 8c41
	defb 011h,017h,048h,000h,024h	; 8c46
	defb 011h,017h,048h,080h,024h	; 8c4b
	defb 019h,01fh,049h,000h,024h	; 8c50
	defb 019h,01fh,049h,080h,024h	; 8c55
	defb 021h,027h,04ah,000h,024h	; 8c5a
	defb 021h,027h,04ah,080h,024h	; 8c5f
	defb 029h,02fh,04bh,000h,024h	; 8c64
	defb 029h,02fh,04bh,080h,024h	; 8c69
	defb 031h,037h,04ch,000h,024h	; 8c6e
	defb 031h,037h,04ch,080h,024h	; 8c73
	defb 039h,03fh,04dh,000h,024h	; 8c78
	defb 039h,03fh,04dh,080h,024h	; 8c7d
	defb 041h,047h,04eh,000h,024h	; 8c82
	defb 041h,047h,04eh,080h,024h	; 8c87
	defb 049h,04fh,04fh,000h,024h	; 8c8c
	defb 049h,04fh,04fh,080h,024h	; 8c91
	defb 051h,057h,050h,000h,024h	; 8c96
	defb 051h,057h,050h,080h,024h	; 8c9b
	defb 059h,05fh,051h,000h,024h	; 8ca0
	defb 059h,05fh,051h,080h,024h	; 8ca5
	defb 061h,067h,052h,000h,024h	; 8caa
	defb 061h,067h,052h,080h,024h	; 8caf
	defb 069h,06fh,053h,000h,024h	; 8cb4
	defb 069h,06fh,053h,080h,024h	; 8cb9
	defb 071h,077h,054h,000h,024h	; 8cbe
	defb 071h,077h,054h,080h,024h	; 8cc3
	defb 000h	; 8cc8

; ----------------------------------------------------------------------
; DATOS puertas_3C: Puertas de la sala 0x3C: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8cc9..0x8d60  (151 bytes)
DATA_puertas_3C:
	defb 001h,007h,046h,000h,02ch	; 8cc9
	defb 001h,007h,046h,080h,02ch	; 8cce
	defb 009h,00fh,047h,000h,02ch	; 8cd3
	defb 009h,00fh,047h,080h,02ch	; 8cd8
	defb 011h,017h,048h,000h,02ch	; 8cdd
	defb 011h,017h,048h,080h,02ch	; 8ce2
	defb 019h,01fh,049h,000h,02ch	; 8ce7
	defb 019h,01fh,049h,080h,02ch	; 8cec
	defb 021h,027h,04ah,000h,02ch	; 8cf1
	defb 021h,027h,04ah,080h,02ch	; 8cf6
	defb 029h,02fh,04bh,000h,02ch	; 8cfb
	defb 029h,02fh,04bh,080h,02ch	; 8d00
	defb 031h,037h,04ch,000h,02ch	; 8d05
	defb 031h,037h,04ch,080h,02ch	; 8d0a
	defb 039h,03fh,04dh,000h,02ch	; 8d0f
	defb 039h,03fh,04dh,080h,02ch	; 8d14
	defb 041h,047h,04eh,000h,02ch	; 8d19
	defb 041h,047h,04eh,080h,02ch	; 8d1e
	defb 049h,04fh,04fh,000h,02ch	; 8d23
	defb 049h,04fh,04fh,080h,02ch	; 8d28
	defb 051h,057h,050h,000h,02ch	; 8d2d
	defb 051h,057h,050h,080h,02ch	; 8d32
	defb 059h,05fh,051h,000h,02ch	; 8d37
	defb 059h,05fh,051h,080h,02ch	; 8d3c
	defb 061h,067h,052h,000h,02ch	; 8d41
	defb 061h,067h,052h,080h,02ch	; 8d46
	defb 069h,06fh,053h,000h,02ch	; 8d4b
	defb 069h,06fh,053h,080h,02ch	; 8d50
	defb 071h,077h,054h,000h,02ch	; 8d55
	defb 071h,077h,054h,080h,02ch	; 8d5a
	defb 000h	; 8d5f

; ----------------------------------------------------------------------
; DATOS puertas_3D: Puertas de la sala 0x3D: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8d60..0x8df7  (151 bytes)
DATA_puertas_3D:
	defb 001h,007h,046h,000h,034h	; 8d60
	defb 001h,007h,046h,080h,034h	; 8d65
	defb 009h,00fh,047h,000h,034h	; 8d6a
	defb 009h,00fh,047h,080h,034h	; 8d6f
	defb 011h,017h,048h,000h,034h	; 8d74
	defb 011h,017h,048h,080h,034h	; 8d79
	defb 019h,01fh,049h,000h,034h	; 8d7e
	defb 019h,01fh,049h,080h,034h	; 8d83
	defb 021h,027h,04ah,000h,034h	; 8d88
	defb 021h,027h,04ah,080h,034h	; 8d8d
	defb 029h,02fh,04bh,000h,034h	; 8d92
	defb 029h,02fh,04bh,080h,034h	; 8d97
	defb 031h,037h,04ch,000h,034h	; 8d9c
	defb 031h,037h,04ch,080h,034h	; 8da1
	defb 039h,03fh,04dh,000h,034h	; 8da6
	defb 039h,03fh,04dh,080h,034h	; 8dab
	defb 041h,047h,04eh,000h,034h	; 8db0
	defb 041h,047h,04eh,080h,034h	; 8db5
	defb 049h,04fh,04fh,000h,034h	; 8dba
	defb 049h,04fh,04fh,080h,034h	; 8dbf
	defb 051h,057h,050h,000h,034h	; 8dc4
	defb 051h,057h,050h,080h,034h	; 8dc9
	defb 059h,05fh,051h,000h,034h	; 8dce
	defb 059h,05fh,051h,080h,034h	; 8dd3
	defb 061h,067h,052h,000h,034h	; 8dd8
	defb 061h,067h,052h,080h,034h	; 8ddd
	defb 069h,06fh,053h,000h,034h	; 8de2
	defb 069h,06fh,053h,080h,034h	; 8de7
	defb 071h,077h,054h,000h,034h	; 8dec
	defb 071h,077h,054h,080h,034h	; 8df1
	defb 000h	; 8df6

; ----------------------------------------------------------------------
; DATOS puertas_3E: Puertas de la sala 0x3E: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8df7..0x8e8e  (151 bytes)
DATA_puertas_3E:
	defb 001h,007h,046h,000h,03ch	; 8df7
	defb 001h,007h,046h,080h,03ch	; 8dfc
	defb 009h,00fh,047h,000h,03ch	; 8e01
	defb 009h,00fh,047h,080h,03ch	; 8e06
	defb 011h,017h,048h,000h,03ch	; 8e0b
	defb 011h,017h,048h,080h,03ch	; 8e10
	defb 019h,01fh,049h,000h,03ch	; 8e15
	defb 019h,01fh,049h,080h,03ch	; 8e1a
	defb 021h,027h,04ah,000h,03ch	; 8e1f
	defb 021h,027h,04ah,080h,03ch	; 8e24
	defb 029h,02fh,04bh,000h,03ch	; 8e29
	defb 029h,02fh,04bh,080h,03ch	; 8e2e
	defb 031h,037h,04ch,000h,03ch	; 8e33
	defb 031h,037h,04ch,080h,03ch	; 8e38
	defb 039h,03fh,04dh,000h,03ch	; 8e3d
	defb 039h,03fh,04dh,080h,03ch	; 8e42
	defb 041h,047h,04eh,000h,03ch	; 8e47
	defb 041h,047h,04eh,080h,03ch	; 8e4c
	defb 049h,04fh,04fh,000h,03ch	; 8e51
	defb 049h,04fh,04fh,080h,03ch	; 8e56
	defb 051h,057h,050h,000h,03ch	; 8e5b
	defb 051h,057h,050h,080h,03ch	; 8e60
	defb 059h,05fh,051h,000h,03ch	; 8e65
	defb 059h,05fh,051h,080h,03ch	; 8e6a
	defb 061h,067h,052h,000h,03ch	; 8e6f
	defb 061h,067h,052h,080h,03ch	; 8e74
	defb 069h,06fh,053h,000h,03ch	; 8e79
	defb 069h,06fh,053h,080h,03ch	; 8e7e
	defb 071h,077h,054h,000h,03ch	; 8e83
	defb 071h,077h,054h,080h,03ch	; 8e88
	defb 000h	; 8e8d

; ----------------------------------------------------------------------
; DATOS puertas_3F: Puertas de la sala 0x3F: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8e8e..0x8f25  (151 bytes)
DATA_puertas_3F:
	defb 001h,007h,046h,000h,044h	; 8e8e
	defb 001h,007h,046h,080h,044h	; 8e93
	defb 009h,00fh,047h,000h,044h	; 8e98
	defb 009h,00fh,047h,080h,044h	; 8e9d
	defb 011h,017h,048h,000h,044h	; 8ea2
	defb 011h,017h,048h,080h,044h	; 8ea7
	defb 019h,01fh,049h,000h,044h	; 8eac
	defb 019h,01fh,049h,080h,044h	; 8eb1
	defb 021h,027h,04ah,000h,044h	; 8eb6
	defb 021h,027h,04ah,080h,044h	; 8ebb
	defb 029h,02fh,04bh,000h,044h	; 8ec0
	defb 029h,02fh,04bh,080h,044h	; 8ec5
	defb 031h,037h,04ch,000h,044h	; 8eca
	defb 031h,037h,04ch,080h,044h	; 8ecf
	defb 039h,03fh,04dh,000h,044h	; 8ed4
	defb 039h,03fh,04dh,080h,044h	; 8ed9
	defb 041h,047h,04eh,000h,044h	; 8ede
	defb 041h,047h,04eh,080h,044h	; 8ee3
	defb 049h,04fh,04fh,000h,044h	; 8ee8
	defb 049h,04fh,04fh,080h,044h	; 8eed
	defb 051h,057h,050h,000h,044h	; 8ef2
	defb 051h,057h,050h,080h,044h	; 8ef7
	defb 059h,05fh,051h,000h,044h	; 8efc
	defb 059h,05fh,051h,080h,044h	; 8f01
	defb 061h,067h,052h,000h,044h	; 8f06
	defb 061h,067h,052h,080h,044h	; 8f0b
	defb 069h,06fh,053h,000h,044h	; 8f10
	defb 069h,06fh,053h,080h,044h	; 8f15
	defb 071h,077h,054h,000h,044h	; 8f1a
	defb 071h,077h,054h,080h,044h	; 8f1f
	defb 000h	; 8f24

; ----------------------------------------------------------------------
; DATOS puertas_40: Puertas de la sala 0x40: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8f25..0x8fbc  (151 bytes)
DATA_puertas_40:
	defb 001h,007h,046h,000h,04ch	; 8f25
	defb 001h,007h,046h,080h,04ch	; 8f2a
	defb 009h,00fh,047h,000h,04ch	; 8f2f
	defb 009h,00fh,047h,080h,04ch	; 8f34
	defb 011h,017h,048h,000h,04ch	; 8f39
	defb 011h,017h,048h,080h,04ch	; 8f3e
	defb 019h,01fh,049h,000h,04ch	; 8f43
	defb 019h,01fh,049h,080h,04ch	; 8f48
	defb 021h,027h,04ah,000h,04ch	; 8f4d
	defb 021h,027h,04ah,080h,04ch	; 8f52
	defb 029h,02fh,04bh,000h,04ch	; 8f57
	defb 029h,02fh,04bh,080h,04ch	; 8f5c
	defb 031h,037h,04ch,000h,04ch	; 8f61
	defb 031h,037h,04ch,080h,04ch	; 8f66
	defb 039h,03fh,04dh,000h,04ch	; 8f6b
	defb 039h,03fh,04dh,080h,04ch	; 8f70
	defb 041h,047h,04eh,000h,04ch	; 8f75
	defb 041h,047h,04eh,080h,04ch	; 8f7a
	defb 049h,04fh,04fh,000h,04ch	; 8f7f
	defb 049h,04fh,04fh,080h,04ch	; 8f84
	defb 051h,057h,050h,000h,04ch	; 8f89
	defb 051h,057h,050h,080h,04ch	; 8f8e
	defb 059h,05fh,051h,000h,04ch	; 8f93
	defb 059h,05fh,051h,080h,04ch	; 8f98
	defb 061h,067h,052h,000h,04ch	; 8f9d
	defb 061h,067h,052h,080h,04ch	; 8fa2
	defb 069h,06fh,053h,000h,04ch	; 8fa7
	defb 069h,06fh,053h,080h,04ch	; 8fac
	defb 071h,077h,054h,000h,04ch	; 8fb1
	defb 071h,077h,054h,080h,04ch	; 8fb6
	defb 000h	; 8fbb

; ----------------------------------------------------------------------
; DATOS puertas_41: Puertas de la sala 0x41: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x8fbc..0x9053  (151 bytes)
DATA_puertas_41:
	defb 001h,007h,046h,000h,054h	; 8fbc
	defb 001h,007h,046h,080h,054h	; 8fc1
	defb 009h,00fh,047h,000h,054h	; 8fc6
	defb 009h,00fh,047h,080h,054h	; 8fcb
	defb 011h,017h,048h,000h,054h	; 8fd0
	defb 011h,017h,048h,080h,054h	; 8fd5
	defb 019h,01fh,049h,000h,054h	; 8fda
	defb 019h,01fh,049h,080h,054h	; 8fdf
	defb 021h,027h,04ah,000h,054h	; 8fe4
	defb 021h,027h,04ah,080h,054h	; 8fe9
	defb 029h,02fh,04bh,000h,054h	; 8fee
	defb 029h,02fh,04bh,080h,054h	; 8ff3
	defb 031h,037h,04ch,000h,054h	; 8ff8
	defb 031h,037h,04ch,080h,054h	; 8ffd
	defb 039h,03fh,04dh,000h,054h	; 9002
	defb 039h,03fh,04dh,080h,054h	; 9007
	defb 041h,047h,04eh,000h,054h	; 900c
	defb 041h,047h,04eh,080h,054h	; 9011
	defb 049h,04fh,04fh,000h,054h	; 9016
	defb 049h,04fh,04fh,080h,054h	; 901b
	defb 051h,057h,050h,000h,054h	; 9020
	defb 051h,057h,050h,080h,054h	; 9025
	defb 059h,05fh,051h,000h,054h	; 902a
	defb 059h,05fh,051h,080h,054h	; 902f
	defb 061h,067h,052h,000h,054h	; 9034
	defb 061h,067h,052h,080h,054h	; 9039
	defb 069h,06fh,053h,000h,054h	; 903e
	defb 069h,06fh,053h,080h,054h	; 9043
	defb 071h,077h,054h,000h,054h	; 9048
	defb 071h,077h,054h,080h,054h	; 904d
	defb 000h	; 9052

; ----------------------------------------------------------------------
; DATOS puertas_42: Puertas de la sala 0x42: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9053..0x90ea  (151 bytes)
DATA_puertas_42:
	defb 001h,007h,046h,000h,05ch	; 9053
	defb 001h,007h,046h,080h,05ch	; 9058
	defb 009h,00fh,047h,000h,05ch	; 905d
	defb 009h,00fh,047h,080h,05ch	; 9062
	defb 011h,017h,048h,000h,05ch	; 9067
	defb 011h,017h,048h,080h,05ch	; 906c
	defb 019h,01fh,049h,000h,05ch	; 9071
	defb 019h,01fh,049h,080h,05ch	; 9076
	defb 021h,027h,04ah,000h,05ch	; 907b
	defb 021h,027h,04ah,080h,05ch	; 9080
	defb 029h,02fh,04bh,000h,05ch	; 9085
	defb 029h,02fh,04bh,080h,05ch	; 908a
	defb 031h,037h,04ch,000h,05ch	; 908f
	defb 031h,037h,04ch,080h,05ch	; 9094
	defb 039h,03fh,04dh,000h,05ch	; 9099
	defb 039h,03fh,04dh,080h,05ch	; 909e
	defb 041h,047h,04eh,000h,05ch	; 90a3
	defb 041h,047h,04eh,080h,05ch	; 90a8
	defb 049h,04fh,04fh,000h,05ch	; 90ad
	defb 049h,04fh,04fh,080h,05ch	; 90b2
	defb 051h,057h,050h,000h,05ch	; 90b7
	defb 051h,057h,050h,080h,05ch	; 90bc
	defb 059h,05fh,051h,000h,05ch	; 90c1
	defb 059h,05fh,051h,080h,05ch	; 90c6
	defb 061h,067h,052h,000h,05ch	; 90cb
	defb 061h,067h,052h,080h,05ch	; 90d0
	defb 069h,06fh,053h,000h,05ch	; 90d5
	defb 069h,06fh,053h,080h,05ch	; 90da
	defb 071h,077h,054h,000h,05ch	; 90df
	defb 071h,077h,054h,080h,05ch	; 90e4
	defb 000h	; 90e9

; ----------------------------------------------------------------------
; DATOS puertas_43: Puertas de la sala 0x43: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x90ea..0x9181  (151 bytes)
DATA_puertas_43:
	defb 001h,007h,046h,000h,064h	; 90ea
	defb 001h,007h,046h,080h,064h	; 90ef
	defb 009h,00fh,047h,000h,064h	; 90f4
	defb 009h,00fh,047h,080h,064h	; 90f9
	defb 011h,017h,048h,000h,064h	; 90fe
	defb 011h,017h,048h,080h,064h	; 9103
	defb 019h,01fh,049h,000h,064h	; 9108
	defb 019h,01fh,049h,080h,064h	; 910d
	defb 021h,027h,04ah,000h,064h	; 9112
	defb 021h,027h,04ah,080h,064h	; 9117
	defb 029h,02fh,04bh,000h,064h	; 911c
	defb 029h,02fh,04bh,080h,064h	; 9121
	defb 031h,037h,04ch,000h,064h	; 9126
	defb 031h,037h,04ch,080h,064h	; 912b
	defb 039h,03fh,04dh,000h,064h	; 9130
	defb 039h,03fh,04dh,080h,064h	; 9135
	defb 041h,047h,04eh,000h,064h	; 913a
	defb 041h,047h,04eh,080h,064h	; 913f
	defb 049h,04fh,04fh,000h,064h	; 9144
	defb 049h,04fh,04fh,080h,064h	; 9149
	defb 051h,057h,050h,000h,064h	; 914e
	defb 051h,057h,050h,080h,064h	; 9153
	defb 059h,05fh,051h,000h,064h	; 9158
	defb 059h,05fh,051h,080h,064h	; 915d
	defb 061h,067h,052h,000h,064h	; 9162
	defb 061h,067h,052h,080h,064h	; 9167
	defb 069h,06fh,053h,000h,064h	; 916c
	defb 069h,06fh,053h,080h,064h	; 9171
	defb 071h,077h,054h,000h,064h	; 9176
	defb 071h,077h,054h,080h,064h	; 917b
	defb 000h	; 9180

; ----------------------------------------------------------------------
; DATOS puertas_44: Puertas de la sala 0x44: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9181..0x9218  (151 bytes)
DATA_puertas_44:
	defb 001h,007h,046h,000h,06ch	; 9181
	defb 001h,007h,046h,080h,06ch	; 9186
	defb 009h,00fh,047h,000h,06ch	; 918b
	defb 009h,00fh,047h,080h,06ch	; 9190
	defb 011h,017h,048h,000h,06ch	; 9195
	defb 011h,017h,048h,080h,06ch	; 919a
	defb 019h,01fh,049h,000h,06ch	; 919f
	defb 019h,01fh,049h,080h,06ch	; 91a4
	defb 021h,027h,04ah,000h,06ch	; 91a9
	defb 021h,027h,04ah,080h,06ch	; 91ae
	defb 029h,02fh,04bh,000h,06ch	; 91b3
	defb 029h,02fh,04bh,080h,06ch	; 91b8
	defb 031h,037h,04ch,000h,06ch	; 91bd
	defb 031h,037h,04ch,080h,06ch	; 91c2
	defb 039h,03fh,04dh,000h,06ch	; 91c7
	defb 039h,03fh,04dh,080h,06ch	; 91cc
	defb 041h,047h,04eh,000h,06ch	; 91d1
	defb 041h,047h,04eh,080h,06ch	; 91d6
	defb 049h,04fh,04fh,000h,06ch	; 91db
	defb 049h,04fh,04fh,080h,06ch	; 91e0
	defb 051h,057h,050h,000h,06ch	; 91e5
	defb 051h,057h,050h,080h,06ch	; 91ea
	defb 059h,05fh,051h,000h,06ch	; 91ef
	defb 059h,05fh,051h,080h,06ch	; 91f4
	defb 061h,067h,052h,000h,06ch	; 91f9
	defb 061h,067h,052h,080h,06ch	; 91fe
	defb 069h,06fh,053h,000h,06ch	; 9203
	defb 069h,06fh,053h,080h,06ch	; 9208
	defb 071h,077h,054h,000h,06ch	; 920d
	defb 071h,077h,054h,080h,06ch	; 9212
	defb 000h	; 9217

; ----------------------------------------------------------------------
; DATOS puertas_45: Puertas de la sala 0x45: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9218..0x9269  (81 bytes)
DATA_puertas_45:
	defb 001h,007h,046h,000h,074h	; 9218
	defb 001h,005h,014h,084h,02dh	; 921d
	defb 009h,00fh,047h,000h,074h	; 9222
	defb 011h,017h,048h,000h,074h	; 9227
	defb 019h,01fh,049h,000h,074h	; 922c
	defb 021h,027h,04ah,000h,074h	; 9231
	defb 029h,02fh,04bh,000h,074h	; 9236
	defb 031h,037h,04ch,000h,074h	; 923b
	defb 039h,03fh,04dh,000h,074h	; 9240
	defb 041h,047h,04eh,000h,074h	; 9245
	defb 049h,04fh,04fh,000h,074h	; 924a
	defb 051h,057h,050h,000h,074h	; 924f
	defb 059h,05fh,051h,000h,074h	; 9254
	defb 061h,067h,052h,000h,074h	; 9259
	defb 069h,06fh,053h,000h,074h	; 925e
	defb 071h,077h,054h,000h,074h	; 9263
	defb 000h	; 9268

; ----------------------------------------------------------------------
; DATOS puertas_46: Puertas de la sala 0x46: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9269..0x92b5  (76 bytes)
DATA_puertas_46:
	defb 001h,007h,037h,000h,004h	; 9269
	defb 009h,00fh,038h,000h,004h	; 926e
	defb 011h,017h,039h,000h,004h	; 9273
	defb 019h,01fh,03ah,000h,004h	; 9278
	defb 021h,027h,03bh,000h,004h	; 927d
	defb 029h,02fh,03ch,000h,004h	; 9282
	defb 031h,037h,03dh,000h,004h	; 9287
	defb 039h,03fh,03eh,000h,004h	; 928c
	defb 041h,047h,03fh,000h,004h	; 9291
	defb 049h,04fh,040h,000h,004h	; 9296
	defb 051h,057h,041h,000h,004h	; 929b
	defb 059h,05fh,042h,000h,004h	; 92a0
	defb 061h,067h,043h,000h,004h	; 92a5
	defb 069h,06fh,044h,000h,004h	; 92aa
	defb 071h,077h,045h,000h,004h	; 92af
	defb 000h	; 92b4

; ----------------------------------------------------------------------
; DATOS puertas_47: Puertas de la sala 0x47: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x92b5..0x934c  (151 bytes)
DATA_puertas_47:
	defb 001h,007h,037h,000h,00ch	; 92b5
	defb 001h,007h,037h,080h,00ch	; 92ba
	defb 009h,00fh,038h,000h,00ch	; 92bf
	defb 009h,00fh,038h,080h,00ch	; 92c4
	defb 011h,017h,039h,000h,00ch	; 92c9
	defb 011h,017h,039h,080h,00ch	; 92ce
	defb 019h,01fh,03ah,000h,00ch	; 92d3
	defb 019h,01fh,03ah,080h,00ch	; 92d8
	defb 021h,027h,03bh,000h,00ch	; 92dd
	defb 021h,027h,03bh,080h,00ch	; 92e2
	defb 029h,02fh,03ch,000h,00ch	; 92e7
	defb 029h,02fh,03ch,080h,00ch	; 92ec
	defb 031h,037h,03dh,000h,00ch	; 92f1
	defb 031h,037h,03dh,080h,00ch	; 92f6
	defb 039h,03fh,03eh,000h,00ch	; 92fb
	defb 039h,03fh,03eh,080h,00ch	; 9300
	defb 041h,047h,03fh,000h,00ch	; 9305
	defb 041h,047h,03fh,080h,00ch	; 930a
	defb 049h,04fh,040h,000h,00ch	; 930f
	defb 049h,04fh,040h,080h,00ch	; 9314
	defb 051h,057h,041h,000h,00ch	; 9319
	defb 051h,057h,041h,080h,00ch	; 931e
	defb 059h,05fh,042h,000h,00ch	; 9323
	defb 059h,05fh,042h,080h,00ch	; 9328
	defb 061h,067h,043h,000h,00ch	; 932d
	defb 061h,067h,043h,080h,00ch	; 9332
	defb 069h,06fh,044h,000h,00ch	; 9337
	defb 069h,06fh,044h,080h,00ch	; 933c
	defb 071h,077h,045h,000h,00ch	; 9341
	defb 071h,077h,045h,080h,00ch	; 9346
	defb 000h	; 934b

; ----------------------------------------------------------------------
; DATOS puertas_48: Puertas de la sala 0x48: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x934c..0x93e3  (151 bytes)
DATA_puertas_48:
	defb 001h,007h,037h,000h,014h	; 934c
	defb 001h,007h,037h,080h,014h	; 9351
	defb 009h,00fh,038h,000h,014h	; 9356
	defb 009h,00fh,038h,080h,014h	; 935b
	defb 011h,017h,039h,000h,014h	; 9360
	defb 011h,017h,039h,080h,014h	; 9365
	defb 019h,01fh,03ah,000h,014h	; 936a
	defb 019h,01fh,03ah,080h,014h	; 936f
	defb 021h,027h,03bh,000h,014h	; 9374
	defb 021h,027h,03bh,080h,014h	; 9379
	defb 029h,02fh,03ch,000h,014h	; 937e
	defb 029h,02fh,03ch,080h,014h	; 9383
	defb 031h,037h,03dh,000h,014h	; 9388
	defb 031h,037h,03dh,080h,014h	; 938d
	defb 039h,03fh,03eh,000h,014h	; 9392
	defb 039h,03fh,03eh,080h,014h	; 9397
	defb 041h,047h,03fh,000h,014h	; 939c
	defb 041h,047h,03fh,080h,014h	; 93a1
	defb 049h,04fh,040h,000h,014h	; 93a6
	defb 049h,04fh,040h,080h,014h	; 93ab
	defb 051h,057h,041h,000h,014h	; 93b0
	defb 051h,057h,041h,080h,014h	; 93b5
	defb 059h,05fh,042h,000h,014h	; 93ba
	defb 059h,05fh,042h,080h,014h	; 93bf
	defb 061h,067h,043h,000h,014h	; 93c4
	defb 061h,067h,043h,080h,014h	; 93c9
	defb 069h,06fh,044h,000h,014h	; 93ce
	defb 069h,06fh,044h,080h,014h	; 93d3
	defb 071h,077h,045h,000h,014h	; 93d8
	defb 071h,077h,045h,080h,014h	; 93dd
	defb 000h	; 93e2

; ----------------------------------------------------------------------
; DATOS puertas_49: Puertas de la sala 0x49: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x93e3..0x947a  (151 bytes)
DATA_puertas_49:
	defb 001h,007h,037h,000h,01ch	; 93e3
	defb 001h,007h,037h,080h,01ch	; 93e8
	defb 009h,00fh,038h,000h,01ch	; 93ed
	defb 009h,00fh,038h,080h,01ch	; 93f2
	defb 011h,017h,039h,000h,01ch	; 93f7
	defb 011h,017h,039h,080h,01ch	; 93fc
	defb 019h,01fh,03ah,000h,01ch	; 9401
	defb 019h,01fh,03ah,080h,01ch	; 9406
	defb 021h,027h,03bh,000h,01ch	; 940b
	defb 021h,027h,03bh,080h,01ch	; 9410
	defb 029h,02fh,03ch,000h,01ch	; 9415
	defb 029h,02fh,03ch,080h,01ch	; 941a
	defb 031h,037h,03dh,000h,01ch	; 941f
	defb 031h,037h,03dh,080h,01ch	; 9424
	defb 039h,03fh,03eh,000h,01ch	; 9429
	defb 039h,03fh,03eh,080h,01ch	; 942e
	defb 041h,047h,03fh,000h,01ch	; 9433
	defb 041h,047h,03fh,080h,01ch	; 9438
	defb 049h,04fh,040h,000h,01ch	; 943d
	defb 049h,04fh,040h,080h,01ch	; 9442
	defb 051h,057h,041h,000h,01ch	; 9447
	defb 051h,057h,041h,080h,01ch	; 944c
	defb 059h,05fh,042h,000h,01ch	; 9451
	defb 059h,05fh,042h,080h,01ch	; 9456
	defb 061h,067h,043h,000h,01ch	; 945b
	defb 061h,067h,043h,080h,01ch	; 9460
	defb 069h,06fh,044h,000h,01ch	; 9465
	defb 069h,06fh,044h,080h,01ch	; 946a
	defb 071h,077h,045h,000h,01ch	; 946f
	defb 071h,077h,045h,080h,01ch	; 9474
	defb 000h	; 9479

; ----------------------------------------------------------------------
; DATOS puertas_4A: Puertas de la sala 0x4A: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x947a..0x9511  (151 bytes)
DATA_puertas_4A:
	defb 001h,007h,037h,000h,024h	; 947a
	defb 001h,007h,037h,080h,024h	; 947f
	defb 009h,00fh,038h,000h,024h	; 9484
	defb 009h,00fh,038h,080h,024h	; 9489
	defb 011h,017h,039h,000h,024h	; 948e
	defb 011h,017h,039h,080h,024h	; 9493
	defb 019h,01fh,03ah,000h,024h	; 9498
	defb 019h,01fh,03ah,080h,024h	; 949d
	defb 021h,027h,03bh,000h,024h	; 94a2
	defb 021h,027h,03bh,080h,024h	; 94a7
	defb 029h,02fh,03ch,000h,024h	; 94ac
	defb 029h,02fh,03ch,080h,024h	; 94b1
	defb 031h,037h,03dh,000h,024h	; 94b6
	defb 031h,037h,03dh,080h,024h	; 94bb
	defb 039h,03fh,03eh,000h,024h	; 94c0
	defb 039h,03fh,03eh,080h,024h	; 94c5
	defb 041h,047h,03fh,000h,024h	; 94ca
	defb 041h,047h,03fh,080h,024h	; 94cf
	defb 049h,04fh,040h,000h,024h	; 94d4
	defb 049h,04fh,040h,080h,024h	; 94d9
	defb 051h,057h,041h,000h,024h	; 94de
	defb 051h,057h,041h,080h,024h	; 94e3
	defb 059h,05fh,042h,000h,024h	; 94e8
	defb 059h,05fh,042h,080h,024h	; 94ed
	defb 061h,067h,043h,000h,024h	; 94f2
	defb 061h,067h,043h,080h,024h	; 94f7
	defb 069h,06fh,044h,000h,024h	; 94fc
	defb 069h,06fh,044h,080h,024h	; 9501
	defb 071h,077h,045h,000h,024h	; 9506
	defb 071h,077h,045h,080h,024h	; 950b
	defb 000h	; 9510

; ----------------------------------------------------------------------
; DATOS puertas_4B: Puertas de la sala 0x4B: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9511..0x95a8  (151 bytes)
DATA_puertas_4B:
	defb 001h,007h,037h,000h,02ch	; 9511
	defb 001h,007h,037h,080h,02ch	; 9516
	defb 009h,00fh,038h,000h,02ch	; 951b
	defb 009h,00fh,038h,080h,02ch	; 9520
	defb 011h,017h,039h,000h,02ch	; 9525
	defb 011h,017h,039h,080h,02ch	; 952a
	defb 019h,01fh,03ah,000h,02ch	; 952f
	defb 019h,01fh,03ah,080h,02ch	; 9534
	defb 021h,027h,03bh,000h,02ch	; 9539
	defb 021h,027h,03bh,080h,02ch	; 953e
	defb 029h,02fh,03ch,000h,02ch	; 9543
	defb 029h,02fh,03ch,080h,02ch	; 9548
	defb 031h,037h,03dh,000h,02ch	; 954d
	defb 031h,037h,03dh,080h,02ch	; 9552
	defb 039h,03fh,03eh,000h,02ch	; 9557
	defb 039h,03fh,03eh,080h,02ch	; 955c
	defb 041h,047h,03fh,000h,02ch	; 9561
	defb 041h,047h,03fh,080h,02ch	; 9566
	defb 049h,04fh,040h,000h,02ch	; 956b
	defb 049h,04fh,040h,080h,02ch	; 9570
	defb 051h,057h,041h,000h,02ch	; 9575
	defb 051h,057h,041h,080h,02ch	; 957a
	defb 059h,05fh,042h,000h,02ch	; 957f
	defb 059h,05fh,042h,080h,02ch	; 9584
	defb 061h,067h,043h,000h,02ch	; 9589
	defb 061h,067h,043h,080h,02ch	; 958e
	defb 069h,06fh,044h,000h,02ch	; 9593
	defb 069h,06fh,044h,080h,02ch	; 9598
	defb 071h,077h,045h,000h,02ch	; 959d
	defb 071h,077h,045h,080h,02ch	; 95a2
	defb 000h	; 95a7

; ----------------------------------------------------------------------
; DATOS puertas_4C: Puertas de la sala 0x4C: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x95a8..0x963f  (151 bytes)
DATA_puertas_4C:
	defb 001h,007h,037h,000h,034h	; 95a8
	defb 001h,007h,037h,080h,034h	; 95ad
	defb 009h,00fh,038h,000h,034h	; 95b2
	defb 009h,00fh,038h,080h,034h	; 95b7
	defb 011h,017h,039h,000h,034h	; 95bc
	defb 011h,017h,039h,080h,034h	; 95c1
	defb 019h,01fh,03ah,000h,034h	; 95c6
	defb 019h,01fh,03ah,080h,034h	; 95cb
	defb 021h,027h,03bh,000h,034h	; 95d0
	defb 021h,027h,03bh,080h,034h	; 95d5
	defb 029h,02fh,03ch,000h,034h	; 95da
	defb 029h,02fh,03ch,080h,034h	; 95df
	defb 031h,037h,03dh,000h,034h	; 95e4
	defb 031h,037h,03dh,080h,034h	; 95e9
	defb 039h,03fh,03eh,000h,034h	; 95ee
	defb 039h,03fh,03eh,080h,034h	; 95f3
	defb 041h,047h,03fh,000h,034h	; 95f8
	defb 041h,047h,03fh,080h,034h	; 95fd
	defb 049h,04fh,040h,000h,034h	; 9602
	defb 049h,04fh,040h,080h,034h	; 9607
	defb 051h,057h,041h,000h,034h	; 960c
	defb 051h,057h,041h,080h,034h	; 9611
	defb 059h,05fh,042h,000h,034h	; 9616
	defb 059h,05fh,042h,080h,034h	; 961b
	defb 061h,067h,043h,000h,034h	; 9620
	defb 061h,067h,043h,080h,034h	; 9625
	defb 069h,06fh,044h,000h,034h	; 962a
	defb 069h,06fh,044h,080h,034h	; 962f
	defb 071h,077h,045h,000h,034h	; 9634
	defb 071h,077h,045h,080h,034h	; 9639
	defb 000h	; 963e

; ----------------------------------------------------------------------
; DATOS puertas_4D: Puertas de la sala 0x4D: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x963f..0x96d1  (146 bytes)
DATA_puertas_4D:
	defb 001h,007h,037h,000h,03ch	; 963f
	defb 001h,007h,037h,080h,03ch	; 9644
	defb 009h,00fh,038h,000h,03ch	; 9649
	defb 009h,00fh,038h,080h,03ch	; 964e
	defb 011h,017h,039h,000h,03ch	; 9653
	defb 011h,017h,039h,080h,03ch	; 9658
	defb 019h,01fh,03ah,000h,03ch	; 965d
	defb 019h,01fh,03ah,080h,03ch	; 9662
	defb 021h,027h,03bh,000h,03ch	; 9667
	defb 021h,027h,03bh,080h,03ch	; 966c
	defb 029h,02fh,03ch,000h,03ch	; 9671
	defb 029h,02fh,03ch,080h,03ch	; 9676
	defb 031h,037h,03dh,000h,03ch	; 967b
	defb 031h,037h,03dh,080h,03ch	; 9680
	defb 039h,03fh,03eh,000h,03ch	; 9685
	defb 039h,03fh,03eh,080h,03ch	; 968a
	defb 041h,047h,03fh,000h,03ch	; 968f
	defb 041h,047h,03fh,080h,03ch	; 9694
	defb 049h,04fh,040h,000h,03ch	; 9699
	defb 049h,04fh,040h,080h,03ch	; 969e
	defb 051h,057h,041h,000h,03ch	; 96a3
	defb 051h,057h,041h,080h,03ch	; 96a8
	defb 059h,05fh,042h,000h,03ch	; 96ad
	defb 061h,067h,043h,000h,03ch	; 96b2
	defb 061h,067h,043h,080h,03ch	; 96b7
	defb 069h,06fh,044h,000h,03ch	; 96bc
	defb 069h,06fh,044h,080h,03ch	; 96c1
	defb 071h,077h,045h,000h,03ch	; 96c6
	defb 071h,077h,045h,080h,03ch	; 96cb
	defb 000h	; 96d0

; ----------------------------------------------------------------------
; DATOS puertas_4E: Puertas de la sala 0x4E: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x96d1..0x9768  (151 bytes)
DATA_puertas_4E:
	defb 001h,007h,037h,000h,044h	; 96d1
	defb 001h,007h,037h,080h,044h	; 96d6
	defb 009h,00fh,038h,000h,044h	; 96db
	defb 009h,00fh,038h,080h,044h	; 96e0
	defb 011h,017h,039h,000h,044h	; 96e5
	defb 011h,017h,039h,080h,044h	; 96ea
	defb 019h,01fh,03ah,000h,044h	; 96ef
	defb 019h,01fh,03ah,080h,044h	; 96f4
	defb 021h,027h,03bh,000h,044h	; 96f9
	defb 021h,027h,03bh,080h,044h	; 96fe
	defb 029h,02fh,03ch,000h,044h	; 9703
	defb 029h,02fh,03ch,080h,044h	; 9708
	defb 031h,037h,03dh,000h,044h	; 970d
	defb 031h,037h,03dh,080h,044h	; 9712
	defb 039h,03fh,03eh,000h,044h	; 9717
	defb 039h,03fh,03eh,080h,044h	; 971c
	defb 041h,047h,03fh,000h,044h	; 9721
	defb 041h,047h,03fh,080h,044h	; 9726
	defb 049h,04fh,040h,000h,044h	; 972b
	defb 049h,04fh,040h,080h,044h	; 9730
	defb 051h,057h,041h,000h,044h	; 9735
	defb 051h,057h,041h,080h,044h	; 973a
	defb 059h,05fh,042h,000h,044h	; 973f
	defb 059h,05fh,042h,080h,044h	; 9744
	defb 061h,067h,043h,000h,044h	; 9749
	defb 061h,067h,043h,080h,044h	; 974e
	defb 069h,06fh,044h,000h,044h	; 9753
	defb 069h,06fh,044h,080h,044h	; 9758
	defb 071h,077h,045h,000h,044h	; 975d
	defb 071h,077h,045h,080h,044h	; 9762
	defb 000h	; 9767

; ----------------------------------------------------------------------
; DATOS puertas_4F: Puertas de la sala 0x4F: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9768..0x97ff  (151 bytes)
DATA_puertas_4F:
	defb 001h,007h,037h,000h,04ch	; 9768
	defb 001h,007h,037h,080h,04ch	; 976d
	defb 009h,00fh,038h,000h,04ch	; 9772
	defb 009h,00fh,038h,080h,04ch	; 9777
	defb 011h,017h,039h,000h,04ch	; 977c
	defb 011h,017h,039h,080h,04ch	; 9781
	defb 019h,01fh,03ah,000h,04ch	; 9786
	defb 019h,01fh,03ah,080h,04ch	; 978b
	defb 021h,027h,03bh,000h,04ch	; 9790
	defb 021h,027h,03bh,080h,04ch	; 9795
	defb 029h,02fh,03ch,000h,04ch	; 979a
	defb 029h,02fh,03ch,080h,04ch	; 979f
	defb 031h,037h,03dh,000h,04ch	; 97a4
	defb 031h,037h,03dh,080h,04ch	; 97a9
	defb 039h,03fh,03eh,000h,04ch	; 97ae
	defb 039h,03fh,03eh,080h,04ch	; 97b3
	defb 041h,047h,03fh,000h,04ch	; 97b8
	defb 041h,047h,03fh,080h,04ch	; 97bd
	defb 049h,04fh,040h,000h,04ch	; 97c2
	defb 049h,04fh,040h,080h,04ch	; 97c7
	defb 051h,057h,041h,000h,04ch	; 97cc
	defb 051h,057h,041h,080h,04ch	; 97d1
	defb 059h,05fh,042h,000h,04ch	; 97d6
	defb 059h,05fh,042h,080h,04ch	; 97db
	defb 061h,067h,043h,000h,04ch	; 97e0
	defb 061h,067h,043h,080h,04ch	; 97e5
	defb 069h,06fh,044h,000h,04ch	; 97ea
	defb 069h,06fh,044h,080h,04ch	; 97ef
	defb 071h,077h,045h,000h,04ch	; 97f4
	defb 071h,077h,045h,080h,04ch	; 97f9
	defb 000h	; 97fe

; ----------------------------------------------------------------------
; DATOS puertas_50: Puertas de la sala 0x50: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x97ff..0x9891  (146 bytes)
DATA_puertas_50:
	defb 001h,007h,037h,000h,054h	; 97ff
	defb 001h,007h,037h,080h,054h	; 9804
	defb 009h,00fh,038h,000h,054h	; 9809
	defb 009h,00fh,038h,080h,054h	; 980e
	defb 011h,017h,039h,000h,054h	; 9813
	defb 011h,017h,039h,080h,054h	; 9818
	defb 019h,01fh,03ah,000h,054h	; 981d
	defb 019h,01fh,03ah,080h,054h	; 9822
	defb 021h,027h,03bh,000h,054h	; 9827
	defb 021h,027h,03bh,080h,054h	; 982c
	defb 029h,02fh,03ch,000h,054h	; 9831
	defb 029h,02fh,03ch,080h,054h	; 9836
	defb 031h,037h,03dh,000h,054h	; 983b
	defb 031h,037h,03dh,080h,054h	; 9840
	defb 039h,03fh,03eh,000h,054h	; 9845
	defb 039h,03fh,03eh,080h,054h	; 984a
	defb 041h,047h,03fh,000h,054h	; 984f
	defb 049h,04fh,040h,000h,054h	; 9854
	defb 049h,04fh,040h,080h,054h	; 9859
	defb 051h,057h,041h,000h,054h	; 985e
	defb 051h,057h,041h,080h,054h	; 9863
	defb 059h,05fh,042h,000h,054h	; 9868
	defb 059h,05fh,042h,080h,054h	; 986d
	defb 061h,067h,043h,000h,054h	; 9872
	defb 061h,067h,043h,080h,054h	; 9877
	defb 069h,06fh,044h,000h,054h	; 987c
	defb 069h,06fh,044h,080h,054h	; 9881
	defb 071h,077h,045h,000h,054h	; 9886
	defb 071h,077h,045h,080h,054h	; 988b
	defb 000h	; 9890

; ----------------------------------------------------------------------
; DATOS puertas_51: Puertas de la sala 0x51: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9891..0x9928  (151 bytes)
DATA_puertas_51:
	defb 001h,007h,037h,000h,05ch	; 9891
	defb 001h,007h,037h,080h,05ch	; 9896
	defb 009h,00fh,038h,000h,05ch	; 989b
	defb 009h,00fh,038h,080h,05ch	; 98a0
	defb 011h,017h,039h,000h,05ch	; 98a5
	defb 011h,017h,039h,080h,05ch	; 98aa
	defb 019h,01fh,03ah,000h,05ch	; 98af
	defb 019h,01fh,03ah,080h,05ch	; 98b4
	defb 021h,027h,03bh,000h,05ch	; 98b9
	defb 021h,027h,03bh,080h,05ch	; 98be
	defb 029h,02fh,03ch,000h,05ch	; 98c3
	defb 029h,02fh,03ch,080h,05ch	; 98c8
	defb 031h,037h,03dh,000h,05ch	; 98cd
	defb 031h,037h,03dh,080h,05ch	; 98d2
	defb 039h,03fh,03eh,000h,05ch	; 98d7
	defb 039h,03fh,03eh,080h,05ch	; 98dc
	defb 041h,047h,03fh,000h,05ch	; 98e1
	defb 041h,047h,03fh,080h,05ch	; 98e6
	defb 049h,04fh,040h,000h,05ch	; 98eb
	defb 049h,04fh,040h,080h,05ch	; 98f0
	defb 051h,057h,041h,000h,05ch	; 98f5
	defb 051h,057h,041h,080h,05ch	; 98fa
	defb 059h,05fh,042h,000h,05ch	; 98ff
	defb 059h,05fh,042h,080h,05ch	; 9904
	defb 061h,067h,043h,000h,05ch	; 9909
	defb 061h,067h,043h,080h,05ch	; 990e
	defb 069h,06fh,044h,000h,05ch	; 9913
	defb 069h,06fh,044h,080h,05ch	; 9918
	defb 071h,077h,045h,000h,05ch	; 991d
	defb 071h,077h,045h,080h,05ch	; 9922
	defb 000h	; 9927

; ----------------------------------------------------------------------
; DATOS puertas_52: Puertas de la sala 0x52: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9928..0x99bf  (151 bytes)
DATA_puertas_52:
	defb 001h,007h,037h,000h,064h	; 9928
	defb 001h,007h,037h,080h,064h	; 992d
	defb 009h,00fh,038h,000h,064h	; 9932
	defb 009h,00fh,038h,080h,064h	; 9937
	defb 011h,017h,039h,000h,064h	; 993c
	defb 011h,017h,039h,080h,064h	; 9941
	defb 019h,01fh,03ah,000h,064h	; 9946
	defb 019h,01fh,03ah,080h,064h	; 994b
	defb 021h,027h,03bh,000h,064h	; 9950
	defb 021h,027h,03bh,080h,064h	; 9955
	defb 029h,02fh,03ch,000h,064h	; 995a
	defb 029h,02fh,03ch,080h,064h	; 995f
	defb 031h,037h,03dh,000h,064h	; 9964
	defb 031h,037h,03dh,080h,064h	; 9969
	defb 039h,03fh,03eh,000h,064h	; 996e
	defb 039h,03fh,03eh,080h,064h	; 9973
	defb 041h,047h,03fh,000h,064h	; 9978
	defb 041h,047h,03fh,080h,064h	; 997d
	defb 049h,04fh,040h,000h,064h	; 9982
	defb 049h,04fh,040h,080h,064h	; 9987
	defb 051h,057h,041h,000h,064h	; 998c
	defb 051h,057h,041h,080h,064h	; 9991
	defb 059h,05fh,042h,000h,064h	; 9996
	defb 059h,05fh,042h,080h,064h	; 999b
	defb 061h,067h,043h,000h,064h	; 99a0
	defb 061h,067h,043h,080h,064h	; 99a5
	defb 069h,06fh,044h,000h,064h	; 99aa
	defb 069h,06fh,044h,080h,064h	; 99af
	defb 071h,077h,045h,000h,064h	; 99b4
	defb 071h,077h,045h,080h,064h	; 99b9
	defb 000h	; 99be

; ----------------------------------------------------------------------
; DATOS puertas_53: Puertas de la sala 0x53: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x99bf..0x9a56  (151 bytes)
DATA_puertas_53:
	defb 001h,007h,037h,000h,06ch	; 99bf
	defb 001h,007h,037h,080h,06ch	; 99c4
	defb 009h,00fh,038h,000h,06ch	; 99c9
	defb 009h,00fh,038h,080h,06ch	; 99ce
	defb 011h,017h,039h,000h,06ch	; 99d3
	defb 011h,017h,039h,080h,06ch	; 99d8
	defb 019h,01fh,03ah,000h,06ch	; 99dd
	defb 019h,01fh,03ah,080h,06ch	; 99e2
	defb 021h,027h,03bh,000h,06ch	; 99e7
	defb 021h,027h,03bh,080h,06ch	; 99ec
	defb 029h,02fh,03ch,000h,06ch	; 99f1
	defb 029h,02fh,03ch,080h,06ch	; 99f6
	defb 031h,037h,03dh,000h,06ch	; 99fb
	defb 031h,037h,03dh,080h,06ch	; 9a00
	defb 039h,03fh,03eh,000h,06ch	; 9a05
	defb 039h,03fh,03eh,080h,06ch	; 9a0a
	defb 041h,047h,03fh,000h,06ch	; 9a0f
	defb 041h,047h,03fh,080h,06ch	; 9a14
	defb 049h,04fh,040h,000h,06ch	; 9a19
	defb 049h,04fh,040h,080h,06ch	; 9a1e
	defb 051h,057h,041h,000h,06ch	; 9a23
	defb 051h,057h,041h,080h,06ch	; 9a28
	defb 059h,05fh,042h,000h,06ch	; 9a2d
	defb 059h,05fh,042h,080h,06ch	; 9a32
	defb 061h,067h,043h,000h,06ch	; 9a37
	defb 061h,067h,043h,080h,06ch	; 9a3c
	defb 069h,06fh,044h,000h,06ch	; 9a41
	defb 069h,06fh,044h,080h,06ch	; 9a46
	defb 071h,077h,045h,000h,06ch	; 9a4b
	defb 071h,077h,045h,080h,06ch	; 9a50
	defb 000h	; 9a55

; ----------------------------------------------------------------------
; DATOS puertas_54: Puertas de la sala 0x54: desde, hasta, a que sala,
;   banderas y donde se llega
;   0x9a56..0x9aa7  (81 bytes)
DATA_puertas_54:
	defb 001h,007h,037h,000h,074h	; 9a56
	defb 001h,007h,037h,080h,074h	; 9a5b
	defb 009h,00fh,038h,080h,074h	; 9a60
	defb 011h,017h,039h,080h,074h	; 9a65
	defb 019h,01fh,03ah,080h,074h	; 9a6a
	defb 021h,027h,03bh,080h,074h	; 9a6f
	defb 029h,02fh,03ch,080h,074h	; 9a74
	defb 031h,037h,03dh,080h,074h	; 9a79
	defb 039h,03fh,03eh,080h,074h	; 9a7e
	defb 041h,047h,03fh,080h,074h	; 9a83
	defb 049h,04fh,040h,080h,074h	; 9a88
	defb 051h,057h,041h,080h,074h	; 9a8d
	defb 059h,05fh,042h,080h,074h	; 9a92
	defb 061h,067h,043h,080h,074h	; 9a97
	defb 069h,06fh,044h,080h,074h	; 9a9c
	defb 071h,077h,045h,080h,074h	; 9aa1
	defb 000h	; 9aa6

; ----------------------------------------------------------------------
; DATOS relleno_9AA7: Dos ceros
;   0x9aa7..0x9aa9  (2 bytes)
DATA_relleno_9AA7:
	defb 000h,000h	; 9aa7

; ----------------------------------------------------------------------
; DATOS piezas_9AA9: Piezas de decorado y la linea de cada una
;   0x9aa9..0x9ab0  (7 bytes)
DATA_piezas_9AA9:
	defb 004h,000h,008h,000h,00ch,073h,000h	; 9aa9

; ----------------------------------------------------------------------
; DATOS piezas_9AB0: Piezas de decorado y la linea de cada una
;   0x9ab0..0x9ab9  (9 bytes)
DATA_piezas_9AB0:
	defb 004h,000h,005h,029h,006h,01ch,00dh,073h,000h	; 9ab0  ...)...s.

; ----------------------------------------------------------------------
; DATOS piezas_9AB9: Piezas de decorado y la linea de cada una
;   0x9ab9..0x9abe  (5 bytes)
DATA_piezas_9AB9:
	defb 004h,000h,00ch,073h,000h	; 9ab9

; ----------------------------------------------------------------------
; DATOS piezas_9ABE: Piezas de decorado y la linea de cada una
;   0x9abe..0x9ac3  (5 bytes)
DATA_piezas_9ABE:
	defb 001h,000h,00dh,073h,000h	; 9abe

; ----------------------------------------------------------------------
; DATOS piezas_9AC3: Piezas de decorado y la linea de cada una
;   0x9ac3..0x9ac8  (5 bytes)
DATA_piezas_9AC3:
	defb 002h,000h,00ch,073h,000h	; 9ac3

; ----------------------------------------------------------------------
; DATOS piezas_9AC8: Piezas de decorado y la linea de cada una
;   0x9ac8..0x9acd  (5 bytes)
DATA_piezas_9AC8:
	defb 003h,000h,00dh,073h,000h	; 9ac8

; ----------------------------------------------------------------------
; DATOS piezas_9ACD: Piezas de decorado y la linea de cada una
;   0x9acd..0x9ad4  (7 bytes)
DATA_piezas_9ACD:
	defb 004h,000h,005h,029h,00ch,073h,000h	; 9acd

; ----------------------------------------------------------------------
; DATOS piezas_9AD4: Piezas de decorado y la linea de cada una
;   0x9ad4..0x9adb  (7 bytes)
DATA_piezas_9AD4:
	defb 004h,000h,023h,035h,00bh,073h,000h	; 9ad4

; ----------------------------------------------------------------------
; DATOS piezas_9ADB: Piezas de decorado y la linea de cada una
;   0x9adb..0x9ae0  (5 bytes)
DATA_piezas_9ADB:
	defb 004h,000h,023h,035h,000h	; 9adb

; ----------------------------------------------------------------------
; DATOS piezas_9AE0: Piezas de decorado y la linea de cada una
;   0x9ae0..0x9ae7  (7 bytes)
DATA_piezas_9AE0:
	defb 004h,000h,023h,035h,00eh,073h,000h	; 9ae0

; ----------------------------------------------------------------------
; DATOS piezas_9AE7: Piezas de decorado y la linea de cada una
;   0x9ae7..0x9aec  (5 bytes)
DATA_piezas_9AE7:
	defb 009h,000h,00dh,073h,000h	; 9ae7

; ----------------------------------------------------------------------
; DATOS piezas_9AEC: Piezas de decorado y la linea de cada una
;   0x9aec..0x9aef  (3 bytes)
DATA_piezas_9AEC:
	defb 00bh,073h,000h	; 9aec

; ----------------------------------------------------------------------
; DATOS piezas_9AEF: Piezas de decorado y la linea de cada una
;   0x9aef..0x9af2  (3 bytes)
DATA_piezas_9AEF:
	defb 00ch,073h,000h	; 9aef

; ----------------------------------------------------------------------
; DATOS piezas_9AF2: Piezas de decorado y la linea de cada una
;   0x9af2..0x9af6  (4 bytes)
DATA_piezas_9AF2:
	defb 0ffh,008h,000h,000h	; 9af2

; ----------------------------------------------------------------------
; DATOS piezas_9AF6: Piezas de decorado y la linea de cada una
;   0x9af6..0x9af9  (3 bytes)
DATA_piezas_9AF6:
	defb 00dh,073h,000h	; 9af6

; ----------------------------------------------------------------------
; DATOS piezas_9AF9: Piezas de decorado y la linea de cada una
;   0x9af9..0x9b00  (7 bytes)
DATA_piezas_9AF9:
	defb 004h,000h,00ah,000h,00dh,073h,000h	; 9af9

; ----------------------------------------------------------------------
; DATOS piezas_9B00: Piezas de decorado y la linea de cada una
;   0x9b00..0x9b05  (5 bytes)
DATA_piezas_9B00:
	defb 011h,000h,00ch,073h,000h	; 9b00

; ----------------------------------------------------------------------
; DATOS piezas_9B05: Piezas de decorado y la linea de cada una
;   0x9b05..0x9b0a  (5 bytes)
DATA_piezas_9B05:
	defb 011h,000h,00dh,073h,000h	; 9b05

; ----------------------------------------------------------------------
; DATOS piezas_9B0A: Piezas de decorado y la linea de cada una
;   0x9b0a..0x9b0f  (5 bytes)
DATA_piezas_9B0A:
	defb 013h,000h,00dh,073h,000h	; 9b0a

; ----------------------------------------------------------------------
; DATOS piezas_9B0F: Piezas de decorado y la linea de cada una
;   0x9b0f..0x9b14  (5 bytes)
DATA_piezas_9B0F:
	defb 014h,000h,00ch,073h,000h	; 9b0f

; ----------------------------------------------------------------------
; DATOS piezas_9B14: Piezas de decorado y la linea de cada una
;   0x9b14..0x9b17  (3 bytes)
DATA_piezas_9B14:
	defb 015h,000h,000h	; 9b14

; ----------------------------------------------------------------------
; DATOS piezas_9B17: Piezas de decorado y la linea de cada una
;   0x9b17..0x9b20  (9 bytes)
DATA_piezas_9B17:
	defb 004h,000h,005h,029h,022h,017h,00dh,073h,000h	; 9b17  ...)"..s.

; ----------------------------------------------------------------------
; DATOS piezas_9B20: Piezas de decorado y la linea de cada una
;   0x9b20..0x9b2a  (10 bytes)
DATA_piezas_9B20:
	defb 0ffh,026h,000h,0ffh,025h,01bh,0ffh,025h,027h,000h	; 9b20  .&..%..%'.

; ----------------------------------------------------------------------
; DATOS piezas_9B2A: Piezas de decorado y la linea de cada una
;   0x9b2a..0x9b2e  (4 bytes)
DATA_piezas_9B2A:
	defb 0ffh,027h,000h,000h	; 9b2a

; ----------------------------------------------------------------------
; DATOS piezas_9B2E: Piezas de decorado y la linea de cada una
;   0x9b2e..0x9b32  (4 bytes)
DATA_piezas_9B2E:
	defb 0ffh,028h,022h,000h	; 9b2e

; ----------------------------------------------------------------------
; DATOS piezas_9B32 (tramo): Piezas de decorado y la linea de cada una
;   0x9b32..0x9b36  (4 bytes)  de 0x9b32..0x9b37 (5 bytes)
DATA_piezas_9B32:
	defb 0feh,003h,073h,000h	; 9b32

; ----------------------------------------------------------------------
; DATOS final_9B36: El cero del final de una lista
;   0x9b36..0x9b37  (1 bytes)
DATA_final_9B36:
	defb 000h	; 9b36

; ----------------------------------------------------------------------
; DATOS piezas_9B37 (tramo): Piezas de decorado y la linea de cada una
;   0x9b37..0x9b3b  (4 bytes)  de 0x9b37..0x9b3c (5 bytes)
DATA_piezas_9B37:
	defb 0feh,003h,073h,000h	; 9b37

; ----------------------------------------------------------------------
; DATOS final_9B3B: El cero del final de una lista
;   0x9b3b..0x9b3c  (1 bytes)
DATA_final_9B3B:
	defb 000h	; 9b3b

; ----------------------------------------------------------------------
; DATOS piezas_9B3C: Piezas de decorado y la linea de cada una
;   0x9b3c..0x9b43  (7 bytes)
DATA_piezas_9B3C:
	defb 04dh,028h,045h,000h,032h,073h,000h	; 9b3c

; ----------------------------------------------------------------------
; DATOS piezas_9B43: Piezas de decorado y la linea de cada una
;   0x9b43..0x9b46  (3 bytes)
DATA_piezas_9B43:
	defb 03eh,069h,000h	; 9b43

; ----------------------------------------------------------------------
; DATOS piezas_9B46: Piezas de decorado y la linea de cada una
;   0x9b46..0x9b49  (3 bytes)
DATA_piezas_9B46:
	defb 03fh,067h,000h	; 9b46

; ----------------------------------------------------------------------
; DATOS piezas_9B49: Piezas de decorado y la linea de cada una
;   0x9b49..0x9b50  (7 bytes)
DATA_piezas_9B49:
	defb 04ch,007h,02dh,020h,032h,073h,000h	; 9b49

; ----------------------------------------------------------------------
; DATOS piezas_9B50: Piezas de decorado y la linea de cada una
;   0x9b50..0x9b54  (4 bytes)
DATA_piezas_9B50:
	defb 0ffh,010h,000h,000h	; 9b50

; ----------------------------------------------------------------------
; DATOS piezas_9B54: Piezas de decorado y la linea de cada una
;   0x9b54..0x9b57  (3 bytes)
DATA_piezas_9B54:
	defb 044h,000h,000h	; 9b54

; ----------------------------------------------------------------------
; DATOS piezas_9B57: Piezas de decorado y la linea de cada una
;   0x9b57..0x9b5a  (3 bytes)
DATA_piezas_9B57:
	defb 04ah,000h,000h	; 9b57

; ----------------------------------------------------------------------
; DATOS piezas_9B5A: Piezas de decorado y la linea de cada una
;   0x9b5a..0x9b5e  (4 bytes)
DATA_piezas_9B5A:
	defb 0ffh,041h,050h,000h	; 9b5a

; ----------------------------------------------------------------------
; DATOS piezas_9B5E: Piezas de decorado y la linea de cada una
;   0x9b5e..0x9b61  (3 bytes)
DATA_piezas_9B5E:
	defb 042h,05fh,000h	; 9b5e

; ----------------------------------------------------------------------
; DATOS piezas_9B61: Piezas de decorado y la linea de cada una
;   0x9b61..0x9b64  (3 bytes)
DATA_piezas_9B61:
	defb 043h,062h,000h	; 9b61

; ----------------------------------------------------------------------
; DATOS piezas_9B64: Piezas de decorado y la linea de cada una
;   0x9b64..0x9b67  (3 bytes)
DATA_piezas_9B64:
	defb 047h,058h,000h	; 9b64

; ----------------------------------------------------------------------
; DATOS piezas_9B67: Piezas de decorado y la linea de cada una
;   0x9b67..0x9b6e  (7 bytes)
DATA_piezas_9B67:
	defb 02ch,000h,032h,073h,029h,025h,000h	; 9b67

; ----------------------------------------------------------------------
; DATOS piezas_9B6E: Piezas de decorado y la linea de cada una
;   0x9b6e..0x9b77  (9 bytes)
DATA_piezas_9B6E:
	defb 02ch,000h,032h,073h,02fh,032h,031h,000h,000h	; 9b6e  ,.2s/21..

; ----------------------------------------------------------------------
; DATOS piezas_9B77: Piezas de decorado y la linea de cada una
;   0x9b77..0x9b7c  (5 bytes)
DATA_piezas_9B77:
	defb 02ch,000h,032h,073h,000h	; 9b77

; ----------------------------------------------------------------------
; DATOS piezas_9B7C: Piezas de decorado y la linea de cada una
;   0x9b7c..0x9b7f  (3 bytes)
DATA_piezas_9B7C:
	defb 02ah,000h,000h	; 9b7c

; ----------------------------------------------------------------------
; DATOS piezas_9B7F: Piezas de decorado y la linea de cada una
;   0x9b7f..0x9b82  (3 bytes)
DATA_piezas_9B7F:
	defb 02bh,000h,000h	; 9b7f

; ----------------------------------------------------------------------
; DATOS piezas_9B82: Piezas de decorado y la linea de cada una
;   0x9b82..0x9b86  (4 bytes)
DATA_piezas_9B82:
	defb 0ffh,036h,062h,000h	; 9b82

; ----------------------------------------------------------------------
; DATOS piezas_9B86: Piezas de decorado y la linea de cada una
;   0x9b86..0x9b8a  (4 bytes)
DATA_piezas_9B86:
	defb 0ffh,037h,061h,000h	; 9b86

; ----------------------------------------------------------------------
; DATOS piezas_9B8A: Piezas de decorado y la linea de cada una
;   0x9b8a..0x9b8e  (4 bytes)
DATA_piezas_9B8A:
	defb 0ffh,035h,05dh,000h	; 9b8a

; ----------------------------------------------------------------------
; DATOS piezas_9B8E: Piezas de decorado y la linea de cada una
;   0x9b8e..0x9b91  (3 bytes)
DATA_piezas_9B8E:
	defb 030h,032h,000h	; 9b8e

; ----------------------------------------------------------------------
; DATOS piezas_9B91: Piezas de decorado y la linea de cada una
;   0x9b91..0x9b95  (4 bytes)
DATA_piezas_9B91:
	defb 0ffh,04bh,000h,000h	; 9b91

; ----------------------------------------------------------------------
; DATOS piezas_9B95: Piezas de decorado y la linea de cada una
;   0x9b95..0x9b98  (3 bytes)
DATA_piezas_9B95:
	defb 038h,059h,000h	; 9b95

; ----------------------------------------------------------------------
; DATOS piezas_9B98: Piezas de decorado y la linea de cada una
;   0x9b98..0x9b9b  (3 bytes)
DATA_piezas_9B98:
	defb 039h,069h,000h	; 9b98

; ----------------------------------------------------------------------
; DATOS piezas_9B9B: Piezas de decorado y la linea de cada una
;   0x9b9b..0x9b9e  (3 bytes)
DATA_piezas_9B9B:
	defb 03ah,065h,000h	; 9b9b

; ----------------------------------------------------------------------
; DATOS piezas_9B9E: Piezas de decorado y la linea de cada una
;   0x9b9e..0x9ba1  (3 bytes)
DATA_piezas_9B9E:
	defb 03bh,02ch,000h	; 9b9e

; ----------------------------------------------------------------------
; DATOS piezas_9BA1: Piezas de decorado y la linea de cada una
;   0x9ba1..0x9ba4  (3 bytes)
DATA_piezas_9BA1:
	defb 03ch,03ah,000h	; 9ba1

; ----------------------------------------------------------------------
; DATOS piezas_9BA4: Piezas de decorado y la linea de cada una
;   0x9ba4..0x9ba7  (3 bytes)
DATA_piezas_9BA4:
	defb 033h,073h,000h	; 9ba4

; ----------------------------------------------------------------------
; DATOS piezas_9BA7: Piezas de decorado y la linea de cada una
;   0x9ba7..0x9baa  (3 bytes)
DATA_piezas_9BA7:
	defb 034h,073h,000h	; 9ba7

; ----------------------------------------------------------------------
; DATOS piezas_9BAA: Piezas de decorado y la linea de cada una
;   0x9baa..0x9bad  (3 bytes)
DATA_piezas_9BAA:
	defb 046h,056h,000h	; 9baa

; ----------------------------------------------------------------------
; DATOS piezas_9BAD: Piezas de decorado y la linea de cada una
;   0x9bad..0x9bb0  (3 bytes)
DATA_piezas_9BAD:
	defb 007h,03eh,000h	; 9bad

; ----------------------------------------------------------------------
; DATOS piezas_9BB0: Piezas de decorado y la linea de cada una
;   0x9bb0..0x9bb3  (3 bytes)
DATA_piezas_9BB0:
	defb 032h,073h,000h	; 9bb0

; ----------------------------------------------------------------------
; DATOS piezas_9BB3: Piezas de decorado y la linea de cada una
;   0x9bb3..0x9bbe  (11 bytes)
DATA_piezas_9BB3:
	defb 02eh,000h,02eh,01ch,02eh,039h,02eh,056h,032h,073h,000h	; 9bb3  .....9.V2s.

; ----------------------------------------------------------------------
; DATOS piezas_9BBE: Piezas de decorado y la linea de cada una
;   0x9bbe..0x9bc1  (3 bytes)
DATA_piezas_9BBE:
	defb 048h,01eh,000h	; 9bbe

; ----------------------------------------------------------------------
; DATOS piezas_9BC1: Piezas de decorado y la linea de cada una
;   0x9bc1..0x9bc4  (3 bytes)
DATA_piezas_9BC1:
	defb 049h,01eh,000h	; 9bc1

; ----------------------------------------------------------------------
; DATOS piezas_9BC4: Piezas de decorado y la linea de cada una
;   0x9bc4..0x9bc9  (5 bytes)
DATA_piezas_9BC4:
	defb 005h,029h,022h,029h,000h	; 9bc4

; ----------------------------------------------------------------------
; DATOS piezas_9BC9: Piezas de decorado y la linea de cada una
;   0x9bc9..0x9bd0  (7 bytes)
DATA_piezas_9BC9:
	defb 04dh,028h,04dh,000h,032h,073h,000h	; 9bc9

; ----------------------------------------------------------------------
; DATOS piezas_sin_uso_1: Una lista de una pieza que no usa ninguna sala
;   0x9bd0..0x9bd3  (3 bytes)
DATA_piezas_sin_uso_1:
	defb 050h,027h,000h	; 9bd0

; ----------------------------------------------------------------------
; DATOS piezas_9BD3: Piezas de decorado y la linea de cada una
;   0x9bd3..0x9bd6  (3 bytes)
DATA_piezas_9BD3:
	defb 04eh,000h,000h	; 9bd3

; ----------------------------------------------------------------------
; DATOS piezas_sin_uso_2: Otra
;   0x9bd6..0x9bd9  (3 bytes)
DATA_piezas_sin_uso_2:
	defb 04fh,000h,000h	; 9bd6

; ----------------------------------------------------------------------
; DATOS piezas_9BD9: Piezas de decorado y la linea de cada una
;   0x9bd9..0x9bdc  (3 bytes)
DATA_piezas_9BD9:
	defb 024h,000h,000h	; 9bd9

; ----------------------------------------------------------------------
; DATOS piezas_9BDC: Piezas de decorado y la linea de cada una
;   0x9bdc..0x9bdf  (3 bytes)
DATA_piezas_9BDC:
	defb 020h,051h,000h	; 9bdc

; ----------------------------------------------------------------------
; DATOS piezas_9BDF: Piezas de decorado y la linea de cada una
;   0x9bdf..0x9be2  (3 bytes)
DATA_piezas_9BDF:
	defb 021h,050h,000h	; 9bdf

; ----------------------------------------------------------------------
; DATOS piezas_9BE2: Piezas de decorado y la linea de cada una
;   0x9be2..0x9be5  (3 bytes)
DATA_piezas_9BE2:
	defb 00eh,073h,000h	; 9be2

; ----------------------------------------------------------------------
; DATOS piezas_9BE5: Piezas de decorado y la linea de cada una
;   0x9be5..0x9be8  (3 bytes)
DATA_piezas_9BE5:
	defb 002h,000h,000h	; 9be5

; ----------------------------------------------------------------------
; DATOS piezas_9BE8: Piezas de decorado y la linea de cada una
;   0x9be8..0x9beb  (3 bytes)
DATA_piezas_9BE8:
	defb 051h,000h,000h	; 9be8

; ----------------------------------------------------------------------
; DATOS piezas_9BEB: Piezas de decorado y la linea de cada una
;   0x9beb..0x9bee  (3 bytes)
DATA_piezas_9BEB:
	defb 052h,04fh,000h	; 9beb

; ----------------------------------------------------------------------
; DATOS piezas_9BEE: Piezas de decorado y la linea de cada una
;   0x9bee..0x9bf1  (3 bytes)
DATA_piezas_9BEE:
	defb 053h,03ch,000h	; 9bee

; ----------------------------------------------------------------------
; DATOS piezas_9BF1: Piezas de decorado y la linea de cada una
;   0x9bf1..0x9bf4  (3 bytes)
DATA_piezas_9BF1:
	defb 054h,026h,000h	; 9bf1

; ----------------------------------------------------------------------
; DATOS piezas_9BF4: Piezas de decorado y la linea de cada una
;   0x9bf4..0x9bf7  (3 bytes)
DATA_piezas_9BF4:
	defb 055h,02ah,000h	; 9bf4

; ----------------------------------------------------------------------
; DATOS piezas_9BF7: Piezas de decorado y la linea de cada una
;   0x9bf7..0x9bfa  (3 bytes)
DATA_piezas_9BF7:
	defb 056h,000h,000h	; 9bf7

; ----------------------------------------------------------------------
; DATOS piezas_9BFA: Piezas de decorado y la linea de cada una
;   0x9bfa..0x9bfd  (3 bytes)
DATA_piezas_9BFA:
	defb 057h,026h,000h	; 9bfa

; ----------------------------------------------------------------------
; DATOS piezas_9BFD: Piezas de decorado y la linea de cada una
;   0x9bfd..0x9c02  (5 bytes)
DATA_piezas_9BFD:
	defb 058h,000h,032h,073h,000h	; 9bfd

; ----------------------------------------------------------------------
; DATOS piezas_9C02: Piezas de decorado y la linea de cada una
;   0x9c02..0x9c05  (3 bytes)
DATA_piezas_9C02:
	defb 059h,032h,000h	; 9c02

; ----------------------------------------------------------------------
; DATOS piezas_9C05: Piezas de decorado y la linea de cada una
;   0x9c05..0x9c08  (3 bytes)
DATA_piezas_9C05:
	defb 05ah,032h,000h	; 9c05

; ----------------------------------------------------------------------
; DATOS piezas_9C08: Piezas de decorado y la linea de cada una
;   0x9c08..0x9c0b  (3 bytes)
DATA_piezas_9C08:
	defb 05bh,023h,000h	; 9c08

; ----------------------------------------------------------------------
; DATOS piezas_9C0B: Piezas de decorado y la linea de cada una
;   0x9c0b..0x9c0e  (3 bytes)
DATA_piezas_9C0B:
	defb 05ch,000h,000h	; 9c0b

; ----------------------------------------------------------------------
; DATOS piezas_9C0E: Piezas de decorado y la linea de cada una
;   0x9c0e..0x9c11  (3 bytes)
DATA_piezas_9C0E:
	defb 05dh,000h,000h	; 9c0e

; ----------------------------------------------------------------------
; DATOS piezas_9C11: Piezas de decorado y la linea de cada una
;   0x9c11..0x9c14  (3 bytes)
DATA_piezas_9C11:
	defb 05eh,025h,000h	; 9c11

; ----------------------------------------------------------------------
; DATOS piezas_9C14: Piezas de decorado y la linea de cada una
;   0x9c14..0x9c17  (3 bytes)
DATA_piezas_9C14:
	defb 05fh,000h,000h	; 9c14

; ----------------------------------------------------------------------
; DATOS piezas_9C17: Piezas de decorado y la linea de cada una
;   0x9c17..0x9c1a  (3 bytes)
DATA_piezas_9C17:
	defb 060h,00bh,000h	; 9c17

; ----------------------------------------------------------------------
; DATOS piezas_9C1A: Piezas de decorado y la linea de cada una
;   0x9c1a..0x9c1d  (3 bytes)
DATA_piezas_9C1A:
	defb 061h,000h,000h	; 9c1a

; ----------------------------------------------------------------------
; DATOS piezas_9C1D: Piezas de decorado y la linea de cada una
;   0x9c1d..0x9c20  (3 bytes)
DATA_piezas_9C1D:
	defb 062h,027h,000h	; 9c1d

; ----------------------------------------------------------------------
; DATOS piezas_9C20: Piezas de decorado y la linea de cada una
;   0x9c20..0x9c23  (3 bytes)
DATA_piezas_9C20:
	defb 063h,00bh,000h	; 9c20

; ----------------------------------------------------------------------
; DATOS piezas_9C23: Piezas de decorado y la linea de cada una
;   0x9c23..0x9c26  (3 bytes)
DATA_piezas_9C23:
	defb 02fh,032h,000h	; 9c23

; ----------------------------------------------------------------------
; DATOS piezas_9C26: Piezas de decorado y la linea de cada una
;   0x9c26..0x9c29  (3 bytes)
DATA_piezas_9C26:
	defb 065h,03bh,000h	; 9c26

; ----------------------------------------------------------------------
; DATOS piezas_9C29: Piezas de decorado y la linea de cada una
;   0x9c29..0x9c2c  (3 bytes)
DATA_piezas_9C29:
	defb 066h,00bh,000h	; 9c29

; ----------------------------------------------------------------------
; DATOS piezas_9C2C: Piezas de decorado y la linea de cada una
;   0x9c2c..0x9c2f  (3 bytes)
DATA_piezas_9C2C:
	defb 067h,009h,000h	; 9c2c

; ----------------------------------------------------------------------
; DATOS piezas_9C2F: Piezas de decorado y la linea de cada una
;   0x9c2f..0x9c33  (4 bytes)
DATA_piezas_9C2F:
	defb 0ffh,085h,049h,000h	; 9c2f

; ----------------------------------------------------------------------
; DATOS piezas_9C33: Piezas de decorado y la linea de cada una
;   0x9c33..0x9c36  (3 bytes)
DATA_piezas_9C33:
	defb 016h,000h,000h	; 9c33

; ----------------------------------------------------------------------
; DATOS piezas_9C36: Piezas de decorado y la linea de cada una
;   0x9c36..0x9c3a  (4 bytes)
DATA_piezas_9C36:
	defb 0ffh,017h,02eh,000h	; 9c36

; ----------------------------------------------------------------------
; DATOS piezas_9C3A: Piezas de decorado y la linea de cada una
;   0x9c3a..0x9c3e  (4 bytes)
DATA_piezas_9C3A:
	defb 0ffh,018h,02ch,000h	; 9c3a

; ----------------------------------------------------------------------
; DATOS piezas_9C3E: Piezas de decorado y la linea de cada una
;   0x9c3e..0x9c42  (4 bytes)
DATA_piezas_9C3E:
	defb 0ffh,019h,02ch,000h	; 9c3e

; ----------------------------------------------------------------------
; DATOS piezas_9C42: Piezas de decorado y la linea de cada una
;   0x9c42..0x9c46  (4 bytes)
DATA_piezas_9C42:
	defb 0ffh,01ah,02ch,000h	; 9c42

; ----------------------------------------------------------------------
; DATOS piezas_9C46: Piezas de decorado y la linea de cada una
;   0x9c46..0x9c4a  (4 bytes)
DATA_piezas_9C46:
	defb 0ffh,01bh,02ah,000h	; 9c46

; ----------------------------------------------------------------------
; DATOS piezas_9C4A: Piezas de decorado y la linea de cada una
;   0x9c4a..0x9c4e  (4 bytes)
DATA_piezas_9C4A:
	defb 0ffh,01ch,066h,000h	; 9c4a

; ----------------------------------------------------------------------
; DATOS piezas_9C4E: Piezas de decorado y la linea de cada una
;   0x9c4e..0x9c52  (4 bytes)
DATA_piezas_9C4E:
	defb 0ffh,01dh,05eh,000h	; 9c4e

; ----------------------------------------------------------------------
; DATOS piezas_9C52: Piezas de decorado y la linea de cada una
;   0x9c52..0x9c56  (4 bytes)
DATA_piezas_9C52:
	defb 0ffh,01eh,05ah,000h	; 9c52

; ----------------------------------------------------------------------
; DATOS piezas_9C56: Piezas de decorado y la linea de cada una
;   0x9c56..0x9c5a  (4 bytes)
DATA_piezas_9C56:
	defb 0ffh,01fh,05ah,000h	; 9c56

; ----------------------------------------------------------------------
; DATOS piezas_9C5A: Piezas de decorado y la linea de cada una
;   0x9c5a..0x9c5e  (4 bytes)
DATA_piezas_9C5A:
	defb 0ffh,068h,05bh,000h	; 9c5a

; ----------------------------------------------------------------------
; DATOS piezas_9C5E: Piezas de decorado y la linea de cada una
;   0x9c5e..0x9c62  (4 bytes)
DATA_piezas_9C5E:
	defb 0ffh,069h,05dh,000h	; 9c5e

; ----------------------------------------------------------------------
; DATOS piezas_9C62: Piezas de decorado y la linea de cada una
;   0x9c62..0x9c66  (4 bytes)
DATA_piezas_9C62:
	defb 0ffh,06ah,073h,000h	; 9c62

; ----------------------------------------------------------------------
; DATOS resto_9C66: Una pieza para poner encima, sin direccion en ninguna sala
;   0x9c66..0x9c6a  (4 bytes)
DATA_resto_9C66:
	defb 0ffh,06bh,02eh,000h	; 9c66

; ----------------------------------------------------------------------
; DATOS piezas_9C6A: Piezas de decorado y la linea de cada una
;   0x9c6a..0x9c6d  (3 bytes)
DATA_piezas_9C6A:
	defb 06ch,000h,000h	; 9c6a

; ----------------------------------------------------------------------
; DATOS piezas_9C6D: Piezas de decorado y la linea de cada una
;   0x9c6d..0x9c70  (3 bytes)
DATA_piezas_9C6D:
	defb 06dh,000h,000h	; 9c6d

; ----------------------------------------------------------------------
; DATOS piezas_9C70: Piezas de decorado y la linea de cada una
;   0x9c70..0x9c73  (3 bytes)
DATA_piezas_9C70:
	defb 06eh,03dh,000h	; 9c70

; ----------------------------------------------------------------------
; DATOS piezas_9C73: Piezas de decorado y la linea de cada una
;   0x9c73..0x9c78  (5 bytes)
DATA_piezas_9C73:
	defb 06dh,000h,06fh,033h,000h	; 9c73

; ----------------------------------------------------------------------
; DATOS piezas_9C78: Piezas de decorado y la linea de cada una
;   0x9c78..0x9c7b  (3 bytes)
DATA_piezas_9C78:
	defb 070h,033h,000h	; 9c78

; ----------------------------------------------------------------------
; DATOS resto_9C7B: Un resto, sin direccion en ninguna sala
;   0x9c7b..0x9c7f  (4 bytes)
DATA_resto_9C7B:
	defb 0ffh,071h,000h,000h	; 9c7b

; ----------------------------------------------------------------------
; DATOS piezas_9C7F: Piezas de decorado y la linea de cada una
;   0x9c7f..0x9c82  (3 bytes)
DATA_piezas_9C7F:
	defb 072h,02bh,000h	; 9c7f

; ----------------------------------------------------------------------
; DATOS piezas_9C82: Piezas de decorado y la linea de cada una
;   0x9c82..0x9c86  (4 bytes)
DATA_piezas_9C82:
	defb 0ffh,073h,024h,000h	; 9c82

; ----------------------------------------------------------------------
; DATOS piezas_9C86: Piezas de decorado y la linea de cada una
;   0x9c86..0x9c89  (3 bytes)
DATA_piezas_9C86:
	defb 074h,032h,000h	; 9c86

; ----------------------------------------------------------------------
; DATOS piezas_9C89: Piezas de decorado y la linea de cada una
;   0x9c89..0x9c8c  (3 bytes)
DATA_piezas_9C89:
	defb 075h,032h,000h	; 9c89

; ----------------------------------------------------------------------
; DATOS piezas_9C8C: Piezas de decorado y la linea de cada una
;   0x9c8c..0x9c90  (4 bytes)
DATA_piezas_9C8C:
	defb 0ffh,076h,05bh,000h	; 9c8c

; ----------------------------------------------------------------------
; DATOS piezas_9C90: Piezas de decorado y la linea de cada una
;   0x9c90..0x9c93  (3 bytes)
DATA_piezas_9C90:
	defb 077h,032h,000h	; 9c90

; ----------------------------------------------------------------------
; DATOS piezas_sin_uso_3: Otra lista de una pieza, sin sala
;   0x9c93..0x9c96  (3 bytes)
DATA_piezas_sin_uso_3:
	defb 078h,073h,000h	; 9c93

; ----------------------------------------------------------------------
; DATOS piezas_9C96: Piezas de decorado y la linea de cada una
;   0x9c96..0x9c99  (3 bytes)
DATA_piezas_9C96:
	defb 079h,073h,000h	; 9c96

; ----------------------------------------------------------------------
; DATOS piezas_9C99: Piezas de decorado y la linea de cada una
;   0x9c99..0x9c9c  (3 bytes)
DATA_piezas_9C99:
	defb 084h,000h,000h	; 9c99

; ----------------------------------------------------------------------
; DATOS piezas_9C9C: Piezas de decorado y la linea de cada una
;   0x9c9c..0x9c9f  (3 bytes)
DATA_piezas_9C9C:
	defb 07ah,01ah,000h	; 9c9c

; ----------------------------------------------------------------------
; DATOS piezas_9C9F: Piezas de decorado y la linea de cada una
;   0x9c9f..0x9ca2  (3 bytes)
DATA_piezas_9C9F:
	defb 07bh,017h,000h	; 9c9f

; ----------------------------------------------------------------------
; DATOS piezas_9CA2: Piezas de decorado y la linea de cada una
;   0x9ca2..0x9ca5  (3 bytes)
DATA_piezas_9CA2:
	defb 07ch,017h,000h	; 9ca2

; ----------------------------------------------------------------------
; DATOS piezas_9CA5: Piezas de decorado y la linea de cada una
;   0x9ca5..0x9ca8  (3 bytes)
DATA_piezas_9CA5:
	defb 07dh,017h,000h	; 9ca5

; ----------------------------------------------------------------------
; DATOS piezas_9CA8: Piezas de decorado y la linea de cada una
;   0x9ca8..0x9cab  (3 bytes)
DATA_piezas_9CA8:
	defb 07eh,015h,000h	; 9ca8

; ----------------------------------------------------------------------
; DATOS piezas_9CAB: Piezas de decorado y la linea de cada una
;   0x9cab..0x9cae  (3 bytes)
DATA_piezas_9CAB:
	defb 07fh,015h,000h	; 9cab

; ----------------------------------------------------------------------
; DATOS piezas_9CAE: Piezas de decorado y la linea de cada una
;   0x9cae..0x9cb1  (3 bytes)
DATA_piezas_9CAE:
	defb 080h,018h,000h	; 9cae

; ----------------------------------------------------------------------
; DATOS piezas_9CB1: Piezas de decorado y la linea de cada una
;   0x9cb1..0x9cb4  (3 bytes)
DATA_piezas_9CB1:
	defb 081h,018h,000h	; 9cb1

; ----------------------------------------------------------------------
; DATOS piezas_9CB4: Piezas de decorado y la linea de cada una
;   0x9cb4..0x9cb7  (3 bytes)
DATA_piezas_9CB4:
	defb 082h,018h,000h	; 9cb4

; ----------------------------------------------------------------------
; DATOS piezas_9CB7: Piezas de decorado y la linea de cada una
;   0x9cb7..0x9cba  (3 bytes)
DATA_piezas_9CB7:
	defb 083h,018h,000h	; 9cb7

; ----------------------------------------------------------------------
; DATOS piezas_9CBA: Piezas de decorado y la linea de cada una
;   0x9cba..0x9cbd  (3 bytes)
DATA_piezas_9CBA:
	defb 008h,000h,000h	; 9cba

; ----------------------------------------------------------------------
; DATOS piezas_9CBD: Piezas de decorado y la linea de cada una
;   0x9cbd..0x9cc1  (4 bytes)
DATA_piezas_9CBD:
	defb 0ffh,086h,034h,000h	; 9cbd

; ----------------------------------------------------------------------
; DATOS piezas_9CC1: Piezas de decorado y la linea de cada una
;   0x9cc1..0x9cc5  (4 bytes)
DATA_piezas_9CC1:
	defb 0ffh,087h,073h,000h	; 9cc1

; ----------------------------------------------------------------------
; DATOS piezas_9CC5: Piezas de decorado y la linea de cada una
;   0x9cc5..0x9cc8  (3 bytes)
DATA_piezas_9CC5:
	defb 088h,073h,000h	; 9cc5

; ----------------------------------------------------------------------
; DATOS piezas_9CC8: Piezas de decorado y la linea de cada una
;   0x9cc8..0x9ccc  (4 bytes)
DATA_piezas_9CC8:
	defb 0ffh,089h,073h,000h	; 9cc8

; ----------------------------------------------------------------------
; DATOS piezas_9CCC: Piezas de decorado y la linea de cada una
;   0x9ccc..0x9ccf  (3 bytes)
DATA_piezas_9CCC:
	defb 08ah,06bh,000h	; 9ccc

; ----------------------------------------------------------------------
; DATOS piezas_9CCF: Piezas de decorado y la linea de cada una
;   0x9ccf..0x9cd2  (3 bytes)
DATA_piezas_9CCF:
	defb 08bh,06bh,000h	; 9ccf

; ----------------------------------------------------------------------
; DATOS piezas_9CD2: Piezas de decorado y la linea de cada una
;   0x9cd2..0x9cd6  (4 bytes)
DATA_piezas_9CD2:
	defb 0ffh,085h,033h,000h	; 9cd2

; ----------------------------------------------------------------------
; DATOS piezas_9CD6: Piezas de decorado y la linea de cada una
;   0x9cd6..0x9cda  (4 bytes)
DATA_piezas_9CD6:
	defb 0ffh,085h,01eh,000h	; 9cd6

; ----------------------------------------------------------------------
; DATOS resto_9CDA: Un hueco que borrar y un cero, sin direccion en ninguna
;   sala
;   0x9cda..0x9cdf  (5 bytes)
DATA_resto_9CDA:
	defb 0feh,001h,028h,000h,000h	; 9cda

; ----------------------------------------------------------------------
; DATOS piezas_9CDF: Piezas de decorado y la linea de cada una
;   0x9cdf..0x9ce3  (4 bytes)
DATA_piezas_9CDF:
	defb 0ffh,085h,000h,000h	; 9cdf

; ----------------------------------------------------------------------
; DATOS piezas_9CE3: Piezas de decorado y la linea de cada una
;   0x9ce3..0x9ce7  (4 bytes)
DATA_piezas_9CE3:
	defb 0ffh,03dh,073h,000h	; 9ce3

; ----------------------------------------------------------------------
; DATOS piezas_9CE7: Piezas de decorado y la linea de cada una
;   0x9ce7..0x9ceb  (4 bytes)
DATA_piezas_9CE7:
	defb 0ffh,040h,073h,000h	; 9ce7

; ----------------------------------------------------------------------
; DATOS tabla_piezas: Las piezas de decorado: pagina, direccion, bytes, ancho
;   y filas
;   0x9ceb..0xa000  (789 bytes)
DATA_tabla_piezas:
	defb 003h,000h,040h,003h,000h,001h,001h	; 9ceb
	defb 003h,003h,040h,058h,005h,004h,072h	; 9cf2
	defb 003h,05bh,045h,058h,005h,004h,072h	; 9cf9
	defb 003h,0b3h,04ah,058h,005h,004h,072h	; 9d00
	defb 003h,00bh,050h,058h,005h,004h,072h	; 9d07
	defb 003h,063h,055h,06ch,003h,004h,049h	; 9d0e
	defb 003h,0cfh,058h,0b0h,001h,004h,024h	; 9d15
	defb 003h,07fh,05ah,0e6h,001h,003h,036h	; 9d1c
	defb 003h,065h,05ch,056h,001h,001h,072h	; 9d23
	defb 003h,0bbh,05dh,056h,001h,001h,072h	; 9d2a
	defb 003h,011h,05fh,056h,001h,001h,072h	; 9d31
	defb 003h,067h,060h,06ch,000h,004h,009h	; 9d38
	defb 003h,0d3h,060h,06ch,000h,004h,009h	; 9d3f
	defb 003h,03fh,061h,06ch,000h,004h,009h	; 9d46
	defb 003h,0abh,061h,06ch,000h,004h,009h	; 9d4d
	defb 003h,017h,062h,056h,001h,001h,072h	; 9d54
	defb 003h,06dh,063h,056h,001h,001h,072h	; 9d5b
	defb 003h,0c3h,064h,058h,005h,004h,072h	; 9d62
	defb 003h,01bh,06ah,056h,001h,001h,072h	; 9d69
	defb 003h,071h,06bh,058h,005h,004h,072h	; 9d70
	defb 003h,0c9h,070h,058h,005h,004h,072h	; 9d77
	defb 003h,021h,076h,056h,001h,001h,072h	; 9d7e
	defb 003h,077h,077h,0ach,002h,002h,072h	; 9d85
	defb 003h,023h,07ah,098h,001h,002h,044h	; 9d8c
	defb 003h,0bbh,07bh,0a4h,001h,002h,046h	; 9d93
	defb 003h,05fh,07dh,0a4h,001h,002h,046h	; 9d9a
	defb 003h,003h,07fh,0a4h,001h,002h,046h	; 9da1
	defb 003h,0a7h,080h,0b0h,001h,002h,048h	; 9da8
	defb 003h,057h,082h,024h,000h,001h,00ch	; 9daf
	defb 003h,07bh,082h,07eh,000h,002h,015h	; 9db6
	defb 003h,0f9h,082h,04eh,000h,001h,01ah	; 9dbd
	defb 003h,047h,083h,020h,001h,004h,018h	; 9dc4
	defb 003h,067h,084h,08ch,001h,004h,021h	; 9dcb
	defb 003h,0f3h,085h,0cch,000h,002h,022h	; 9dd2
	defb 003h,0bfh,086h,028h,002h,004h,02eh	; 9dd9
	defb 003h,0e7h,088h,0d0h,002h,004h,03ch	; 9de0
	defb 003h,0b7h,08bh,056h,001h,001h,072h	; 9de7
	defb 003h,00dh,08dh,005h,001h,001h,057h	; 9dee
	defb 003h,012h,08eh,044h,001h,004h,01bh	; 9df5
	defb 003h,056h,08fh,032h,001h,003h,022h	; 9dfc
	defb 003h,088h,090h,0c0h,003h,004h,050h	; 9e03
	defb 003h,048h,094h,09ch,003h,004h,04dh	; 9e0a
	defb 003h,0e4h,097h,08ah,000h,002h,017h	; 9e11
	defb 003h,06eh,098h,08ah,000h,002h,017h	; 9e18
	defb 003h,0f8h,098h,058h,005h,004h,072h	; 9e1f
	defb 003h,050h,09eh,0d8h,003h,004h,052h	; 9e26
	defb 003h,028h,0a2h,050h,001h,004h,01ch	; 9e2d
	defb 003h,078h,0a3h,000h,003h,004h,040h	; 9e34
	defb 003h,078h,0a6h,05ch,001h,002h,03ah	; 9e3b
	defb 003h,0d4h,0a7h,020h,001h,004h,018h	; 9e42
	defb 003h,0f4h,0a8h,06ch,000h,004h,009h	; 9e49
	defb 003h,060h,0a9h,036h,000h,002h,009h	; 9e50
	defb 003h,096h,0a9h,036h,000h,002h,009h	; 9e57
	defb 003h,0cch,0a9h,0abh,000h,003h,013h	; 9e5e
	defb 003h,077h,0aah,05ah,000h,002h,00fh	; 9e65
	defb 003h,0d1h,0aah,060h,000h,002h,010h	; 9e6c
	defb 003h,031h,0abh,015h,000h,001h,007h	; 9e73
	defb 003h,046h,0abh,018h,000h,001h,008h	; 9e7a
	defb 003h,05eh,0abh,04eh,000h,002h,00dh	; 9e81
	defb 003h,0ach,0abh,0d2h,000h,001h,046h	; 9e88
	defb 003h,07eh,0ach,0a0h,002h,004h,038h	; 9e8f
	defb 003h,01eh,0afh,060h,000h,004h,008h	; 9e96
	defb 003h,07eh,0afh,051h,000h,003h,009h	; 9e9d
	defb 003h,0cfh,0afh,042h,000h,002h,00bh	; 9ea4
	defb 003h,011h,0b0h,060h,000h,004h,008h	; 9eab
	defb 003h,071h,0b0h,03bh,001h,003h,023h	; 9eb2
	defb 003h,0ach,0b1h,078h,000h,002h,014h	; 9eb9
	defb 003h,024h,0b2h,060h,000h,002h,010h	; 9ec0
	defb 003h,084h,0b2h,056h,001h,001h,072h	; 9ec7
	defb 003h,0dah,0b3h,078h,003h,004h,04ah	; 9ece
	defb 003h,052h,0b7h,0fch,000h,003h,01ch	; 9ed5
	defb 003h,04eh,0b8h,038h,001h,004h,01ah	; 9edc
	defb 003h,086h,0b9h,070h,002h,004h,034h	; 9ee3
	defb 003h,0f6h,0bbh,038h,001h,002h,034h	; 9eea
	defb 003h,02eh,0bdh,020h,001h,003h,020h	; 9ef1
	defb 003h,04eh,0beh,07ah,001h,003h,02ah	; 9ef8
	defb 005h,000h,040h,0fch,000h,004h,015h	; 9eff
	defb 005h,0fch,040h,078h,003h,004h,04ah	; 9f06
	defb 005h,074h,044h,056h,001h,001h,072h	; 9f0d
	defb 005h,0cah,045h,003h,000h,001h,001h	; 9f14
	defb 005h,0cdh,045h,0bch,001h,002h,04ah	; 9f1b
	defb 005h,089h,047h,068h,001h,004h,01eh	; 9f22
	defb 005h,0f1h,048h,0a4h,001h,004h,023h	; 9f29
	defb 005h,095h,04ah,0e0h,001h,004h,028h	; 9f30
	defb 005h,075h,04ch,090h,003h,004h,04ch	; 9f37
	defb 005h,005h,050h,060h,003h,004h,048h	; 9f3e
	defb 005h,065h,053h,051h,000h,001h,01bh	; 9f45
	defb 005h,0b6h,053h,090h,003h,004h,04ch	; 9f4c
	defb 005h,046h,057h,058h,005h,004h,072h	; 9f53
	defb 005h,09eh,05ch,050h,001h,002h,038h	; 9f5a
	defb 005h,0eeh,05dh,0b1h,000h,001h,03bh	; 9f61
	defb 005h,09fh,05eh,09ch,003h,004h,04dh	; 9f68
	defb 005h,03bh,062h,056h,001h,001h,072h	; 9f6f
	defb 005h,091h,063h,058h,005h,004h,072h	; 9f76
	defb 005h,0e9h,068h,09ch,003h,004h,04dh	; 9f7d
	defb 005h,085h,06ch,058h,005h,004h,072h	; 9f84
	defb 005h,0ddh,071h,050h,001h,004h,01ch	; 9f8b
	defb 005h,02dh,073h,074h,001h,004h,01fh	; 9f92
	defb 005h,0a1h,074h,0a8h,003h,004h,04eh	; 9f99
	defb 005h,049h,078h,0d4h,001h,004h,027h	; 9fa0
	defb 005h,01dh,07ah,000h,003h,004h,040h	; 9fa7
	defb 005h,01dh,07dh,094h,002h,004h,037h	; 9fae
	defb 005h,0b1h,07fh,05ch,001h,004h,01dh	; 9fb5
	defb 005h,00dh,081h,014h,001h,002h,02eh	; 9fbc
	defb 005h,021h,082h,045h,000h,001h,017h	; 9fc3
	defb 005h,066h,082h,07eh,000h,002h,015h	; 9fca
	defb 005h,0e4h,082h,06ch,000h,004h,009h	; 9fd1
	defb 005h,050h,083h,003h,000h,001h,001h	; 9fd8
	defb 005h,053h,083h,058h,002h,004h,032h	; 9fdf
	defb 005h,0abh,085h,0d0h,005h,004h,07ch	; 9fe6
	defb 005h,07bh,08bh,088h,002h,004h,036h	; 9fed
	defb 005h,003h,08eh,06ch,003h,004h,049h	; 9ff4
	defb 005h,06fh,091h,06ch,003h	; 9ffb
