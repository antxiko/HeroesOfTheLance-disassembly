; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x19
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS heroe_4_08_2: Tanis, dibujo 0x08: 45 filas; de cada una, hueco, bytes
;   y puntos (sigue)
;   0xa000..0xa00b  (11 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x19: Tanis, Tasslehoff =====
; ----------------------------------------------------------------------
DATA_heroe_4_08_2:
	defb 002h,005h,055h,004h,002h,005h,055h,005h,002h,055h,050h	; a000  ..U...U..UP

; ----------------------------------------------------------------------
; DATOS heroe_4_09: Tanis, dibujo 0x09: 44 filas; de cada una, hueco, bytes y
;   puntos
;   0xa00b..0xa227  (540 bytes)
DATA_heroe_4_09:
	defb 002h,02ch,00bh,004h,050h,055h,058h,050h,00bh,004h,005h,057h,057h,075h,00bh,004h	; a00b  .,..PUXP...WWu..
	defb 085h,055h,058h,0cch,00ah,005h,058h,055h,058h,05ch,055h,009h,006h,005h,055h,055h	; a01b  .UX...XUX\U...UU
	defb 05dh,08dh,0cch,00ah,005h,055h,088h,058h,0ddh,085h,00ah,005h,058h,055h,0d8h,0d8h	; a02b  ]....U.X....XU..
	defb 0d8h,00ah,004h,055h,05dh,0ddh,085h,003h,00bh,002h,077h,077h,071h,000h,000h,000h	; a03b  ...U].....wwq...
	defb 012h,027h,077h,082h,002h,016h,077h,077h,077h,077h,077h,011h,010h,001h,027h,052h	; a04b  .'w...wwwww...'R
	defb 08dh,082h,000h,000h,000h,000h,000h,000h,000h,000h,03eh,0e0h,002h,016h,027h,077h	; a05b  ..........>...'w
	defb 077h,077h,077h,077h,072h,027h,075h,088h,0ddh,085h,000h,000h,000h,000h,000h,000h	; a06b  wwwwr'u.........
	defb 000h,00eh,0eeh,063h,002h,016h,077h,077h,077h,077h,077h,077h,077h,077h,075h,085h	; a07b  ...c..wwwwwwwwu.
	defb 0ddh,085h,000h,000h,000h,000h,000h,000h,00eh,0e2h,023h,010h,001h,016h,022h,077h	; a08b  ..........#..."w
	defb 077h,077h,077h,077h,077h,077h,072h,055h,055h,085h,085h,000h,000h,000h,000h,000h	; a09b  wwwwwwrUU.......
	defb 000h,0e2h,023h,061h,000h,016h,002h,077h,077h,077h,077h,077h,077h,077h,077h,025h	; a0ab  ..#a...wwwwwwww%
	defb 055h,088h,085h,085h,000h,000h,000h,000h,000h,0eeh,023h,061h,000h,016h,007h,077h	; a0bb  U.........#a...w
	defb 077h,077h,077h,077h,077h,077h,077h,015h,058h,058h,058h,0d5h,000h,000h,000h,000h	; a0cb  wwwwwww.XXX.....
	defb 0eeh,022h,036h,010h,000h,015h,077h,077h,077h,077h,077h,077h,077h,077h,077h,015h	; a0db  ."6...wwwwwwwww.
	defb 055h,088h,085h,0d5h,000h,000h,000h,00eh,0e2h,033h,010h,000h,014h,077h,077h,077h	; a0eb  U........3...www
	defb 027h,072h,022h,022h,022h,072h,012h,055h,053h,033h,055h,000h,0a0h,006h,062h,023h	; a0fb  'r"""r.US3U...b#
	defb 031h,000h,013h,017h,077h,077h,027h,022h,022h,022h,012h,011h,011h,015h,085h,033h	; a10b  1...ww'""".....3
	defb 0cch,000h,0aah,061h,013h,031h,000h,012h,001h,077h,077h,072h,022h,022h,021h,011h	; a11b  ...a.1...wwr""!.
	defb 011h,011h,015h,055h,03dh,0ddh,063h,05ah,012h,021h,001h,011h,017h,077h,072h,022h	; a12b  ...U=.cZ.!...wr"
	defb 022h,011h,011h,011h,021h,011h,022h,055h,0ddh,06ch,0d5h,0a2h,010h,001h,010h,007h	; a13b  "...!."U.l......
	defb 077h,072h,022h,021h,011h,011h,011h,021h,011h,011h,011h,058h,038h,0ddh,08ah,001h	; a14b  wr"!...!...X8...
	defb 00fh,001h,077h,072h,022h,021h,011h,011h,012h,012h,027h,037h,011h,0d8h,080h,055h	; a15b  ..wr"!....'7...U
	defb 002h,00ch,077h,077h,022h,022h,011h,011h,012h,012h,072h,017h,017h,088h,002h,00bh	; a16b  ..ww""....r.....
	defb 017h,077h,072h,022h,021h,011h,011h,021h,037h,027h,010h,003h,00ah,077h,015h,012h	; a17b  .wr"!..!7'...w..
	defb 011h,011h,051h,072h,077h,071h,017h,003h,00ah,017h,015h,051h,011h,011h,058h,072h	; a18b  ..Qrwq.....Q..Xr
	defb 077h,011h,077h,003h,00bh,005h,055h,055h,011h,011h,0dch,0d7h,031h,027h,025h,050h	; a19b  w.w...UU....1'%P
	defb 003h,00bh,055h,088h,055h,051h,015h,0dch,0d8h,077h,0ddh,0cdh,050h,003h,00bh,055h	; a1ab  ..U.UQ...w..P..U
	defb 055h,055h,0c1h,05dh,0c8h,0d5h,005h,08dh,0dch,0d0h,003h,00bh,055h,000h,055h,0dch	; a1bb  UU.]........U.U.
	defb 08dh,0cch,0d5h,000h,058h,0dch,0d8h,003h,00bh,050h,000h,000h,0ddh,08ch,0cdh,050h	; a1cb  ....X....P.....P
	defb 000h,005h,0dch,0d8h,006h,008h,08dh,0dch,085h,000h,000h,000h,08dh,0c8h,006h,008h	; a1db  ................
	defb 08dh,0ddh,050h,000h,000h,000h,05dh,0c5h,006h,008h,00dh,0d5h,000h,000h,000h,000h	; a1eb  ..P...].........
	defb 055h,055h,00ch,002h,058h,055h,00ch,002h,058h,055h,00ch,002h,008h,055h,00ch,003h	; a1fb  UU..XU..XU...U..
	defb 005h,055h,010h,00ch,004h,001h,055h,050h,055h,00dh,003h,058h,055h,055h,00dh,003h	; a20b  .U....UPU..XUU..
	defb 058h,055h,055h,00dh,002h,055h,055h,00dh,001h,055h,01ah,000h	; a21b  XUU..UU..U..

; ----------------------------------------------------------------------
; DATOS heroe_4_0A: Tanis, dibujo 0x0A: 45 filas; de cada una, hueco, bytes y
;   puntos
;   0xa227..0xa3e3  (444 bytes)
DATA_heroe_4_0A:
	defb 001h,02dh,00ch,003h,055h,058h,050h,00bh,004h,005h,087h,057h,075h,00bh,004h,058h	; a227  .-..UXP....Wu..X
	defb 055h,058h,0cch,00ah,005h,005h,055h,058h,05ch,055h,00ah,005h,055h,085h,05dh,08dh	; a237  UX....UX\U..U.].
	defb 0cch,009h,006h,005h,085h,058h,058h,0ddh,085h,00ah,005h,058h,055h,0d8h,0d8h,0d8h	; a247  .....XX....XU...
	defb 008h,006h,001h,077h,077h,055h,0ddh,085h,008h,006h,017h,077h,077h,052h,0ddh,085h	; a257  ...wwU.....wwR..
	defb 007h,007h,001h,077h,077h,071h,022h,028h,085h,006h,008h,001h,077h,077h,077h,085h	; a267  ...wwq"(....www.
	defb 0d8h,052h,027h,001h,00dh,001h,077h,071h,000h,000h,011h,077h,077h,021h,01dh,0d8h	; a277  .R'...wq...ww!..
	defb 058h,022h,001h,00dh,007h,077h,077h,077h,077h,077h,077h,072h,011h,05dh,0d8h,055h	; a287  X"...wwwwwwr.].U
	defb 057h,001h,00dh,007h,077h,077h,077h,077h,077h,077h,022h,015h,05dh,085h,088h,052h	; a297  W...wwwwww".]..R
	defb 001h,00dh,002h,077h,077h,077h,077h,077h,022h,022h,018h,085h,085h,088h,052h,001h	; a2a7  ...wwwww""....R.
	defb 00dh,002h,077h,077h,077h,077h,072h,022h,022h,015h,088h,0d5h,085h,050h,002h,00ch	; a2b7  ..wwwwr""....P..
	defb 027h,077h,077h,077h,072h,022h,021h,018h,085h,0d5h,085h,020h,002h,00ch,017h,077h	; a2c7  'wwwr"!.... ...w
	defb 077h,077h,072h,022h,011h,015h,033h,055h,035h,050h,002h,00eh,027h,077h,077h,077h	; a2d7  wwr"..3U5P..'www
	defb 072h,021h,011h,015h,033h,0cch,0d5h,055h,00ah,0a0h,002h,00fh,017h,077h,077h,077h	; a2e7  r!..3..U.....www
	defb 022h,011h,010h,000h,053h,0ddh,0d5h,055h,050h,0a5h,050h,002h,016h,001h,077h,077h	; a2f7  "...S..UP.P...ww
	defb 022h,022h,011h,000h,001h,015h,05dh,0dch,033h,085h,0a6h,066h,066h,0eeh,0eeh,0eeh	; a307  ""....].3..ff...
	defb 0eeh,0eeh,0e2h,002h,016h,001h,012h,022h,022h,011h,011h,000h,001h,012h,015h,083h	; a317  ......."".......
	defb 0cdh,0d5h,0a1h,011h,011h,011h,011h,011h,011h,011h,0e6h,003h,015h,011h,011h,011h	; a327  ................
	defb 011h,010h,000h,011h,077h,021h,010h,08dh,0d5h,0a2h,022h,033h,033h,033h,033h,066h	; a337  ....w!...."3333f
	defb 063h,032h,003h,00dh,001h,011h,011h,010h,000h,001h,017h,073h,017h,070h,055h,050h	; a347  c2.........s.pUP
	defb 0a8h,004h,00ch,001h,011h,000h,000h,017h,027h,031h,027h,000h,000h,00ah,0a0h,008h	; a357  ........'1'.....
	defb 004h,017h,037h,017h,071h,008h,004h,002h,071h,077h,071h,008h,004h,002h,057h,071h	; a367  ..7.q...qwq...Wq
	defb 028h,009h,003h,05dh,0dch,085h,009h,003h,058h,0dch,085h,009h,003h,008h,0dch,0c8h	; a377  (..]....X.......
	defb 009h,003h,008h,08ch,0d5h,009h,003h,005h,08dh,0cch,006h,006h,008h,080h,055h,055h	; a387  ..............UU
	defb 08dh,0ddh,006h,006h,085h,055h,085h,058h,05dh,0d8h,006h,006h,055h,055h,058h,055h	; a397  .....U.X]...UUXU
	defb 088h,0d8h,006h,006h,058h,055h,055h,055h,085h,088h,006h,006h,055h,010h,000h,005h	; a3a7  ....XUUU....U...
	defb 055h,050h,006h,005h,055h,000h,000h,005h,055h,006h,005h,051h,000h,000h,005h,055h	; a3b7  UP..U...U..Q...U
	defb 006h,005h,050h,000h,000h,005h,055h,009h,003h,005h,085h,050h,009h,003h,005h,055h	; a3c7  ..P...U....P...U
	defb 080h,009h,003h,005h,055h,055h,009h,004h,005h,055h,055h,055h	; a3d7  ....UU...UUU

; ----------------------------------------------------------------------
; DATOS heroe_4_0B: Tanis, dibujo 0x0B: 45 filas; de cada una, hueco, bytes y
;   puntos
;   0xa3e3..0xa5d7  (500 bytes)
DATA_heroe_4_0B:
	defb 001h,02dh,00bh,004h,050h,055h,058h,050h,00bh,004h,005h,057h,057h,075h,00bh,004h	; a3e3  .-..PUXP...WWu..
	defb 085h,055h,058h,0cch,00ah,005h,058h,055h,058h,05ch,055h,009h,006h,005h,055h,055h	; a3f3  .UX...XUX\U...UU
	defb 05dh,08dh,0cch,00ah,005h,055h,088h,058h,0ddh,085h,00ah,005h,058h,055h,0d8h,0d8h	; a403  ]....U.X....XU..
	defb 0d8h,007h,007h,001h,017h,077h,077h,055h,0ddh,088h,006h,008h,077h,077h,077h,077h	; a413  .....wwU....wwww
	defb 077h,077h,07ch,077h,006h,008h,077h,077h,072h,015h,0dch,0c5h,077h,077h,005h,009h	; a423  ww|w..wwr...ww..
	defb 017h,077h,072h,021h,058h,08ch,088h,037h,057h,004h,00ah,017h,077h,077h,072h,015h	; a433  .wr!X..7W...wwr.
	defb 088h,0c8h,088h,037h,055h,003h,00bh,001h,017h,077h,077h,021h,015h,08ch,085h,088h	; a443  ...7U....ww!....
	defb 023h,055h,002h,00ch,017h,077h,077h,077h,022h,011h,058h,085h,058h,08dh,025h,058h	; a453  #U...www".X.X.%X
	defb 000h,00eh,077h,011h,077h,077h,077h,072h,021h,011h,033h,085h,055h,085h,022h,055h	; a463  ..w.wwwr!.3.U."U
	defb 000h,00fh,077h,077h,077h,077h,072h,022h,011h,013h,033h,051h,058h,0d5h,022h,055h	; a473  ..wwwwr"..3QX."U
	defb 080h,000h,011h,017h,077h,077h,077h,022h,022h,011h,011h,05dh,0d5h,015h,085h,025h	; a483  ....www""..]...%
	defb 058h,058h,000h,055h,000h,012h,017h,077h,077h,077h,022h,022h,011h,011h,055h,0ddh	; a493  XX.U...www""..U.
	defb 055h,058h,021h,055h,085h,033h,0ddh,080h,000h,012h,007h,077h,072h,077h,022h,021h	; a4a3  UX!U.3.....wrw"!
	defb 011h,011h,011h,05ch,035h,085h,0a5h,005h,058h,0c3h,0ddh,080h,000h,011h,001h,077h	; a4b3  ...\5...X......w
	defb 077h,027h,022h,011h,011h,011h,011h,053h,0cch,02ah,021h,000h,05dh,035h,055h,001h	; a4c3  w'"....S.*!.]5U.
	defb 00ch,017h,077h,072h,022h,011h,011h,011h,011h,015h,0cdh,05ah,011h,001h,00dh,001h	; a4d3  ..wr"......Z....
	defb 077h,022h,021h,010h,011h,011h,011h,015h,0ddh,0a6h,066h,020h,002h,00dh,017h,072h	; a4e3  w"!.......f ...r
	defb 021h,011h,011h,011h,011h,015h,055h,0a1h,016h,0e6h,010h,002h,00eh,007h,077h,021h	; a4f3  !.....U.......w!
	defb 011h,011h,011h,011h,037h,071h,0a2h,032h,011h,06eh,062h,002h,00fh,001h,077h,022h	; a503  ....7q.2.nb...w"
	defb 011h,011h,021h,071h,073h,011h,0a7h,071h,033h,021h,06eh,0e2h,003h,00fh,017h,077h	; a513  ..!qs..q3!n....w
	defb 011h,012h,011h,077h,011h,075h,07dh,0ddh,051h,033h,021h,016h,0e2h,004h,00fh,017h	; a523  ...w.u}.Q3!.....
	defb 071h,012h,011h,073h,012h,027h,0dch,0cdh,0d5h,001h,033h,032h,016h,0eeh,005h,00fh	; a533  q..s.'....32....
	defb 017h,011h,011h,010h,057h,075h,0ddh,0cch,0cdh,000h,000h,013h,032h,016h,0e6h,006h	; a543  ....Wu......2...
	defb 00eh,001h,000h,005h,058h,085h,058h,0dch,0cdh,000h,000h,000h,013h,033h,022h,008h	; a553  ....X.X......3".
	defb 007h,005h,08dh,085h,058h,08dh,0cch,050h,008h,007h,005h,08dh,0d8h,050h,058h,0cdh	; a563  ....X..P.....PX.
	defb 080h,008h,007h,005h,08dh,0d8h,050h,025h,088h,080h,008h,007h,005h,05dh,085h,005h	; a573  ......P%.....]..
	defb 0d8h,0cdh,050h,008h,006h,055h,0ddh,085h,05dh,0cdh,0d5h,008h,006h,05dh,0d5h,050h	; a583  ..P..U..]....].P
	defb 055h,0ddh,0d0h,008h,005h,05dh,0d5h,005h,055h,055h,008h,004h,055h,055h,055h,055h	; a593  U....]..UU..UUUU
	defb 007h,005h,005h,055h,050h,058h,055h,007h,005h,005h,055h,005h,055h,080h,007h,005h	; a5a3  ...UPXU...U.U...
	defb 055h,055h,005h,055h,055h,007h,005h,055h,050h,000h,055h,055h,006h,007h,005h,058h	; a5b3  UU.UU..UP.UU...X
	defb 050h,000h,000h,055h,050h,006h,003h,005h,085h,050h,006h,003h,005h,055h,085h,007h	; a5c3  P..UP....P...U..
	defb 003h,055h,055h,055h	; a5d3

; ----------------------------------------------------------------------
; DATOS heroe_4_0C: Tanis, dibujo 0x0C: 45 filas; de cada una, hueco, bytes y
;   puntos
;   0xa5d7..0xa7d0  (505 bytes)
DATA_heroe_4_0C:
	defb 001h,02dh,00ch,003h,055h,055h,050h,00ch,003h,075h,077h,075h,00bh,004h,005h,058h	; a5d7  .-..UUP..uwu...X
	defb 058h,0cch,00bh,004h,085h,058h,05ch,055h,00bh,004h,055h,05dh,08dh,0cch,00ah,005h	; a5e7  X....X\U..U]....
	defb 055h,085h,058h,0ddh,085h,00ah,005h,058h,055h,0d8h,0d8h,0d8h,008h,006h,017h,077h	; a5f7  U.X....XU......w
	defb 077h,055h,0ddh,088h,006h,008h,017h,077h,077h,077h,077h,077h,07ch,077h,004h,00ah	; a607  wU.....wwwww|w..
	defb 017h,077h,077h,077h,072h,015h,0dch,0c5h,077h,077h,004h,00ah,017h,077h,077h,077h	; a617  .wwwr...ww...www
	defb 021h,058h,08ch,088h,053h,075h,002h,00ch,001h,017h,077h,077h,077h,072h,015h,088h	; a627  !X..Su....wwwr..
	defb 0d8h,088h,083h,075h,002h,00ch,077h,077h,077h,077h,077h,021h,015h,088h,08dh,058h	; a637  ...u..wwwww!...X
	defb 082h,035h,001h,00dh,001h,077h,077h,077h,077h,072h,011h,058h,085h,055h,088h,0d2h	; a647  .5...wwwwr.X.U..
	defb 055h,001h,00eh,077h,077h,077h,077h,077h,022h,011h,033h,085h,055h,088h,052h,025h	; a657  U..wwwww".3.U.R%
	defb 050h,000h,012h,007h,077h,077h,077h,077h,072h,021h,013h,033h,051h,058h,08dh,052h	; a667  P...wwwwr!.3QX.R
	defb 025h,058h,000h,005h,050h,000h,012h,017h,077h,077h,077h,077h,022h,011h,011h,05dh	; a677  %X..P...wwww"..]
	defb 051h,058h,085h,052h,055h,085h,085h,03dh,0d8h,000h,012h,017h,077h,077h,072h,022h	; a687  QX.RU..=....wwr"
	defb 021h,012h,011h,05dh,0d5h,055h,058h,082h,005h,058h,08ch,033h,0d8h,000h,012h,077h	; a697  !..].UX..X.3...w
	defb 077h,077h,077h,022h,012h,021h,011h,015h,0c3h,055h,088h,052h,000h,058h,0ddh,035h	; a6a7  www".!...U.R.X.5
	defb 055h,000h,00eh,077h,077h,077h,077h,072h,022h,011h,011h,015h,03ch,0c2h,05ah,022h	; a6b7  U..wwwwr"...<.Z"
	defb 010h,000h,00eh,017h,077h,077h,077h,072h,021h,011h,011h,011h,05ch,0d8h,0a5h,071h	; a6c7  ....wwwr!...\..q
	defb 010h,000h,00dh,017h,077h,077h,077h,022h,011h,011h,011h,011h,05dh,0dah,021h,071h	; a6d7  ....www"....].!q
	defb 001h,00dh,017h,077h,072h,021h,011h,011h,011h,011h,015h,05ah,012h,021h,055h,002h	; a6e7  ...wr!.....Z.!U.
	defb 00dh,077h,077h,021h,011h,011h,011h,011h,037h,0a2h,021h,016h,018h,050h,002h,00dh	; a6f7  .ww!....7.!..P..
	defb 017h,077h,022h,011h,011h,021h,071h,073h,01dh,0d2h,021h,0eeh,015h,002h,00eh,001h	; a707  .w"..!qs..!.....
	defb 077h,077h,011h,012h,011h,077h,011h,077h,0ddh,0d2h,011h,0eeh,010h,003h,00dh,011h	; a717  ww...w.w........
	defb 077h,071h,011h,021h,073h,012h,021h,058h,085h,052h,01eh,0e1h,004h,00dh,011h,011h	; a727  wq.!s.!X.R......
	defb 011h,055h,032h,055h,000h,000h,058h,05dh,021h,01eh,0e1h,006h,00ch,005h,088h,055h	; a737  .U2U..X]!......U
	defb 055h,000h,000h,085h,055h,0d5h,031h,01eh,0e1h,006h,00ch,005h,08dh,0d8h,055h,000h	; a747  U...U.1.......U.
	defb 008h,055h,055h,000h,003h,032h,0e1h,006h,00dh,005h,08dh,0d8h,050h,000h,005h,055h	; a757  .UU..2......P..U
	defb 055h,000h,000h,033h,06eh,030h,006h,00dh,005h,05dh,0d8h,050h,000h,055h,055h,000h	; a767  U..3n0...].P.UU.
	defb 000h,000h,000h,036h,0e0h,006h,007h,05dh,08ch,088h,050h,005h,085h,050h,006h,007h	; a777  ...6...]..P..P..
	defb 0dch,0d8h,085h,000h,055h,058h,050h,005h,008h,005h,0dch,0d8h,050h,000h,055h,055h	; a787  ....UXP.....P.UU
	defb 055h,005h,009h,055h,0ddh,0d5h,000h,000h,005h,055h,055h,050h,005h,009h,055h,055h	; a797  U..U.....UUP..UU
	defb 050h,000h,000h,000h,005h,055h,055h,004h,003h,005h,058h,055h,004h,003h,055h,055h	; a7a7  P....UU...XU..UU
	defb 050h,004h,002h,055h,085h,004h,002h,055h,085h,004h,002h,055h,055h,004h,002h,005h	; a7b7  P..U...U...UU...
	defb 055h,004h,002h,005h,055h,005h,002h,055h,050h	; a7c7  U...U..UP

; ----------------------------------------------------------------------
; DATOS heroe_4_0D: Tanis, dibujo 0x0D: 44 filas; de cada una, hueco, bytes y
;   puntos
;   0xa7d0..0xa9f3  (547 bytes)
DATA_heroe_4_0D:
	defb 002h,02ch,00bh,004h,050h,055h,058h,050h,00bh,004h,005h,087h,057h,075h,00bh,004h	; a7d0  .,..PUXP....Wu..
	defb 058h,055h,058h,0cch,00ah,005h,058h,055h,058h,05ch,055h,009h,006h,005h,058h,055h	; a7e0  XUX...XUX\U...XU
	defb 05dh,08dh,0cch,00ah,005h,058h,058h,058h,0ddh,085h,004h,00bh,017h,077h,010h,000h	; a7f0  ]....XXX.....w..
	defb 000h,000h,058h,055h,0d8h,0d8h,0d8h,002h,00ch,001h,017h,077h,077h,070h,000h,000h	; a800  ..XU.......wwp..
	defb 000h,055h,055h,0ddh,085h,002h,00ch,017h,077h,077h,077h,071h,000h,000h,001h,077h	; a810  .UU.....wwwq...w
	defb 052h,0ddh,085h,001h,00dh,001h,077h,077h,077h,077h,077h,011h,011h,077h,071h,022h	; a820  R.....wwwww..wq"
	defb 028h,052h,001h,00dh,012h,077h,077h,077h,072h,027h,077h,077h,077h,085h,0d8h,052h	; a830  (R...wwwr'www..R
	defb 075h,000h,00eh,001h,077h,077h,077h,072h,072h,027h,027h,027h,077h,01dh,0d8h,058h	; a840  u...wwwrr'''w..X
	defb 025h,000h,00eh,017h,077h,077h,077h,022h,077h,072h,072h,077h,072h,05dh,0d8h,055h	; a850  %...www"wrrwr].U
	defb 075h,000h,00eh,077h,077h,072h,072h,077h,077h,077h,077h,077h,025h,05dh,085h,088h	; a860  u..wwrrwwwww%]..
	defb 052h,000h,00eh,077h,077h,077h,027h,077h,077h,077h,077h,077h,015h,085h,085h,088h	; a870  R..www'wwwww....
	defb 052h,000h,00eh,017h,077h,077h,027h,077h,022h,027h,077h,077h,015h,088h,0d5h,085h	; a880  R...ww'w"'ww....
	defb 055h,000h,00eh,001h,077h,077h,077h,072h,021h,012h,077h,071h,012h,085h,0d5h,085h	; a890  U...wwwr!.wq....
	defb 025h,001h,00dh,017h,077h,077h,022h,011h,012h,012h,011h,011h,033h,055h,035h,05ch	; a8a0  %...ww".....3U5\
	defb 001h,00dh,007h,077h,077h,022h,011h,011h,011h,011h,011h,033h,0cch,0d5h,055h,001h	; a8b0  ...ww".....3..U.
	defb 010h,001h,077h,077h,022h,011h,011h,011h,012h,011h,053h,0ddh,0d5h,055h,050h,05ah	; a8c0  ..ww".....S..UPZ
	defb 050h,002h,00fh,077h,077h,022h,011h,011h,011h,011h,021h,015h,05dh,0dch,033h,085h	; a8d0  P..ww"....!.].3.
	defb 0adh,080h,002h,00fh,017h,077h,021h,011h,011h,011h,012h,012h,012h,015h,083h,0cdh	; a8e0  .....w!.........
	defb 0d5h,0adh,080h,002h,00fh,077h,072h,021h,011h,010h,000h,021h,012h,071h,021h,017h	; a8f0  .....wr!...!.q!.
	defb 08dh,0d5h,0a6h,062h,002h,010h,017h,072h,011h,010h,000h,000h,011h,012h,071h,031h	; a900  ...b...r......q1
	defb 077h,015h,055h,0a1h,06eh,061h,002h,012h,001h,071h,021h,000h,000h,002h,017h,017h	; a910  w.U.na...q!.....
	defb 037h,077h,010h,000h,0a2h,033h,032h,016h,0e6h,020h,003h,012h,007h,071h,051h,021h	; a920  7w...32.. ...qQ!
	defb 011h,015h,017h,027h,077h,070h,000h,00ah,000h,013h,032h,016h,0eeh,020h,003h,013h	; a930  ...'wp....2.. ..
	defb 001h,071h,055h,011h,011h,015h,087h,012h,072h,055h,000h,005h,000h,000h,013h,032h	; a940  .qU.....rU.....2
	defb 011h,06eh,0e2h,004h,013h,055h,055h,051h,011h,018h,085h,077h,077h,0cdh,050h,000h	; a950  .n...UUQ...ww.P.
	defb 000h,000h,000h,013h,033h,021h,06eh,0e0h,003h,015h,005h,055h,085h,055h,011h,05dh	; a960  ....3!n....U.U.]
	defb 088h,085h,08dh,0dch,0d0h,000h,000h,000h,000h,000h,001h,033h,021h,06eh,060h,003h	; a970  ...........3!n`.
	defb 015h,005h,055h,055h,05dh,015h,0ddh,088h,050h,058h,0dch,0d8h,000h,000h,000h,000h	; a980  ..UU]...PX......
	defb 000h,000h,001h,033h,032h,020h,003h,00bh,005h,050h,005h,05dh,0d8h,0ddh,085h,000h	; a990  ...32 ...P.]....
	defb 005h,0dch,0d8h,003h,00bh,005h,000h,000h,0ddh,0d8h,0ddh,085h,000h,000h,08ch,0c8h	; a9a0  ................
	defb 006h,008h,08dh,0dch,0d8h,050h,000h,000h,058h,0c5h,006h,008h,008h,0ddh,0d5h,000h	; a9b0  .....P..X.......
	defb 000h,000h,055h,055h,007h,007h,0ddh,050h,000h,000h,000h,058h,055h,00ch,002h,058h	; a9c0  ..UU...P...XU..X
	defb 055h,00ch,002h,008h,055h,00ch,003h,005h,055h,010h,00ch,004h,001h,055h,050h,055h	; a9d0  U...U...U....UPU
	defb 00dh,003h,058h,055h,055h,00dh,003h,058h,055h,055h,00dh,002h,055h,055h,00dh,001h	; a9e0  ..XUU..XUU..UU..
	defb 055h,01ah,000h	; a9f0

; ----------------------------------------------------------------------
; DATOS heroe_4_0E: Tanis, dibujo 0x0E: 45 filas; de cada una, hueco, bytes y
;   puntos
;   0xa9f3..0xabac  (441 bytes)
DATA_heroe_4_0E:
	defb 001h,02dh,00ch,003h,055h,058h,050h,00bh,004h,005h,087h,057h,075h,00bh,004h,058h	; a9f3  .-..UXP....Wu..X
	defb 055h,058h,0cch,00bh,004h,055h,058h,05ch,055h,00ah,005h,008h,055h,05dh,08dh,0cch	; aa03  UX...UX\U...U]..
	defb 00ah,005h,085h,058h,058h,0ddh,085h,00ah,005h,058h,055h,0d8h,0d8h,0d8h,00ah,004h	; aa13  ...XX....XU.....
	defb 075h,05dh,0ddh,085h,008h,006h,017h,077h,072h,027h,077h,082h,007h,007h,017h,077h	; aa23  u].....wr'w....w
	defb 077h,072h,052h,08dh,082h,006h,008h,011h,077h,077h,027h,072h,058h,0ddh,085h,003h	; aa33  wrR.....ww'rX...
	defb 00bh,001h,077h,077h,077h,027h,077h,077h,025h,085h,0ddh,085h,003h,00bh,017h,077h	; aa43  ..www'ww%......w
	defb 072h,077h,077h,077h,022h,055h,055h,085h,085h,002h,00ch,001h,077h,077h,077h,077h	; aa53  rwww"UU.....wwww
	defb 077h,077h,015h,055h,088h,085h,085h,002h,00ch,017h,077h,077h,027h,077h,077h,072h	; aa63  ww.U......ww'wwr
	defb 015h,058h,058h,058h,0d5h,001h,00dh,001h,077h,077h,077h,077h,077h,077h,072h,015h	; aa73  .XXX....wwwwwwr.
	defb 055h,088h,085h,0d5h,002h,00ch,077h,077h,072h,077h,077h,077h,071h,058h,055h,053h	; aa83  U.....wwrwwwqXUS
	defb 033h,055h,002h,00fh,077h,077h,077h,077h,077h,077h,021h,015h,015h,085h,033h,0cch	; aa93  3U..wwwwww!...3.
	defb 000h,000h,0aah,002h,00fh,017h,072h,022h,077h,077h,072h,011h,015h,015h,055h,03dh	; aaa3  ......r"wwr...U=
	defb 0ddh,052h,050h,0a0h,002h,017h,012h,021h,012h,027h,077h,071h,011h,011h,011h,022h	; aab3  .RP....!.'wq..."
	defb 055h,0ddh,0c3h,08ah,0a6h,066h,066h,0eeh,0eeh,0eeh,0eeh,0eeh,0e2h,002h,018h,001h	; aac3  U....ff.........
	defb 011h,011h,027h,077h,011h,011h,011h,011h,011h,011h,058h,03ch,0dah,0a1h,011h,011h	; aad3  ..'w......X<....
	defb 011h,011h,011h,011h,011h,01eh,060h,002h,017h,001h,011h,011h,011h,011h,011h,011h	; aae3  ......`.........
	defb 011h,027h,037h,011h,008h,08dh,0dah,0a2h,022h,033h,033h,033h,033h,036h,063h,032h	; aaf3  .'7....."33336c2
	defb 003h,00eh,011h,011h,011h,011h,011h,011h,011h,072h,011h,011h,000h,005h,055h,0a0h	; ab03  .........r....U.
	defb 003h,00eh,001h,011h,011h,011h,011h,001h,017h,073h,017h,070h,000h,000h,000h,0aah	; ab13  .........s.p....
	defb 004h,009h,001h,011h,000h,000h,017h,027h,031h,027h,070h,008h,004h,017h,037h,011h	; ab23  .......'1'p...7.
	defb 077h,008h,004h,002h,071h,077h,071h,008h,004h,002h,057h,088h,012h,008h,004h,005h	; ab33  w...qwq...W.....
	defb 0ddh,0cch,085h,008h,004h,005h,08dh,0cch,085h,009h,003h,08dh,0cch,080h,009h,003h	; ab43  ................
	defb 088h,0cdh,050h,009h,003h,058h,0dch,0c0h,006h,006h,005h,050h,055h,058h,0ddh,0d0h	; ab53  ..P..X.....PUX..
	defb 006h,006h,055h,055h,055h,018h,0ddh,080h,006h,006h,055h,055h,055h,018h,0ddh,050h	; ab63  ..UUU.....UUU..P
	defb 006h,006h,055h,055h,055h,015h,0d8h,050h,006h,005h,055h,010h,000h,005h,055h,006h	; ab73  ..UUU..P..U...U.
	defb 005h,055h,000h,000h,005h,055h,006h,005h,051h,000h,000h,005h,055h,006h,005h,050h	; ab83  .U...U..Q...U..P
	defb 000h,000h,005h,055h,009h,003h,005h,085h,050h,009h,003h,005h,085h,080h,009h,003h	; ab93  ...U....P.......
	defb 005h,055h,085h,009h,004h,005h,055h,055h,055h	; aba3  .U....UUU

; ----------------------------------------------------------------------
; DATOS heroe_4_0F: Tanis, dibujo 0x0F: 45 filas; de cada una, hueco, bytes y
;   puntos
;   0xabac..0xaddb  (559 bytes)
DATA_heroe_4_0F:
	defb 001h,02dh,00ch,003h,055h,058h,050h,00bh,004h,055h,057h,087h,075h,00bh,004h,055h	; abac  .-..UXP..UW.u..U
	defb 085h,058h,0cch,00ah,005h,005h,058h,058h,05ch,055h,00ah,005h,058h,055h,05dh,08dh	; abbc  .X....XX\U..XU].
	defb 0cch,009h,006h,005h,055h,058h,058h,0ddh,085h,009h,006h,005h,058h,055h,0d8h,0d8h	; abcc  ....UXX.....XU..
	defb 0d8h,00ah,004h,075h,05dh,0ddh,085h,006h,008h,007h,077h,017h,077h,072h,027h,077h	; abdc  ...u].....w.wr'w
	defb 082h,006h,013h,077h,077h,077h,077h,072h,052h,08dh,082h,000h,000h,000h,000h,000h	; abec  ...wwwwrR.......
	defb 000h,000h,000h,000h,003h,0eeh,005h,014h,017h,077h,077h,077h,077h,072h,058h,0ddh	; abfc  .........wwwwrX.
	defb 085h,000h,000h,000h,000h,000h,000h,000h,000h,00eh,0eeh,063h,004h,015h,017h,077h	; ac0c  ...........c...w
	defb 077h,077h,077h,077h,025h,085h,0ddh,085h,000h,000h,000h,000h,000h,000h,000h,000h	; ac1c  wwww%...........
	defb 0e2h,023h,010h,003h,015h,001h,017h,077h,077h,077h,077h,022h,055h,055h,085h,085h	; ac2c  .#.....wwww"UU..
	defb 000h,000h,000h,000h,000h,000h,000h,0eeh,023h,061h,002h,016h,017h,077h,077h,077h	; ac3c  ........#a...www
	defb 077h,077h,077h,015h,058h,058h,085h,085h,020h,000h,000h,000h,000h,000h,0eeh,022h	; ac4c  www.XX.. ......"
	defb 036h,010h,001h,016h,011h,077h,077h,077h,077h,077h,077h,012h,015h,055h,058h,058h	; ac5c  6....wwwwww..UXX
	defb 0d5h,000h,000h,000h,000h,000h,00eh,0e2h,036h,010h,000h,016h,001h,077h,077h,077h	; ac6c  ........6....www
	defb 077h,077h,071h,011h,011h,015h,055h,085h,085h,0d5h,000h,000h,000h,000h,00eh,0e2h	; ac7c  wwq...U.........
	defb 023h,031h,000h,015h,017h,077h,077h,077h,077h,072h,011h,011h,011h,055h,085h,055h	; ac8c  #1...wwwwr...U.U
	defb 033h,03ch,0c0h,000h,00ah,000h,062h,023h,031h,000h,014h,017h,077h,077h,077h,077h	; ac9c  3<....b#1...wwww
	defb 022h,011h,011h,011h,015h,055h,055h,033h,0ddh,0ddh,050h,0aah,066h,013h,031h,000h	; acac  "....UU3..P.f.1.
	defb 014h,007h,077h,077h,077h,022h,021h,011h,011h,011h,015h,015h,085h,055h,05dh,0dch	; acbc  ..www"!......U].
	defb 033h,085h,0a1h,022h,010h,000h,013h,001h,077h,077h,077h,022h,011h,011h,011h,011h	; accc  3.."....www"....
	defb 011h,011h,022h,051h,015h,058h,03ch,0d5h,0a2h,010h,001h,011h,017h,077h,072h,022h	; acdc  .."Q.X<......wr"
	defb 011h,011h,011h,011h,011h,011h,011h,011h,015h,055h,08dh,0d5h,08ah,001h,012h,001h	; acec  .........U......
	defb 077h,022h,021h,011h,011h,011h,011h,011h,027h,037h,011h,015h,050h,005h,055h,005h	; acfc  w"!.....'7..P.U.
	defb 0a0h,002h,00dh,017h,072h,021h,011h,011h,011h,011h,011h,072h,011h,017h,071h,050h	; ad0c  ....r!.....r..qP
	defb 002h,00ch,007h,077h,021h,011h,011h,011h,011h,017h,073h,017h,077h,011h,002h,00ch	; ad1c  ...w!.....s.w...
	defb 001h,077h,022h,011h,011h,011h,017h,027h,031h,027h,077h,071h,003h,00bh,017h,077h	; ad2c  .w"....'1'wq...w
	defb 011h,011h,011h,017h,037h,017h,071h,077h,077h,004h,00ah,017h,071h,011h,011h,073h	; ad3c  ....7.qww...q..s
	defb 012h,027h,078h,077h,077h,005h,009h,017h,011h,011h,011h,057h,07dh,085h,058h,088h	; ad4c  .'xww......W}.X.
	defb 006h,008h,001h,000h,005h,058h,0ddh,055h,088h,0ddh,008h,007h,005h,0ddh,0cdh,085h	; ad5c  .....X.U........
	defb 05dh,0ddh,050h,008h,007h,005h,0ddh,0cdh,080h,058h,0ddh,080h,008h,007h,005h,0dch	; ad6c  ].P......X......
	defb 0cdh,050h,025h,088h,080h,008h,007h,005h,05ch,0d5h,005h,0d8h,0ddh,050h,008h,006h	; ad7c  .P%.....\....P..
	defb 055h,0cch,085h,05dh,0ddh,0d5h,008h,006h,05dh,0c5h,050h,055h,0ddh,0d0h,008h,005h	; ad8c  U..]....].PU....
	defb 05ch,0d5h,005h,055h,055h,008h,004h,055h,055h,055h,055h,007h,005h,005h,055h,050h	; ad9c  \..UU..UUUU...UP
	defb 058h,055h,007h,005h,005h,055h,005h,055h,080h,007h,005h,055h,055h,005h,055h,055h	; adac  XU...U.U...UU.UU
	defb 007h,005h,055h,050h,000h,055h,055h,006h,007h,005h,058h,050h,000h,000h,055h,050h	; adbc  ..UP.UU...XP..UP
	defb 006h,003h,005h,085h,050h,006h,003h,005h,055h,085h,007h,003h,055h,055h,055h	; adcc  ....P...U...UUU

; ----------------------------------------------------------------------
; DATOS heroe_4_1A: Tanis, dibujo 0x1A: 44 filas; de cada una, hueco, bytes y
;   puntos
;   0xaddb..0xaf82  (423 bytes)
DATA_heroe_4_1A:
	defb 002h,02ch,004h,003h,005h,055h,088h,004h,003h,075h,077h,075h,004h,003h,055h,058h	; addb  .,...U...uwu..UX
	defb 0cch,004h,003h,085h,08ch,055h,003h,004h,005h,05dh,08dh,0cch,003h,00bh,008h,055h	; adeb  .....U...].....U
	defb 08dh,085h,000h,000h,000h,000h,000h,000h,03eh,003h,00bh,008h,058h,058h,0d8h,000h	; adfb  ........>...XX..
	defb 000h,000h,000h,000h,00eh,0e3h,003h,00bh,055h,035h,078h,000h,000h,000h,000h,000h	; ae0b  ........U5x.....
	defb 000h,0eeh,060h,003h,00bh,075h,028h,051h,000h,000h,000h,000h,000h,000h,0e3h,060h	; ae1b  ..`..u(Q.......`
	defb 002h,00bh,007h,075h,08dh,082h,000h,000h,000h,000h,000h,00eh,036h,002h,00bh,007h	; ae2b  ...u........6...
	defb 085h,0dch,0d5h,020h,000h,000h,000h,000h,0e3h,060h,002h,00ah,027h,055h,088h,082h	; ae3b  ... .....`..'U..
	defb 050h,000h,000h,000h,00eh,036h,002h,00ah,077h,058h,058h,085h,020h,000h,000h,000h	; ae4b  P....6..wXX. ...
	defb 0e3h,060h,002h,00ah,077h,058h,088h,082h,050h,000h,000h,000h,0e3h,060h,002h,009h	; ae5b  .`..wX..P....`..
	defb 077h,058h,05dh,025h,000h,000h,000h,00eh,016h,002h,009h,077h,058h,0d8h,052h,000h	; ae6b  wX]%.......wX.R.
	defb 000h,000h,0e1h,060h,002h,008h,075h,085h,035h,025h,000h,00ah,006h,013h,001h,009h	; ae7b  ...`..u.5%......
	defb 007h,072h,058h,033h,082h,000h,00ah,061h,030h,001h,009h,007h,071h,015h,03dh,0ddh	; ae8b  .rX3...a0...q.=.
	defb 052h,00ah,0a1h,030h,001h,008h,007h,021h,012h,058h,0ddh,0c3h,035h,0aah,001h,009h	; ae9b  R..0...!.X..5...
	defb 071h,011h,011h,011h,058h,03ch,0ddh,05ah,0aah,001h,008h,072h,011h,021h,011h,012h	; aeab  q...X<.Z...r.!..
	defb 08dh,0ddh,050h,001h,007h,071h,012h,077h,022h,012h,005h,055h,000h,006h,007h,012h	; aebb  ..P..q.w"..U....
	defb 017h,073h,071h,021h,000h,006h,007h,077h,027h,037h,031h,051h,000h,006h,007h,017h	; aecb  .sq!...w'71Q....
	defb 077h,072h,025h,051h,000h,006h,007h,017h,08dh,0d7h,075h,051h,000h,006h,007h,018h	; aedb  wr%Q......uQ....
	defb 0ddh,0d5h,085h,085h,000h,006h,007h,018h,0dch,0d5h,088h,0d5h,000h,006h,001h,018h	; aeeb  ................
	defb 0dch,0d5h,088h,0ddh,001h,005h,01dh,0dch,0d5h,058h,0ddh,001h,006h,00dh,0ddh,082h	; aefb  .........X......
	defb 025h,08dh,0d0h,001h,006h,005h,0ddh,052h,028h,0ddh,0c5h,001h,006h,05ch,0ddh,050h	; af0b  %......R(....\.P
	defb 005h,0ddh,0c8h,000h,007h,005h,0dch,0d5h,050h,005h,08dh,0d8h,000h,007h,005h,0ddh	; af1b  ........P.......
	defb 0d5h,050h,005h,08dh,0d5h,000h,007h,005h,08dh,085h,000h,000h,08dh,0d5h,000h,008h	; af2b  .P..............
	defb 005h,055h,055h,000h,000h,055h,055h,050h,000h,008h,005h,085h,050h,000h,000h,005h	; af3b  .UU..UUP....P...
	defb 058h,050h,000h,008h,005h,058h,050h,000h,000h,000h,055h,050h,000h,008h,005h,055h	; af4b  XP...XP...UP...U
	defb 050h,000h,000h,000h,055h,055h,000h,008h,005h,058h,050h,000h,000h,000h,058h,055h	; af5b  P...UU...XP...XU
	defb 000h,009h,005h,055h,085h,050h,000h,000h,058h,055h,055h,000h,00ah,005h,055h,055h	; af6b  ...U.P..XUU...UU
	defb 055h,000h,000h,055h,055h,055h,055h	; af7b

; ----------------------------------------------------------------------
; DATOS heroe_4_1B: Tanis, dibujo 0x1B: 44 filas; de cada una, hueco, bytes y
;   puntos
;   0xaf82..0xb0f4  (370 bytes)
DATA_heroe_4_1B:
	defb 002h,02ch,004h,003h,055h,058h,080h,004h,003h,075h,077h,050h,003h,004h,005h,055h	; af82  .,..UX...uwP...U
	defb 08ch,0c0h,003h,004h,008h,058h,05ch,050h,003h,004h,058h,05dh,08dh,0c0h,003h,004h	; af92  .....X\P..X]....
	defb 085h,058h,0d8h,050h,000h,007h,003h,060h,000h,085h,085h,08dh,080h,000h,006h,003h	; afa2  .X.P...`........
	defb 0eeh,025h,025h,02dh,0d8h,000h,006h,03eh,03eh,05dh,077h,07ch,075h,000h,006h,00eh	; afb2  .%%-...>>]w|u...
	defb 03eh,02dh,0c5h,077h,075h,000h,007h,003h,0e3h,0e2h,0c8h,053h,055h,050h,000h,007h	; afc2  >-.wu......SUP..
	defb 001h,063h,0e3h,088h,083h,055h,070h,000h,007h,058h,036h,02eh,058h,082h,035h,070h	; afd2  .c...Up..X6.X.5p
	defb 000h,007h,058h,053h,02eh,088h,0d2h,025h,050h,000h,007h,082h,035h,021h,088h,052h	; afe2  ..XS...%P...5!.R
	defb 025h,050h,000h,007h,053h,0d8h,051h,065h,025h,015h,055h,000h,007h,055h,088h,021h	; aff2  %P..S.Qe%.U..U.!
	defb 03ah,051h,023h,055h,000h,007h,027h,051h,021h,038h,0a5h,055h,060h,000h,007h,027h	; b002  :Q#U..'Q!8.U`..'
	defb 012h,0a1h,01ah,0a5h,055h,030h,000h,006h,027h,011h,0aah,055h,021h,052h,000h,006h	; b012  ....U0..'..U!R..
	defb 027h,011h,011h,011h,017h,010h,000h,006h,023h,011h,017h,012h,077h,020h,000h,006h	; b022  '.......#...w ..
	defb 077h,011h,027h,017h,077h,070h,000h,006h,077h,012h,071h,077h,022h,077h,000h,006h	; b032  w.'.wp..w.qw"w..
	defb 027h,071h,071h,072h,072h,077h,000h,006h,027h,065h,077h,077h,077h,075h,000h,006h	; b042  'qqrrw..'ewwwu..
	defb 027h,05dh,0d8h,023h,075h,055h,000h,006h,027h,015h,0dch,0d5h,058h,055h,000h,006h	; b052  '].#uU..'...XU..
	defb 071h,05dh,0cdh,0d5h,058h,08dh,000h,006h,071h,01dh,0ddh,081h,055h,0ddh,000h,006h	; b062  q]..X...q...U...
	defb 011h,01dh,0ddh,051h,058h,0d5h,000h,006h,001h,01dh,0ddh,082h,028h,0ddh,001h,006h	; b072  ...QX.......(...
	defb 055h,0dch,050h,08dh,0dch,050h,001h,006h,05dh,0cch,050h,055h,0dch,050h,000h,007h	; b082  U.P..P..].PU.P..
	defb 005h,0dch,0d5h,050h,05dh,0ddh,0d0h,000h,007h,005h,0cdh,0d5h,050h,005h,0ddh,0d0h	; b092  ...P].......P...
	defb 000h,007h,005h,05dh,0d5h,000h,000h,088h,085h,000h,008h,008h,055h,055h,000h,000h	; b0a2  ...]........UU..
	defb 055h,055h,050h,000h,008h,008h,055h,080h,000h,000h,005h,085h,050h,000h,008h,005h	; b0b2  UUP...U.....P...
	defb 055h,050h,000h,000h,000h,055h,050h,000h,008h,005h,058h,050h,000h,000h,000h,055h	; b0c2  UP...UP...XP...U
	defb 055h,000h,008h,005h,085h,050h,000h,000h,000h,055h,085h,000h,009h,005h,055h,055h	; b0d2  U....P...U....UU
	defb 050h,000h,000h,058h,055h,055h,000h,00ah,005h,055h,055h,055h,000h,000h,055h,055h	; b0e2  P..XUU...UUU..UU
	defb 055h,055h	; b0f2

; ----------------------------------------------------------------------
; DATOS heroe_4_1C: Tanis, dibujo 0x1C: 44 filas; de cada una, hueco, bytes y
;   puntos
;   0xb0f4..0xb2e1  (493 bytes)
DATA_heroe_4_1C:
	defb 002h,02ch,005h,003h,005h,055h,085h,004h,012h,005h,087h,057h,075h,000h,000h,000h	; b0f4  .,...U.....Wu...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,0eeh,004h,012h,058h,055h,055h	; b104  .............XUU
	defb 08ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0eeh,063h,004h	; b114  ..............c.
	defb 012h,055h,055h,085h,0c5h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b124  .UU.............
	defb 0eeh,022h,031h,004h,012h,085h,085h,0d8h,0dch,000h,000h,000h,000h,000h,000h,000h	; b134  ."1.............
	defb 000h,000h,000h,0eeh,022h,036h,010h,004h,011h,058h,055h,08dh,085h,000h,000h,000h	; b144  ...."6...XU.....
	defb 000h,000h,000h,000h,000h,000h,00eh,0e2h,036h,010h,004h,010h,015h,0d8h,0d8h,0d8h	; b154  ........6.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,00eh,0e2h,023h,061h,004h,00fh,037h,057h	; b164  ..........#a..7W
	defb 021h,082h,000h,000h,000h,000h,000h,000h,000h,000h,0e2h,023h,031h,003h,00fh,003h	; b174  !..........#1...
	defb 077h,033h,07dh,0d8h,000h,000h,000h,000h,000h,00ah,000h,066h,023h,031h,003h,00fh	; b184  w3}........f#1..
	defb 077h,073h,078h,0d8h,085h,085h,000h,000h,000h,000h,00ah,0a6h,011h,033h,010h,002h	; b194  wsx..........3..
	defb 00fh,007h,077h,077h,0d8h,0dch,088h,088h,085h,000h,000h,018h,0d5h,0a1h,022h,010h	; b1a4  ..ww..........".
	defb 002h,00eh,077h,077h,077h,088h,058h,088h,0dch,088h,038h,0cch,03ch,0ddh,05ah,021h	; b1b4  ..www.X...8.<.Z!
	defb 002h,00eh,077h,077h,073h,058h,085h,058h,08dh,0d3h,03dh,0ddh,033h,0ddh,058h,0a0h	; b1c4  ..wwsX.X..=.3.X.
	defb 002h,00eh,077h,077h,037h,058h,0d8h,011h,055h,033h,0d5h,055h,050h,055h,000h,0a0h	; b1d4  ..ww7X..U3.UPU..
	defb 002h,00ah,077h,077h,073h,05dh,082h,011h,011h,013h,031h,010h,001h,009h,007h,077h	; b1e4  ..wws]....1....w
	defb 073h,08ch,058h,025h,021h,011h,010h,001h,007h,007h,077h,037h,015h,0d8h,051h,010h	; b1f4  s.X%!.....w7..Q.
	defb 001h,006h,007h,077h,031h,05dh,055h,011h,001h,006h,077h,077h,031h,011h,011h,010h	; b204  ...w1]U...ww1...
	defb 001h,005h,077h,077h,031h,055h,071h,001h,005h,077h,073h,021h,021h,027h,001h,005h	; b214  ..ww1Uq..ws!!'..
	defb 077h,073h,012h,071h,077h,001h,005h,077h,032h,011h,037h,071h,000h,006h,002h,077h	; b224  ws.qw..w2.7q...w
	defb 012h,017h,017h,031h,000h,006h,017h,077h,012h,011h,071h,017h,000h,006h,017h,077h	; b234  ...1...w..q....w
	defb 012h,017h,031h,022h,000h,006h,017h,077h,018h,0ddh,055h,055h,000h,006h,001h,017h	; b244  ..1"...w..UU....
	defb 018h,0dch,0d5h,055h,001h,005h,011h,018h,0dch,0d5h,085h,001h,005h,001h,018h,0ddh	; b254  ...U............
	defb 0d5h,08dh,002h,004h,05dh,0dch,085h,08dh,002h,005h,05dh,0dch,085h,08dh,0d0h,002h	; b264  ....].....].....
	defb 005h,0ddh,0d8h,050h,08dh,0d5h,001h,006h,008h,0cdh,055h,005h,0ddh,0c8h,001h,006h	; b274  ...P......U.....
	defb 00dh,0cdh,085h,005h,0ddh,0d8h,001h,006h,05ch,0ddh,050h,005h,08dh,0d5h,001h,006h	; b284  ........\.P.....
	defb 05dh,0d5h,000h,000h,058h,085h,001h,007h,055h,055h,000h,000h,055h,055h,050h,001h	; b294  ]...X...UU..UUP.
	defb 007h,085h,050h,000h,000h,005h,058h,050h,000h,008h,005h,055h,050h,000h,000h,000h	; b2a4  ..P...XP...UP...
	defb 085h,050h,000h,008h,008h,055h,050h,000h,000h,000h,055h,055h,000h,008h,008h,058h	; b2b4  .P...UP...UU...X
	defb 050h,000h,000h,000h,058h,055h,000h,009h,005h,058h,055h,050h,000h,000h,055h,085h	; b2c4  P...XU...XUP..U.
	defb 055h,000h,00ah,005h,055h,055h,055h,000h,000h,055h,055h,055h,055h	; b2d4  U...UUU..UUUU

; ----------------------------------------------------------------------
; DATOS heroe_4_1D: Tanis, dibujo 0x1D: 43 filas; de cada una, hueco, bytes y
;   puntos
;   0xb2e1..0xb484  (419 bytes)
DATA_heroe_4_1D:
	defb 003h,02bh,006h,003h,055h,058h,050h,006h,003h,055h,057h,075h,006h,003h,085h,058h	; b2e1  .+..UXP..UWu...X
	defb 0cch,005h,004h,088h,058h,05ch,055h,005h,004h,005h,08dh,08dh,0cch,005h,004h,085h	; b2f1  ....X\U.........
	defb 085h,08dh,085h,004h,005h,008h,058h,0d6h,0d8h,0d8h,005h,004h,055h,052h,058h,020h	; b301  ......X.....URX
	defb 004h,005h,003h,077h,072h,0d8h,070h,004h,005h,037h,077h,037h,0ddh,080h,004h,006h	; b311  ...wr.p..7w7....
	defb 077h,073h,078h,0d8h,085h,050h,003h,00dh,007h,077h,077h,0d8h,0dch,088h,055h,000h	; b321  wsx..P...ww...U.
	defb 000h,000h,000h,000h,0aah,003h,00dh,007h,077h,077h,088h,058h,088h,088h,050h,000h	; b331  ........ww.X..P.
	defb 000h,000h,000h,0a0h,003h,015h,077h,077h,073h,058h,085h,058h,0c8h,032h,0cdh,0c1h	; b341  ......wwsX.X.2..
	defb 018h,0ddh,0aah,066h,066h,06eh,0eeh,0eeh,0eeh,0eeh,0e2h,002h,017h,007h,077h,073h	; b351  ...ffn........ws
	defb 075h,08dh,081h,018h,0c3h,028h,0cdh,08dh,03ch,0dah,0a1h,011h,011h,011h,011h,011h	; b361  u....(..<.......
	defb 011h,011h,01eh,060h,002h,016h,007h,077h,077h,035h,0d8h,021h,011h,052h,028h,055h	; b371  ...`...ww5.!.R(U
	defb 053h,03dh,08ah,0a2h,022h,033h,033h,033h,033h,036h,063h,032h,002h,00eh,077h,077h	; b381  S=.."33336c2..ww
	defb 037h,08ch,082h,052h,010h,011h,011h,011h,011h,010h,055h,00ah,001h,00fh,007h,077h	; b391  7..R......U....w
	defb 073h,031h,055h,0d8h,051h,000h,001h,010h,000h,000h,000h,000h,0aah,001h,007h,077h	; b3a1  s1U.Q..........w
	defb 022h,022h,021h,05dh,055h,010h,000h,007h,007h,072h,022h,021h,015h,057h,010h,000h	; b3b1  ""!]U....r"!.W..
	defb 006h,077h,072h,022h,021h,021h,027h,000h,006h,077h,022h,021h,017h,027h,017h,000h	; b3c1  .wr"!!'..w"!.'..
	defb 006h,077h,022h,021h,017h,013h,077h,000h,006h,017h,072h,017h,017h,077h,031h,000h	; b3d1  .w"!..w...r..w1.
	defb 006h,077h,011h,017h,071h,077h,011h,000h,006h,011h,011h,058h,021h,073h,012h,001h	; b3e1  .w..qw.....X!s..
	defb 006h,022h,05dh,0cdh,085h,055h,050h,002h,005h,05dh,0cdh,085h,058h,050h,002h,005h	; b3f1  ."]..UP..]..XP..
	defb 05dh,0ddh,055h,08dh,050h,002h,005h,05dh,0d8h,055h,08dh,0d5h,002h,005h,05dh,0c8h	; b401  ].U.P..].U....].
	defb 050h,0ddh,0d5h,001h,007h,005h,0dch,0d5h,000h,0d8h,0ddh,050h,001h,007h,05dh,0ddh	; b411  P..........P..].
	defb 055h,000h,05dh,0ddh,050h,001h,007h,05dh,0ddh,050h,000h,058h,0dch,080h,001h,007h	; b421  U.].P..].P.X....
	defb 058h,0d8h,050h,000h,00dh,0ddh,050h,001h,007h,055h,055h,000h,000h,008h,0d8h,050h	; b431  X.P...P..UU....P
	defb 001h,007h,058h,055h,000h,000h,005h,055h,050h,001h,007h,055h,080h,000h,000h,005h	; b441  ..XU...UP..U....
	defb 088h,050h,001h,007h,055h,050h,000h,000h,000h,055h,050h,000h,008h,005h,058h,050h	; b451  .P..UP...UP...XP
	defb 000h,000h,000h,055h,055h,000h,008h,005h,055h,055h,000h,000h,000h,085h,085h,001h	; b461  ...UU...UU......
	defb 008h,005h,055h,050h,000h,000h,058h,055h,055h,002h,008h,055h,055h,000h,000h,055h	; b471  ..UP..XUU..UU..U
	defb 055h,055h,055h	; b481

; ----------------------------------------------------------------------
; DATOS heroe_4_1E: Tanis, dibujo 0x1E: 42 filas; de cada una, hueco, bytes y
;   puntos
;   0xb484..0xb666  (482 bytes)
DATA_heroe_4_1E:
	defb 004h,02ah,006h,004h,005h,055h,058h,080h,006h,004h,058h,057h,077h,050h,006h,004h	; b484  .*...UX...XWwP..
	defb 085h,085h,08ch,0c0h,006h,004h,055h,085h,0c5h,050h,005h,005h,008h,058h,0d8h,0dch	; b494  ......U..P...X..
	defb 0c0h,005h,005h,008h,058h,058h,0d8h,050h,005h,005h,005h,0d6h,0d8h,0ddh,080h,005h	; b4a4  ....XX.P........
	defb 004h,055h,077h,075h,080h,005h,004h,037h,075h,072h,070h,004h,005h,003h,077h,073h	; b4b4  .Uwu...7urp...ws
	defb 05dh,050h,004h,005h,077h,077h,031h,05ch,0d0h,004h,005h,077h,077h,015h,088h,080h	; b4c4  ]P..ww1\...ww...
	defb 004h,005h,077h,077h,058h,08dh,088h,003h,006h,007h,077h,077h,058h,08dh,088h,003h	; b4d4  ..wwX.....wwX...
	defb 007h,007h,077h,031h,058h,088h,088h,080h,003h,007h,007h,077h,015h,05dh,058h,088h	; b4e4  ..w1X......w.]X.
	defb 088h,003h,007h,007h,073h,018h,0c5h,081h,05dh,033h,003h,008h,077h,033h,015h,05dh	; b4f4  ....s...]3..w3.]
	defb 081h,082h,03dh,080h,002h,00ah,077h,072h,021h,055h,0d5h,000h,012h,08dh,0d3h,050h	; b504  ..=...wr!U.....P
	defb 001h,00bh,007h,077h,022h,011h,055h,071h,000h,011h,058h,0d2h,033h,001h,00dh,007h	; b514  ...w".Uq..X.3...
	defb 022h,021h,012h,012h,071h,000h,000h,015h,023h,0cch,000h,05ah,001h,00dh,002h,022h	; b524  "!..q...#..Z..."
	defb 011h,072h,071h,071h,000h,000h,001h,035h,0cch,082h,08ah,001h,00dh,072h,021h,017h	; b534  .rqq...5.....r!.
	defb 011h,037h,070h,000h,000h,000h,005h,0ddh,05ah,021h,001h,00eh,072h,021h,071h,071h	; b544  .7p.....Z!..r!qq
	defb 073h,010h,000h,000h,000h,000h,055h,05ah,012h,021h,001h,00fh,071h,011h,077h,017h	; b554  s.....UZ.!..q.w.
	defb 071h,010h,000h,000h,000h,000h,000h,0a2h,021h,016h,061h,001h,010h,072h,05dh,0cdh	; b564  q.......!.a..r].
	defb 085h,012h,050h,000h,000h,000h,000h,000h,000h,002h,021h,0eeh,010h,001h,011h,002h	; b574  ..P.......!.....
	defb 08dh,0cdh,085h,028h,050h,000h,000h,000h,000h,000h,000h,000h,022h,011h,0eeh,010h	; b584  ...(P......."...
	defb 001h,011h,001h,018h,0cdh,085h,025h,085h,000h,000h,000h,000h,000h,000h,000h,000h	; b594  ......%.........
	defb 022h,01eh,0e1h,002h,011h,08ch,0ddh,051h,058h,0d5h,000h,000h,000h,000h,000h,000h	; b5a4  "......QX.......
	defb 000h,000h,000h,021h,01eh,0e1h,002h,012h,05dh,0ddh,051h,088h,0ddh,000h,000h,000h	; b5b4  ...!....].Q.....
	defb 000h,000h,000h,000h,000h,000h,003h,031h,01eh,0e1h,002h,012h,0dch,0d8h,051h,08dh	; b5c4  .......1......Q.
	defb 0ddh,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,032h,0eeh,001h,014h	; b5d4  .P..........2...
	defb 008h,0cdh,085h,000h,05dh,0ddh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5e4  ....]...........
	defb 000h,033h,026h,0e0h,001h,014h,00ch,0ddh,0d5h,000h,05dh,0dch,080h,000h,000h,000h	; b5f4  .3&.......].....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,033h,030h,001h,007h,08ch,0ddh,055h,000h	; b604  ........30....U.
	defb 00dh,0ddh,050h,001h,007h,08dh,0d5h,000h,000h,008h,0ddh,050h,001h,007h,055h,055h	; b614  ..P........P..UU
	defb 000h,000h,005h,055h,050h,001h,007h,055h,080h,000h,000h,005h,085h,080h,001h,007h	; b624  ...UP..U........
	defb 055h,050h,000h,000h,000h,055h,050h,000h,008h,005h,055h,050h,000h,000h,000h,055h	; b634  UP...UP...UP...U
	defb 055h,000h,008h,005h,085h,050h,000h,000h,000h,085h,055h,000h,009h,005h,085h,055h	; b644  U....P....U....U
	defb 050h,000h,000h,055h,085h,055h,000h,00ah,005h,055h,055h,055h,000h,000h,055h,055h	; b654  P..U.U...UUU..UU
	defb 055h,055h	; b664

; ----------------------------------------------------------------------
; DATOS heroe_4_16: Tanis, dibujo 0x16: 44 filas; de cada una, hueco, bytes y
;   puntos
;   0xb666..0xb80d  (423 bytes)
DATA_heroe_4_16:
	defb 002h,02ch,004h,003h,005h,055h,088h,004h,003h,075h,077h,075h,004h,003h,055h,058h	; b666  .,...U...uwu..UX
	defb 0cch,004h,003h,085h,08ch,055h,003h,004h,005h,05dh,08dh,0cch,003h,00bh,008h,055h	; b676  .....U...].....U
	defb 08dh,085h,000h,000h,000h,000h,000h,000h,03eh,003h,00bh,008h,058h,058h,0d8h,000h	; b686  ........>...XX..
	defb 000h,000h,000h,000h,00eh,0e3h,003h,00bh,055h,035h,078h,000h,000h,000h,000h,000h	; b696  ........U5x.....
	defb 000h,0eeh,060h,003h,00bh,075h,028h,051h,000h,000h,000h,000h,000h,000h,0e3h,060h	; b6a6  ..`..u(Q.......`
	defb 002h,00bh,007h,075h,08dh,082h,000h,000h,000h,000h,000h,00eh,036h,002h,00bh,007h	; b6b6  ...u........6...
	defb 085h,0dch,0d5h,020h,000h,000h,000h,000h,0e3h,060h,002h,00ah,027h,055h,088h,082h	; b6c6  ... .....`..'U..
	defb 050h,000h,000h,000h,00eh,036h,002h,00ah,077h,058h,058h,085h,020h,000h,000h,000h	; b6d6  P....6..wXX. ...
	defb 0e3h,060h,002h,00ah,077h,058h,088h,082h,050h,000h,000h,000h,0e3h,060h,002h,009h	; b6e6  .`..wX..P....`..
	defb 077h,058h,05dh,025h,000h,000h,000h,00eh,016h,002h,009h,077h,058h,0d8h,052h,000h	; b6f6  wX]%.......wX.R.
	defb 000h,000h,0e1h,060h,002h,008h,075h,085h,035h,025h,000h,00ah,006h,013h,001h,009h	; b706  ...`..u.5%......
	defb 007h,072h,058h,033h,082h,000h,00ah,061h,030h,001h,009h,007h,071h,015h,03dh,0ddh	; b716  .rX3...a0...q.=.
	defb 052h,00ah,0a1h,030h,001h,008h,007h,021h,012h,058h,0ddh,0c3h,035h,0aah,001h,009h	; b726  R..0...!.X..5...
	defb 071h,011h,011h,011h,058h,03ch,0ddh,05ah,0aah,001h,008h,072h,011h,021h,011h,012h	; b736  q...X<.Z...r.!..
	defb 08dh,0ddh,050h,001h,007h,071h,012h,077h,022h,012h,005h,055h,000h,006h,007h,012h	; b746  ..P..q.w"..U....
	defb 017h,073h,071h,021h,000h,006h,007h,077h,027h,037h,031h,051h,000h,006h,007h,017h	; b756  .sq!...w'71Q....
	defb 077h,072h,025h,051h,000h,006h,007h,017h,08dh,0d7h,075h,051h,000h,006h,007h,018h	; b766  wr%Q......uQ....
	defb 0ddh,0d5h,085h,085h,000h,006h,007h,018h,0dch,0d5h,088h,0d5h,000h,006h,001h,018h	; b776  ................
	defb 0dch,0d5h,088h,0ddh,001h,005h,01dh,0dch,0d5h,058h,0ddh,001h,006h,00dh,0ddh,082h	; b786  .........X......
	defb 025h,08dh,0d0h,001h,006h,005h,0ddh,052h,028h,0ddh,0c5h,001h,006h,05ch,0ddh,050h	; b796  %......R(....\.P
	defb 005h,0ddh,0c8h,000h,007h,005h,0dch,0d5h,050h,005h,08dh,0d8h,000h,007h,005h,0ddh	; b7a6  ........P.......
	defb 0d5h,050h,005h,08dh,0d5h,000h,007h,005h,08dh,085h,000h,000h,08dh,0d5h,000h,008h	; b7b6  .P..............
	defb 005h,055h,055h,000h,000h,055h,055h,050h,000h,008h,005h,085h,050h,000h,000h,005h	; b7c6  .UU..UUP....P...
	defb 058h,050h,000h,008h,005h,058h,050h,000h,000h,000h,055h,050h,000h,008h,005h,055h	; b7d6  XP...XP...UP...U
	defb 050h,000h,000h,000h,055h,055h,000h,008h,005h,058h,050h,000h,000h,000h,058h,055h	; b7e6  P...UU...XP...XU
	defb 000h,009h,005h,055h,085h,050h,000h,000h,058h,055h,055h,000h,00ah,005h,055h,055h	; b7f6  ...U.P..XUU...UU
	defb 055h,000h,000h,055h,055h,055h,055h	; b806

; ----------------------------------------------------------------------
; DATOS heroe_5_20: Tasslehoff, dibujo 0x20: 37 filas; de cada una, hueco,
;   bytes y puntos
;   0xb80d..0xb96a  (349 bytes)
DATA_heroe_5_20:
	defb 001h,025h,00ah,002h,005h,005h,004h,008h,002h,011h,052h,000h,000h,000h,005h,015h	; b80d  .%........R.....
	defb 004h,008h,011h,025h,012h,012h,000h,000h,000h,051h,004h,008h,022h,012h,012h,011h	; b81d  ...%.....Q.."...
	defb 020h,000h,000h,051h,004h,008h,022h,001h,01ch,015h,0c0h,000h,000h,050h,004h,008h	; b82d   ..Q.."......P..
	defb 011h,012h,01dh,0dch,050h,000h,002h,050h,004h,008h,001h,011h,011h,0ddh,0c0h,000h	; b83d  ....P..P........
	defb 005h,010h,004h,008h,001h,011h,01dh,0d8h,050h,000h,005h,010h,005h,006h,011h,055h	; b84d  ........P......U
	defb 0ddh,050h,000h,005h,005h,00ah,015h,015h,052h,000h,000h,002h,050h,000h,001h,050h	; b85d  .P......R...P..P
	defb 005h,00ah,055h,055h,058h,008h,050h,005h,010h,000h,005h,085h,005h,00ah,052h,0f2h	; b86d  ..UUX.P.......R.
	defb 055h,0ddh,0d3h,033h,033h,033h,035h,085h,005h,00ah,05fh,0ffh,025h,028h,0ddh,005h	; b87d  U..3335..._.%(..
	defb 000h,000h,001h,050h,004h,007h,005h,05fh,0f2h,03fh,025h,050h,025h,004h,007h,002h	; b88d  ...P..._.?%P%...
	defb 053h,0f2h,0ffh,033h,051h,051h,004h,007h,001h,052h,03fh,0ffh,020h,000h,051h,004h	; b89d  S..3QQ...R?. .Q.
	defb 007h,055h,052h,023h,0f2h,011h,000h,050h,004h,007h,055h,055h,051h,012h,031h,082h	; b8ad  .UR#...P..UUQ.1.
	defb 050h,004h,007h,012h,055h,035h,052h,0f2h,0d8h,080h,004h,007h,051h,021h,051h,012h	; b8bd  P...U5R.....Q!Q.
	defb 032h,082h,055h,004h,007h,082h,02dh,015h,022h,001h,052h,050h,004h,006h,059h,089h	; b8cd  2.U...-.".RP..Y.
	defb 055h,011h,000h,025h,003h,007h,005h,058h,098h,058h,055h,000h,051h,003h,007h,005h	; b8dd  U..%...X.XU.Q...
	defb 058h,098h,055h,055h,000h,051h,003h,007h,005h,055h,055h,038h,055h,000h,050h,004h	; b8ed  X.UU.Q...UU8U.P.
	defb 006h,08dh,0d5h,058h,0ddh,002h,050h,004h,006h,05ch,0d5h,08dh,0c5h,005h,010h,003h	; b8fd  ...X..P..\......
	defb 007h,005h,0cdh,085h,08dh,0c8h,005h,010h,003h,006h,005h,0cdh,085h,08dh,0c8h,005h	; b90d  ................
	defb 002h,008h,005h,05dh,0cdh,085h,08ch,0cdh,002h,050h,002h,008h,002h,055h,0d5h,050h	; b91d  ...].....P...U.P
	defb 028h,0d5h,005h,010h,002h,008h,055h,025h,050h,000h,052h,055h,005h,010h,002h,007h	; b92d  (.....U%P.RU....
	defb 052h,055h,000h,000h,025h,025h,005h,002h,007h,001h,052h,000h,000h,005h,052h,005h	; b93d  RU..%%....R...R.
	defb 002h,007h,055h,055h,000h,000h,000h,055h,050h,002h,008h,055h,085h,050h,000h,000h	; b94d  ..UU...UP..U.P..
	defb 055h,085h,050h,002h,008h,055h,055h,055h,050h,000h,055h,055h,055h	; b95d  U.P..UUUP.UUU

; ----------------------------------------------------------------------
; DATOS heroe_5_21: Tasslehoff, dibujo 0x21: 37 filas; de cada una, hueco,
;   bytes y puntos
;   0xb96a..0xbac7  (349 bytes)
DATA_heroe_5_21:
	defb 001h,025h,00ah,002h,005h,005h,004h,008h,002h,011h,052h,000h,000h,000h,005h,015h	; b96a  .%........R.....
	defb 004h,008h,011h,025h,012h,012h,000h,000h,000h,051h,004h,008h,022h,012h,012h,011h	; b97a  ...%.....Q.."...
	defb 020h,000h,000h,051h,004h,008h,022h,001h,01ch,015h,0c0h,000h,000h,050h,004h,008h	; b98a   ..Q.."......P..
	defb 011h,012h,01dh,02ch,050h,000h,002h,050h,004h,008h,001h,011h,013h,085h,0c0h,000h	; b99a  ...,P..P........
	defb 005h,010h,004h,008h,001h,013h,031h,08dh,050h,000h,005h,010h,004h,007h,013h,031h	; b9aa  ......1.P......1
	defb 052h,08dh,050h,000h,005h,002h,00ah,005h,011h,033h,015h,012h,055h,000h,000h,002h	; b9ba  R.P......3..U...
	defb 050h,002h,00ah,058h,053h,015h,05fh,023h,035h,000h,000h,005h,010h,002h,00ah,058h	; b9ca  P..XS._#5......X
	defb 051h,008h,05fh,02fh,0f2h,000h,000h,005h,010h,002h,009h,005h,011h,005h,05fh,02fh	; b9da  Q._/.........._/
	defb 025h,000h,000h,005h,004h,007h,005h,05fh,0ffh,022h,000h,000h,025h,004h,007h,055h	; b9ea  %......_."..%..U
	defb 052h,0ffh,055h,000h,000h,051h,004h,007h,055h,051h,022h,012h,000h,000h,051h,004h	; b9fa  R.U..Q..UQ"...Q.
	defb 007h,055h,055h,012h,031h,011h,000h,050h,004h,007h,055h,055h,051h,012h,031h,082h	; ba0a  .UU.1..P..UUQ.1.
	defb 050h,004h,007h,012h,055h,035h,022h,0f2h,0d8h,080h,004h,007h,051h,021h,051h,012h	; ba1a  P...U5".....Q!Q.
	defb 032h,082h,055h,004h,007h,082h,02dh,015h,022h,001h,052h,050h,004h,006h,059h,089h	; ba2a  2.U...-.".RP..Y.
	defb 055h,011h,000h,025h,003h,007h,005h,058h,098h,058h,055h,000h,051h,003h,007h,005h	; ba3a  U..%...X.XU.Q...
	defb 058h,098h,055h,055h,000h,051h,003h,007h,005h,055h,055h,038h,055h,000h,050h,004h	; ba4a  X.UU.Q...UU8U.P.
	defb 006h,08dh,0d5h,058h,0ddh,002h,050h,004h,006h,05ch,0d5h,08dh,0c5h,005h,010h,003h	; ba5a  ...X..P..\......
	defb 007h,005h,0cdh,085h,08dh,0c8h,005h,010h,003h,006h,005h,0cdh,085h,08dh,0c8h,005h	; ba6a  ................
	defb 002h,008h,005h,05dh,0cdh,085h,08ch,0cdh,002h,050h,002h,008h,002h,055h,0d5h,050h	; ba7a  ...].....P...U.P
	defb 028h,0d5h,005h,010h,002h,008h,055h,025h,050h,000h,052h,055h,005h,010h,002h,007h	; ba8a  (.....U%P.RU....
	defb 052h,055h,000h,000h,025h,025h,005h,002h,007h,001h,052h,000h,000h,005h,052h,005h	; ba9a  RU..%%....R...R.
	defb 002h,007h,055h,055h,000h,000h,000h,055h,050h,002h,008h,055h,085h,050h,000h,000h	; baaa  ..UU...UP..U.P..
	defb 055h,085h,050h,002h,008h,055h,055h,055h,050h,000h,055h,055h,055h	; baba  U.P..UUUP.UUU

; ----------------------------------------------------------------------
; DATOS heroe_5_22: Tasslehoff, dibujo 0x22: 37 filas; de cada una, hueco,
;   bytes y puntos
;   0xbac7..0xbc2d  (358 bytes)
DATA_heroe_5_22:
	defb 001h,025h,002h,00ah,005h,010h,000h,000h,000h,000h,000h,000h,005h,005h,002h,00ah	; bac7  .%..............
	defb 005h,085h,002h,011h,052h,000h,000h,000h,005h,015h,002h,00ah,058h,052h,011h,025h	; bad7  ....R.......XR.%
	defb 012h,012h,000h,000h,000h,051h,002h,00ah,005h,012h,022h,012h,012h,011h,020h,000h	; bae7  .....Q...."... .
	defb 000h,051h,004h,008h,012h,021h,051h,05ch,0c0h,000h,000h,050h,004h,008h,011h,02dh	; baf7  .Q...!Q\...P...-
	defb 0ddh,05ch,050h,000h,002h,050h,004h,008h,001h,01dh,0d5h,0dch,0c0h,000h,005h,010h	; bb07  .\P..P..........
	defb 004h,008h,001h,028h,058h,0d8h,050h,000h,005h,010h,005h,006h,025h,055h,0ddh,050h	; bb17  ...(X.P.....%U.P
	defb 000h,005h,004h,008h,002h,033h,051h,052h,000h,000h,002h,050h,004h,008h,022h,0ffh	; bb27  .....3QR...P..".
	defb 025h,058h,000h,000h,005h,010h,003h,009h,002h,0ffh,0ffh,055h,025h,000h,000h,005h	; bb37  %X.........U%...
	defb 010h,003h,008h,00fh,0ffh,0f1h,015h,052h,000h,000h,005h,003h,008h,00fh,0ffh,011h	; bb47  .......R........
	defb 055h,022h,000h,000h,025h,003h,008h,002h,0f1h,015h,055h,025h,000h,000h,051h,004h	; bb57  U"..%.....U%..Q.
	defb 007h,011h,055h,052h,052h,000h,000h,051h,004h,007h,055h,055h,052h,032h,011h,000h	; bb67  ..URR..Q..UUR2..
	defb 050h,004h,007h,055h,055h,051h,012h,031h,082h,050h,004h,007h,012h,055h,035h,022h	; bb77  P..UUQ.1.P...U5"
	defb 0f2h,0d8h,080h,004h,007h,051h,021h,051h,012h,032h,082h,055h,004h,007h,082h,02dh	; bb87  .....Q!Q.2.U...-
	defb 015h,022h,001h,052h,050h,004h,006h,059h,089h,055h,011h,000h,025h,003h,007h,005h	; bb97  .".RP..Y.U..%...
	defb 058h,098h,058h,055h,000h,051h,003h,007h,005h,058h,098h,055h,055h,000h,051h,003h	; bba7  X.XU.Q...X.UU.Q.
	defb 007h,005h,055h,055h,038h,055h,000h,050h,004h,006h,08dh,0d5h,058h,0ddh,002h,050h	; bbb7  ..UU8U.P....X..P
	defb 004h,006h,05ch,0d5h,08dh,0c5h,005h,010h,003h,007h,005h,0cdh,085h,08dh,0c8h,005h	; bbc7  ..\.............
	defb 010h,003h,006h,005h,0cdh,085h,08dh,0c8h,005h,002h,008h,005h,05dh,0cdh,085h,08ch	; bbd7  ............]...
	defb 0cdh,002h,050h,002h,008h,002h,055h,0d5h,050h,028h,0d5h,005h,010h,002h,008h,055h	; bbe7  ..P...U.P(.....U
	defb 025h,050h,000h,052h,055h,005h,010h,002h,007h,052h,055h,000h,000h,025h,025h,005h	; bbf7  %P.RU....RU..%%.
	defb 002h,007h,001h,052h,000h,000h,005h,052h,005h,002h,007h,055h,055h,000h,000h,000h	; bc07  ...R...R...UU...
	defb 055h,050h,002h,008h,055h,085h,050h,000h,000h,055h,085h,050h,002h,008h,055h,055h	; bc17  UP..U.P..U.P..UU
	defb 055h,050h,000h,055h,055h,055h	; bc27

; ----------------------------------------------------------------------
; DATOS heroe_5_23: Tasslehoff, dibujo 0x23: 37 filas; de cada una, hueco,
;   bytes y puntos
;   0xbc2d..0xbd6d  (320 bytes)
DATA_heroe_5_23:
	defb 001h,025h,00ch,002h,050h,050h,00ch,002h,051h,050h,008h,006h,020h,015h,001h,000h	; bc2d  .%..PP..QP.. ...
	defb 005h,010h,007h,006h,012h,011h,051h,021h,012h,005h,007h,006h,001h,011h,022h,022h	; bc3d  ......Q!......""
	defb 011h,020h,006h,007h,001h,011h,021h,011h,01ch,015h,0c0h,006h,007h,002h,000h,000h	; bc4d  . ....!.........
	defb 011h,01dh,0dch,050h,008h,005h,021h,011h,021h,0ddh,0c0h,008h,00ah,001h,021h,01dh	; bc5d  ...P..!.!.....!.
	defb 0d8h,050h,000h,000h,00dh,0ddh,050h,008h,00ah,011h,051h,055h,0ddh,050h,000h,022h	; bc6d  .P....P...QU.P."
	defb 06dh,0ddh,0d5h,008h,008h,055h,055h,055h,055h,000h,003h,0f2h,035h,008h,008h,058h	; bc7d  m....UUUU...5..X
	defb 052h,0ffh,0ffh,032h,0ffh,0ffh,0f0h,007h,009h,003h,055h,05fh,0ffh,0f2h,0ffh,0ffh	; bc8d  R..2......U_....
	defb 0ffh,010h,007h,008h,035h,055h,023h,0ffh,02fh,0ffh,0f2h,020h,007h,007h,035h,055h	; bc9d  ....5U#./.. ..5U
	defb 052h,03fh,0ffh,0f2h,020h,006h,007h,005h,021h,055h,052h,023h,0f2h,010h,006h,006h	; bcad  R?.. ...!UR#....
	defb 005h,051h,055h,055h,011h,050h,006h,006h,055h,055h,021h,051h,005h,010h,006h,006h	; bcbd  .QUU.P..UU!Q....
	defb 021h,021h,021h,021h,005h,010h,006h,005h,021h,021h,021h,021h,005h,005h,006h,005h	; bccd  !!!!....!!!!....
	defb 058h,098h,058h,051h,025h,005h,006h,008h,058h,098h,055h,0f5h,088h,005h,007h,058h	; bcdd  X.XQ%...X.U....X
	defb 058h,098h,055h,0f5h,028h,050h,005h,006h,055h,055h,053h,055h,055h,025h,005h,006h	; bced  X.U.(P..UUSUU%..
	defb 0dch,055h,055h,055h,051h,050h,004h,007h,008h,0dch,085h,035h,055h,055h,010h,004h	; bcfd  .UUUQP.....5UU..
	defb 007h,008h,08dh,085h,005h,05dh,055h,010h,004h,006h,008h,0ddh,080h,058h,08dh,055h	; bd0d  .....]U......X.U
	defb 004h,006h,08ch,0ddh,080h,08dh,0d8h,015h,004h,006h,0dch,0d8h,000h,0ddh,0ddh,051h	; bd1d  ...............Q
	defb 004h,006h,055h,0d5h,000h,055h,0c0h,051h,003h,007h,005h,025h,055h,000h,055h,050h	; bd2d  ..U..U.Q...%U.UP
	defb 050h,003h,007h,052h,052h,050h,000h,055h,050h,025h,002h,008h,005h,055h,020h,000h	; bd3d  P..RRP.UP%...U .
	defb 000h,015h,020h,051h,002h,008h,005h,058h,050h,000h,000h,055h,055h,051h,003h,007h	; bd4d  .. Q...XP..UUQ..
	defb 055h,050h,000h,000h,055h,085h,050h,003h,007h,055h,055h,050h,000h,055h,055h,055h	; bd5d  UP..U.P..UUP.UUU

; ----------------------------------------------------------------------
; DATOS heroe_5_08: Tasslehoff, dibujo 0x08: 35 filas; de cada una, hueco,
;   bytes y puntos
;   0xbd6d..0xbe96  (297 bytes)
DATA_heroe_5_08:
	defb 003h,023h,006h,004h,001h,021h,051h,020h,006h,005h,021h,025h,012h,011h,020h,005h	; bd6d  .#...!Q ..!%.. .
	defb 006h,001h,011h,021h,021h,021h,012h,005h,006h,021h,012h,010h,01ch,015h,0cch,005h	; bd7d  ...!!!...!......
	defb 006h,001h,010h,001h,021h,0dch,055h,007h,004h,012h,012h,01dh,0cch,007h,006h,021h	; bd8d  ....!.U........!
	defb 021h,0ddh,085h,000h,050h,006h,007h,001h,015h,015h,05dh,0d5h,005h,010h,006h,007h	; bd9d  !...P.....].....
	defb 005h,055h,055h,053h,000h,005h,005h,005h,008h,002h,058h,025h,02fh,025h,000h,051h	; bdad  .UUS......X%/%.Q
	defb 051h,004h,008h,002h,0ffh,0f5h,085h,0ffh,025h,005h,010h,004h,008h,02fh,0f3h,0f5h	; bdbd  Q.......%..../..
	defb 085h,0ffh,0f2h,005h,010h,004h,00ah,02fh,022h,025h,085h,03fh,0ffh,051h,000h,008h	; bdcd  ......./"%.?.Q..
	defb 080h,004h,00ah,002h,035h,052h,055h,023h,0ffh,0f2h,000h,0ddh,0d5h,004h,00ah,002h	; bddd  ....5RU#........
	defb 025h,025h,055h,022h,03fh,0ffh,0ffh,0f8h,085h,005h,009h,025h,025h,055h,055h,012h	; bded  %%U"?......%%UU.
	defb 03fh,0f3h,035h,055h,005h,007h,005h,055h,055h,051h,015h,022h,020h,005h,005h,011h	; bdfd  ?.5U...UUQ." ...
	defb 022h,021h,011h,015h,004h,006h,005h,022h,0d2h,015h,085h,088h,004h,007h,055h,089h	; be0d  "!....."......U.
	defb 089h,055h,058h,0ddh,085h,004h,008h,055h,058h,098h,055h,088h,0ddh,0ddh,085h,004h	; be1d  .UX....UX.U.....
	defb 008h,055h,058h,098h,058h,088h,0ddh,0dch,0c8h,004h,008h,0dch,055h,055h,055h,055h	; be2d  .UX.X.......UUUU
	defb 0d8h,0ddh,0d5h,004h,008h,08ch,0ddh,055h,000h,05dh,0ddh,0ddh,050h,004h,006h,08dh	; be3d  .......U.]..P...
	defb 0ddh,050h,001h,055h,0d5h,004h,006h,05ch,0ddh,050h,005h,015h,055h,003h,007h,05dh	; be4d  .P.U...\.P..U..]
	defb 0ddh,085h,005h,055h,055h,015h,002h,007h,005h,0ddh,0d8h,050h,005h,055h,052h,002h	; be5d  ...UU......P.UR.
	defb 007h,005h,05dh,0d5h,000h,000h,005h,055h,002h,008h,015h,058h,050h,000h,000h,000h	; be6d  ..]....U...XP...
	defb 055h,050h,002h,002h,055h,015h,001h,003h,005h,055h,051h,001h,003h,005h,055h,050h	; be7d  UP..U....UQ...UP
	defb 002h,002h,055h,055h,001h,003h,005h,055h,055h	; be8d  ..UU...UU

; ----------------------------------------------------------------------
; DATOS heroe_5_09: Tasslehoff, dibujo 0x09: 36 filas; de cada una, hueco,
;   bytes y puntos
;   0xbe96..0xbfd9  (323 bytes)
DATA_heroe_5_09:
	defb 002h,024h,004h,003h,001h,010h,002h,005h,005h,001h,021h,011h,050h,010h,005h,006h	; be96  .$........!.P...
	defb 001h,011h,025h,012h,011h,020h,005h,006h,011h,012h,011h,022h,011h,012h,005h,006h	; bea6  ..%.. ....."....
	defb 020h,000h,000h,01ch,015h,0cch,007h,004h,011h,011h,0dch,055h,006h,005h,002h,011h	; beb6   ..........U....
	defb 012h,01dh,0cch,007h,006h,012h,011h,0ddh,085h,000h,005h,006h,007h,001h,011h,015h	; bec6  ................
	defb 05dh,0d5h,000h,051h,007h,007h,085h,055h,083h,000h,000h,050h,050h,006h,008h,005h	; bed6  ]..Q...U...PP...
	defb 088h,055h,058h,000h,005h,015h,010h,006h,006h,055h,052h,025h,055h,000h,051h,006h	; bee6  .UX......UR%U.Q.
	defb 006h,055h,03fh,0f5h,085h,005h,010h,006h,006h,055h,02fh,0f5h,051h,005h,010h,006h	; bef6  .U?......U/.Q...
	defb 005h,052h,0ffh,032h,055h,051h,006h,005h,052h,0ffh,032h,055h,010h,005h,005h,005h	; bf06  .R.2UQ..R.2U....
	defb 052h,0ffh,032h,051h,005h,005h,005h,052h,03fh,0f3h,021h,006h,006h,052h,03fh,0ffh	; bf16  R.2Q...R?.!..R?.
	defb 0f2h,018h,085h,005h,007h,051h,011h,023h,03fh,0f2h,08ch,0d5h,004h,008h,005h,055h	; bf26  .....Q.#?......U
	defb 058h,051h,013h,032h,08dh,0d5h,001h,00bh,055h,000h,000h,055h,058h,098h,095h,011h	; bf36  XQ.2....U..UX...
	defb 021h,012h,055h,000h,009h,005h,055h,050h,000h,005h,055h,089h,085h,055h,000h,009h	; bf46  !.U...UP..U..U..
	defb 055h,055h,051h,055h,000h,085h,089h,085h,055h,000h,00ah,055h,085h,052h,055h,085h	; bf56  UUQU....U..U.RU.
	defb 0ddh,085h,055h,088h,080h,000h,00ah,055h,000h,055h,05dh,0d8h,0dch,085h,058h,0d8h	; bf66  ..U....U.U]...X.
	defb 0d5h,000h,00ah,050h,000h,005h,05dh,0ddh,08ch,085h,005h,08dh,0c5h,004h,006h,08dh	; bf76  ...P..].........
	defb 0d8h,000h,000h,08dh,0dch,004h,006h,0ddh,050h,000h,000h,058h,0ddh,004h,007h,051h	; bf86  ........P..X...Q
	defb 000h,000h,000h,05dh,055h,020h,003h,008h,005h,010h,000h,000h,000h,005h,052h,055h	; bf96  ...]U ........RU
	defb 003h,00ah,051h,000h,000h,000h,000h,000h,055h,025h,050h,050h,002h,00bh,005h,010h	; bfa6  ..Q.....U%PP....
	defb 000h,000h,000h,000h,000h,001h,058h,055h,050h,002h,00ah,005h,010h,000h,000h,000h	; bfb6  ......XUP.......
	defb 000h,000h,000h,055h,055h,002h,00ah,051h,000h,000h,000h,000h,000h,000h,000h,055h	; bfc6  ...UU..Q.......U
	defb 050h,014h,000h	; bfd6

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 0xFF
;   0xbfd9..0xc000  (39 bytes)
DATA_libre:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff9
