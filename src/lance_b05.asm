; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x05
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS tabla_piezas_2: Las piezas de decorado: pagina, direccion, bytes,
;   ancho y filas (sigue)
;   0xa000..0xa0bf  (191 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 5: las listas de dibujos de los heroes, los monstruos y los objetos; las tablas de pantallas y las letras =====
; ----------------------------------------------------------------------
DATA_tabla_piezas_2:
	defb 004h,049h,005h,0dbh,094h,003h,000h,001h,001h,005h,0deh,094h,0cch,003h,004h,051h	; a000  .I.............Q
	defb 005h,0aah,098h,0a8h,003h,004h,04eh,005h,052h,09ch,000h,003h,004h,040h,005h,052h	; a010  ......N.R....@.R
	defb 09fh,000h,003h,004h,040h,005h,052h,0a2h,014h,001h,004h,017h,005h,066h,0a3h,000h	; a020  ....@.R......f..
	defb 003h,004h,040h,005h,066h,0a6h,06ch,000h,004h,009h,005h,0d2h,0a6h,06ch,000h,004h	; a030  ..@.f.l......l..
	defb 009h,005h,03eh,0a7h,010h,002h,002h,058h,005h,04eh,0a9h,022h,002h,002h,05bh,005h	; a040  ..>....X.N."..[.
	defb 070h,0abh,022h,002h,002h,05bh,005h,092h,0adh,022h,002h,002h,05bh,005h,0b4h,0afh	; a050  p."..[..."..[...
	defb 02eh,002h,002h,05dh,005h,0e2h,0b1h,028h,002h,002h,05ch,005h,00ah,0b4h,038h,004h	; a060  ...]...(..\...8.
	defb 004h,05ah,005h,042h,0b8h,038h,004h,004h,05ah,007h,000h,040h,038h,004h,004h,05ah	; a070  .Z.B.8..Z..@8..Z
	defb 007h,038h,044h,038h,004h,004h,05ah,007h,070h,048h,058h,002h,004h,032h,007h,0c8h	; a080  .8D8..Z.pHX..2..
	defb 04ah,0ech,001h,004h,029h,007h,0b4h,04ch,0dch,002h,004h,03dh,007h,090h,04fh,060h	; a090  J...)..L...=..O`
	defb 000h,004h,008h,007h,0f0h,04fh,060h,000h,004h,008h,007h,050h,050h,060h,000h,004h	; a0a0  .....O`....PP`..
	defb 008h,007h,0b0h,050h,0d8h,000h,004h,012h,007h,088h,051h,0d8h,000h,004h,012h	; a0b0  ...P......Q....

; ----------------------------------------------------------------------
; DATOS ficha_8C: La ficha de la pieza 0x8C, que no pide ninguna sala
;   0xa0bf..0xa0c6  (7 bytes)
DATA_ficha_8C:
	defb 007h,060h,052h,003h,000h,001h,001h	; a0bf

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_0: Dibujos de Goldmoon: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa0c6..0xa190  (202 bytes)
DATA_dibujos_heroe_0:
	defb 004h,02dh	; a0c6
	defb 008h,000h,000h,091h,001h	; a0c8
	defb 008h,091h,001h,064h,001h	; a0cd
	defb 008h,0f5h,002h,042h,001h	; a0d2
	defb 008h,037h,004h,06bh,001h	; a0d7
	defb 008h,0a2h,005h,0cch,001h	; a0dc
	defb 008h,06eh,007h,07ch,001h	; a0e1
	defb 008h,0eah,008h,036h,001h	; a0e6
	defb 008h,020h,00ah,057h,001h	; a0eb
	defb 008h,077h,00bh,081h,001h	; a0f0
	defb 008h,0f8h,00ch,07ah,001h	; a0f5
	defb 008h,072h,00eh,085h,001h	; a0fa
	defb 008h,0f7h,00fh,08fh,001h	; a0ff
	defb 008h,086h,011h,005h,002h	; a104
	defb 008h,08bh,013h,06eh,001h	; a109
	defb 008h,0f9h,014h,059h,001h	; a10e
	defb 008h,052h,016h,062h,001h	; a113
	defb 008h,06eh,030h,0a2h,001h	; a118
	defb 008h,010h,032h,088h,001h	; a11d
	defb 008h,098h,033h,04dh,001h	; a122
	defb 008h,0e5h,034h,0b0h,001h	; a127
	defb 008h,095h,036h,014h,001h	; a12c
	defb 008h,0a9h,037h,022h,001h	; a131
	defb 008h,0cbh,038h,0aah,001h	; a136
	defb 01fh,000h,000h,000h,000h	; a13b
	defb 008h,021h,01ch,080h,001h	; a140
	defb 008h,0a1h,01dh,05dh,001h	; a145
	defb 008h,0feh,01eh,06eh,001h	; a14a
	defb 008h,06ch,020h,0c8h,001h	; a14f
	defb 008h,034h,022h,05dh,001h	; a154
	defb 008h,091h,023h,081h,001h	; a159
	defb 008h,012h,025h,0aah,001h	; a15e
	defb 008h,0bch,026h,0ech,001h	; a163
	defb 008h,0a8h,028h,0dch,001h	; a168
	defb 008h,0fdh,02bh,089h,001h	; a16d
	defb 008h,086h,02dh,07fh,001h	; a172
	defb 008h,005h,02fh,069h,001h	; a177
	defb 008h,084h,02ah,079h,001h	; a17c
	defb 008h,0a6h,01ah,07bh,001h	; a181
	defb 008h,0b4h,017h,097h,001h	; a186
	defb 008h,04bh,019h,05bh,001h	; a18b

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_1: Dibujos de Sturm: dos bytes y, de cada uno, pagina,
;   direccion y bytes
;   0xa190..0xa25a  (202 bytes)
DATA_dibujos_heroe_1:
	defb 004h,02eh	; a190
	defb 009h,034h,00bh,0feh,001h	; a192
	defb 009h,032h,00dh,0b1h,001h	; a197
	defb 009h,0e3h,00eh,058h,001h	; a19c
	defb 009h,03bh,010h,077h,001h	; a1a1
	defb 009h,0b2h,011h,07ch,001h	; a1a6
	defb 009h,02eh,013h,084h,001h	; a1ab
	defb 009h,0b2h,014h,04ch,001h	; a1b0
	defb 009h,0feh,015h,0adh,001h	; a1b5
	defb 009h,053h,021h,01ch,002h	; a1ba
	defb 009h,06fh,023h,0c4h,001h	; a1bf
	defb 009h,033h,025h,084h,001h	; a1c4
	defb 009h,0b7h,026h,0aah,001h	; a1c9
	defb 009h,061h,028h,0c0h,001h	; a1ce
	defb 009h,021h,02ah,08dh,001h	; a1d3
	defb 009h,0aeh,02bh,0aah,001h	; a1d8
	defb 009h,058h,02dh,0d1h,001h	; a1dd
	defb 009h,0b9h,001h,0f2h,001h	; a1e2
	defb 009h,0abh,003h,0ech,001h	; a1e7
	defb 009h,097h,005h,07ah,001h	; a1ec
	defb 009h,011h,007h,0afh,001h	; a1f1
	defb 009h,0c0h,008h,067h,001h	; a1f6
	defb 009h,027h,00ah,00dh,001h	; a1fb
	defb 009h,029h,02fh,0cch,001h	; a200
	defb 01fh,000h,000h,000h,000h	; a205
	defb 008h,0feh,03bh,070h,001h	; a20a
	defb 008h,06eh,03dh,08ch,001h	; a20f
	defb 009h,0f5h,030h,087h,001h	; a214
	defb 009h,07ch,032h,08ch,001h	; a219
	defb 009h,008h,034h,0f5h,001h	; a21e
	defb 009h,0fdh,035h,0a7h,001h	; a223
	defb 009h,0a4h,037h,0f0h,001h	; a228
	defb 009h,094h,039h,0c4h,001h	; a22d
	defb 009h,058h,03bh,0a3h,001h	; a232
	defb 009h,0b1h,01ah,09fh,001h	; a237
	defb 009h,050h,01ch,0b7h,001h	; a23c
	defb 009h,007h,01eh,094h,001h	; a241
	defb 009h,09bh,01fh,0b8h,001h	; a246
	defb 009h,0abh,017h,0b7h,001h	; a24b
	defb 008h,075h,03ah,089h,001h	; a250
	defb 009h,000h,000h,0b9h,001h	; a255

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_2: Dibujos de Caramon: dos bytes y, de cada uno, pagina,
;   direccion y bytes
;   0xa25a..0xa324  (202 bytes)
DATA_dibujos_heroe_2:
	defb 004h,02eh	; a25a
	defb 009h,0fbh,03ch,011h,002h	; a25c
	defb 00ah,000h,000h,0dbh,001h	; a261
	defb 00ah,0dbh,001h,085h,001h	; a266
	defb 00ah,060h,003h,0ach,001h	; a26b
	defb 00ah,00ch,005h,0e4h,001h	; a270
	defb 00ah,0f0h,006h,0b9h,001h	; a275
	defb 00ah,0a9h,008h,07ch,001h	; a27a
	defb 00ah,025h,00ah,0c9h,001h	; a27f
	defb 00ah,080h,017h,060h,002h	; a284
	defb 00ah,0e0h,019h,025h,002h	; a289
	defb 00ah,005h,01ch,0e9h,001h	; a28e
	defb 00ah,0eeh,01dh,011h,002h	; a293
	defb 00ah,0ffh,01fh,035h,002h	; a298
	defb 00ah,034h,022h,020h,002h	; a29d
	defb 00ah,054h,024h,007h,002h	; a2a2
	defb 00ah,05bh,026h,01dh,002h	; a2a7
	defb 00ah,078h,028h,047h,002h	; a2ac
	defb 00ah,0bfh,02ah,032h,002h	; a2b1
	defb 00ah,0f1h,02ch,0cdh,001h	; a2b6
	defb 00ah,0beh,02eh,015h,002h	; a2bb
	defb 00ah,0d3h,030h,0d9h,001h	; a2c0
	defb 00ah,0ach,032h,04ah,001h	; a2c5
	defb 00ah,02dh,037h,0deh,001h	; a2ca
	defb 01fh,000h,000h,000h,000h	; a2cf
	defb 00ah,0f6h,033h,08eh,001h	; a2d4
	defb 00ah,084h,035h,0a9h,001h	; a2d9
	defb 00bh,090h,00ah,0deh,001h	; a2de
	defb 00ah,00bh,039h,0cdh,001h	; a2e3
	defb 00ah,0d8h,03ah,0fbh,001h	; a2e8
	defb 00ah,0d3h,03ch,04ah,002h	; a2ed
	defb 00bh,000h,000h,0e8h,001h	; a2f2
	defb 00bh,0e8h,001h,009h,002h	; a2f7
	defb 00bh,0f1h,003h,06ah,001h	; a2fc
	defb 00ah,0eeh,00bh,0d8h,001h	; a301
	defb 00ah,0c6h,00dh,0eah,001h	; a306
	defb 00ah,0b0h,00fh,0e8h,001h	; a30b
	defb 00bh,0bfh,008h,0d1h,001h	; a310
	defb 00ah,075h,015h,00bh,002h	; a315
	defb 00bh,05bh,005h,0b8h,001h	; a31a
	defb 00bh,013h,007h,0ach,001h	; a31f

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_3: Dibujos de Raistlin: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa324..0xa3ee  (202 bytes)
DATA_dibujos_heroe_3:
	defb 004h,02eh	; a324
	defb 00bh,06eh,00ch,0a1h,001h	; a326
	defb 00bh,00fh,00eh,079h,001h	; a32b
	defb 00bh,088h,00fh,059h,001h	; a330
	defb 00bh,0e1h,010h,07bh,001h	; a335
	defb 00bh,0a5h,015h,0cah,001h	; a33a
	defb 00bh,06fh,017h,08ch,001h	; a33f
	defb 00bh,0fbh,018h,04fh,001h	; a344
	defb 00bh,04ah,01ah,075h,001h	; a349
	defb 01fh,000h,000h,000h,000h	; a34e
	defb 01fh,000h,000h,000h,000h	; a353
	defb 01fh,000h,000h,000h,000h	; a358
	defb 01fh,000h,000h,000h,000h	; a35d
	defb 01fh,000h,000h,000h,000h	; a362
	defb 01fh,000h,000h,000h,000h	; a367
	defb 01fh,000h,000h,000h,000h	; a36c
	defb 01fh,000h,000h,000h,000h	; a371
	defb 00bh,01ch,030h,0ddh,001h	; a376
	defb 01fh,000h,000h,000h,000h	; a37b
	defb 01fh,000h,000h,000h,000h	; a380
	defb 01fh,000h,000h,000h,000h	; a385
	defb 01fh,000h,000h,000h,000h	; a38a
	defb 00bh,0bfh,01bh,021h,001h	; a38f
	defb 00bh,0f9h,031h,0dfh,001h	; a394
	defb 01fh,000h,000h,000h,000h	; a399
	defb 00bh,032h,020h,0b3h,001h	; a39e
	defb 00bh,0e5h,021h,072h,001h	; a3a3
	defb 00bh,057h,023h,0cch,001h	; a3a8
	defb 00bh,023h,025h,08dh,001h	; a3ad
	defb 00bh,0b0h,026h,083h,001h	; a3b2
	defb 01fh,000h,000h,000h,000h	; a3b7
	defb 01fh,000h,000h,000h,000h	; a3bc
	defb 01fh,000h,000h,000h,000h	; a3c1
	defb 01fh,000h,000h,000h,000h	; a3c6
	defb 00bh,033h,028h,0dfh,001h	; a3cb
	defb 00bh,012h,02ah,0deh,001h	; a3d0
	defb 00bh,0f0h,02bh,003h,002h	; a3d5
	defb 00bh,0e0h,01ch,09bh,001h	; a3da
	defb 00bh,07bh,01eh,0b7h,001h	; a3df
	defb 00bh,05ch,012h,0c0h,001h	; a3e4
	defb 00bh,01ch,014h,089h,001h	; a3e9

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_4: Dibujos de Tanis: dos bytes y, de cada uno, pagina,
;   direccion y bytes
;   0xa3ee..0xa4b8  (202 bytes)
DATA_dibujos_heroe_4:
	defb 004h,02eh	; a3ee
	defb 00ch,059h,006h,000h,002h	; a3f0
	defb 00ch,059h,008h,0cch,001h	; a3f5
	defb 00ch,025h,00ah,076h,001h	; a3fa
	defb 00ch,09bh,00bh,098h,001h	; a3ff
	defb 00ch,033h,00dh,0adh,001h	; a404
	defb 00ch,0e0h,00eh,09ch,001h	; a409
	defb 00ch,07ch,010h,068h,001h	; a40e
	defb 00ch,0e4h,011h,0c5h,001h	; a413
	defb 00ch,0bch,01dh,04fh,002h	; a418
	defb 00ch,00bh,020h,01ch,002h	; a41d
	defb 00ch,027h,022h,0bch,001h	; a422
	defb 00ch,0e3h,023h,0f4h,001h	; a427
	defb 00ch,0d7h,025h,0f9h,001h	; a42c
	defb 00ch,0d0h,027h,023h,002h	; a431
	defb 00ch,0f3h,029h,0b9h,001h	; a436
	defb 00ch,0ach,02bh,02fh,002h	; a43b
	defb 00bh,0f5h,03ah,014h,002h	; a440
	defb 00bh,009h,03dh,01ch,002h	; a445
	defb 00ch,000h,000h,0b9h,001h	; a44a
	defb 00ch,0b9h,001h,0cfh,001h	; a44f
	defb 00ch,088h,003h,09ah,001h	; a454
	defb 00bh,03ch,038h,01eh,001h	; a459
	defb 00ch,066h,036h,0a7h,001h	; a45e
	defb 01fh,000h,000h,000h,000h	; a463
	defb 00bh,063h,035h,04bh,001h	; a468
	defb 00bh,0aeh,036h,08eh,001h	; a46d
	defb 00ch,0dbh,02dh,0a7h,001h	; a472
	defb 00ch,082h,02fh,072h,001h	; a477
	defb 00ch,0f4h,030h,0edh,001h	; a47c
	defb 00ch,0e1h,032h,0a3h,001h	; a481
	defb 00ch,084h,034h,0e2h,001h	; a486
	defb 01fh,000h,000h,000h,000h	; a48b
	defb 01fh,000h,000h,000h,000h	; a490
	defb 00ch,0a9h,013h,0edh,001h	; a495
	defb 00ch,096h,015h,038h,002h	; a49a
	defb 00ch,0ceh,017h,073h,002h	; a49f
	defb 00ch,026h,01ch,096h,001h	; a4a4
	defb 00ch,041h,01ah,0e5h,001h	; a4a9
	defb 00bh,0d8h,033h,08bh,001h	; a4ae
	defb 00bh,05ah,039h,09bh,001h	; a4b3

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_5: Dibujos de Tasslehoff: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa4b8..0xa582  (202 bytes)
DATA_dibujos_heroe_5:
	defb 004h,026h	; a4b8
	defb 00dh,04fh,01ch,046h,001h	; a4ba
	defb 00dh,095h,01dh,02ch,001h	; a4bf
	defb 00dh,0c1h,01eh,021h,001h	; a4c4
	defb 00dh,0e2h,01fh,06fh,001h	; a4c9
	defb 00dh,0a9h,022h,07bh,001h	; a4ce
	defb 00dh,024h,024h,054h,001h	; a4d3
	defb 00dh,078h,025h,02ah,001h	; a4d8
	defb 00dh,0a2h,026h,023h,001h	; a4dd
	defb 00ch,06dh,03dh,029h,001h	; a4e2
	defb 00ch,096h,03eh,043h,001h	; a4e7
	defb 00dh,000h,000h,03fh,001h	; a4ec
	defb 00dh,03fh,001h,06fh,001h	; a4f1
	defb 00dh,0aeh,002h,0a3h,001h	; a4f6
	defb 00dh,051h,004h,059h,001h	; a4fb
	defb 00dh,0aah,005h,026h,001h	; a500
	defb 00dh,0d0h,006h,02bh,001h	; a505
	defb 00dh,0fbh,007h,069h,001h	; a50a
	defb 00dh,064h,009h,037h,001h	; a50f
	defb 00dh,09bh,00ah,02ah,001h	; a514
	defb 00dh,0c5h,00bh,04eh,001h	; a519
	defb 00dh,013h,00dh,0e7h,000h	; a51e
	defb 00dh,05ch,01bh,0f3h,000h	; a523
	defb 00dh,011h,01ah,04bh,001h	; a528
	defb 01fh,000h,000h,000h,000h	; a52d
	defb 00dh,0fah,00dh,02fh,001h	; a532
	defb 00dh,029h,00fh,068h,001h	; a537
	defb 00dh,091h,010h,023h,001h	; a53c
	defb 00dh,0b4h,011h,025h,001h	; a541
	defb 00dh,0d9h,012h,016h,001h	; a546
	defb 00dh,0efh,013h,0ffh,000h	; a54b
	defb 01fh,000h,000h,000h,000h	; a550
	defb 01fh,000h,000h,000h,000h	; a555
	defb 00ch,00dh,038h,05dh,001h	; a55a
	defb 00ch,06ah,039h,05dh,001h	; a55f
	defb 00ch,0c7h,03ah,066h,001h	; a564
	defb 00ch,02dh,03ch,040h,001h	; a569
	defb 00dh,049h,016h,049h,001h	; a56e
	defb 00dh,0adh,018h,064h,001h	; a573
	defb 00dh,0eeh,014h,05bh,001h	; a578
	defb 00dh,092h,017h,01bh,001h	; a57d

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_6: Dibujos de Riverwind: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa582..0xa65b  (217 bytes)
DATA_dibujos_heroe_6:
	defb 004h,02eh	; a582
	defb 00dh,031h,038h,0d1h,001h	; a584
	defb 00dh,002h,03ah,097h,001h	; a589
	defb 00dh,099h,03bh,03eh,001h	; a58e
	defb 00dh,0d7h,03ch,064h,001h	; a593
	defb 00dh,03bh,03eh,079h,001h	; a598
	defb 00eh,000h,000h,07fh,001h	; a59d
	defb 00eh,07fh,001h,03dh,001h	; a5a2
	defb 00eh,0bch,002h,095h,001h	; a5a7
	defb 00eh,0aeh,010h,0dch,001h	; a5ac
	defb 00eh,08ah,012h,09eh,001h	; a5b1
	defb 00eh,028h,014h,054h,001h	; a5b6
	defb 00eh,07ch,015h,077h,001h	; a5bb
	defb 00eh,0f3h,016h,080h,001h	; a5c0
	defb 00eh,073h,018h,077h,001h	; a5c5
	defb 00eh,0eah,019h,083h,001h	; a5ca
	defb 00eh,06dh,01bh,0adh,001h	; a5cf
	defb 00dh,0edh,02fh,0c3h,001h	; a5d4
	defb 00dh,0b0h,031h,0ach,001h	; a5d9
	defb 00dh,05ch,033h,05fh,001h	; a5de
	defb 00dh,0bbh,034h,05eh,001h	; a5e3
	defb 00dh,019h,036h,010h,001h	; a5e8
	defb 00dh,0dch,02bh,0fbh,000h	; a5ed
	defb 00eh,0e1h,026h,09fh,001h	; a5f2
	defb 01fh,000h,000h,000h,000h	; a5f7
	defb 00dh,036h,029h,040h,001h	; a5fc
	defb 00dh,076h,02ah,066h,001h	; a601
	defb 00eh,01ah,01dh,09fh,001h	; a606
	defb 00eh,0b9h,01eh,062h,001h	; a60b
	defb 00eh,01bh,020h,075h,001h	; a610
	defb 00eh,090h,021h,0deh,001h	; a615
	defb 00eh,06eh,023h,095h,001h	; a61a
	defb 00eh,003h,025h,0deh,001h	; a61f
	defb 00eh,080h,028h,09fh,001h	; a624
	defb 00eh,051h,004h,0c7h,001h	; a629
	defb 00eh,018h,006h,026h,002h	; a62e
	defb 00eh,03eh,008h,054h,002h	; a633
	defb 00dh,068h,02eh,085h,001h	; a638
	defb 00eh,028h,00fh,086h,001h	; a63d
	defb 00dh,0c9h,027h,06dh,001h	; a642
	defb 00dh,0d7h,02ch,091h,001h	; a647
	defb 00eh,092h,00ah,09bh,001h	; a64c
	defb 00eh,02dh,00ch,09dh,001h	; a651
	defb 00eh,0cah,00dh,05eh,001h	; a656

; ----------------------------------------------------------------------
; DATOS dibujos_heroe_7: Dibujos de Flint: dos bytes y, de cada uno, pagina,
;   direccion y bytes
;   0xa65b..0xa725  (202 bytes)
DATA_dibujos_heroe_7:
	defb 004h,025h	; a65b
	defb 00fh,000h,000h,079h,001h	; a65d
	defb 00fh,079h,001h,055h,001h	; a662
	defb 00fh,0ceh,002h,03dh,001h	; a667
	defb 00fh,00bh,004h,039h,001h	; a66c
	defb 00fh,044h,005h,056h,001h	; a671
	defb 00fh,09ah,006h,040h,001h	; a676
	defb 00fh,0dah,007h,03dh,001h	; a67b
	defb 00fh,017h,009h,04fh,001h	; a680
	defb 00fh,066h,00ah,07dh,001h	; a685
	defb 00fh,0e3h,00bh,053h,001h	; a68a
	defb 00fh,036h,00dh,036h,001h	; a68f
	defb 00fh,06ch,00eh,032h,001h	; a694
	defb 00fh,09eh,00fh,044h,001h	; a699
	defb 00fh,0e2h,010h,042h,001h	; a69e
	defb 00fh,024h,012h,053h,001h	; a6a3
	defb 00fh,077h,013h,045h,001h	; a6a8
	defb 00fh,0bch,014h,059h,001h	; a6ad
	defb 00fh,015h,016h,083h,001h	; a6b2
	defb 00fh,098h,017h,06fh,001h	; a6b7
	defb 00fh,007h,019h,02ch,001h	; a6bc
	defb 00fh,033h,01ah,037h,001h	; a6c1
	defb 00fh,06ah,01bh,026h,001h	; a6c6
	defb 00fh,090h,01ch,044h,001h	; a6cb
	defb 01fh,000h,000h,000h,000h	; a6d0
	defb 00eh,01fh,02ah,057h,001h	; a6d5
	defb 00eh,076h,02bh,06eh,001h	; a6da
	defb 00eh,0e4h,02ch,040h,001h	; a6df
	defb 00eh,024h,02eh,09ch,001h	; a6e4
	defb 00eh,0c0h,02fh,045h,001h	; a6e9
	defb 00eh,005h,031h,03dh,001h	; a6ee
	defb 00eh,042h,032h,058h,001h	; a6f3
	defb 00eh,09ah,033h,064h,001h	; a6f8
	defb 00eh,0feh,034h,0b4h,001h	; a6fd
	defb 01fh,000h,000h,000h,000h	; a702
	defb 01fh,000h,000h,000h,000h	; a707
	defb 01fh,000h,000h,000h,000h	; a70c
	defb 00eh,0d0h,03ah,06ah,001h	; a711
	defb 00eh,088h,03dh,061h,001h	; a716
	defb 00eh,08ch,039h,044h,001h	; a71b
	defb 00eh,03ah,03ch,04eh,001h	; a720

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_1: Dibujos de Baaz: dos bytes y, de cada uno, pagina,
;   direccion y bytes
;   0xa725..0xa79f  (122 bytes)
DATA_dibujos_monstruo_1:
	defb 003h,027h	; a725
	defb 00fh,0d4h,01dh,0e7h,001h	; a727
	defb 00fh,0bbh,01fh,0d2h,001h	; a72c
	defb 00fh,08dh,021h,0aah,001h	; a731
	defb 00fh,037h,023h,08ch,001h	; a736
	defb 00fh,0c3h,024h,091h,001h	; a73b
	defb 00fh,054h,026h,09ch,001h	; a740
	defb 00fh,0f0h,027h,09fh,001h	; a745
	defb 00fh,08fh,029h,0c6h,001h	; a74a
	defb 00fh,055h,02bh,0a8h,001h	; a74f
	defb 00fh,0fdh,02ch,0e2h,001h	; a754
	defb 00fh,0dfh,02eh,0e0h,001h	; a759
	defb 00fh,0bfh,030h,0a5h,001h	; a75e
	defb 00fh,064h,032h,00bh,002h	; a763
	defb 00fh,06fh,034h,0fbh,001h	; a768
	defb 00fh,06ah,036h,023h,002h	; a76d
	defb 00fh,08dh,038h,09ah,001h	; a772
	defb 00fh,027h,03ah,09ah,001h	; a777
	defb 00fh,0c1h,03bh,0bfh,001h	; a77c
	defb 00fh,080h,03dh,0c2h,001h	; a781
	defb 010h,000h,000h,09ah,001h	; a786
	defb 010h,09ah,001h,03eh,001h	; a78b
	defb 010h,0d8h,002h,0b2h,000h	; a790
	defb 010h,08ah,003h,0b5h,000h	; a795
	defb 000h,000h,000h,000h,000h	; a79a

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_2: Dibujos de Bozak: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa79f..0xa814  (117 bytes)
DATA_dibujos_monstruo_2:
	defb 002h,02fh	; a79f
	defb 010h,03fh,004h,0efh,001h	; a7a1
	defb 010h,02eh,006h,0e1h,001h	; a7a6
	defb 010h,00fh,008h,0abh,001h	; a7ab
	defb 010h,0bah,009h,0cdh,001h	; a7b0
	defb 010h,087h,00bh,0d7h,001h	; a7b5
	defb 010h,05eh,00dh,0d6h,001h	; a7ba
	defb 010h,034h,00fh,0ach,001h	; a7bf
	defb 010h,0e0h,010h,0cch,001h	; a7c4
	defb 010h,0ach,012h,0d8h,001h	; a7c9
	defb 010h,084h,014h,000h,002h	; a7ce
	defb 010h,084h,016h,00ah,002h	; a7d3
	defb 010h,08eh,018h,0f4h,001h	; a7d8
	defb 000h,000h,000h,000h,000h	; a7dd
	defb 000h,000h,000h,000h,000h	; a7e2
	defb 000h,000h,000h,000h,000h	; a7e7
	defb 010h,082h,01ah,0fbh,001h	; a7ec
	defb 010h,07dh,01ch,0c8h,001h	; a7f1
	defb 010h,045h,01eh,065h,001h	; a7f6
	defb 010h,0aah,01fh,007h,002h	; a7fb
	defb 010h,0b1h,021h,0c2h,002h	; a800
	defb 010h,073h,024h,02ch,003h	; a805
	defb 010h,09fh,027h,013h,001h	; a80a
	defb 000h,000h,000h,000h,000h	; a80f

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_3: Dibujos de Troll: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa814..0xa86b  (87 bytes)
DATA_dibujos_monstruo_3:
	defb 003h,032h	; a814
	defb 010h,09fh,02ah,0dch,001h	; a816
	defb 010h,07bh,02ch,0e8h,001h	; a81b
	defb 010h,063h,02eh,087h,001h	; a820
	defb 010h,0eah,02fh,0ceh,001h	; a825
	defb 010h,0b8h,031h,0f5h,001h	; a82a
	defb 010h,0adh,033h,0f6h,001h	; a82f
	defb 010h,0a3h,035h,08eh,001h	; a834
	defb 010h,031h,037h,0b6h,001h	; a839
	defb 010h,0e7h,038h,0d8h,001h	; a83e
	defb 010h,0bfh,03ah,0bah,001h	; a843
	defb 010h,079h,03ch,022h,002h	; a848
	defb 011h,000h,000h,007h,002h	; a84d
	defb 011h,007h,002h,0b5h,001h	; a852
	defb 011h,0bch,003h,013h,002h	; a857
	defb 011h,0cfh,005h,00ah,002h	; a85c
	defb 011h,0d9h,007h,01ch,002h	; a861
	defb 000h,000h,000h,000h,000h	; a866

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_4: Dibujos de Wraith: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa86b..0xa8c7  (92 bytes)
DATA_dibujos_monstruo_4:
	defb 002h,031h	; a86b
	defb 011h,0f5h,009h,047h,001h	; a86d
	defb 011h,03ch,00bh,04ch,001h	; a872
	defb 011h,088h,00ch,054h,001h	; a877
	defb 011h,0dch,00dh,099h,001h	; a87c
	defb 011h,075h,00fh,063h,001h	; a881
	defb 011h,0d8h,010h,06eh,001h	; a886
	defb 000h,000h,000h,000h,000h	; a88b
	defb 000h,000h,000h,000h,000h	; a890
	defb 000h,000h,000h,000h,000h	; a895
	defb 000h,000h,000h,000h,000h	; a89a
	defb 000h,000h,000h,000h,000h	; a89f
	defb 000h,000h,000h,000h,000h	; a8a4
	defb 000h,000h,000h,000h,000h	; a8a9
	defb 000h,000h,000h,000h,000h	; a8ae
	defb 000h,000h,000h,000h,000h	; a8b3
	defb 011h,046h,012h,0bfh,001h	; a8b8
	defb 011h,005h,014h,0c0h,001h	; a8bd
	defb 000h,000h,000h,000h,000h	; a8c2

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_5: Dibujos de Spectral minion: dos bytes y, de cada
;   uno, pagina, direccion y bytes
;   0xa8c7..0xa91e  (87 bytes)
DATA_dibujos_monstruo_5:
	defb 003h,02eh	; a8c7
	defb 011h,05eh,017h,0e3h,001h	; a8c9
	defb 011h,041h,019h,0bdh,001h	; a8ce
	defb 011h,0feh,01ah,060h,001h	; a8d3
	defb 011h,05eh,01ch,05dh,001h	; a8d8
	defb 011h,0bbh,01dh,079h,001h	; a8dd
	defb 011h,034h,01fh,097h,001h	; a8e2
	defb 011h,0cbh,020h,060h,001h	; a8e7
	defb 011h,02bh,022h,0a0h,001h	; a8ec
	defb 011h,0cbh,023h,0b4h,001h	; a8f1
	defb 011h,07fh,025h,093h,001h	; a8f6
	defb 011h,012h,027h,07dh,001h	; a8fb
	defb 011h,08fh,028h,0c3h,001h	; a900
	defb 011h,052h,02ah,093h,001h	; a905
	defb 011h,0e5h,02bh,0e6h,001h	; a90a
	defb 011h,0cbh,02dh,07ah,001h	; a90f
	defb 011h,045h,02fh,07ah,001h	; a914
	defb 000h,000h,000h,000h,000h	; a919

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_6: Dibujos de Large Aghar: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa91e..0xa970  (82 bytes)
DATA_dibujos_monstruo_6:
	defb 002h,020h	; a91e
	defb 011h,0bfh,030h,003h,001h	; a920
	defb 011h,0c2h,031h,0fbh,000h	; a925
	defb 011h,0bdh,032h,0e1h,000h	; a92a
	defb 011h,09eh,033h,0f0h,000h	; a92f
	defb 011h,08eh,034h,001h,001h	; a934
	defb 011h,08fh,035h,0fdh,000h	; a939
	defb 011h,08ch,036h,0e6h,000h	; a93e
	defb 011h,072h,037h,0f5h,000h	; a943
	defb 011h,067h,038h,0ffh,000h	; a948
	defb 011h,066h,039h,01dh,001h	; a94d
	defb 011h,083h,03ah,01eh,001h	; a952
	defb 011h,0a1h,03bh,0e5h,000h	; a957
	defb 011h,086h,03ch,0d6h,000h	; a95c
	defb 011h,05ch,03dh,0c7h,000h	; a961
	defb 000h,000h,000h,000h,000h	; a966
	defb 000h,000h,000h,000h,000h	; a96b

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_7: Dibujos de Aghar: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xa970..0xa9c2  (82 bytes)
DATA_dibujos_monstruo_7:
	defb 002h,01dh	; a970
	defb 011h,023h,03eh,0dfh,000h	; a972
	defb 011h,002h,03fh,0deh,000h	; a977
	defb 012h,000h,000h,0bfh,000h	; a97c
	defb 012h,0bfh,000h,0d2h,000h	; a981
	defb 012h,091h,001h,0ddh,000h	; a986
	defb 012h,06eh,002h,0dch,000h	; a98b
	defb 012h,04ah,003h,0bfh,000h	; a990
	defb 012h,009h,004h,0d9h,000h	; a995
	defb 012h,0e2h,004h,0b6h,000h	; a99a
	defb 012h,098h,005h,0cfh,000h	; a99f
	defb 012h,067h,006h,0d3h,000h	; a9a4
	defb 012h,03ah,007h,0d7h,000h	; a9a9
	defb 000h,000h,000h,000h,000h	; a9ae
	defb 000h,000h,000h,000h,000h	; a9b3
	defb 000h,000h,000h,000h,000h	; a9b8
	defb 000h,000h,000h,000h,000h	; a9bd

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_8: Dibujos de Men: dos bytes y, de cada uno, pagina,
;   direccion y bytes
;   0xa9c2..0xaa19  (87 bytes)
DATA_dibujos_monstruo_8:
	defb 003h,02eh	; a9c2
	defb 012h,011h,008h,0beh,001h	; a9c4
	defb 012h,0cfh,009h,0beh,001h	; a9c9
	defb 012h,08dh,00bh,05bh,001h	; a9ce
	defb 012h,0e8h,00ch,05fh,001h	; a9d3
	defb 012h,047h,00eh,07dh,001h	; a9d8
	defb 012h,0c4h,00fh,09bh,001h	; a9dd
	defb 012h,05fh,011h,05ah,001h	; a9e2
	defb 012h,0b9h,012h,09ch,001h	; a9e7
	defb 012h,055h,014h,0b6h,001h	; a9ec
	defb 012h,00bh,016h,099h,001h	; a9f1
	defb 012h,0a4h,017h,07fh,001h	; a9f6
	defb 012h,023h,019h,0c5h,001h	; a9fb
	defb 012h,0e8h,01ah,095h,001h	; aa00
	defb 012h,07dh,01ch,0e9h,001h	; aa05
	defb 012h,066h,01eh,07bh,001h	; aa0a
	defb 012h,0e1h,01fh,07fh,001h	; aa0f
	defb 000h,000h,000h,000h,000h	; aa14

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_9: Dibujos de Giant spider: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xaa19..0xaa70  (87 bytes)
DATA_dibujos_monstruo_9:
	defb 004h,016h	; aa19
	defb 012h,060h,021h,0c6h,000h	; aa1b
	defb 012h,026h,022h,0bah,000h	; aa20
	defb 012h,0e0h,022h,0ach,000h	; aa25
	defb 012h,08ch,023h,0abh,000h	; aa2a
	defb 012h,060h,021h,0c6h,000h	; aa2f
	defb 012h,026h,022h,0bah,000h	; aa34
	defb 012h,0e0h,022h,0ach,000h	; aa39
	defb 012h,08ch,023h,0abh,000h	; aa3e
	defb 012h,037h,024h,0efh,000h	; aa43
	defb 012h,026h,025h,0dch,000h	; aa48
	defb 012h,002h,026h,0eah,000h	; aa4d
	defb 000h,000h,000h,000h,000h	; aa52
	defb 000h,000h,000h,000h,000h	; aa57
	defb 000h,000h,000h,000h,000h	; aa5c
	defb 000h,000h,000h,000h,000h	; aa61
	defb 012h,0ech,026h,09eh,000h	; aa66
	defb 000h,000h,000h,000h,000h	; aa6b

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_10: Dibujos de Hatchling: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xaa70..0xaac2  (82 bytes)
DATA_dibujos_monstruo_10:
	defb 004h,02eh	; aa70
	defb 012h,08ah,027h,084h,002h	; aa72
	defb 012h,00eh,02ah,059h,002h	; aa77
	defb 012h,067h,02ch,045h,002h	; aa7c
	defb 012h,0ach,02eh,066h,002h	; aa81
	defb 012h,012h,031h,079h,002h	; aa86
	defb 012h,08bh,033h,046h,002h	; aa8b
	defb 012h,0d1h,035h,04dh,002h	; aa90
	defb 012h,01eh,038h,07eh,002h	; aa95
	defb 012h,09ch,03ah,080h,002h	; aa9a
	defb 012h,01ch,03dh,091h,002h	; aa9f
	defb 013h,000h,000h,071h,003h	; aaa4
	defb 013h,071h,003h,03fh,002h	; aaa9
	defb 013h,0b0h,005h,081h,002h	; aaae
	defb 013h,031h,008h,095h,003h	; aab3
	defb 000h,000h,000h,000h,000h	; aab8
	defb 000h,000h,000h,000h,000h	; aabd

; ----------------------------------------------------------------------
; DATOS dibujos_monstruo_11: Dibujos de Khisanth: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xaac2..0xaaec  (42 bytes)
DATA_dibujos_monstruo_11:
	defb 00ch,063h	; aac2
	defb 013h,0c6h,00bh,0d9h,00dh	; aac4
	defb 013h,09fh,019h,088h,00eh	; aac9
	defb 013h,027h,028h,0abh,00eh	; aace
	defb 014h,000h,000h,0f4h,00eh	; aad3
	defb 013h,0c6h,00bh,0d9h,00dh	; aad8
	defb 013h,09fh,019h,088h,00eh	; aadd
	defb 013h,027h,028h,0abh,00eh	; aae2
	defb 014h,000h,000h,0f4h,00eh	; aae7

; ----------------------------------------------------------------------
; DATOS dibujos_cosas: Dibujos de objetos y efectos: dos bytes y, de cada uno,
;   pagina, direccion y bytes
;   0xaaec..0xafd0  (1252 bytes)
DATA_dibujos_cosas:
	defb 000h,000h	; aaec
	defb 014h,0f7h,018h,03eh,000h	; aaee
	defb 014h,035h,019h,01eh,000h	; aaf3
	defb 014h,053h,019h,017h,000h	; aaf8
	defb 014h,06ah,019h,01eh,000h	; aafd
	defb 014h,088h,019h,03bh,000h	; ab02
	defb 014h,0c3h,019h,01eh,000h	; ab07
	defb 014h,0e1h,019h,031h,000h	; ab0c
	defb 014h,012h,01ah,01eh,000h	; ab11
	defb 014h,030h,01ah,01eh,000h	; ab16
	defb 014h,04eh,01ah,09ch,000h	; ab1b
	defb 014h,0eah,01ah,09ch,000h	; ab20
	defb 014h,086h,01bh,09ch,000h	; ab25
	defb 014h,022h,01ch,09ch,000h	; ab2a
	defb 014h,0beh,01ch,09ch,000h	; ab2f
	defb 014h,05ah,01dh,09ch,000h	; ab34
	defb 014h,0f6h,01dh,054h,000h	; ab39
	defb 014h,04ah,01eh,054h,000h	; ab3e
	defb 014h,09eh,01eh,054h,000h	; ab43
	defb 014h,0f2h,01eh,054h,000h	; ab48
	defb 014h,046h,01fh,020h,000h	; ab4d
	defb 014h,066h,01fh,0c2h,000h	; ab52
	defb 014h,028h,020h,0fdh,000h	; ab57
	defb 014h,025h,021h,0fdh,000h	; ab5c
	defb 014h,022h,022h,0fdh,000h	; ab61
	defb 014h,01fh,023h,0ech,000h	; ab66
	defb 014h,00bh,024h,01eh,001h	; ab6b
	defb 014h,029h,025h,047h,000h	; ab70
	defb 014h,070h,025h,047h,000h	; ab75
	defb 014h,0b7h,025h,047h,000h	; ab7a
	defb 014h,0feh,025h,047h,000h	; ab7f
	defb 014h,045h,026h,047h,000h	; ab84
	defb 014h,08ch,026h,047h,000h	; ab89
	defb 014h,0d3h,026h,047h,000h	; ab8e
	defb 014h,01ah,027h,047h,000h	; ab93
	defb 014h,061h,027h,047h,000h	; ab98
	defb 014h,0a8h,027h,047h,000h	; ab9d
	defb 014h,0efh,027h,02fh,000h	; aba2
	defb 014h,01eh,028h,02fh,000h	; aba7
	defb 014h,04dh,028h,02ah,000h	; abac
	defb 014h,077h,028h,06bh,000h	; abb1
	defb 014h,0e2h,028h,06bh,000h	; abb6
	defb 014h,04dh,029h,06bh,000h	; abbb
	defb 014h,0b8h,029h,06bh,000h	; abc0
	defb 014h,023h,02ah,06bh,000h	; abc5
	defb 014h,08eh,02ah,051h,000h	; abca
	defb 014h,0dfh,02ah,051h,000h	; abcf
	defb 014h,030h,02bh,051h,000h	; abd4
	defb 014h,081h,02bh,051h,000h	; abd9
	defb 014h,0d2h,02bh,051h,000h	; abde
	defb 014h,023h,02ch,06ch,000h	; abe3
	defb 014h,08fh,02ch,04ch,000h	; abe8
	defb 014h,0dbh,02ch,04ch,000h	; abed
	defb 014h,027h,02dh,04ch,000h	; abf2
	defb 014h,073h,02dh,04ch,000h	; abf7
	defb 014h,0bfh,02dh,04ch,000h	; abfc
	defb 014h,00bh,02eh,04ch,000h	; ac01
	defb 014h,057h,02eh,04ch,000h	; ac06
	defb 014h,0a3h,02eh,04bh,000h	; ac0b
	defb 014h,0eeh,02eh,04bh,000h	; ac10
	defb 014h,039h,02fh,04bh,000h	; ac15
	defb 014h,084h,02fh,04bh,000h	; ac1a
	defb 014h,0cfh,02fh,04bh,000h	; ac1f
	defb 014h,01ah,030h,04bh,000h	; ac24
	defb 014h,065h,030h,04bh,000h	; ac29
	defb 014h,0b0h,030h,04bh,000h	; ac2e
	defb 014h,0fbh,030h,04bh,000h	; ac33
	defb 014h,046h,031h,04bh,000h	; ac38
	defb 014h,091h,031h,04bh,000h	; ac3d
	defb 014h,0dch,031h,04bh,000h	; ac42
	defb 014h,027h,032h,04bh,000h	; ac47
	defb 014h,072h,032h,04bh,000h	; ac4c
	defb 014h,0bdh,032h,04bh,000h	; ac51
	defb 014h,008h,033h,04bh,000h	; ac56
	defb 014h,053h,033h,04bh,000h	; ac5b
	defb 014h,09eh,033h,04bh,000h	; ac60
	defb 014h,0e9h,033h,04bh,000h	; ac65
	defb 014h,034h,034h,018h,000h	; ac6a
	defb 014h,04ch,034h,030h,000h	; ac6f
	defb 014h,07ch,034h,030h,000h	; ac74
	defb 014h,0ach,034h,030h,000h	; ac79
	defb 014h,0dch,034h,00fh,000h	; ac7e
	defb 014h,0ebh,034h,00fh,000h	; ac83
	defb 014h,0fah,034h,0f5h,000h	; ac88
	defb 014h,0efh,035h,05bh,000h	; ac8d
	defb 014h,04ah,036h,05ah,000h	; ac92
	defb 014h,0a4h,036h,05bh,000h	; ac97
	defb 014h,0ffh,036h,057h,000h	; ac9c
	defb 014h,056h,037h,05dh,000h	; aca1
	defb 014h,0b3h,037h,059h,000h	; aca6
	defb 014h,00ch,038h,05bh,000h	; acab
	defb 014h,067h,038h,05bh,000h	; acb0
	defb 014h,0c2h,038h,04ch,000h	; acb5
	defb 014h,00eh,039h,039h,000h	; acba
	defb 014h,047h,039h,029h,000h	; acbf
	defb 014h,070h,039h,029h,000h	; acc4
	defb 014h,099h,039h,029h,000h	; acc9
	defb 014h,0c2h,039h,029h,000h	; acce
	defb 014h,0ebh,039h,029h,000h	; acd3
	defb 014h,014h,03ah,018h,000h	; acd8
	defb 014h,02ch,03ah,019h,000h	; acdd
	defb 014h,045h,03ah,019h,000h	; ace2
	defb 014h,05eh,03ah,017h,000h	; ace7
	defb 014h,075h,03ah,077h,000h	; acec
	defb 014h,0ech,03ah,065h,000h	; acf1
	defb 014h,051h,03bh,062h,000h	; acf6
	defb 014h,0b3h,03bh,067h,000h	; acfb
	defb 014h,01ah,03ch,07bh,000h	; ad00
	defb 014h,095h,03ch,066h,000h	; ad05
	defb 014h,0fbh,03ch,04bh,000h	; ad0a
	defb 014h,046h,03dh,067h,000h	; ad0f
	defb 014h,0adh,03dh,038h,000h	; ad14
	defb 014h,0e5h,03dh,036h,000h	; ad19
	defb 014h,01bh,03eh,038h,000h	; ad1e
	defb 014h,053h,03eh,030h,000h	; ad23
	defb 014h,083h,03eh,038h,000h	; ad28
	defb 014h,0bbh,03eh,036h,000h	; ad2d
	defb 014h,0f1h,03eh,038h,000h	; ad32
	defb 014h,029h,03fh,030h,000h	; ad37
	defb 014h,059h,03fh,043h,000h	; ad3c
	defb 014h,09ch,03fh,057h,000h	; ad41
	defb 015h,000h,000h,042h,000h	; ad46
	defb 015h,042h,000h,048h,000h	; ad4b
	defb 015h,08ah,000h,043h,000h	; ad50
	defb 015h,0cdh,000h,057h,000h	; ad55
	defb 015h,024h,001h,042h,000h	; ad5a
	defb 015h,066h,001h,048h,000h	; ad5f
	defb 015h,0aeh,001h,061h,000h	; ad64
	defb 015h,00fh,002h,064h,000h	; ad69
	defb 015h,073h,002h,049h,000h	; ad6e
	defb 015h,0bch,002h,064h,000h	; ad73
	defb 015h,020h,003h,061h,000h	; ad78
	defb 015h,081h,003h,064h,000h	; ad7d
	defb 015h,0e5h,003h,049h,000h	; ad82
	defb 015h,02eh,004h,064h,000h	; ad87
	defb 015h,092h,004h,031h,000h	; ad8c
	defb 015h,0c3h,004h,035h,000h	; ad91
	defb 015h,0f8h,004h,033h,000h	; ad96
	defb 015h,02bh,005h,032h,000h	; ad9b
	defb 015h,05dh,005h,031h,000h	; ada0
	defb 015h,08eh,005h,035h,000h	; ada5
	defb 015h,0c3h,005h,033h,000h	; adaa
	defb 015h,0f6h,005h,032h,000h	; adaf
	defb 015h,028h,006h,05eh,000h	; adb4
	defb 015h,086h,006h,04ah,000h	; adb9
	defb 015h,0d0h,006h,051h,000h	; adbe
	defb 015h,021h,007h,05ch,000h	; adc3
	defb 015h,07dh,007h,05eh,000h	; adc8
	defb 015h,0dbh,007h,04ah,000h	; adcd
	defb 015h,025h,008h,051h,000h	; add2
	defb 015h,076h,008h,05ch,000h	; add7
	defb 015h,0d2h,008h,056h,000h	; addc
	defb 015h,028h,009h,05ch,000h	; ade1
	defb 015h,084h,009h,063h,000h	; ade6
	defb 015h,0e7h,009h,041h,000h	; adeb
	defb 015h,028h,00ah,056h,000h	; adf0
	defb 015h,07eh,00ah,05ch,000h	; adf5
	defb 015h,0dah,00ah,063h,000h	; adfa
	defb 015h,03dh,00bh,041h,000h	; adff
	defb 015h,07eh,00bh,041h,000h	; ae04
	defb 015h,0bfh,00bh,057h,000h	; ae09
	defb 015h,016h,00ch,040h,000h	; ae0e
	defb 015h,056h,00ch,044h,000h	; ae13
	defb 015h,09ah,00ch,041h,000h	; ae18
	defb 015h,0dbh,00ch,057h,000h	; ae1d
	defb 015h,032h,00dh,040h,000h	; ae22
	defb 015h,072h,00dh,044h,000h	; ae27
	defb 015h,0b6h,00dh,060h,000h	; ae2c
	defb 015h,016h,00eh,04ah,000h	; ae31
	defb 015h,060h,00eh,051h,000h	; ae36
	defb 015h,0b1h,00eh,05ah,000h	; ae3b
	defb 015h,00bh,00fh,060h,000h	; ae40
	defb 015h,06bh,00fh,04ah,000h	; ae45
	defb 015h,0b5h,00fh,051h,000h	; ae4a
	defb 015h,006h,010h,05ah,000h	; ae4f
	defb 015h,060h,010h,042h,000h	; ae54
	defb 015h,0a2h,010h,04ch,000h	; ae59
	defb 015h,0eeh,010h,046h,000h	; ae5e
	defb 015h,034h,011h,04bh,000h	; ae63
	defb 015h,07fh,011h,042h,000h	; ae68
	defb 015h,0c1h,011h,04ch,000h	; ae6d
	defb 015h,00dh,012h,046h,000h	; ae72
	defb 015h,053h,012h,04bh,000h	; ae77
	defb 015h,09eh,012h,038h,000h	; ae7c
	defb 015h,0d6h,012h,04bh,000h	; ae81
	defb 015h,021h,013h,04bh,000h	; ae86
	defb 015h,06ch,013h,045h,000h	; ae8b
	defb 015h,0b1h,013h,038h,000h	; ae90
	defb 015h,0e9h,013h,04bh,000h	; ae95
	defb 015h,034h,014h,04bh,000h	; ae9a
	defb 015h,07fh,014h,045h,000h	; ae9f
	defb 015h,0c4h,014h,04bh,000h	; aea4
	defb 015h,00fh,015h,03dh,000h	; aea9
	defb 015h,04ch,015h,03eh,000h	; aeae
	defb 015h,08ah,015h,04bh,000h	; aeb3
	defb 015h,0d5h,015h,03dh,000h	; aeb8
	defb 015h,012h,016h,03eh,000h	; aebd
	defb 015h,050h,016h,04bh,000h	; aec2
	defb 015h,09bh,016h,03dh,000h	; aec7
	defb 015h,0d8h,016h,03eh,000h	; aecc
	defb 015h,016h,017h,04bh,000h	; aed1
	defb 015h,061h,017h,03dh,000h	; aed6
	defb 015h,09eh,017h,03eh,000h	; aedb
	defb 015h,0dch,017h,04bh,000h	; aee0
	defb 015h,027h,018h,03dh,000h	; aee5
	defb 015h,064h,018h,03eh,000h	; aeea
	defb 015h,0a2h,018h,046h,001h	; aeef
	defb 015h,0e8h,019h,089h,002h	; aef4
	defb 015h,071h,01ch,033h,003h	; aef9
	defb 015h,0a4h,01fh,046h,001h	; aefe
	defb 015h,0eah,020h,089h,002h	; af03
	defb 015h,073h,023h,033h,003h	; af08
	defb 015h,0a6h,026h,046h,001h	; af0d
	defb 015h,0ech,027h,089h,002h	; af12
	defb 015h,075h,02ah,033h,003h	; af17
	defb 015h,0a8h,02dh,0cbh,000h	; af1c
	defb 015h,073h,02eh,061h,001h	; af21
	defb 015h,0d4h,02fh,0d3h,000h	; af26
	defb 015h,0a7h,030h,0e3h,001h	; af2b
	defb 015h,08ah,032h,022h,002h	; af30
	defb 015h,0ach,034h,082h,000h	; af35
	defb 015h,02eh,035h,08ah,000h	; af3a
	defb 015h,0b8h,035h,090h,000h	; af3f
	defb 015h,048h,036h,090h,000h	; af44
	defb 015h,0d8h,036h,07bh,000h	; af49
	defb 015h,053h,037h,074h,000h	; af4e
	defb 015h,0c7h,037h,078h,000h	; af53
	defb 015h,03fh,038h,07ch,000h	; af58
	defb 015h,0bbh,038h,04ah,000h	; af5d
	defb 015h,005h,039h,046h,000h	; af62
	defb 015h,04bh,039h,04ah,000h	; af67
	defb 015h,095h,039h,047h,000h	; af6c
	defb 015h,0dch,039h,092h,000h	; af71
	defb 015h,06eh,03ah,097h,000h	; af76
	defb 015h,005h,03bh,08dh,000h	; af7b
	defb 015h,092h,03bh,092h,000h	; af80
	defb 015h,024h,03ch,076h,000h	; af85
	defb 015h,09ah,03ch,09eh,000h	; af8a
	defb 015h,038h,03dh,010h,001h	; af8f
	defb 015h,048h,03eh,0a0h,000h	; af94
	defb 007h,000h,020h,0b3h,001h	; af99
	defb 007h,0b3h,021h,0b3h,001h	; af9e
	defb 007h,066h,023h,054h,002h	; afa3
	defb 007h,0bah,025h,054h,002h	; afa8
	defb 007h,00eh,028h,05ch,000h	; afad
	defb 007h,06ah,028h,044h,000h	; afb2
	defb 007h,0aeh,028h,05eh,000h	; afb7
	defb 007h,00ch,029h,084h,000h	; afbc
	defb 007h,090h,029h,00ah,001h	; afc1
	defb 007h,09ah,02ah,07fh,001h	; afc6
	defb 007h,019h,02ch,01fh,001h	; afcb

; ----------------------------------------------------------------------
; DATOS dibujos_sueltos: Cuatro fichas de dibujo que no pide nadie
;   0xafd0..0xafe4  (20 bytes)
DATA_dibujos_sueltos:
	defb 014h,0f4h,00eh,0e1h,000h	; afd0
	defb 014h,0d5h,00fh,059h,003h	; afd5
	defb 014h,02eh,013h,01fh,003h	; afda
	defb 014h,04dh,016h,0aah,002h	; afdf

; ----------------------------------------------------------------------
; DATOS tabla_cuadros: Los dibujos rectangulares: pagina, direccion, bytes,
;   ancho en bytes y filas
;   0xafe4..0xb0b6  (210 bytes)
DATA_tabla_cuadros:
	defb 016h,000h,000h,0b0h,022h,078h,04ah	; afe4
	defb 016h,0b0h,022h,080h,001h,00ch,020h	; afeb
	defb 016h,030h,024h,080h,001h,00ch,020h	; aff2
	defb 016h,0b0h,025h,080h,001h,00ch,020h	; aff9
	defb 016h,030h,027h,080h,001h,00ch,020h	; b000
	defb 016h,0b0h,028h,080h,001h,00ch,020h	; b007
	defb 016h,030h,02ah,080h,001h,00ch,020h	; b00e
	defb 016h,0b0h,02bh,080h,001h,00ch,020h	; b015
	defb 016h,030h,02dh,080h,001h,00ch,020h	; b01c
	defb 016h,0b0h,02eh,080h,001h,00ch,020h	; b023
	defb 016h,030h,030h,080h,001h,00ch,020h	; b02a
	defb 016h,0b0h,031h,080h,001h,00ch,020h	; b031
	defb 016h,030h,033h,080h,001h,00ch,020h	; b038
	defb 016h,0b0h,034h,080h,001h,00ch,020h	; b03f
	defb 016h,030h,036h,080h,001h,00ch,020h	; b046
	defb 016h,0b0h,037h,080h,001h,00ch,020h	; b04d
	defb 016h,030h,039h,080h,001h,00ch,020h	; b054
	defb 016h,0b0h,03ah,080h,001h,00ch,020h	; b05b
	defb 016h,030h,03ch,054h,000h,006h,00eh	; b062
	defb 016h,084h,03ch,054h,000h,006h,00eh	; b069
	defb 016h,0d8h,03ch,054h,000h,006h,00eh	; b070
	defb 016h,02ch,03dh,054h,000h,006h,00eh	; b077
	defb 016h,080h,03dh,054h,000h,006h,00eh	; b07e
	defb 016h,0d4h,03dh,054h,000h,006h,00eh	; b085
	defb 016h,028h,03eh,054h,000h,006h,00eh	; b08c
	defb 016h,07ch,03eh,054h,000h,006h,00eh	; b093
	defb 016h,0d0h,03eh,090h,000h,012h,008h	; b09a
	defb 016h,060h,03fh,090h,000h,012h,008h	; b0a1
	defb 007h,000h,035h,0f8h,004h,018h,035h	; b0a8
	defb 007h,0f8h,039h,0f8h,004h,018h,035h	; b0af

; ----------------------------------------------------------------------
; DATOS tabla_pantallas: Las trece pantallas comprimidas: pagina, direccion y
;   bytes
;   0xb0b6..0xb0f7  (65 bytes)
DATA_tabla_pantallas:
	defb 018h,000h,040h,00dh,03dh	; b0b6
	defb 018h,00dh,07dh,059h,016h	; b0bb
	defb 019h,066h,053h,09ah,014h	; b0c0
	defb 019h,000h,068h,047h,01ah	; b0c5
	defb 01ah,047h,042h,033h,017h	; b0ca
	defb 01ah,07ah,059h,029h,016h	; b0cf
	defb 01ah,0a3h,06fh,0bah,015h	; b0d4
	defb 01bh,05dh,045h,012h,01ah	; b0d9
	defb 01bh,06fh,05fh,0bdh,01ah	; b0de
	defb 01bh,02ch,07ah,050h,040h	; b0e3
	defb 01ch,07ch,07ah,096h,031h	; b0e8
	defb 01dh,012h,06ch,067h,01bh	; b0ed
	defb 007h,038h,06dh,017h,007h	; b0f2

; ----------------------------------------------------------------------
; DATOS letras: Las letras, de 8 x 8: noventa y seis, desde el espacio
;   0xb0f7..0xb3f7  (768 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b0f7  ........
	defb 030h,078h,078h,030h,030h,000h,030h,000h	; b0ff  0xx00.0.
	defb 06ch,06ch,06ch,000h,000h,000h,000h,000h	; b107  lll.....
	defb 06ch,06ch,0feh,06ch,0feh,06ch,06ch,000h	; b10f  ll.l.ll.
	defb 030h,07ch,0c0h,078h,00ch,0f8h,030h,000h	; b117  0|.x..0.
	defb 000h,0c6h,0cch,018h,030h,066h,0c6h,000h	; b11f  ....0f..
	defb 038h,06ch,038h,076h,0dch,0cch,076h,000h	; b127  8l8v..v.
	defb 060h,060h,0c0h,000h,000h,000h,000h,000h	; b12f  ``......
	defb 018h,030h,060h,060h,060h,030h,018h,000h	; b137  .0```0..
	defb 060h,030h,018h,018h,018h,030h,060h,000h	; b13f  `0...0`.
	defb 000h,066h,03ch,0ffh,03ch,066h,000h,000h	; b147  .f<.<f..
	defb 000h,030h,030h,0fch,030h,030h,000h,000h	; b14f  .00.00..
	defb 000h,000h,000h,000h,000h,030h,030h,060h	; b157  .....00`
	defb 000h,000h,000h,0fch,000h,000h,000h,000h	; b15f  ........
	defb 000h,000h,000h,000h,000h,030h,030h,000h	; b167  .....00.
	defb 006h,00ch,018h,030h,060h,0c0h,080h,000h	; b16f  ...0`...
	defb 07ch,0ceh,0c6h,0c6h,0c6h,0e6h,07ch,000h	; b177  |.....|.
	defb 038h,038h,018h,018h,018h,018h,018h,000h	; b17f  88......
	defb 0f8h,0ceh,00ch,038h,030h,060h,0feh,000h	; b187  ...80`..
	defb 0feh,00ch,018h,00ch,006h,066h,03ch,000h	; b18f  .....f<.
	defb 01ch,03ch,06ch,0cch,0feh,00ch,00ch,000h	; b197  .<l.....
	defb 0feh,060h,07ch,006h,006h,066h,03ch,000h	; b19f  .`|..f<.
	defb 0f8h,0cch,0c0h,0f8h,0dch,0ech,078h,000h	; b1a7  ......x.
	defb 0fch,00ch,018h,030h,030h,030h,030h,000h	; b1af  ...0000.
	defb 0f8h,0dch,0ech,078h,0dch,0ech,078h,000h	; b1b7  ...x..x.
	defb 0f8h,0dch,0ech,07ch,00ch,018h,030h,060h	; b1bf  ...|..0`
	defb 000h,030h,030h,000h,000h,030h,030h,000h	; b1c7  .00..00.
	defb 000h,030h,030h,000h,000h,030h,030h,060h	; b1cf  .00..00`
	defb 018h,030h,060h,0c0h,060h,030h,018h,000h	; b1d7  .0`.`0..
	defb 000h,000h,0fch,000h,000h,0fch,000h,000h	; b1df  ........
	defb 060h,030h,018h,00ch,018h,030h,060h,000h	; b1e7  `0...0`.
	defb 078h,0cch,00ch,018h,030h,000h,030h,000h	; b1ef  x...0.0.
	defb 07ch,0c6h,0deh,0deh,0dch,0c0h,07ch,000h	; b1f7  |.....|.
	defb 0f8h,09ch,0bch,034h,07eh,066h,0e6h,0c3h	; b1ff  ...4~f..
	defb 06eh,073h,061h,061h,06eh,063h,061h,0deh	; b207  nsaanca.
	defb 03ch,066h,0cch,0c0h,0c0h,0c0h,0e6h,07ch	; b20f  <f.....|
	defb 06eh,073h,063h,063h,063h,063h,063h,0deh	; b217  nsccccc.
	defb 07eh,066h,060h,078h,060h,063h,066h,07ch	; b21f  ~f`x`cf|
	defb 07eh,066h,060h,078h,060h,060h,060h,060h	; b227  ~f`x````
	defb 03ch,066h,0c6h,0c0h,0ceh,0c6h,066h,03ch	; b22f  <f....f<
	defb 04ch,0cch,0dch,0fch,0ech,0cch,0cch,0cch	; b237  L.......
	defb 060h,030h,030h,030h,030h,030h,030h,018h	; b23f  `000000.
	defb 01eh,00ch,00ch,00ch,00ch,01ch,038h,060h	; b247  ......8`
	defb 046h,06ch,06ch,078h,06ch,066h,066h,0c3h	; b24f  Fllxlff.
	defb 060h,060h,060h,060h,060h,066h,07eh,078h	; b257  `````f~x
	defb 046h,0eeh,0feh,0feh,0d6h,0c6h,0c6h,0c6h	; b25f  F.......
	defb 046h,0e6h,0f6h,0deh,0ceh,0c6h,0c6h,0c6h	; b267  F.......
	defb 07ch,0deh,0ceh,0c6h,0c6h,0c6h,0e6h,07ch	; b26f  |......|
	defb 07ch,066h,066h,066h,06ch,060h,060h,0c0h	; b277  |fffl``.
	defb 07ch,0e6h,0c6h,0c6h,0c6h,0c6h,0ceh,07fh	; b27f  |.......
	defb 06ch,077h,066h,06ch,066h,066h,066h,0c1h	; b287  lwflfff.
	defb 03ah,06eh,060h,03ch,006h,006h,066h,05ch	; b28f  :n`<..f\
	defb 07eh,0b6h,030h,030h,030h,030h,030h,03ch	; b297  ~.00000<
	defb 066h,066h,066h,066h,066h,066h,06eh,03fh	; b29f  ffffffn?
	defb 007h,026h,026h,026h,026h,026h,03ch,018h	; b2a7  .&&&&&<.
	defb 043h,0c3h,0c3h,0d3h,0cbh,0dfh,077h,062h	; b2af  C.....wb
	defb 043h,0c3h,066h,03ch,03ch,066h,0c3h,0c3h	; b2b7  C.f<<f..
	defb 0c7h,067h,064h,03ch,018h,018h,018h,038h	; b2bf  .gd<...8
	defb 0feh,0c6h,00ch,018h,03ch,060h,0e3h,0feh	; b2c7  ....<`..
	defb 078h,060h,060h,060h,060h,060h,078h,000h	; b2cf  x`````x.
	defb 0c0h,060h,030h,018h,00ch,006h,002h,000h	; b2d7  .`0.....
	defb 078h,018h,018h,018h,018h,018h,078h,000h	; b2df  x.....x.
	defb 010h,038h,06ch,0c6h,000h,000h,000h,000h	; b2e7  .8l.....
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; b2ef  ........
	defb 030h,030h,018h,000h,000h,000h,000h,000h	; b2f7  00......
	defb 000h,000h,03eh,066h,066h,066h,03bh,000h	; b2ff  ..>fff..
	defb 060h,060h,060h,07ch,066h,066h,07ch,000h	; b307  ```|ff|.
	defb 000h,000h,03ch,066h,060h,066h,03ch,000h	; b30f  ..<f`f<.
	defb 00ch,006h,006h,03eh,066h,066h,03ah,000h	; b317  ...>ff:.
	defb 000h,000h,03ch,066h,07eh,060h,03ch,000h	; b31f  ..<f~`<.
	defb 01ch,030h,030h,030h,078h,030h,030h,000h	; b327  .000x00.
	defb 000h,006h,07ch,0cch,0cch,07ch,002h,0fch	; b32f  ..|..|..
	defb 040h,060h,060h,06ch,076h,066h,066h,000h	; b337  @``lvff.
	defb 030h,000h,018h,00ch,00ch,00ch,00ch,000h	; b33f  0.......
	defb 00ch,000h,00ch,00ch,00ch,00ch,00ch,038h	; b347  .......8
	defb 080h,0c0h,066h,06ch,078h,06ch,0e6h,000h	; b34f  ..flxl..
	defb 060h,030h,030h,030h,030h,030h,018h,000h	; b357  `00000..
	defb 080h,0c0h,066h,07eh,07eh,06ah,063h,000h	; b35f  ..f~~jc.
	defb 080h,0c0h,07ch,066h,066h,066h,063h,000h	; b367  ..|fffc.
	defb 000h,000h,03ch,06eh,066h,076h,03ch,000h	; b36f  ..<nfv<.
	defb 080h,0c0h,0fch,066h,066h,07ch,060h,0e0h	; b377  ...ff|`.
	defb 000h,000h,03bh,066h,066h,03eh,006h,007h	; b37f  ...ff>..
	defb 080h,0c0h,0fch,076h,060h,060h,060h,000h	; b387  ...v```.
	defb 000h,000h,03eh,060h,03ch,086h,07ch,000h	; b38f  ..>`<.|.
	defb 000h,030h,07ch,030h,030h,036h,01ch,000h	; b397  .0|006..
	defb 000h,000h,0e6h,066h,066h,06eh,03bh,000h	; b39f  ...ffn..
	defb 000h,000h,0e6h,066h,066h,03ch,018h,000h	; b3a7  ...ff<..
	defb 000h,000h,0e3h,06bh,07fh,03eh,036h,000h	; b3af  ...k.>6.
	defb 080h,0c0h,063h,036h,018h,03ch,066h,003h	; b3b7  ..c6.<f.
	defb 000h,000h,0e6h,066h,066h,03eh,0cch,07ch	; b3bf  ...ff>.|
	defb 000h,000h,07eh,00ch,07eh,031h,07eh,000h	; b3c7  ..~.~1~.
	defb 000h,0ffh,080h,080h,080h,080h,0ffh,000h	; b3cf  ........
	defb 000h,0ffh,000h,000h,000h,000h,0ffh,000h	; b3d7  ........
	defb 000h,0ffh,001h,001h,001h,001h,0ffh,000h	; b3df  ........
	defb 076h,0dch,000h,000h,000h,000h,000h,000h	; b3e7  v.......
	defb 000h,010h,038h,06ch,0c6h,0c6h,0feh,000h	; b3ef  ..8l....

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 3.081 bytes a cero
;   0xb3f7..0xc000  (3081 bytes)
DATA_libre:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b407  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b417  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b427  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b437  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b447  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b457  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b467  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b477  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b487  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b497  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b507  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b517  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b527  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b537  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b547  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b557  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b567  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b577  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b587  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b597  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b607  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b617  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b627  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b637  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b647  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b657  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b667  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b677  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b687  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b697  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b707  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b717  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b727  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b737  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b747  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b757  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b767  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b777  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b787  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b797  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b807  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b817  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b827  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b837  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b847  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b857  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b867  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b877  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b887  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b897  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b907  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b917  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b927  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b937  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b947  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b957  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b967  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b977  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b987  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b997  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baa7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bab7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bac7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bad7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bae7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baf7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bba7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbd7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbe7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbf7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bca7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcd7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bce7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcf7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bda7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdd7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bde7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdf7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bea7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bec7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bed7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bee7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bef7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfa7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfd7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; bff7  .........
