; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x08
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS pieza_1A_2: Pieza de decorado 0x1A: 24 x 70 puntos, dos bits por punto
;   (sigue)
;   0x8000..0x80a7  (167 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x08: piezas de decorado =====
; ----------------------------------------------------------------------
DATA_pieza_1A_2:
	defb 0d7h,094h,0ech,000h,000h,001h,0e6h,094h,0b8h,000h,000h,007h,097h,095h,000h,000h	; 8000  ................
	defb 000h,01fh,057h,0d5h,054h,000h,000h,019h,041h,0c0h,000h,000h,000h,021h,0e7h,0a6h	; 8010  ..W.T...A....!..
	defb 07ah,069h,000h,015h,059h,059h,095h,095h,000h,021h,0e7h,0a6h,07ah,068h,000h,015h	; 8020  zi..YY...!..zh..
	defb 059h,059h,095h,095h,000h,005h,059h,059h,095h,094h,000h,000h,000h,000h,000h,000h	; 8030  YY....YY........
	defb 000h,007h,0aah,0aah,0aah,050h,000h,006h,055h,055h,055h,090h,000h,005h,0ebh,06eh	; 8040  .....P..UUU....n
	defb 0b5h,090h,000h,005h,0b6h,0e7h,06eh,050h,000h,005h,0ebh,0aeh,0b9h,090h,000h,005h	; 8050  ......nP........
	defb 0beh,0fbh,0eeh,050h,000h,005h,0ebh,0aah,0bbh,090h,000h,005h,0beh,07bh,0e7h,090h	; 8060  ...P.........{..
	defb 000h,005h,0e9h,0aeh,09bh,090h,000h,005h,0beh,0fbh,0eeh,050h,000h,005h,0efh,06eh	; 8070  ...........P...n
	defb 0f7h,090h,000h,005h,0beh,0fbh,0efh,090h,000h,005h,0ebh,0aeh,0bbh,090h,000h,006h	; 8080  ................
	defb 0aah,0aah,0aah,054h,000h,01fh,0fbh,0ffh,0beh,0d4h,000h,01ah,0aah,0aah,0aah,095h	; 8090  ...T............
	defb 000h,03fh,0ffh,0bfh,0bbh,0b5h,000h	; 80a0

; ----------------------------------------------------------------------
; DATOS pieza_1B: Pieza de decorado 0x1B: 24 x 72 puntos, dos bits por punto
;   0x80a7..0x8257  (432 bytes)
DATA_pieza_1B:
	defb 000h,000h,000h,02eh,0e0h,000h	; 80a7
	defb 000h,000h,000h,0a5h,094h,000h	; 80ad
	defb 000h,000h,000h,079h,0b8h,000h	; 80b3
	defb 000h,000h,0fdh,066h,068h,000h	; 80b9
	defb 000h,003h,0a9h,09dh,0d8h,000h	; 80bf
	defb 000h,00eh,0fah,06fh,058h,000h	; 80c5
	defb 000h,007h,0aeh,099h,0a0h,000h	; 80cb
	defb 000h,02bh,0bah,0e5h,050h,000h	; 80d1
	defb 000h,02bh,0aah,097h,050h,000h	; 80d7
	defb 000h,0a7h,0bah,079h,050h,000h	; 80dd
	defb 000h,0e6h,0abh,055h,050h,000h	; 80e3
	defb 000h,0a6h,0aah,065h,050h,000h	; 80e9
	defb 002h,0d7h,0bah,0e5h,050h,000h	; 80ef
	defb 003h,09bh,06eh,0e6h,064h,000h	; 80f5
	defb 003h,09bh,0a7h,07bh,064h,000h	; 80fb
	defb 00bh,096h,0e9h,0bfh,0a4h,000h	; 8101
	defb 00eh,056h,0eeh,06fh,0a4h,000h	; 8107
	defb 00fh,045h,0fah,06fh,090h,000h	; 810d
	defb 00dh,041h,06eh,07ah,090h,000h	; 8113
	defb 039h,006h,095h,0ebh,090h,000h	; 8119
	defb 039h,006h,0a7h,0aah,040h,000h	; 811f
	defb 0e4h,0bah,0aeh,0b9h,000h,000h	; 8125
	defb 0f2h,0aeh,0aah,094h,000h,000h	; 812b
	defb 0ceh,05ah,0a5h,054h,000h,000h	; 8131
	defb 03ah,055h,055h,0d0h,000h,000h	; 8137
	defb 0eah,056h,057h,05ch,000h,000h	; 813d
	defb 0dah,05fh,0ddh,0aah,040h,000h	; 8143
	defb 0e5h,0aah,0adh,0bbh,090h,000h	; 8149
	defb 0b9h,0beh,0e6h,0eeh,0e4h,000h	; 814f
	defb 022h,0feh,0eeh,0beh,0b9h,000h	; 8155
	defb 012h,0eah,0deh,0afh,0aah,040h	; 815b
	defb 011h,0ebh,0d5h,0aah,0efh,080h	; 8161
	defb 094h,0aah,0d1h,055h,0aeh,040h	; 8167
	defb 079h,0aah,0d0h,001h,05ah,040h	; 816d
	defb 01eh,06bh,090h,005h,0a9h,040h	; 8173
	defb 026h,06fh,090h,006h,055h,040h	; 8179
	defb 005h,05eh,090h,055h,054h,000h	; 817f
	defb 009h,06bh,090h,055h,050h,000h	; 8185
	defb 009h,07bh,090h,055h,000h,000h	; 818b
	defb 001h,07bh,080h,054h,000h,000h	; 8191
	defb 001h,03bh,080h,054h,000h,000h	; 8197
	defb 000h,07eh,080h,055h,000h,000h	; 819d
	defb 000h,02bh,080h,019h,040h,000h	; 81a3
	defb 000h,00bh,085h,057h,050h,000h	; 81a9
	defb 000h,00bh,085h,065h,050h,000h	; 81af
	defb 000h,00bh,095h,06eh,050h,000h	; 81b5
	defb 000h,00eh,095h,09dh,090h,000h	; 81bb
	defb 000h,00bh,0d5h,076h,054h,000h	; 81c1
	defb 000h,00ah,0a5h,0e5h,058h,000h	; 81c7
	defb 000h,00bh,0b9h,099h,099h,000h	; 81cd
	defb 000h,00bh,0adh,065h,099h,040h	; 81d3
	defb 019h,042h,0e9h,066h,0e6h,040h	; 81d9
	defb 021h,0e7h,0adh,065h,0e6h,090h	; 81df
	defb 015h,059h,07bh,099h,056h,050h	; 81e5
	defb 021h,0deh,059h,065h,0e6h,080h	; 81eb
	defb 015h,055h,099h,059h,056h,050h	; 81f1
	defb 005h,055h,099h,059h,056h,040h	; 81f7
	defb 000h,000h,000h,000h,000h,000h	; 81fd
	defb 007h,0aah,0aah,0aah,0a9h,040h	; 8203
	defb 006h,055h,055h,055h,059h,040h	; 8209
	defb 005h,0e6h,0eeh,0eeh,0d9h,040h	; 820f
	defb 005h,09bh,0b9h,07ah,0e9h,040h	; 8215
	defb 005h,0eeh,0eeh,0efh,099h,040h	; 821b
	defb 005h,0bbh,0bbh,0bah,0e9h,040h	; 8221
	defb 005h,0beh,0fbh,0bah,0e9h,040h	; 8227
	defb 005h,0efh,06eh,0efh,079h,040h	; 822d
	defb 005h,0beh,0fbh,0bbh,0b9h,040h	; 8233
	defb 005h,0ebh,0aeh,0efh,0b9h,040h	; 8239
	defb 006h,0aah,0aah,0a9h,099h,040h	; 823f
	defb 01fh,0bfh,0ffh,0ffh,0adh,040h	; 8245
	defb 01ah,096h,0aah,069h,099h,050h	; 824b
	defb 03fh,0beh,0ffh,0f6h,0ffh,050h	; 8251

; ----------------------------------------------------------------------
; DATOS pieza_1C: Pieza de decorado 0x1C: 12 x 12 puntos, dos bits por punto
;   0x8257..0x827b  (36 bytes)
DATA_pieza_1C:
	defb 00fh,07fh,0f0h	; 8257
	defb 03fh,0fdh,0ffh	; 825a
	defb 005h,055h,054h	; 825d
	defb 003h,040h,0f0h	; 8260
	defb 003h,0c0h,0f0h	; 8263
	defb 001h,0c0h,0f0h	; 8266
	defb 003h,07fh,0f0h	; 8269
	defb 003h,0c0h,0f0h	; 826c
	defb 003h,0c0h,0d0h	; 826f
	defb 003h,0c0h,0f0h	; 8272
	defb 001h,0c0h,0f0h	; 8275
	defb 003h,0c0h,070h	; 8278

; ----------------------------------------------------------------------
; DATOS pieza_1D: Pieza de decorado 0x1D: 24 x 21 puntos, dos bits por punto
;   0x827b..0x82f9  (126 bytes)
DATA_pieza_1D:
	defb 000h,000h,000h,000h,002h,0aah	; 827b
	defb 000h,000h,000h,000h,002h,06ah	; 8281
	defb 000h,000h,000h,000h,002h,0a6h	; 8287
	defb 000h,000h,000h,000h,002h,0b6h	; 828d
	defb 000h,000h,000h,000h,002h,06ah	; 8293
	defb 000h,000h,000h,000h,002h,0bah	; 8299
	defb 000h,000h,000h,000h,000h,024h	; 829f
	defb 000h,000h,000h,000h,000h,008h	; 82a5
	defb 000h,000h,000h,000h,000h,034h	; 82ab
	defb 000h,000h,000h,000h,000h,024h	; 82b1
	defb 000h,000h,000h,000h,000h,008h	; 82b7
	defb 000h,000h,000h,000h,000h,034h	; 82bd
	defb 000h,000h,000h,000h,000h,024h	; 82c3
	defb 000h,000h,000h,000h,000h,008h	; 82c9
	defb 000h,000h,000h,000h,000h,034h	; 82cf
	defb 000h,000h,000h,000h,000h,0c4h	; 82d5
	defb 0d0h,000h,000h,000h,000h,034h	; 82db
	defb 0e4h,000h,000h,000h,000h,0c4h	; 82e1
	defb 08eh,00eh,038h,038h,038h,050h	; 82e7
	defb 0ddh,0b9h,0b9h,0bah,0e6h,0e0h	; 82ed
	defb 055h,055h,055h,055h,055h,000h	; 82f3

; ----------------------------------------------------------------------
; DATOS pieza_1E: Pieza de decorado 0x1E: 12 x 26 puntos, dos bits por punto
;   0x82f9..0x8347  (78 bytes)
DATA_pieza_1E:
	defb 00ah,0a8h,000h	; 82f9
	defb 009h,0a8h,000h	; 82fc
	defb 00ah,068h,000h	; 82ff
	defb 00bh,068h,000h	; 8302
	defb 009h,0a8h,000h	; 8305
	defb 00ah,0d8h,000h	; 8308
	defb 002h,040h,000h	; 830b
	defb 000h,080h,000h	; 830e
	defb 003h,040h,000h	; 8311
	defb 002h,040h,000h	; 8314
	defb 000h,080h,000h	; 8317
	defb 003h,040h,000h	; 831a
	defb 002h,040h,000h	; 831d
	defb 000h,080h,000h	; 8320
	defb 003h,040h,000h	; 8323
	defb 002h,040h,000h	; 8326
	defb 001h,080h,000h	; 8329
	defb 003h,040h,000h	; 832c
	defb 002h,040h,000h	; 832f
	defb 002h,090h,000h	; 8332
	defb 003h,010h,000h	; 8335
	defb 003h,010h,000h	; 8338
	defb 002h,020h,000h	; 833b
	defb 002h,040h,000h	; 833e
	defb 000h,000h,000h	; 8341
	defb 000h,000h,000h	; 8344

; ----------------------------------------------------------------------
; DATOS pieza_1F: Pieza de decorado 0x1F: 48 x 24 puntos, dos bits por punto
;   0x8347..0x8467  (288 bytes)
DATA_pieza_1F:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8347  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8353  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 835f  ............
	defb 03fh,0bfh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0afh,0ffh,0bfh,0fch	; 836b  ?...........
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0fbh,0ffh,0feh,0fch	; 8377  ?...........
	defb 001h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,000h	; 8383  .UUUUUUUUUU.
	defb 003h,0fdh,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,000h	; 838f  ..UUUUUUUU..
	defb 000h,0fch,03ch,000h,000h,000h,000h,000h,000h,0f0h,0fch,000h	; 839b  ..<.........
	defb 000h,0fch,03ch,000h,000h,000h,000h,000h,000h,0f0h,0fch,000h	; 83a7  ..<.........
	defb 000h,0ech,0f0h,000h,000h,000h,000h,000h,000h,03ch,0fch,000h	; 83b3  .........<..
	defb 000h,0efh,0c0h,000h,000h,000h,000h,000h,000h,00fh,0ech,000h	; 83bf  ............
	defb 000h,0fbh,0c0h,000h,000h,000h,000h,000h,000h,003h,0bch,000h	; 83cb  ............
	defb 000h,0ffh,000h,000h,000h,000h,000h,000h,000h,003h,0fch,000h	; 83d7  ............
	defb 000h,0ech,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h	; 83e3  ............
	defb 000h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h,0ach,000h	; 83ef  ............
	defb 000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,0bch,000h	; 83fb  ............
	defb 000h,0bch,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h	; 8407  ............
	defb 000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h	; 8413  ............
	defb 000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,0f8h,000h	; 841f  ............
	defb 000h,0ech,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h	; 842b  ............
	defb 000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h	; 8437  ............
	defb 003h,0ffh,000h,000h,000h,000h,000h,000h,000h,003h,0feh,000h	; 8443  ............
	defb 003h,0ffh,000h,000h,000h,000h,000h,000h,000h,003h,0ffh,000h	; 844f  ............
	defb 000h,0fch,000h,000h,000h,000h,000h,000h,000h,000h,0fch,000h	; 845b  ............

; ----------------------------------------------------------------------
; DATOS pieza_20: Pieza de decorado 0x20: 48 x 33 puntos, dos bits por punto
;   0x8467..0x85f3  (396 bytes)
DATA_pieza_20:
	defb 0aah,0a6h,0aah,0aah,0aah,0a6h,0a6h,0aah,0aah,0aah,0a9h,0aah	; 8467  ............
	defb 0aah,0aah,0aah,0a9h,0aah,0aah,09ah,09ah,0aah,0aah,0aah,0aah	; 8473  ............
	defb 09ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0a9h,06ah,0aah,0aah	; 847f  .........j..
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 848b  UUUUUUUUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8497  ............
	defb 055h,055h,055h,055h,059h,055h,055h,056h,055h,055h,055h,055h	; 84a3  UUUUYUUVUUUU
	defb 051h,011h,055h,045h,055h,055h,055h,055h,054h,045h,051h,001h	; 84af  Q.UEUUUUTEQ.
	defb 051h,015h,055h,045h,055h,055h,055h,055h,055h,045h,055h,055h	; 84bb  Q.UEUUUUUEUU
	defb 055h,055h,055h,055h,056h,055h,055h,055h,055h,055h,055h,055h	; 84c7  UUUUVUUUUUUU
	defb 051h,055h,055h,055h,055h,055h,0ffh,0f5h,055h,055h,055h,055h	; 84d3  QUUUUU..UUUU
	defb 055h,055h,095h,055h,055h,055h,055h,055h,095h,055h,055h,055h	; 84df  UU.UUUUU.UUU
	defb 051h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 84eb  QUUUUUUUUUUU
	defb 055h,055h,055h,055h,065h,055h,055h,055h,055h,055h,055h,055h	; 84f7  UUUUeUUUUUUU
	defb 051h,055h,055h,055h,055h,055h,055h,055h,095h,055h,055h,055h	; 8503  QUUUUUUU.UUU
	defb 055h,055h,059h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 850f  UUYUUUUUUUUU
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 851b  @...........
	defb 099h,0a5h,066h,09ah,056h,095h,055h,056h,059h,056h,056h,09ah	; 8527  ..f.V.UVYVV.
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 8533  UUUUUUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 853f  UUUUUUUUUUUU
	defb 001h,055h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h	; 854b  .U.........U
	defb 001h,055h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h	; 8557  .U.........U
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8563  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 856f  ............
	defb 006h,059h,000h,000h,000h,000h,000h,000h,000h,000h,006h,0a8h	; 857b  .Y..........
	defb 015h,055h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h	; 8587  .U.........U
	defb 015h,011h,000h,000h,000h,000h,000h,000h,000h,000h,005h,051h	; 8593  ...........Q
	defb 025h,055h,000h,000h,000h,000h,000h,000h,000h,000h,009h,055h	; 859f  %U.........U
	defb 025h,051h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h	; 85ab  %Q.........U
	defb 015h,055h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h	; 85b7  .U.........U
	defb 025h,051h,000h,000h,000h,000h,000h,000h,000h,000h,009h,055h	; 85c3  %Q.........U
	defb 015h,055h,000h,000h,000h,000h,000h,000h,000h,000h,005h,055h	; 85cf  .U.........U
	defb 025h,055h,000h,000h,000h,000h,000h,000h,000h,000h,009h,055h	; 85db  %U.........U
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h,055h	; 85e7  ...........U

; ----------------------------------------------------------------------
; DATOS pieza_21: Pieza de decorado 0x21: 24 x 34 puntos, dos bits por punto
;   0x85f3..0x86bf  (204 bytes)
DATA_pieza_21:
	defb 01ah,0aah,0aah,0aah,0aah,040h	; 85f3
	defb 06fh,0ffh,0ffh,0feh,0fbh,090h	; 85f9
	defb 0beh,0ffh,0ffh,0ffh,0fbh,0e0h	; 85ff
	defb 0aah,0aah,0aah,0aah,0aah,050h	; 8605
	defb 055h,055h,055h,055h,055h,050h	; 860b
	defb 000h,000h,000h,000h,000h,000h	; 8611
	defb 015h,055h,055h,055h,055h,040h	; 8617
	defb 010h,000h,000h,000h,000h,010h	; 861d
	defb 051h,055h,055h,055h,055h,050h	; 8623
	defb 051h,055h,055h,055h,015h,050h	; 8629
	defb 051h,055h,055h,055h,045h,050h	; 862f
	defb 051h,055h,055h,055h,055h,050h	; 8635
	defb 051h,055h,055h,055h,055h,010h	; 863b
	defb 051h,055h,055h,055h,055h,050h	; 8641
	defb 055h,099h,099h,05ah,069h,050h	; 8647
	defb 055h,055h,055h,055h,055h,050h	; 864d
	defb 000h,000h,000h,000h,000h,000h	; 8653
	defb 099h,0a5h,066h,0a5h,0a9h,050h	; 8659
	defb 055h,055h,055h,055h,055h,050h	; 865f
	defb 055h,055h,055h,055h,055h,050h	; 8665
	defb 005h,054h,000h,001h,055h,040h	; 866b
	defb 005h,054h,000h,001h,055h,040h	; 8671
	defb 000h,000h,000h,000h,000h,000h	; 8677
	defb 000h,000h,000h,000h,000h,000h	; 867d
	defb 001h,050h,000h,000h,095h,000h	; 8683
	defb 005h,054h,000h,001h,055h,040h	; 8689
	defb 000h,004h,000h,001h,011h,000h	; 868f
	defb 005h,054h,000h,001h,055h,000h	; 8695
	defb 005h,054h,000h,001h,054h,040h	; 869b
	defb 005h,054h,000h,001h,054h,040h	; 86a1
	defb 005h,054h,000h,001h,045h,040h	; 86a7
	defb 005h,054h,000h,001h,051h,000h	; 86ad
	defb 005h,054h,000h,001h,054h,040h	; 86b3
	defb 005h,054h,000h,001h,041h,000h	; 86b9

; ----------------------------------------------------------------------
; DATOS pieza_22: Pieza de decorado 0x22: 48 x 46 puntos, dos bits por punto
;   0x86bf..0x88e7  (552 bytes)
DATA_pieza_22:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86bf  ............
	defb 000h,000h,000h,000h,000h,06ah,0a4h,000h,000h,000h,000h,000h	; 86cb  .....j......
	defb 000h,000h,000h,000h,002h,0aah,0aah,090h,000h,000h,000h,000h	; 86d7  ............
	defb 000h,000h,000h,000h,005h,0a6h,0aah,0aah,040h,000h,000h,000h	; 86e3  ........@...
	defb 000h,000h,001h,0a9h,005h,06ah,0aah,0aah,095h,000h,000h,000h	; 86ef  .....j......
	defb 000h,001h,06ah,0aah,006h,05ah,0aah,0aah,099h,064h,000h,000h	; 86fb  ..j..Z...d..
	defb 000h,01ah,09ah,0aah,045h,06ah,0aah,0aah,09ah,0abh,090h,000h	; 8707  ....Ej......
	defb 006h,096h,06ah,0aah,095h,09ah,0aah,0aah,09ah,09ah,06ah,040h	; 8713  ..j.......j@
	defb 0aah,06ah,0aah,0aah,096h,0aah,0aah,0aah,06ah,0aah,0aah,090h	; 871f  .j......j...
	defb 06ah,0aah,0aah,0aah,096h,09ah,0aah,0a9h,0aah,0aah,0aah,094h	; 872b  j...........
	defb 06ah,08ah,0aah,09ah,0a1h,02ah,0aah,0a9h,0aah,0aah,0aah,094h	; 8737  j....*......
	defb 06ah,0aah,0aah,0aah,09ah,000h,002h,0aah,0aah,0aah,0aah,054h	; 8743  j..........T
	defb 06ah,06ah,0aah,0aah,090h,015h,090h,02ah,0aah,0aah,0aah,094h	; 874f  jj.....*....
	defb 06ah,0a0h,0a6h,0a8h,011h,001h,055h,000h,0aah,0aah,0aah,050h	; 875b  j.....U....P
	defb 066h,0a8h,008h,001h,050h,055h,055h,055h,003h,0eah,0a9h,094h	; 8767  f...PUUU....
	defb 06ah,0aah,000h,055h,050h,065h,095h,055h,050h,00ah,0aah,054h	; 8773  j..UPe.UP..T
	defb 06ah,0a0h,005h,045h,051h,055h,055h,055h,055h,040h,02ah,044h	; 877f  j..EQUUUU@*D
	defb 068h,005h,055h,055h,055h,055h,065h,055h,055h,055h,040h,000h	; 878b  h.UUUUeUUU@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8797  ............
	defb 06ah,0aah,0aah,0aah,0aah,02ah,0a8h,082h,0aah,0aah,0aah,000h	; 87a3  j....*......
	defb 02ah,0aah,0aah,00ah,0aah,0aah,0aah,0a8h,02ah,0aah,0aah,000h	; 87af  *.......*...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87bb  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 87c7  ............
	defb 001h,054h,000h,000h,000h,000h,000h,000h,000h,005h,054h,000h	; 87d3  .T........T.
	defb 021h,055h,000h,000h,000h,000h,000h,000h,000h,015h,054h,000h	; 87df  !U........T.
	defb 01bh,055h,000h,000h,000h,000h,000h,000h,000h,025h,0d5h,000h	; 87eb  .U.......%..
	defb 011h,055h,000h,000h,000h,000h,000h,000h,000h,015h,095h,000h	; 87f7  .U..........
	defb 011h,055h,000h,000h,000h,000h,000h,000h,000h,025h,055h,000h	; 8803  .U.......%U.
	defb 021h,055h,000h,000h,000h,000h,000h,000h,000h,017h,065h,000h	; 880f  !U........e.
	defb 023h,055h,000h,000h,000h,000h,000h,000h,000h,006h,055h,000h	; 881b  #U........U.
	defb 011h,055h,000h,000h,000h,000h,000h,000h,000h,015h,055h,000h	; 8827  .U........U.
	defb 019h,055h,000h,000h,000h,000h,000h,000h,000h,006h,055h,000h	; 8833  .U........U.
	defb 005h,054h,000h,000h,000h,000h,000h,000h,000h,005h,054h,000h	; 883f  .T........T.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 884b  ............
	defb 00dh,054h,000h,000h,000h,000h,000h,000h,000h,006h,0a0h,000h	; 8857  .T..........
	defb 035h,055h,000h,000h,000h,000h,000h,000h,000h,007h,054h,000h	; 8863  5U........T.
	defb 015h,055h,000h,000h,000h,000h,000h,000h,000h,01dh,055h,000h	; 886f  .U........U.
	defb 025h,065h,000h,000h,000h,000h,000h,000h,000h,01dh,055h,000h	; 887b  %e........U.
	defb 025h,055h,000h,000h,000h,000h,000h,000h,000h,02dh,055h,000h	; 8887  %U.......-U.
	defb 015h,095h,000h,000h,000h,000h,000h,000h,000h,015h,055h,000h	; 8893  ..........U.
	defb 025h,055h,000h,000h,000h,000h,000h,000h,000h,02dh,055h,000h	; 889f  %U.......-U.
	defb 016h,065h,000h,000h,000h,000h,000h,000h,000h,015h,065h,000h	; 88ab  .e........e.
	defb 005h,055h,000h,000h,000h,000h,000h,000h,000h,025h,055h,000h	; 88b7  .U.......%U.
	defb 005h,054h,000h,000h,000h,000h,000h,000h,000h,005h,094h,000h	; 88c3  .T..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88cf  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88db  ............

; ----------------------------------------------------------------------
; DATOS pieza_23: Pieza de decorado 0x23: 48 x 60 puntos, dos bits por punto
;   0x88e7..0x8bb7  (720 bytes)
DATA_pieza_23:
	defb 055h,015h,055h,045h,015h,055h,045h,045h,011h,045h,050h,055h	; 88e7  U.UE.UEE.EPU
	defb 000h,000h,000h,000h,000h,001h,000h,000h,010h,000h,000h,000h	; 88f3  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 88ff  ............
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,001h	; 890b  ............
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h	; 8917  ............
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h	; 8923  ............
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h	; 892f  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 893b  ............
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h	; 8947  ............
	defb 000h,000h,000h,000h,000h,001h,000h,000h,000h,001h,000h,000h	; 8953  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h	; 895f  ........@...
	defb 000h,000h,005h,000h,000h,001h,000h,000h,040h,000h,000h,000h	; 896b  ........@...
	defb 000h,000h,040h,000h,000h,001h,000h,045h,000h,000h,000h,001h	; 8977  ..@....E....
	defb 044h,044h,040h,055h,051h,011h,011h,055h,051h,045h,015h,014h	; 8983  DD@UQ..UQE..
	defb 000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,001h,015h	; 898f  ............
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,001h,040h,000h	; 899b  ..........@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,004h	; 89a7  ..........P.
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; 89b3  ............
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,004h,000h,000h	; 89bf  ............
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; 89cb  ............
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,004h,014h,010h	; 89d7  ............
	defb 000h,000h,001h,000h,004h,000h,010h,000h,000h,000h,000h,000h	; 89e3  ............
	defb 000h,000h,040h,000h,000h,000h,000h,000h,000h,004h,000h,050h	; 89ef  ..@........P
	defb 044h,041h,000h,051h,015h,004h,011h,000h,000h,000h,000h,010h	; 89fb  DA.Q........
	defb 011h,014h,054h,045h,045h,055h,055h,051h,011h,055h,050h,000h	; 8a07  ..TEEUUQ.UP.
	defb 000h,000h,000h,000h,000h,000h,000h,004h,055h,000h,000h,000h	; 8a13  ........U...
	defb 000h,000h,000h,000h,000h,000h,000h,001h,010h,000h,000h,000h	; 8a1f  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h	; 8a2b  ............
	defb 000h,000h,001h,000h,000h,000h,000h,000h,001h,000h,000h,000h	; 8a37  ............
	defb 000h,000h,001h,000h,000h,000h,000h,000h,001h,000h,000h,000h	; 8a43  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h	; 8a4f  ............
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a5b  ............
	defb 000h,000h,000h,000h,000h,000h,000h,040h,004h,000h,010h,000h	; 8a67  .......@....
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a73  ............
	defb 000h,000h,000h,000h,000h,000h,004h,000h,004h,000h,000h,000h	; 8a7f  ............
	defb 000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8a8b  .@..........
	defb 044h,004h,051h,011h,014h,041h,011h,010h,041h,055h,051h,004h	; 8a97  D.Q..A..AUQ.
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,040h,000h	; 8aa3  ..........@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; 8aaf  ............
	defb 000h,000h,001h,000h,004h,001h,000h,000h,000h,000h,000h,000h	; 8abb  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h	; 8ac7  ..........@.
	defb 000h,040h,000h,000h,004h,000h,000h,000h,000h,000h,040h,000h	; 8ad3  .@........@.
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,040h,000h	; 8adf  ..........@.
	defb 000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,040h,001h	; 8aeb  .@........@.
	defb 000h,010h,000h,000h,004h,000h,000h,000h,000h,000h,040h,000h	; 8af7  ..........@.
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,040h,000h	; 8b03  ..........@.
	defb 000h,000h,000h,000h,004h,000h,000h,004h,000h,000h,040h,000h	; 8b0f  ..........@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h	; 8b1b  ...........@
	defb 001h,004h,015h,004h,040h,051h,011h,004h,015h,054h,005h,051h	; 8b27  ....@Q...T.Q
	defb 000h,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,004h	; 8b33  ............
	defb 000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b3f  ...@........
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,010h,000h	; 8b4b  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h	; 8b57  ............
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b63  ............
	defb 000h,000h,001h,000h,040h,000h,004h,000h,004h,000h,000h,000h	; 8b6f  ....@.......
	defb 000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b7b  .@..........
	defb 000h,000h,000h,040h,000h,004h,000h,000h,004h,000h,000h,010h	; 8b87  ...@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h	; 8b93  ..........@.
	defb 000h,000h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b9f  ..@.........
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h	; 8bab  ............

; ----------------------------------------------------------------------
; DATOS pieza_24: Pieza de decorado 0x24: 12 x 114 puntos, dos bits por punto
;   0x8bb7..0x8d0d  (342 bytes)
DATA_pieza_24:
	defb 000h,001h,001h	; 8bb7
	defb 000h,001h,004h	; 8bba
	defb 000h,000h,010h	; 8bbd
	defb 000h,004h,040h	; 8bc0
	defb 000h,001h,011h	; 8bc3
	defb 000h,004h,044h	; 8bc6
	defb 000h,000h,011h	; 8bc9
	defb 000h,014h,044h	; 8bcc
	defb 000h,001h,011h	; 8bcf
	defb 040h,041h,011h	; 8bd2
	defb 040h,041h,011h	; 8bd5
	defb 000h,051h,010h	; 8bd8
	defb 041h,044h,051h	; 8bdb
	defb 004h,041h,044h	; 8bde
	defb 001h,004h,055h	; 8be1
	defb 010h,005h,014h	; 8be4
	defb 000h,005h,015h	; 8be7
	defb 000h,001h,015h	; 8bea
	defb 000h,005h,055h	; 8bed
	defb 000h,005h,055h	; 8bf0
	defb 000h,001h,095h	; 8bf3
	defb 000h,005h,095h	; 8bf6
	defb 000h,004h,065h	; 8bf9
	defb 000h,001h,055h	; 8bfc
	defb 000h,004h,065h	; 8bff
	defb 000h,016h,055h	; 8c02
	defb 001h,009h,065h	; 8c05
	defb 000h,005h,055h	; 8c08
	defb 040h,009h,055h	; 8c0b
	defb 000h,005h,055h	; 8c0e
	defb 000h,005h,095h	; 8c11
	defb 040h,005h,055h	; 8c14
	defb 040h,005h,055h	; 8c17
	defb 040h,004h,055h	; 8c1a
	defb 040h,005h,095h	; 8c1d
	defb 040h,005h,095h	; 8c20
	defb 000h,005h,059h	; 8c23
	defb 000h,005h,059h	; 8c26
	defb 000h,005h,059h	; 8c29
	defb 000h,056h,051h	; 8c2c
	defb 005h,005h,059h	; 8c2f
	defb 050h,005h,055h	; 8c32
	defb 040h,005h,055h	; 8c35
	defb 000h,004h,055h	; 8c38
	defb 000h,005h,055h	; 8c3b
	defb 000h,005h,055h	; 8c3e
	defb 040h,005h,051h	; 8c41
	defb 000h,005h,041h	; 8c44
	defb 002h,0bfh,080h	; 8c47
	defb 003h,0abh,080h	; 8c4a
	defb 002h,0eah,080h	; 8c4d
	defb 001h,0eah,080h	; 8c50
	defb 002h,0feh,0a0h	; 8c53
	defb 001h,0fdh,0a0h	; 8c56
	defb 002h,0e9h,0a8h	; 8c59
	defb 000h,016h,068h	; 8c5c
	defb 010h,079h,0aah	; 8c5f
	defb 000h,066h,0e9h	; 8c62
	defb 001h,09bh,0a9h	; 8c65
	defb 001h,06bh,0a9h	; 8c68
	defb 001h,0abh,099h	; 8c6b
	defb 001h,0dbh,069h	; 8c6e
	defb 001h,0abh,099h	; 8c71
	defb 000h,06bh,099h	; 8c74
	defb 000h,017h,099h	; 8c77
	defb 000h,01bh,0adh	; 8c7a
	defb 000h,01bh,0a5h	; 8c7d
	defb 000h,017h,095h	; 8c80
	defb 000h,06ah,095h	; 8c83
	defb 002h,0beh,065h	; 8c86
	defb 006h,0d7h,059h	; 8c89
	defb 007h,096h,0f5h	; 8c8c
	defb 001h,097h,0f5h	; 8c8f
	defb 004h,007h,0b5h	; 8c92
	defb 000h,007h,0b5h	; 8c95
	defb 000h,007h,0b5h	; 8c98
	defb 000h,00ah,0b5h	; 8c9b
	defb 000h,00ah,0b5h	; 8c9e
	defb 000h,006h,0b5h	; 8ca1
	defb 000h,006h,0b9h	; 8ca4
	defb 000h,006h,0b9h	; 8ca7
	defb 000h,007h,0a5h	; 8caa
	defb 005h,047h,0b9h	; 8cad
	defb 010h,002h,0b5h	; 8cb0
	defb 000h,003h,0f5h	; 8cb3
	defb 000h,001h,0b5h	; 8cb6
	defb 000h,000h,0b5h	; 8cb9
	defb 000h,000h,0b5h	; 8cbc
	defb 000h,000h,0adh	; 8cbf
	defb 000h,000h,079h	; 8cc2
	defb 000h,000h,039h	; 8cc5
	defb 000h,000h,039h	; 8cc8
	defb 000h,000h,039h	; 8ccb
	defb 000h,000h,079h	; 8cce
	defb 000h,002h,0f9h	; 8cd1
	defb 000h,01bh,0a5h	; 8cd4
	defb 015h,055h,055h	; 8cd7
	defb 015h,055h,055h	; 8cda
	defb 0ffh,0feh,0eeh	; 8cdd
	defb 03fh,0ebh,0bbh	; 8ce0
	defb 002h,066h,059h	; 8ce3
	defb 002h,066h,059h	; 8ce6
	defb 002h,06dh,099h	; 8ce9
	defb 002h,06dh,099h	; 8cec
	defb 002h,06dh,099h	; 8cef
	defb 002h,066h,059h	; 8cf2
	defb 002h,06dh,099h	; 8cf5
	defb 002h,06dh,099h	; 8cf8
	defb 002h,066h,059h	; 8cfb
	defb 006h,066h,059h	; 8cfe
	defb 03fh,0ebh,0bbh	; 8d01
	defb 0ffh,0feh,0eeh	; 8d04
	defb 015h,055h,055h	; 8d07
	defb 059h,055h,055h	; 8d0a

; ----------------------------------------------------------------------
; DATOS pieza_25: Pieza de decorado 0x25: 12 x 87 puntos, dos bits por punto
;   0x8d0d..0x8e12  (261 bytes)
DATA_pieza_25:
	defb 000h,000h,038h	; 8d0d
	defb 000h,000h,02eh	; 8d10
	defb 000h,000h,022h	; 8d13
	defb 000h,000h,022h	; 8d16
	defb 000h,000h,02ah	; 8d19
	defb 000h,000h,028h	; 8d1c
	defb 000h,000h,038h	; 8d1f
	defb 000h,000h,02eh	; 8d22
	defb 000h,000h,022h	; 8d25
	defb 000h,000h,022h	; 8d28
	defb 000h,000h,02ah	; 8d2b
	defb 000h,000h,028h	; 8d2e
	defb 000h,000h,028h	; 8d31
	defb 000h,000h,02eh	; 8d34
	defb 000h,000h,022h	; 8d37
	defb 000h,000h,022h	; 8d3a
	defb 000h,000h,02ah	; 8d3d
	defb 000h,000h,028h	; 8d40
	defb 000h,000h,028h	; 8d43
	defb 000h,000h,02eh	; 8d46
	defb 000h,000h,022h	; 8d49
	defb 000h,000h,022h	; 8d4c
	defb 000h,000h,02ah	; 8d4f
	defb 000h,000h,028h	; 8d52
	defb 000h,000h,028h	; 8d55
	defb 000h,000h,02eh	; 8d58
	defb 000h,000h,022h	; 8d5b
	defb 000h,000h,022h	; 8d5e
	defb 000h,000h,02ah	; 8d61
	defb 000h,000h,028h	; 8d64
	defb 000h,000h,028h	; 8d67
	defb 000h,000h,02eh	; 8d6a
	defb 000h,000h,022h	; 8d6d
	defb 000h,000h,023h	; 8d70
	defb 000h,000h,02ah	; 8d73
	defb 000h,000h,028h	; 8d76
	defb 000h,000h,038h	; 8d79
	defb 000h,000h,02eh	; 8d7c
	defb 000h,000h,032h	; 8d7f
	defb 000h,000h,023h	; 8d82
	defb 000h,000h,02ah	; 8d85
	defb 000h,000h,028h	; 8d88
	defb 000h,000h,038h	; 8d8b
	defb 000h,000h,02eh	; 8d8e
	defb 000h,000h,022h	; 8d91
	defb 000h,000h,022h	; 8d94
	defb 000h,000h,02ah	; 8d97
	defb 000h,000h,028h	; 8d9a
	defb 000h,000h,028h	; 8d9d
	defb 000h,000h,02eh	; 8da0
	defb 000h,000h,022h	; 8da3
	defb 000h,000h,022h	; 8da6
	defb 000h,000h,02ah	; 8da9
	defb 000h,000h,028h	; 8dac
	defb 000h,000h,028h	; 8daf
	defb 000h,000h,02eh	; 8db2
	defb 000h,000h,022h	; 8db5
	defb 000h,000h,022h	; 8db8
	defb 000h,000h,02ah	; 8dbb
	defb 000h,000h,028h	; 8dbe
	defb 000h,000h,028h	; 8dc1
	defb 000h,000h,02eh	; 8dc4
	defb 000h,000h,022h	; 8dc7
	defb 000h,000h,022h	; 8dca
	defb 000h,000h,02ah	; 8dcd
	defb 000h,000h,028h	; 8dd0
	defb 000h,000h,028h	; 8dd3
	defb 000h,000h,02eh	; 8dd6
	defb 000h,000h,022h	; 8dd9
	defb 000h,000h,022h	; 8ddc
	defb 000h,000h,02ah	; 8ddf
	defb 000h,000h,028h	; 8de2
	defb 000h,000h,028h	; 8de5
	defb 000h,000h,02eh	; 8de8
	defb 000h,000h,022h	; 8deb
	defb 000h,000h,022h	; 8dee
	defb 000h,000h,02ah	; 8df1
	defb 000h,000h,028h	; 8df4
	defb 000h,000h,028h	; 8df7
	defb 000h,000h,02eh	; 8dfa
	defb 000h,000h,022h	; 8dfd
	defb 000h,000h,022h	; 8e00
	defb 000h,000h,02ah	; 8e03
	defb 000h,000h,028h	; 8e06
	defb 000h,000h,028h	; 8e09
	defb 000h,000h,02eh	; 8e0c
	defb 000h,000h,022h	; 8e0f

; ----------------------------------------------------------------------
; DATOS pieza_26: Pieza de decorado 0x26: 48 x 27 puntos, dos bits por punto
;   0x8e12..0x8f56  (324 bytes)
DATA_pieza_26:
	defb 000h,000h,02ah,0abh,0c0h,02ah,0aah,000h,000h,000h,000h,000h	; 8e12  ..*..*......
	defb 000h,002h,0aah,0a8h,080h,02ah,0aah,0a2h,0bch,0ech,0efh,02fh	; 8e1e  .....*...../
	defb 000h,00bh,0aah,0a8h,000h,02ah,0aah,0aah,0fah,0ceh,0beh,08eh	; 8e2a  .....*......
	defb 000h,00ah,0aah,0a8h,080h,02ah,0aah,0aah,0eah,0cah,0bah,08ah	; 8e36  .....*......
	defb 000h,00bh,0aah,0a8h,080h,02ah,0aah,0a2h,0bch,0bch,0afh,02fh	; 8e42  .....*...../
	defb 000h,00bh,0aah,0a8h,000h,00ah,0aah,0a0h,000h,000h,000h,000h	; 8e4e  ............
	defb 000h,00ah,0aah,0a2h,000h,002h,0aah,0a0h,000h,000h,000h,000h	; 8e5a  ............
	defb 000h,02eh,0aah,088h,000h,000h,0aah,0a0h,000h,000h,000h,000h	; 8e66  ............
	defb 000h,02eh,0aah,080h,000h,000h,0aah,0a0h,000h,000h,000h,000h	; 8e72  ............
	defb 000h,02ah,0aah,088h,008h,000h,0aah,0a8h,000h,000h,000h,000h	; 8e7e  .*..........
	defb 000h,0aah,0aah,080h,02ah,000h,0aah,0a8h,000h,000h,000h,000h	; 8e8a  ....*.......
	defb 000h,0bah,0aah,088h,008h,000h,0aah,0a8h,000h,000h,000h,000h	; 8e96  ............
	defb 000h,0aeh,0aah,088h,000h,000h,0aah,0a0h,000h,000h,000h,000h	; 8ea2  ............
	defb 000h,02eh,0aah,080h,000h,000h,0aah,0a0h,000h,000h,000h,000h	; 8eae  ............
	defb 000h,02eh,0aah,0a0h,000h,002h,0aah,0a0h,000h,000h,000h,000h	; 8eba  ............
	defb 000h,02eh,0aah,0a8h,000h,00ah,0aah,0a0h,000h,000h,000h,000h	; 8ec6  ............
	defb 000h,02eh,0aah,0a8h,000h,02ah,0aah,0a0h,000h,000h,000h,000h	; 8ed2  .....*......
	defb 000h,00bh,0aah,0aah,000h,02ah,0aah,0a0h,000h,000h,000h,000h	; 8ede  .....*......
	defb 000h,00bh,0aah,0aah,0aah,0aah,0aah,080h,000h,000h,000h,000h	; 8eea  ............
	defb 000h,00bh,0aah,0aah,0aah,0aah,0aah,000h,000h,000h,000h,000h	; 8ef6  ............
	defb 000h,00bh,0eah,0aah,0aah,0aah,0aah,000h,000h,000h,000h,000h	; 8f02  ............
	defb 000h,002h,0fah,0aah,0aah,0aah,0a8h,000h,000h,000h,000h,000h	; 8f0e  ............
	defb 000h,000h,0aah,0aah,0aah,0aah,0a8h,000h,000h,000h,000h,000h	; 8f1a  ............
	defb 000h,000h,02eh,0aah,0aah,0aah,0a0h,000h,000h,000h,000h,000h	; 8f26  ............
	defb 000h,000h,02eh,0eah,0aah,0aah,000h,000h,000h,000h,000h,000h	; 8f32  ............
	defb 000h,000h,02ah,0beh,0aah,0a8h,000h,000h,000h,000h,000h,000h	; 8f3e  ..*.........
	defb 000h,000h,028h,02ah,0eah,080h,000h,000h,000h,000h,000h,000h	; 8f4a  ..(*........

; ----------------------------------------------------------------------
; DATOS pieza_27: Pieza de decorado 0x27: 36 x 34 puntos, dos bits por punto
;   0x8f56..0x9088  (306 bytes)
DATA_pieza_27:
	defb 000h,0aah,0a8h,000h,02ah,0aah,000h,000h,000h	; 8f56  ....*....
	defb 08ah,0aah,0aah,000h,02ah,0aah,000h,000h,000h	; 8f5f  ....*....
	defb 0aah,0aah,0a8h,000h,02ah,0aah,000h,000h,000h	; 8f68  ....*....
	defb 0aeh,0aah,0aah,000h,02ah,0aah,080h,000h,000h	; 8f71  ....*....
	defb 0eeh,0aah,0aah,000h,02eh,0aah,080h,000h,000h	; 8f7a  .........
	defb 02eh,0aah,0a0h,000h,00ah,0aah,0a0h,000h,000h	; 8f83  .........
	defb 02ah,0aah,088h,000h,00ah,0aah,0a0h,000h,000h	; 8f8c  *........
	defb 0bah,0aah,088h,000h,002h,0aah,0a0h,000h,000h	; 8f95  .........
	defb 0bah,0aah,080h,000h,002h,0aah,0a0h,000h,000h	; 8f9e  .........
	defb 0aah,0aah,088h,020h,002h,0aah,0a8h,000h,000h	; 8fa7  ... .....
	defb 0aeh,0aah,080h,0a8h,002h,0aah,0a8h,000h,000h	; 8fb0  .........
	defb 0bah,0aah,088h,020h,002h,0aah,0a8h,000h,000h	; 8fb9  ... .....
	defb 0bah,0aah,088h,000h,002h,0aah,0a0h,000h,000h	; 8fc2  .........
	defb 0bah,0aah,080h,000h,002h,0aah,0a0h,000h,000h	; 8fcb  .........
	defb 0bah,0aah,080h,000h,00ah,0aah,0a0h,000h,000h	; 8fd4  .........
	defb 0bah,0aah,0a0h,000h,00ah,0aah,080h,000h,000h	; 8fdd  .........
	defb 0beh,0aah,0a8h,000h,02ah,0aah,080h,000h,000h	; 8fe6  ....*....
	defb 02fh,0aah,0aah,000h,0aah,0aah,0c0h,000h,000h	; 8fef  /........
	defb 02fh,0aah,0aah,0aah,0aah,0abh,000h,000h,000h	; 8ff8  /........
	defb 00bh,0aah,0aah,0aah,0aah,0aah,000h,000h,000h	; 9001  .........
	defb 00bh,0eah,0aah,0aah,0aah,0aah,000h,000h,000h	; 900a  .........
	defb 002h,0fah,0aah,0aah,0aah,0aah,000h,000h,000h	; 9013  .........
	defb 002h,0feh,0aah,0aah,0aah,0a2h,000h,000h,000h	; 901c  .........
	defb 000h,0aeh,0aah,0aah,0aah,0aah,000h,000h,000h	; 9025  .........
	defb 000h,00bh,0aah,0aah,0aah,028h,000h,000h,000h	; 902e  .....(...
	defb 000h,00ah,0bah,0aah,0a0h,028h,000h,000h,000h	; 9037  .....(...
	defb 000h,000h,02ah,0eah,080h,02eh,000h,000h,000h	; 9040  ..*......
	defb 000h,000h,000h,000h,000h,022h,000h,000h,000h	; 9049  ....."...
	defb 000h,000h,000h,000h,000h,022h,000h,000h,000h	; 9052  ....."...
	defb 000h,000h,000h,000h,000h,02ah,000h,000h,000h	; 905b  .....*...
	defb 000h,000h,000h,000h,000h,028h,000h,000h,000h	; 9064  .....(...
	defb 000h,000h,000h,000h,000h,028h,000h,000h,000h	; 906d  .....(...
	defb 000h,000h,000h,000h,000h,02eh,000h,000h,000h	; 9076  .........
	defb 000h,000h,000h,000h,000h,022h,000h,000h,000h	; 907f  ....."...

; ----------------------------------------------------------------------
; DATOS pieza_28: Pieza de decorado 0x28: 48 x 80 puntos, dos bits por punto
;   0x9088..0x9448  (960 bytes)
DATA_pieza_28:
	defb 000h,000h,000h,000h,000h,028h,000h,000h,000h,000h,000h,000h	; 9088  .....(......
	defb 000h,000h,000h,000h,000h,02ah,000h,000h,000h,000h,000h,000h	; 9094  .....*......
	defb 000h,000h,000h,000h,000h,0aeh,080h,000h,000h,000h,000h,000h	; 90a0  ............
	defb 000h,000h,000h,000h,000h,0a2h,080h,000h,000h,000h,000h,000h	; 90ac  ............
	defb 000h,000h,000h,000h,000h,0aah,080h,000h,000h,000h,000h,000h	; 90b8  ............
	defb 000h,000h,000h,000h,000h,0bah,0c0h,000h,000h,000h,000h,000h	; 90c4  ............
	defb 000h,000h,000h,000h,000h,02ah,080h,000h,000h,000h,000h,000h	; 90d0  .....*......
	defb 000h,000h,000h,000h,000h,0aah,0a0h,000h,000h,000h,000h,000h	; 90dc  ............
	defb 000h,000h,000h,000h,00ah,088h,0a8h,000h,000h,000h,000h,000h	; 90e8  ............
	defb 000h,000h,000h,000h,008h,0a2h,0a8h,000h,000h,000h,000h,000h	; 90f4  ............
	defb 000h,000h,000h,000h,00ah,0aah,0a8h,000h,000h,000h,000h,000h	; 9100  ............
	defb 000h,000h,000h,000h,00eh,008h,00ah,000h,000h,000h,000h,000h	; 910c  ............
	defb 000h,000h,000h,000h,0b8h,002h,002h,0a0h,000h,000h,000h,000h	; 9118  ............
	defb 000h,000h,000h,000h,088h,00ah,082h,020h,000h,000h,000h,000h	; 9124  ....... ....
	defb 000h,000h,000h,000h,0a8h,00ah,0a2h,0a0h,000h,000h,000h,000h	; 9130  ............
	defb 000h,000h,000h,002h,080h,00ah,080h,0a0h,000h,000h,000h,000h	; 913c  ............
	defb 000h,000h,000h,00ah,080h,00ah,000h,02ah,000h,000h,000h,000h	; 9148  .......*....
	defb 000h,000h,000h,008h,080h,002h,080h,022h,000h,000h,000h,000h	; 9154  ......."....
	defb 000h,000h,000h,00ah,080h,00ah,0a0h,02ah,000h,000h,000h,000h	; 9160  .......*....
	defb 000h,000h,000h,028h,000h,00ah,0a0h,00ah,000h,000h,000h,000h	; 916c  ...(........
	defb 000h,000h,000h,0a8h,000h,002h,080h,002h,0a0h,000h,000h,000h	; 9178  ............
	defb 000h,000h,000h,088h,000h,002h,080h,002h,020h,000h,000h,000h	; 9184  ........ ...
	defb 000h,000h,000h,0a8h,000h,002h,0a0h,002h,0a0h,000h,000h,000h	; 9190  ............
	defb 000h,000h,002h,080h,000h,002h,0a8h,000h,028h,000h,000h,000h	; 919c  ........(...
	defb 000h,000h,02ah,000h,000h,002h,0a0h,000h,02ah,000h,000h,000h	; 91a8  ..*.....*...
	defb 000h,000h,022h,000h,000h,000h,0a0h,000h,022h,000h,000h,000h	; 91b4  .."....."...
	defb 000h,000h,02ah,000h,000h,000h,0a0h,000h,02ah,000h,000h,000h	; 91c0  ..*.....*...
	defb 000h,000h,028h,000h,000h,000h,0a8h,000h,002h,080h,000h,000h	; 91cc  ..(.........
	defb 000h,002h,0a0h,000h,000h,000h,0a8h,000h,000h,0a8h,000h,000h	; 91d8  ............
	defb 000h,002h,020h,000h,000h,002h,0a8h,000h,000h,088h,000h,000h	; 91e4  .. .........
	defb 000h,002h,0a0h,000h,000h,000h,0a0h,000h,000h,0a8h,000h,000h	; 91f0  ............
	defb 000h,00ah,000h,000h,000h,000h,0a0h,000h,000h,028h,000h,000h	; 91fc  .........(..
	defb 000h,02ah,000h,000h,000h,000h,0a8h,000h,000h,00ah,080h,000h	; 9208  .*..........
	defb 000h,022h,000h,000h,000h,000h,0a8h,000h,000h,008h,080h,000h	; 9214  ."..........
	defb 000h,02ah,000h,000h,000h,000h,0a0h,000h,000h,00ah,080h,000h	; 9220  .*..........
	defb 000h,0a0h,000h,000h,000h,000h,0a0h,000h,000h,002h,080h,000h	; 922c  ............
	defb 002h,0a0h,000h,000h,000h,000h,0a0h,000h,000h,000h,0a8h,000h	; 9238  ............
	defb 002h,020h,000h,000h,000h,000h,08ah,000h,000h,000h,088h,000h	; 9244  . ..........
	defb 002h,0a0h,000h,000h,000h,000h,0a8h,000h,000h,000h,0a8h,000h	; 9250  ............
	defb 028h,000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,000h	; 925c  (..... .....
	defb 0aah,0aeh,0eah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9268  ............
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 9274  ............
	defb 0bfh,0beh,0bbh,0afh,0aah,0aah,0aah,0aah,0aah,0aah,0a9h,0aah	; 9280  ............
	defb 0ffh,0aah,0abh,0fah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 928c  ............
	defb 000h,022h,028h,0aah,0aah,088h,0aeh,0bah,0eeh,0bbh,0bah,080h	; 9298  ."(.........
	defb 000h,008h,02ah,088h,028h,088h,0aah,002h,0aah,0a2h,0a2h,000h	; 92a4  ..*.(.......
	defb 000h,00ah,0aah,0aah,028h,0aah,00ah,022h,00ah,088h,08ah,000h	; 92b0  ....(.."....
	defb 000h,00ah,02ah,08ah,0aah,0aah,0a0h,003h,0aah,0aah,0a8h,000h	; 92bc  ..*.........
	defb 000h,00ah,0aah,0aah,0aah,0afh,0aah,00bh,0feh,0abh,0ech,000h	; 92c8  ............
	defb 000h,00ah,0aah,0beh,0aah,0afh,0aah,02bh,0bbh,0ebh,0bch,000h	; 92d4  .......+....
	defb 000h,02eh,0aah,0bfh,0aah,0aah,0eah,0afh,0afh,0feh,0c0h,000h	; 92e0  ............
	defb 002h,0eah,0aeh,0eah,0eah,0fah,0ebh,0fah,0bah,0ach,00ch,000h	; 92ec  ............
	defb 002h,0eah,0aah,0fah,0aah,0bah,0ebh,0fah,0bah,0afh,0fch,0c0h	; 92f8  ............
	defb 00ah,0aah,0bah,0aah,0aah,0aah,0fah,0aeh,0aah,08bh,0ffh,0f0h	; 9304  ............
	defb 02bh,0aah,0aah,0aah,0aah,0aah,0aah,0abh,02ah,0aeh,0bch,02ch	; 9310  +.......*..,
	defb 02ah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0e8h,0bch,03ch,03ch	; 931c  *.........<<
	defb 0beh,0aah,0aah,0aah,0aah,0aah,0a8h,0aah,0fah,0b8h,030h,0a0h	; 9328  ..........0.
	defb 0aeh,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0fah,08bh,000h,000h	; 9334  ............
	defb 0eah,0aah,0aah,0aah,0a0h,02ah,0aah,0aah,02ah,0b3h,0cbh,023h	; 9340  .....*..*..#
	defb 0eah,0aah,0aah,0afh,0aah,0aah,0aah,0aah,0e8h,0beh,088h,0c0h	; 934c  ............
	defb 0eah,0aah,0aah,0abh,0aah,0aah,0aah,0aah,0eah,0f2h,0c0h,003h	; 9358  ............
	defb 0ebh,0aah,0aah,0aah,0fah,0aah,0aah,0abh,0cch,08bh,0e2h,003h	; 9364  ............
	defb 0eah,0aah,0aah,0bah,0ffh,0fah,0eeh,0afh,0beh,0cah,0ach,0c3h	; 9370  ............
	defb 0eeh,0aah,0aah,0bah,0ffh,0fah,0eeh,0afh,0bch,0bah,083h,033h	; 937c  ...........3
	defb 0abh,0aah,0aah,0aah,0fch,0fbh,0feh,0ffh,0abh,0bfh,008h,003h	; 9388  ............
	defb 0bfh,0a2h,0a2h,0bfh,0bah,0aah,0aah,0aah,0aeh,0bch,08bh,03fh	; 9394  ...........?
	defb 0bfh,0aah,0a8h,0bbh,0fah,0aah,0aah,0aah,0a2h,0bch,08eh,0bfh	; 93a0  ............
	defb 0bfh,0eah,0aah,0bfh,0aah,0aah,0aah,0aah,0a2h,0fch,08bh,0ffh	; 93ac  ............
	defb 0abh,0aeh,0aah,0afh,0aah,0aah,0aah,0aah,0a2h,08ah,0f0h,0ech	; 93b8  ............
	defb 02bh,0aeh,0aah,0afh,0aah,0aah,0aah,0a8h,0aah,0aah,0bfh,0ech	; 93c4  +...........
	defb 02ah,0eah,0fah,0ebh,0feh,0aah,0aah,0aah,0aah,033h,0ffh,0c0h	; 93d0  *........3..
	defb 00ah,0eeh,0ebh,0ffh,0fah,0aah,0aah,0aah,0a2h,0bfh,03fh,0c0h	; 93dc  ..........?.
	defb 002h,0eah,0bbh,0ffh,0feh,0ffh,0abh,0f3h,0ceh,03fh,03eh,080h	; 93e8  .........?>.
	defb 002h,0beh,0ffh,0efh,0aah,0aah,0a8h,08ah,0bfh,020h,0cbh,0c0h	; 93f4  ......... ..
	defb 002h,0aeh,0fbh,0ffh,0aah,0aah,08ah,082h,08ch,03fh,0e8h,000h	; 9400  .........?..
	defb 000h,0bfh,0a3h,0ffh,0aah,0fbh,0eah,082h,03bh,0ech,0c0h,000h	; 940c  ............
	defb 000h,02eh,0aah,0bah,0fbh,0aeh,0aah,0a0h,0bfh,0f3h,0c0h,000h	; 9418  ............
	defb 000h,00bh,0aah,0bah,0fbh,0aeh,0a8h,000h,033h,00fh,0c0h,000h	; 9424  ........3...
	defb 000h,00ah,0fbh,0afh,0ffh,0ffh,0ceh,082h,03fh,0ffh,000h,000h	; 9430  ........?...
	defb 000h,002h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 943c  .. .........

; ----------------------------------------------------------------------
; DATOS pieza_29: Pieza de decorado 0x29: 48 x 77 puntos, dos bits por punto
;   0x9448..0x97e4  (924 bytes)
DATA_pieza_29:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9448  ............
	defb 066h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,026h	; 9454  f.UUUUUUUUU&
	defb 0a5h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,065h	; 9460  ..UUUUUUUUUe
	defb 05ah,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,05ah	; 946c  ZUUUUUUUUUUZ
	defb 019h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,005h	; 9478  .UUUUUUUUUU.
	defb 056h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,005h	; 9484  VUUUUUUUUUU.
	defb 059h,015h,055h,055h,055h,055h,055h,055h,055h,055h,054h,045h	; 9490  Y.UUUUUUUUTE
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 949c  ............
	defb 005h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; 94a8  ............
	defb 05eh,09eh,079h,0e6h,000h,000h,000h,000h,09eh,079h,0e4h,009h	; 94b4  ^.y......y..
	defb 079h,0a6h,056h,055h,004h,041h,014h,014h,055h,095h,090h,016h	; 94c0  y.VU.A..U...
	defb 079h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,009h	; 94cc  y@..........
	defb 056h,057h,066h,080h,000h,000h,000h,000h,001h,066h,020h,005h	; 94d8  VWf......f .
	defb 026h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,001h	; 94e4  &WY......f`.
	defb 000h,007h,066h,080h,000h,000h,000h,000h,001h,066h,020h,000h	; 94f0  ..f......f .
	defb 054h,056h,059h,080h,000h,000h,000h,000h,001h,066h,060h,025h	; 94fc  TVY......f`%
	defb 055h,066h,066h,080h,000h,000h,000h,000h,001h,066h,020h,026h	; 9508  Uff......f &
	defb 055h,0b7h,059h,080h,000h,000h,000h,000h,001h,066h,060h,036h	; 9514  U.Y......f`6
	defb 055h,0b7h,066h,080h,000h,000h,000h,000h,001h,066h,020h,0d9h	; 9520  U.f......f .
	defb 055h,096h,059h,080h,000h,000h,000h,000h,001h,066h,060h,015h	; 952c  U.Y......f`.
	defb 054h,057h,066h,080h,000h,000h,000h,000h,001h,066h,020h,015h	; 9538  TWf......f .
	defb 000h,007h,059h,080h,000h,000h,000h,000h,001h,066h,060h,000h	; 9544  ..Y......f`.
	defb 045h,057h,066h,080h,000h,000h,000h,000h,001h,066h,020h,055h	; 9550  EWf......f U
	defb 059h,0a7h,059h,080h,000h,000h,000h,000h,001h,066h,060h,099h	; 955c  Y.Y......f`.
	defb 056h,057h,066h,080h,000h,000h,000h,000h,001h,066h,020h,025h	; 9568  VWf......f %
	defb 065h,097h,059h,080h,000h,000h,000h,000h,001h,066h,060h,055h	; 9574  e.Y......f`U
	defb 056h,057h,076h,080h,000h,000h,000h,000h,001h,066h,020h,025h	; 9580  VWv......f %
	defb 015h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,015h	; 958c  .WY......f`.
	defb 000h,007h,076h,080h,000h,000h,000h,000h,001h,066h,020h,000h	; 9598  ..v......f .
	defb 054h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,066h	; 95a4  TWY......f`f
	defb 055h,067h,066h,080h,000h,000h,000h,000h,001h,066h,020h,099h	; 95b0  Ugf......f .
	defb 055h,0a7h,059h,080h,000h,000h,000h,000h,001h,066h,060h,0a6h	; 95bc  U.Y......f`.
	defb 055h,0b7h,066h,080h,000h,000h,000h,000h,001h,066h,020h,0e5h	; 95c8  U.f......f .
	defb 055h,097h,059h,080h,000h,000h,000h,000h,001h,066h,060h,015h	; 95d4  U.Y......f`.
	defb 054h,057h,066h,080h,000h,000h,000h,000h,001h,066h,020h,005h	; 95e0  TWf......f .
	defb 000h,007h,059h,080h,000h,000h,000h,000h,001h,066h,060h,000h	; 95ec  ..Y......f`.
	defb 045h,057h,066h,080h,000h,000h,000h,000h,001h,066h,020h,015h	; 95f8  EWf......f .
	defb 01ah,066h,059h,080h,000h,000h,000h,000h,001h,0e6h,060h,099h	; 9604  .fY.......`.
	defb 015h,097h,066h,080h,000h,000h,000h,000h,001h,066h,020h,065h	; 9610  ..f......f e
	defb 065h,097h,059h,080h,000h,000h,000h,000h,001h,066h,060h,056h	; 961c  e.Y......f`V
	defb 055h,097h,066h,080h,000h,000h,000h,000h,001h,066h,020h,015h	; 9628  U.f......f .
	defb 005h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,005h	; 9634  .WY......f`.
	defb 000h,007h,059h,080h,000h,000h,000h,000h,001h,066h,060h,000h	; 9640  ..Y......f`.
	defb 054h,057h,066h,080h,000h,000h,000h,000h,001h,066h,020h,065h	; 964c  TWf......f e
	defb 095h,067h,059h,080h,000h,000h,000h,000h,001h,066h,061h,09bh	; 9658  .gY......fa.
	defb 065h,0a7h,066h,080h,000h,000h,000h,000h,001h,066h,020h,09dh	; 9664  e.f......f .
	defb 055h,0b7h,059h,080h,000h,000h,000h,000h,001h,066h,060h,025h	; 9670  U.Y......f`%
	defb 055h,097h,066h,080h,000h,000h,000h,000h,001h,066h,020h,009h	; 967c  U.f......f .
	defb 054h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,005h	; 9688  TWY......f`.
	defb 000h,007h,066h,080h,000h,000h,000h,000h,001h,066h,020h,000h	; 9694  ..f......f .
	defb 055h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,015h	; 96a0  UWY......f`.
	defb 059h,0a7h,066h,080h,000h,000h,000h,000h,001h,066h,020h,099h	; 96ac  Y.f......f .
	defb 056h,057h,059h,080h,000h,000h,000h,000h,001h,076h,060h,065h	; 96b8  VWY......v`e
	defb 065h,097h,066h,080h,000h,000h,000h,000h,001h,066h,020h,016h	; 96c4  e.f......f .
	defb 056h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,005h	; 96d0  VWY......f`.
	defb 055h,067h,066h,080h,000h,000h,000h,000h,001h,066h,020h,001h	; 96dc  Ugf......f .
	defb 000h,027h,059h,080h,000h,000h,000h,000h,001h,066h,060h,000h	; 96e8  .'Y......f`.
	defb 054h,056h,066h,080h,000h,000h,000h,000h,001h,066h,020h,025h	; 96f4  TVf......f %
	defb 0a5h,057h,059h,080h,000h,000h,000h,000h,001h,066h,060h,027h	; 9700  .WY......f`'
	defb 065h,027h,066h,080h,000h,000h,000h,000h,001h,066h,020h,0a9h	; 970c  e'f......f .
	defb 011h,097h,059h,080h,000h,000h,000h,000h,001h,066h,060h,025h	; 9718  ..Y......f`%
	defb 055h,022h,06eh,080h,000h,000h,000h,000h,007h,0aeh,090h,001h	; 9724  U"n.........
	defb 064h,040h,000h,010h,000h,000h,000h,000h,004h,000h,010h,001h	; 9730  d@..........
	defb 000h,009h,095h,010h,000h,000h,000h,000h,004h,055h,050h,000h	; 973c  .........UP.
	defb 055h,056h,055h,000h,000h,000h,000h,000h,004h,095h,050h,015h	; 9748  UVU.......P.
	defb 059h,065h,055h,010h,000h,000h,000h,000h,004h,055h,050h,099h	; 9754  YeU......UP.
	defb 056h,055h,055h,000h,000h,000h,000h,000h,004h,055h,050h,05eh	; 9760  VUU......UP^
	defb 065h,095h,051h,010h,000h,000h,000h,000h,004h,065h,050h,055h	; 976c  e.Q......ePU
	defb 056h,054h,051h,010h,000h,000h,000h,000h,004h,055h,010h,025h	; 9778  VTQ......U.%
	defb 015h,054h,055h,010h,000h,000h,000h,000h,004h,055h,050h,001h	; 9784  .TU......UP.
	defb 000h,004h,000h,011h,055h,055h,055h,055h,051h,000h,010h,000h	; 9790  ....UUUUQ...
	defb 015h,055h,055h,050h,019h,0a6h,0aah,0a9h,0a5h,055h,050h,054h	; 979c  .UUP.....UPT
	defb 056h,065h,051h,010h,005h,055h,055h,055h,051h,055h,050h,005h	; 97a8  VeQ..UUUQUP.
	defb 065h,014h,055h,010h,004h,055h,055h,055h,015h,055h,050h,021h	; 97b4  e.U..UUU.UP!
	defb 011h,0aah,0aah,0aah,0aah,0a6h,099h,0aah,0aah,0aah,0aah,085h	; 97c0  ............
	defb 016h,015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,041h	; 97cc  ..UUUUUUUUUA
	defb 046h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,040h	; 97d8  FUUUUUUUUUU@

; ----------------------------------------------------------------------
; DATOS pieza_2A: Pieza de decorado 0x2A: 24 x 23 puntos, dos bits por punto
;   0x97e4..0x986e  (138 bytes)
DATA_pieza_2A:
	defb 000h,000h,000h,000h,000h,000h	; 97e4
	defb 000h,000h,000h,000h,000h,000h	; 97ea
	defb 000h,008h,000h,000h,000h,000h	; 97f0
	defb 055h,025h,055h,000h,000h,000h	; 97f6
	defb 055h,025h,058h,000h,000h,000h	; 97fc
	defb 055h,025h,055h,000h,000h,000h	; 9802
	defb 000h,000h,000h,000h,000h,000h	; 9808
	defb 040h,045h,001h,000h,000h,000h	; 980e
	defb 000h,004h,050h,000h,000h,000h	; 9814
	defb 000h,000h,041h,000h,000h,000h	; 981a
	defb 055h,015h,054h,000h,000h,000h	; 9820
	defb 0a5h,069h,0a5h,000h,000h,000h	; 9826
	defb 055h,06dh,065h,000h,000h,000h	; 982c
	defb 091h,0b6h,051h,000h,000h,000h	; 9832
	defb 095h,066h,064h,000h,000h,000h	; 9838
	defb 055h,055h,040h,010h,000h,000h	; 983e
	defb 000h,000h,000h,000h,000h,000h	; 9844
	defb 005h,090h,004h,001h,0a5h,000h	; 984a
	defb 059h,054h,004h,001h,06ah,040h	; 9850
	defb 055h,094h,004h,001h,099h,040h	; 9856
	defb 065h,050h,015h,041h,095h,050h	; 985c
	defb 056h,050h,011h,001h,055h,050h	; 9862
	defb 055h,050h,000h,001h,055h,044h	; 9868

; ----------------------------------------------------------------------
; DATOS pieza_2B: Pieza de decorado 0x2B: 24 x 23 puntos, dos bits por punto
;   0x986e..0x98f8  (138 bytes)
DATA_pieza_2B:
	defb 000h,000h,000h,000h,000h,000h	; 986e
	defb 000h,000h,000h,000h,000h,000h	; 9874
	defb 000h,000h,000h,001h,050h,054h	; 987a
	defb 000h,000h,00ah,049h,059h,055h	; 9880
	defb 000h,000h,009h,051h,059h,056h	; 9886
	defb 000h,000h,000h,055h,099h,055h	; 988c
	defb 000h,000h,000h,000h,000h,000h	; 9892
	defb 000h,000h,000h,000h,000h,000h	; 9898
	defb 000h,000h,004h,000h,000h,000h	; 989e
	defb 000h,000h,000h,000h,000h,000h	; 98a4
	defb 000h,000h,000h,055h,050h,026h	; 98aa
	defb 000h,000h,000h,059h,050h,099h	; 98b0
	defb 000h,000h,004h,055h,054h,099h	; 98b6
	defb 000h,000h,000h,055h,042h,0d9h	; 98bc
	defb 000h,000h,010h,055h,016h,055h	; 98c2
	defb 000h,000h,000h,055h,055h,055h	; 98c8
	defb 000h,001h,000h,000h,000h,000h	; 98ce
	defb 000h,000h,019h,064h,005h,055h	; 98d4
	defb 000h,000h,066h,098h,009h,099h	; 98da
	defb 000h,002h,0d9h,055h,015h,065h	; 98e0
	defb 010h,04bh,065h,055h,016h,055h	; 98e6
	defb 041h,009h,091h,055h,006h,065h	; 98ec
	defb 000h,005h,055h,050h,005h,055h	; 98f2

; ----------------------------------------------------------------------
; DATOS pieza_2C: Pieza de decorado 0x2C: 48 x 114 puntos, dos bits por punto
;   0x98f8..0x9e50  (1368 bytes)
DATA_pieza_2C:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 98f8  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9904  ............
	defb 000h,008h,000h,000h,040h,000h,000h,000h,000h,001h,050h,054h	; 9910  ....@.....PT
	defb 055h,025h,055h,055h,050h,099h,055h,055h,00ah,049h,059h,055h	; 991c  U%UUP.UU.IYU
	defb 055h,025h,058h,055h,054h,019h,045h,045h,049h,051h,059h,056h	; 9928  U%XUT.EEIQYV
	defb 055h,025h,055h,055h,0a0h,095h,055h,055h,040h,055h,099h,055h	; 9934  U%UU..UU@U.U
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9940  ............
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 994c  @...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9958  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9964  ............
	defb 055h,015h,055h,065h,054h,059h,055h,066h,054h,055h,055h,066h	; 9970  U.UeTYUfTUUf
	defb 0a5h,069h,0a5h,059h,095h,099h,095h,099h,054h,059h,055h,099h	; 997c  .i.Y....TYU.
	defb 055h,0a6h,065h,0b5h,055h,099h,056h,0d6h,05ah,0d5h,096h,099h	; 9988  U.e.U.V.Z...
	defb 091h,0b6h,054h,0b5h,052h,065h,057h,065h,04bh,059h,052h,0d9h	; 9994  ..T.ReWeKYR.
	defb 095h,096h,054h,095h,011h,055h,052h,059h,049h,056h,052h,055h	; 99a0  ..T..URYIVRU
	defb 054h,055h,055h,055h,055h,055h,051h,055h,055h,055h,055h,055h	; 99ac  TUUUUUQUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 99b8  ............
	defb 005h,055h,055h,055h,019h,055h,055h,054h,055h,055h,015h,055h	; 99c4  .UUU.UUTUU.U
	defb 059h,0a4h,066h,065h,059h,0a5h,066h,095h,0a6h,095h,069h,099h	; 99d0  Y.feY.f...i.
	defb 056h,055h,06dh,065h,069h,065h,065h,055h,0b5h,095h,06dh,065h	; 99dc  VUmeieeU..me
	defb 065h,094h,06dh,095h,066h,054h,099h,056h,0d9h,055h,0b6h,055h	; 99e8  e.m.fT.V.U.U
	defb 056h,055h,066h,065h,055h,051h,065h,055h,099h,095h,066h,065h	; 99f4  VUfeUQeU..fe
	defb 055h,055h,055h,054h,059h,055h,055h,055h,055h,055h,055h,055h	; 9a00  UUUTYUUUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a0c  ............
	defb 054h,059h,094h,056h,050h,065h,051h,0a6h,055h,099h,095h,065h	; 9a18  TY.VPeQ.U..e
	defb 095h,066h,055h,099h,055h,05ah,056h,065h,056h,099h,055h,099h	; 9a24  .fU.UZVeV.U.
	defb 065h,0a6h,065h,0a6h,055h,099h,056h,0d6h,05ah,0d5h,096h,0b5h	; 9a30  e.e.U.V.Z...
	defb 095h,0b6h,055h,065h,056h,065h,057h,065h,04bh,059h,052h,0d5h	; 9a3c  ..UeVeWeKYR.
	defb 065h,096h,055h,099h,055h,055h,052h,059h,049h,056h,052h,055h	; 9a48  e.U.UURYIVRU
	defb 054h,055h,055h,069h,055h,055h,051h,055h,055h,055h,055h,055h	; 9a54  TUUiUUQUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a60  ............
	defb 045h,055h,055h,055h,019h,055h,055h,054h,055h,055h,015h,055h	; 9a6c  EUUU.UUTUU.U
	defb 059h,09ah,066h,065h,059h,0a5h,066h,095h,0a6h,095h,069h,099h	; 9a78  Y.feY.f...i.
	defb 055h,095h,06dh,065h,069h,065h,065h,055h,0b5h,095h,06dh,065h	; 9a84  U.meieeU..me
	defb 065h,065h,06dh,095h,066h,054h,099h,056h,0d9h,055h,0b6h,055h	; 9a90  eem.fT.V.U.U
	defb 055h,095h,066h,065h,055h,051h,065h,055h,099h,095h,066h,065h	; 9a9c  U.feUQeU..fe
	defb 055h,054h,055h,054h,059h,055h,055h,055h,055h,055h,055h,055h	; 9aa8  UTUTYUUUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ab4  ............
	defb 054h,059h,095h,069h,094h,065h,051h,0a6h,055h,099h,095h,066h	; 9ac0  TY.i.eQ.U..f
	defb 095h,066h,055h,099h,055h,05ah,056h,065h,056h,099h,055h,099h	; 9acc  .fU.UZVeV.U.
	defb 055h,0a6h,065h,0b5h,095h,099h,056h,0d6h,05ah,0d5h,096h,0b6h	; 9ad8  U.e...V.Z...
	defb 014h,0b6h,054h,0d9h,052h,065h,057h,065h,04bh,059h,052h,0d5h	; 9ae4  ..T.ReWeKYR.
	defb 054h,096h,054h,096h,051h,055h,052h,059h,049h,056h,052h,055h	; 9af0  T.T.QURYIVRU
	defb 044h,055h,055h,055h,055h,055h,051h,055h,055h,055h,055h,055h	; 9afc  DUUUUUQUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b08  ............
	defb 005h,055h,055h,055h,019h,055h,055h,054h,055h,055h,015h,055h	; 9b14  .UUU.UUTUU.U
	defb 059h,0a4h,066h,065h,059h,0a5h,066h,095h,0a6h,065h,069h,099h	; 9b20  Y.feY.f..ei.
	defb 056h,055h,06dh,065h,069h,065h,065h,055h,0b5h,099h,06dh,066h	; 9b2c  VUmeieeU..mf
	defb 065h,094h,06dh,095h,066h,054h,099h,056h,0d9h,058h,0b6h,059h	; 9b38  e.m.fT.V.X.Y
	defb 056h,055h,066h,065h,055h,051h,065h,055h,099h,098h,006h,065h	; 9b44  VUfeUQeU...e
	defb 015h,055h,055h,054h,059h,055h,055h,055h,055h,051h,005h,055h	; 9b50  .UUTYUUUUQ.U
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b5c  ............
	defb 054h,059h,095h,069h,096h,065h,051h,0a6h,051h,05ah,055h,065h	; 9b68  TY.i.eQ.QZUe
	defb 055h,066h,055h,099h,057h,05ah,056h,065h,055h,065h,055h,0a6h	; 9b74  UfU.WZVeUeU.
	defb 055h,0a6h,065h,0b5h,055h,099h,056h,0d6h,056h,099h,056h,0b6h	; 9b80  U.e.U.V.V.V.
	defb 055h,0b6h,054h,0b5h,052h,065h,057h,065h,045h,065h,052h,0d9h	; 9b8c  U.T.ReWeEeR.
	defb 055h,096h,054h,095h,011h,055h,052h,059h,046h,065h,052h,055h	; 9b98  U.T..URYFeRU
	defb 054h,055h,055h,055h,055h,055h,051h,055h,055h,065h,055h,055h	; 9ba4  TUUUUUQUUeUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bb0  ............
	defb 045h,055h,055h,055h,019h,055h,055h,054h,055h,055h,015h,055h	; 9bbc  EUUU.UUTUU.U
	defb 059h,0a4h,066h,065h,059h,0a5h,099h,0a5h,0a6h,095h,069h,099h	; 9bc8  Y.feY.....i.
	defb 056h,055h,06dh,065h,069h,065h,066h,055h,0b5h,095h,06dh,065h	; 9bd4  VUmeiefU..me
	defb 065h,094h,06dh,095h,066h,054h,095h,096h,0d9h,055h,0b6h,055h	; 9be0  e.m.fT...U.U
	defb 056h,055h,066h,065h,055h,051h,066h,055h,099h,095h,066h,065h	; 9bec  VUfeUQfU..fe
	defb 015h,055h,055h,054h,059h,055h,055h,055h,055h,055h,055h,055h	; 9bf8  .UUTYUUUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c04  ............
	defb 054h,059h,095h,069h,094h,065h,051h,0a6h,055h,099h,095h,066h	; 9c10  TY.i.eQ.U..f
	defb 055h,066h,055h,099h,055h,07ah,056h,065h,056h,099h,055h,099h	; 9c1c  UfU.UzVeV.U.
	defb 055h,0a6h,065h,0b5h,095h,0d9h,056h,0d6h,05ah,0d5h,096h,0a6h	; 9c28  U.e...V.Z...
	defb 055h,0b6h,054h,0d9h,052h,065h,057h,065h,04bh,059h,052h,0e5h	; 9c34  U.T.ReWeKYR.
	defb 055h,096h,054h,096h,051h,055h,052h,059h,049h,056h,052h,055h	; 9c40  U.T.QURYIVRU
	defb 054h,055h,055h,055h,055h,055h,051h,055h,055h,055h,055h,055h	; 9c4c  TUUUUUQUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c58  ............
	defb 045h,055h,055h,055h,019h,055h,055h,054h,05ah,065h,015h,055h	; 9c64  EUUU.UUTZe.U
	defb 01ah,069h,066h,065h,059h,0a5h,066h,095h,09bh,095h,069h,099h	; 9c70  .ifeY.f...i.
	defb 015h,095h,06dh,065h,069h,065h,065h,055h,0b9h,075h,06dh,065h	; 9c7c  ..meieeU.ume
	defb 065h,095h,06dh,095h,066h,054h,099h,056h,0b7h,099h,0b6h,056h	; 9c88  e.m.fT.V...V
	defb 055h,095h,066h,065h,055h,051h,065h,055h,099h,065h,066h,065h	; 9c94  U.feUQeU.efe
	defb 005h,055h,015h,054h,059h,055h,055h,055h,055h,055h,055h,055h	; 9ca0  .U.TYUUUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9cac  ............
	defb 054h,059h,095h,055h,054h,065h,051h,0a6h,055h,099h,095h,065h	; 9cb8  TY.UTeQ.U..e
	defb 095h,066h,055h,065h,095h,05ah,056h,065h,056h,099h,055h,09bh	; 9cc4  .fUe.ZVeV.U.
	defb 065h,0a6h,065h,099h,055h,0b9h,056h,0d6h,05ah,0d5h,096h,09dh	; 9cd0  e.e.U.V.Z...
	defb 055h,0b6h,054h,096h,052h,065h,057h,065h,04bh,059h,052h,0e5h	; 9cdc  U.T.ReWeKYR.
	defb 055h,096h,054h,099h,051h,0d5h,052h,059h,049h,056h,052h,059h	; 9ce8  U.T.Q.RYIVRY
	defb 054h,055h,055h,055h,055h,055h,051h,055h,055h,055h,055h,055h	; 9cf4  TUUUUUQUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d00  ............
	defb 055h,055h,055h,055h,019h,054h,056h,050h,055h,055h,015h,055h	; 9d0c  UUUU.TVPUU.U
	defb 059h,0a4h,066h,065h,059h,0a5h,099h,055h,09bh,095h,069h,099h	; 9d18  Y.feY..U..i.
	defb 056h,055h,06dh,065h,069h,065h,0a6h,055h,0a6h,095h,06dh,065h	; 9d24  VUmeie.U..me
	defb 065h,094h,06dh,095h,066h,051h,065h,056h,0deh,065h,0b6h,056h	; 9d30  e.m.fQeV.e.V
	defb 056h,055h,066h,065h,055h,051h,099h,055h,099h,095h,066h,065h	; 9d3c  VUfeUQ.U..fe
	defb 055h,055h,055h,054h,059h,055h,069h,055h,055h,055h,055h,055h	; 9d48  UUUTYUiUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d54  ............
	defb 054h,059h,095h,055h,054h,065h,051h,0a6h,055h,099h,095h,065h	; 9d60  TY.UTeQ.U..e
	defb 0a5h,066h,055h,065h,095h,05ah,056h,065h,056h,099h,055h,0a7h	; 9d6c  .fUe.ZVeV.U.
	defb 065h,0a6h,065h,099h,055h,099h,056h,0d6h,05ah,0d5h,096h,0a9h	; 9d78  e.e.U.V.Z...
	defb 011h,0b6h,054h,0b6h,052h,065h,057h,065h,04bh,059h,052h,0e5h	; 9d84  ..T.ReWeKYR.
	defb 055h,096h,054h,099h,051h,055h,052h,059h,049h,056h,052h,055h	; 9d90  U.T.QURYIVRU
	defb 064h,055h,055h,055h,055h,055h,051h,055h,055h,055h,055h,055h	; 9d9c  dUUUUUQUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9da8  ............
	defb 055h,055h,055h,055h,019h,055h,055h,054h,055h,055h,015h,055h	; 9db4  UUUU.UUTUU.U
	defb 059h,0a4h,066h,065h,059h,0a5h,066h,095h,0a6h,095h,069h,099h	; 9dc0  Y.feY.f...i.
	defb 056h,055h,06dh,065h,069h,065h,065h,055h,0b5h,095h,06dh,05eh	; 9dcc  VUmeieeU..m^
	defb 065h,094h,06dh,095h,066h,054h,099h,056h,0d9h,059h,0b6h,055h	; 9dd8  e.m.fT.V.Y.U
	defb 056h,055h,066h,065h,055h,051h,065h,055h,099h,095h,066h,065h	; 9de4  VUfeUQeU..fe
	defb 015h,055h,055h,054h,059h,055h,055h,055h,055h,055h,055h,055h	; 9df0  .UUTYUUUUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; 9dfc  ............
	defb 015h,065h,055h,040h,041h,050h,065h,055h,011h,000h,095h,055h	; 9e08  .eU@APeU...U
	defb 055h,096h,059h,050h,046h,025h,055h,056h,051h,002h,049h,055h	; 9e14  U.YPF%UVQ.IU
	defb 065h,065h,095h,055h,054h,015h,059h,055h,011h,044h,044h,099h	; 9e20  ee.UT.YU.DD.
	defb 011h,095h,055h,055h,019h,062h,055h,095h,056h,011h,014h,055h	; 9e2c  ..UU.bU.V..U
	defb 016h,055h,055h,055h,025h,016h,055h,055h,095h,046h,049h,059h	; 9e38  .UUU%.UU.FIY
	defb 044h,054h,050h,051h,010h,014h,045h,049h,015h,051h,015h,054h	; 9e44  DTPQ..EI.Q.T

; ----------------------------------------------------------------------
; DATOS pieza_2D: Pieza de decorado 0x2D: 48 x 82 puntos, dos bits por punto
;   0x9e50..0xa000  (432 bytes)
DATA_pieza_2D:
	defb 000h,000h,000h,015h,055h,055h,055h,055h,055h,000h,000h,000h	; 9e50  ....UUUUU...
	defb 000h,000h,000h,05ah,0d2h,0adh,02ah,0d1h,0a5h,000h,000h,000h	; 9e5c  ...Z..*.....
	defb 000h,000h,000h,069h,0d5h,09dh,059h,0d5h,099h,000h,000h,000h	; 9e68  ...i..Y.....
	defb 000h,000h,000h,066h,059h,0a5h,09ah,05ah,099h,000h,000h,000h	; 9e74  ...fY..Z....
	defb 000h,000h,000h,05ah,099h,0a9h,0aah,099h,0a9h,000h,000h,000h	; 9e80  ...Z........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9e8c  ............
	defb 015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; 9e98  .UUUUUUUUUUU
	defb 05ah,0d2h,0adh,02ah,0d2h,0adh,02ah,0d2h,0adh,02ah,0d1h,0a5h	; 9ea4  Z..*..*..*..
	defb 069h,0d5h,09dh,059h,0d5h,09dh,059h,0d5h,09dh,059h,0d5h,099h	; 9eb0  i..Y..Y..Y..
	defb 066h,059h,0a5h,096h,059h,0a5h,096h,059h,0a5h,09ah,05ah,099h	; 9ebc  fY..Y..Y..Z.
	defb 05ah,099h,0a9h,0aah,099h,0a9h,0aah,099h,0a9h,0aah,099h,0a9h	; 9ec8  Z...........
	defb 015h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,051h	; 9ed4  .UUUUUUUUUUQ
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ee0  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9eec  ............
	defb 01eh,079h,0e6h,000h,000h,000h,000h,000h,008h,0e7h,09eh,040h	; 9ef8  .y.........@
	defb 005h,096h,055h,004h,041h,011h,044h,044h,045h,059h,059h,040h	; 9f04  ..U.A.DDEYY@
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9f10  ............
	defb 001h,096h,080h,000h,000h,000h,000h,000h,000h,01ah,05ah,000h	; 9f1c  ..........Z.
	defb 001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h	; 9f28  ..P........@
	defb 000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h	; 9f34  .iP.........
	defb 001h,05fh,040h,000h,000h,000h,000h,000h,000h,015h,0f4h,000h	; 9f40  ._@.........
	defb 001h,056h,040h,000h,000h,000h,000h,000h,000h,015h,069h,000h	; 9f4c  .V@.......i.
	defb 002h,096h,080h,000h,000h,000h,000h,000h,000h,00ah,05ah,000h	; 9f58  ..........Z.
	defb 001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h	; 9f64  ..P........@
	defb 000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h	; 9f70  .iP.........
	defb 001h,05fh,040h,000h,000h,000h,000h,000h,000h,015h,0f4h,000h	; 9f7c  ._@.........
	defb 001h,056h,040h,000h,000h,000h,000h,000h,000h,015h,069h,000h	; 9f88  .V@.......i.
	defb 002h,096h,080h,000h,000h,000h,000h,000h,000h,00ah,05ah,000h	; 9f94  ..........Z.
	defb 001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h	; 9fa0  ..P........@
	defb 000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h	; 9fac  .iP.........
	defb 001h,05fh,040h,000h,000h,000h,000h,000h,000h,015h,0f4h,000h	; 9fb8  ._@.........
	defb 001h,056h,040h,000h,000h,000h,000h,000h,000h,015h,069h,000h	; 9fc4  .V@.......i.
	defb 002h,096h,080h,000h,000h,000h,000h,000h,000h,00ah,05ah,000h	; 9fd0  ..........Z.
	defb 001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h	; 9fdc  ..P........@
	defb 000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h	; 9fe8  .iP.........
	defb 001h,05fh,040h,000h,000h,000h,000h,000h,000h,015h,0f4h,000h	; 9ff4  ._@.........
