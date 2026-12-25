; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x32
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS pantalla_01_2: Pantalla 0x01, comprimida (sigue)
;   0x4000..0x5366  (4966 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x32: pantallas comprimidas =====
; ----------------------------------------------------------------------
DATA_pantalla_01_2:
	defb 045h,044h,055h,086h,05eh,055h,0adh,0ceh,017h,0deh,0feh,001h,0b5h,098h,023h,054h	; 4000  EDU.^U........#T
	defb 03eh,0cah,034h,023h,052h,033h,045h,0c5h,054h,035h,095h,09ah,054h,045h,0aah,017h	; 4010  >.4#R3E.T5..TE..
	defb 0dfh,0cbh,055h,010h,01ah,003h,045h,008h,031h,00fh,010h,080h,0e5h,01ch,0f1h,081h	; 4020  ..U...E.1.......
	defb 024h,05ch,018h,081h,089h,095h,055h,053h,023h,045h,017h,0deh,0ffh,0bah,050h,001h	; 4030  $\....US#E....P.
	defb 0c1h,083h,043h,035h,023h,053h,001h,091h,005h,010h,08fh,05bh,025h,0bdh,0c5h,043h	; 4040  ..C5#S.....[%..C
	defb 044h,055h,059h,022h,033h,035h,017h,0dah,0aeh,0bah,094h,001h,0c1h,008h,010h,09fh	; 4050  DUY"35..........
	defb 022h,056h,022h,025h,0aeh,053h,034h,05bh,059h,05ch,0b5h,035h,044h,059h,09dh,0b2h	; 4060  "V"%.S4[Y\.5DY..
	defb 045h,044h,017h,0d5h,05ah,099h,095h,010h,01bh,002h,033h,034h,024h,078h,022h,034h	; 4070  ED..Z.....34$x"4
	defb 0c1h,055h,028h,0d0h,0abh,059h,0c5h,055h,059h,0bbh,0dch,0dbh,05ah,054h,017h,0d2h	; 4080  .U(..Y.UY...ZT..
	defb 05bh,055h,094h,090h,011h,01bh,002h,043h,025h,07eh,025h,045h,032h,025h,0bbh,099h	; 4090  [U.....C%~%E2%..
	defb 095h,045h,0b9h,09bh,0bch,0dch,0dbh,0dbh,055h,055h,017h,0d5h,0fbh,0dbh,0fbh,084h	; 40a0  .E......UU......
	defb 080h,001h,0d1h,088h,032h,036h,078h,082h,034h,023h,04eh,0cch,0b9h,003h,0b1h,08fh	; 40b0  ....26x.4#N.....
	defb 0cch,0ddh,0cfh,0d9h,055h,054h,04bh,017h,0dbh,0cdh,0fch,0ffh,0bdh,080h,012h,01ah	; 40c0  ....UTK.........
	defb 001h,0c1h,0bfh,012h,024h,052h,0fdh,0cdh,0c3h,034h,099h,0bbh,0cdh,0cfh,0dfh,053h	; 40d0  ....$R...4.....S
	defb 045h,035h,0c4h,017h,0dfh,0ffh,0ffh,0dfh,0ddh,093h,012h,01ah,043h,046h,07eh,082h	; 40e0  E5..........CF~.
	defb 025h,0e3h,04ch,0dch,0b5h,025h,034h,05bh,0cch,0cfh,0d5h,0d5h,055h,05ch,034h,017h	; 40f0  %.L..%4[....U\4.
	defb 0dfh,0fdh,0ffh,096h,03dh,0d3h,012h,01bh,033h,046h,07fh,082h,02eh,032h,05ch,0fch	; 4100  ....=...3F...2\.
	defb 059h,0b5h,05bh,0a0h,05ch,0cch,0cfh,0bfh,055h,055h,0b5h,045h,017h,0dfh,0dfh,0ddh	; 4110  Y.[.\...UU.E....
	defb 055h,036h,09dh,050h,012h,01bh,022h,046h,07fh,012h,02fh,032h,05dh,0fch,0cch,0bbh	; 4120  U6.P.."F../2]...
	defb 0bbh,0c9h,0bch,0cfh,044h,00bh,031h,08ah,05ch,017h,0ddh,0fbh,0b5h,095h,069h,086h	; 4130  ....D.1.\.....i.
	defb 030h,011h,01ch,008h,0f2h,0a5h,062h,035h,0b4h,05bh,0fch,0fch,0bch,0bch,0cch,0cch	; 4140  0.....b5.[......
	defb 0ddh,0f5h,05bh,05bh,0bbh,0cfh,017h,0d9h,0c9h,05bh,095h,054h,069h,050h,011h,01ch	; 4150  ..[[.....[.TiP..
	defb 023h,022h,036h,06fh,072h,025h,0c5h,05dh,0ddh,0cch,0bch,0cbh,001h,0e1h,090h,0b5h	; 4160  #"6or%.]........
	defb 055h,09ch,0bfh,0dfh,017h,0dbh,095h,099h,0b5h,044h,085h,040h,010h,01dh,002h,033h	; 4170  U........D.@...3
	defb 001h,0f1h,084h,023h,05bh,0d9h,09bh,0fdh,005h,0c1h,099h,0cch,0dch,0f4h,054h,059h	; 4180  ...#[.........TY
	defb 0cbh,0fdh,0fch,017h,0dbh,059h,0bbh,095h,035h,0c5h,030h,010h,01ch,023h,042h,022h	; 4190  .....Y..5.0..#B"
	defb 036h,068h,045h,05bh,0c9h,010h,021h,088h,0cdh,0cch,0cch,0cfh,093h,043h,05bh,0ddh	; 41a0  6hE[..!......C[.
	defb 0ffh,001h,0f1h,092h,09bh,0b9h,055h,043h,053h,00fh,01dh,003h,033h,042h,022h,035h	; 41b0  ......UCS...3B"5
	defb 067h,043h,055h,0d9h,05bh,0bfh,0dch,0c1h,0cch,034h,0e0h,098h,045h,0cdh,0cfh,0dch	; 41c0  gCU.[....4..E...
	defb 0dbh,017h,0ddh,099h,099h,059h,093h,050h,00fh,01dh,023h,022h,032h,022h,025h,064h	; 41d0  .....Y.P..#"2"%d
	defb 053h,025h,0d3h,034h,05fh,001h,0f2h,09ah,0dfh,0bbh,055h,0dch,0ffh,0b5h,0dbh,05bh	; 41e0  S%.4_.....U....[
	defb 0fdh,0fch,059h,059h,0b5h,020h,00fh,01dh,032h,022h,033h,023h,022h,045h,053h,045h	; 41f0  ..YY. ..2"3#"ESE
	defb 0d5h,043h,045h,005h,0d1h,09eh,0cfh,0cdh,05bh,0cbh,0ffh,0fdh,0b5h,055h,05bh,0ffh	; 4200  .CE.....[....U[.
	defb 0cdh,0c3h,095h,0b3h,020h,00eh,01eh,002h,032h,023h,022h,034h,034h,035h,054h,055h	; 4210  .... ...2#"445TU
	defb 0dch,095h,045h,0bdh,0cdh,00dh,071h,080h,05ch,036h,0c1h,004h,0b0h,085h,059h,0bfh	; 4220  ..E...q.\6....Y.
	defb 0fdh,0c5h,039h,053h,002h,001h,09ch,003h,022h,023h,023h,025h,055h,055h,059h,05fh	; 4230  ..9S...."##%UUY_
	defb 0dbh,055h,049h,0dfh,0dbh,0cfh,0dfh,035h,0bbh,0cdh,0ffh,0cch,0d5h,034h,055h,0bch	; 4240  .UI....5.....4U.
	defb 0ffh,0dbh,039h,054h,002h,002h,006h,000h,00bh,090h,00dh,050h,092h,094h,04bh,0dch	; 4250  ..9T.......P..K.
	defb 05bh,0d5h,0bch,0fch,0bdh,0f2h,05dh,0bbh,0bch,0f5h,09bh,0b4h,045h,033h,05bh,0dfh	; 4260  [.....].....E3[.
	defb 002h,005h,00bh,0b0h,080h,0bdh,039h,021h,095h,0b5h,04bh,0bdh,0ffh,0f3h,05fh,0fbh	; 4270  ......9!..K..._.
	defb 0bbh,055h,0bfh,0bbh,0cfh,0ffh,0cdh,0b4h,045h,055h,0bbh,0bdh,0d5h,033h,043h,008h	; 4280  .U......EU...3C.
	defb 002h,030h,040h,03bh,020h,05bh,0a0h,032h,0b0h,007h,010h,00bh,010h,08eh,0b9h,0fdh	; 4290  .0@. [.2........
	defb 055h,0bch,0c5h,0bch,0dch,0bdh,0b5h,045h,09bh,0dfh,0fdh,0d9h,053h,004h,002h,095h	; 42a0  U......E....S...
	defb 002h,023h,051h,0fbh,0fch,0ffh,0c5h,043h,05bh,0bfh,0dfh,0ffh,0cch,0bdh,0fch,09bh	; 42b0  .#Q....C[.......
	defb 0cch,095h,0ffh,0cbh,0dbh,094h,005h,0f1h,002h,006h,089h,045h,0ddh,0bfh,0dfh,095h	; 42c0  ...........E....
	defb 034h,045h,05bh,0bbh,0fdh,0c2h,0bbh,099h,045h,0dbh,09dh,0fbh,0cdh,0dbh,094h,023h	; 42d0  4E[.....E......#
	defb 055h,0bdh,0dbh,094h,059h,054h,030h,00eh,01eh,004h,04ch,0ffh,0fbh,0b5h,042h,035h	; 42e0  U...YT0...L...B5
	defb 045h,0dbh,019h,031h,015h,0f0h,0a3h,0bbh,059h,0b9h,0dch,0bch,0ddh,0dbh,095h,049h	; 42f0  E..1....Y......I
	defb 0bbh,0dfh,0fdh,0c5h,043h,053h,020h,00dh,01fh,002h,045h,01fh,0ffh,0d3h,035h,022h	; 4300  ....CS ...E...5"
	defb 05dh,035h,0dch,0ddh,0ddh,055h,0cdh,0ddh,054h,05ch,09ch,0c1h,0ddh,086h,0dch,094h	; 4310  ]5...U..T\......
	defb 023h,045h,0dfh,0fdh,095h,010h,011h,002h,010h,091h,004h,0d5h,0d6h,0b1h,045h,022h	; 4320  #E............E"
	defb 022h,035h,095h,0cch,0ddh,0ddh,0c5h,0bdh,0dch,045h,0bch,09bh,0c1h,0ddh,086h,0cbh	; 4330  "5.......E......
	defb 0b4h,023h,055h,0bch,0dbh,055h,002h,013h,091h,00dh,096h,0cfh,033h,022h,023h,022h	; 4340  .#U..U......3"#"
	defb 024h,095h,0bch,0ddh,0ddh,0d5h,034h,0c5h,044h,0b9h,0bdh,002h,012h,009h,030h,00ah	; 4350  $.....4.D.....0.
	defb 030h,088h,0b4h,055h,039h,095h,020h,00dh,01eh,006h,0dfh,004h,001h,0c0h,022h,083h	; 4360  0..U9. .......".
	defb 034h,0c4h,0bch,0cdh,006h,041h,017h,0b0h,004h,012h,08eh,0dch,0b9h,094h,024h,035h	; 4370  4....A........$5
	defb 0bdh,0d5h,052h,039h,094h,00dh,01fh,04bh,0fbh,0f4h,0c8h,023h,022h,015h,040h,029h	; 4380  ..R9...K...#".@)
	defb 010h,0c0h,0ddh,00fh,0b0h,080h,0c9h,004h,002h,002h,000h,08fh,053h,022h,035h,0bch	; 4390  ............S"5.
	defb 034h,032h,03bh,093h,030h,00ch,020h,002h,0c1h,0f4h,042h,022h,01eh,061h,088h,024h	; 43a0  42..0. ...B".a.$
	defb 09ch,0bbh,0cch,0cdh,0ddh,0d5h,05ch,099h,004h,081h,002h,020h,086h,09bh,053h,045h	; 43b0  ......\.... ..SE
	defb 077h,095h,025h,03bh,008h,041h,002h,020h,082h,004h,01ch,0b4h,002h,011h,08ah,023h	; 43c0  w.%..A. .......#
	defb 033h,022h,035h,0b5h,05bh,0cch,0cch,0cbh,0bch,09bh,002h,021h,020h,0d0h,088h,099h	; 43d0  3"5.[......! ...
	defb 022h,025h,077h,093h,023h,035h,039h,094h,002h,021h,08fh,026h,0cfh,043h,022h,033h	; 43e0  "%w.#59..!.&.C"3
	defb 044h,032h,042h,023h,024h,053h,045h,099h,0cch,054h,099h,00ah,0d1h,05ch,060h,088h	; 43f0  D2B#$SE..T...\`.
	defb 0bch,095h,032h,024h,017h,0d2h,049h,033h,02bh,002h,021h,008h,070h,096h,014h,032h	; 4400  ..2$..I3+.!.p..2
	defb 022h,023h,044h,043h,022h,023h,033h,052h,044h,054h,053h,055h,0c9h,0bbh,0cch,0cch	; 4410  "#DC"#3RDTSU....
	defb 0c9h,0bbh,0bch,053h,022h,002h,021h,08ah,035h,049h,029h,092h,00ch,01fh,046h,0c4h	; 4420  ...S".!.5I)...F.
	defb 022h,024h,022h,028h,0c1h,03dh,010h,040h,040h,052h,040h,02fh,080h,041h,0e0h,080h	; 4430  "$"(.=.@@R@/.A..
	defb 055h,0c1h,099h,003h,010h,040h,060h,08ch,0d5h,042h,039h,059h,052h,00ch,01fh,023h	; 4440  U....@`..B9YR..#
	defb 063h,024h,045h,055h,055h,004h,021h,053h,080h,004h,050h,056h,090h,000h,0c0h,002h	; 4450  c$EUU.!S..PV....
	defb 0a0h,040h,0b0h,088h,093h,032h,022h,034h,017h,0d2h,024h,034h,095h,002h,011h,04eh	; 4460  .@...2"4..$4...N
	defb 050h,08dh,045h,059h,0b9h,095h,044h,002h,023h,034h,035h,022h,033h,055h,0b4h,055h	; 4470  P.EY..D.#45"3U.U
	defb 045h,0f1h,026h,0a0h,000h,0b0h,006h,033h,003h,040h,012h,0b1h,086h,004h,055h,059h	; 4480  E.&....3.@....UY
	defb 099h,099h,052h,002h,010h,0c1h,08ch,050h,024h,05bh,045h,055h,099h,0b2h,022h,034h	; 4490  ..R....P$[EU.."4
	defb 053h,034h,023h,002h,002h,001h,04ah,0c0h,080h,044h,002h,001h,002h,0e0h,0c1h,099h	; 44a0  S4#...J..D......
	defb 083h,040h,002h,023h,022h,05ah,0d1h,09dh,0b4h,059h,09bh,0bbh,053h,032h,022h,053h	; 44b0  .@.#"Z...Y..S2"S
	defb 045h,032h,002h,035h,017h,0d2h,054h,059h,044h,030h,00dh,01eh,044h,059h,09bh,09bh	; 44c0  E2.5..TYD0..DY..
	defb 0c5h,030h,000h,025h,022h,053h,04fh,071h,02eh,0a0h,01eh,030h,008h,0c0h,04eh,010h	; 44d0  .0.%"SOq...0..N.
	defb 080h,022h,002h,001h,081h,0d5h,054h,020h,0e1h,002h,000h,007h,0f1h,085h,0bch,0b9h	; 44e0  ."....T ........
	defb 020h,002h,025h,022h,04ch,091h,03ch,0a0h,042h,010h,084h,042h,055h,032h,034h,034h	; 44f0   .%"L.<.B..BU244
	defb 001h,001h,081h,017h,0d3h,004h,002h,00ah,010h,050h,010h,044h,0e1h,090h,0b9h,002h	; 4500  .........P.D....
	defb 025h,044h,042h,023h,045h,0bdh,0b5h,09bh,0dch,054h,045h,054h,023h,045h,035h,002h	; 4510  %DB#E....TET#E5.
	defb 012h,083h,0d2h,055h,045h,043h,002h,011h,07ch,050h,007h,050h,099h,0cdh,0cbh,022h	; 4520  ...UEC..|P.P..."
	defb 04fh,053h,032h,033h,044h,05dh,045h,09bh,0dch,055h,059h,054h,033h,045h,045h,020h	; 4530  OS23D]E..UYT3EE
	defb 003h,045h,017h,0d4h,055h,099h,054h,014h,061h,096h,004h,059h,0bch,0bch,0dch,093h	; 4540  .E..U.T.a..Y....
	defb 002h,03bh,0d4h,023h,034h,045h,093h,035h,09bh,0b5h,059h,0bbh,094h,033h,023h,044h	; 4550  ...#4E.5..Y..3#D
	defb 030h,054h,071h,082h,0d5h,094h,059h,01ah,0b1h,002h,012h,019h,0d0h,090h,0b0h,002h	; 4560  0Tq...Y.........
	defb 02bh,0d5h,032h,024h,059h,0d3h,025h,0bbh,059h,0bch,0cbh,032h,033h,023h,034h,002h	; 4570  +.2$Y.%.Y..23#4.
	defb 013h,0c0h,099h,004h,021h,010h,040h,061h,090h,08fh,0cdh,0dch,0b0h,002h,025h,094h	; 4580  ....!.@a......%.
	defb 023h,043h,04bh,0b2h,023h,0b9h,09bh,0dch,0b9h,042h,004h,021h,080h,000h,002h,012h	; 4590  #CK.#....B.!....
	defb 00fh,0e0h,083h,053h,00ch,01eh,034h,002h,001h,083h,0ddh,090h,000h,022h,065h,051h	; 45a0  ...S..4......"eQ
	defb 08bh,035h,0cbh,045h,0bbh,0bdh,0fbh,055h,055h,054h,043h,032h,000h,008h,031h,099h	; 45b0  .5.E...UUTC2..1.
	defb 0d5h,095h,095h,043h,00ch,01eh,044h,05bh,0cdh,0ddh,0cbh,040h,002h,022h,033h,05bh	; 45c0  ...C..D[...@."3[
	defb 0f5h,045h,059h,055h,0dbh,0dfh,0b5h,044h,045h,044h,002h,005h,067h,050h,082h,042h	; 45d0  .EYU...DED..gP.B
	defb 00ch,01eh,07eh,051h,087h,0ddh,0b4h,000h,022h,023h,035h,045h,094h,03dh,081h,031h	; 45e0  ..~Q...."#5E.=.1
	defb 030h,01ch,0b0h,05bh,010h,083h,023h,000h,000h,002h,002h,002h,081h,054h,032h,002h	; 45f0  0..[..#......T2.
	defb 001h,023h,0d0h,007h,0f0h,006h,0f0h,007h,040h,07fh,0a1h,016h,070h,003h,030h,088h	; 4600  .#......@...p.0.
	defb 044h,022h,045h,043h,044h,020h,000h,000h,034h,014h,051h,002h,004h,034h,010h,080h	; 4610  D"ECD ..4.Q..4..
	defb 050h,028h,0f2h,080h,042h,01ch,081h,002h,020h,012h,030h,052h,050h,0c0h,055h,080h	; 4620  P(..B... .0RP.U.
	defb 050h,002h,002h,010h,030h,026h,010h,002h,001h,080h,0bbh,002h,002h,01ah,031h,06fh	; 4630  P...0&........1o
	defb 0d0h,051h,010h,073h,060h,002h,000h,084h,045h,0bfh,0ffh,0dfh,0d0h,002h,003h,00ah	; 4640  .Q.s`...E.......
	defb 081h,002h,003h,080h,0bbh,030h,0e1h,08ah,025h,0bfh,052h,027h,000h,023h,06ch,052h	; 4650  .....0..%.R'.#lR
	defb 045h,053h,049h,05bh,071h,004h,003h,006h,000h,087h,033h,020h,00ch,01dh,033h,049h	; 4660  ESI[q.....3 ..3I
	defb 0dbh,093h,005h,0a1h,08eh,059h,0dfh,0f0h,023h,002h,046h,0b6h,052h,024h,032h,034h	; 4670  .....Y..#.F.R$24
	defb 0bdh,0ffh,0cbh,060h,004h,003h,00ah,0b0h,087h,00bh,01eh,002h,033h,023h,059h,030h	; 4680  ...`........3#Y0
	defb 003h,026h,081h,002h,002h,088h,037h,0b7h,052h,051h,042h,013h,033h,052h,0d5h,0c1h	; 4690  .&....7.RQB.3R..
	defb 000h,022h,050h,08fh,0d3h,033h,030h,00bh,01fh,003h,034h,035h,035h,043h,022h,034h	; 46a0  ."P..30...455C"4
	defb 05bh,055h,0ffh,0f0h,024h,081h,086h,07bh,052h,037h,012h,071h,022h,040h,0c2h,000h	; 46b0  [U..$..{R7.q"@..
	defb 080h,002h,002h,001h,087h,034h,022h,00bh,01fh,002h,023h,033h,043h,034h,0c1h,084h	; 46c0  .....4"...#3C4..
	defb 045h,09ch,0ffh,0fbh,022h,02eh,0d1h,012h,080h,084h,052h,03bh,022h,045h,042h,0c2h	; 46d0  E...".....R."EB.
	defb 000h,07ah,000h,015h,061h,002h,011h,02bh,021h,007h,050h,015h,0e0h,082h,039h,0ffh	; 46e0  .z..a..+!.P...9.
	defb 0c2h,0c3h,022h,00ch,0b0h,083h,033h,024h,033h,052h,004h,023h,083h,0d0h,035h,053h	; 46f0  .."...3$3R.#..5S
	defb 053h,002h,011h,002h,060h,013h,040h,059h,000h,081h,042h,05bh,002h,015h,0c0h,022h	; 4700  S...`.@Y..B[..."
	defb 083h,045h,0f5h,043h,055h,002h,014h,0c0h,095h,080h,054h,008h,041h,003h,062h,043h	; 4710  .E.CU.....T.A.bC
	defb 020h,087h,055h,05fh,0cfh,053h,029h,052h,024h,054h,012h,0d1h,082h,09fh,0f5h,024h	; 4720   .U_.S)R$T.....$
	defb 004h,025h,077h,030h,084h,094h,00bh,020h,023h,032h,029h,0a1h,090h,024h,0b5h,059h	; 4730  .%w0... #2)..$.Y
	defb 05ch,0ffh,002h,05ch,022h,05dh,0b4h,025h,092h,035h,09fh,0ffh,023h,053h,016h,051h	; 4740  \..\"].%.5..#S.Q
	defb 008h,041h,085h,099h,0b9h,04bh,040h,00bh,01fh,045h,031h,00ah,052h,084h,034h,0cfh	; 4750  .A...K@..E1.R.4.
	defb 0fch,024h,0c2h,043h,0b1h,086h,022h,0c5h,024h,0dfh,0fbh,053h,049h,002h,024h,085h	; 4760  .$.C..".$..SI.$.
	defb 04ch,0bch,0b4h,00bh,01fh,032h,006h,031h,075h,061h,08eh,054h,0cfh,0f5h,034h,0c2h	; 4770  L....2.1ua.T..4.
	defb 022h,05dh,0f3h,022h,0c4h,023h,04fh,0ffh,023h,04bh,002h,014h,085h,0dbh,0bdh,0b4h	; 4780  "].".#O.#K......
	defb 00bh,020h,034h,002h,022h,01ah,0d0h,08eh,0b3h,05fh,0ffh,024h,0cbh,095h,05dh,0c4h	; 4790  . 4."...._.$..].
	defb 022h,0c4h,035h,0bfh,0fbh,094h,033h,00eh,084h,09dh,04bh,0ddh,0c4h,040h,00ah,020h	; 47a0  ".5...3...K..@.
	defb 002h,034h,034h,042h,022h,032h,035h,09bh,095h,0bfh,0fch,023h,05fh,0cdh,0dch,0b9h	; 47b0  .44B"25....#_...
	defb 059h,0c4h,022h,05fh,0f5h,055h,055h,052h,004h,051h,002h,031h,086h,09ch,094h,00ah	; 47c0  Y."_.UUR.Q.1....
	defb 020h,003h,053h,045h,008h,091h,087h,035h,059h,095h,05dh,0f5h,023h,055h,0cbh,067h	; 47d0   .SE...5Y.].#U.g
	defb 081h,040h,0f0h,084h,05fh,0c4h,055h,0b4h,032h,002h,023h,082h,069h,0cbh,083h,002h	; 47e0  .@.._.U.2.#.i...
	defb 021h,001h,0f0h,014h,0e0h,004h,040h,088h,0bbh,0b5h,0dfh,0f5h,022h,035h,0dbh,075h	; 47f0  !.....@....."5.u
	defb 075h,043h,011h,05ch,0a0h,083h,09bh,043h,035h,054h,002h,021h,083h,0d3h,041h,0dfh	; 4800  uC.\...C5T.!..A.
	defb 0b3h,006h,061h,016h,0f0h,002h,030h,00ch,0a0h,08fh,0bbh,093h,04ch,0ffh,002h,05fh	; 4810  ..a...0.....L.._
	defb 0dch,034h,077h,0bdh,053h,024h,0ffh,0fbh,059h,0b5h,035h,071h,004h,041h,01eh,0c0h	; 4820  .4w.S$..Y.5q.A..
	defb 006h,060h,099h,021h,004h,093h,034h,022h,032h,045h,05bh,0cbh,093h,04ch,0fdh,024h	; 4830  .`.!..4"2E[..L.$
	defb 055h,09bh,0f7h,053h,0cdh,0f5h,025h,0ffh,0d5h,059h,0dch,044h,045h,002h,022h,083h	; 4840  U..S..%..Y.DE.".
	defb 04dh,0fch,084h,030h,006h,071h,097h,043h,033h,033h,022h,045h,059h,0cch,0b5h,05ch	; 4850  M..0.q.C33"EY..\
	defb 0f5h,023h,052h,049h,0dfh,0fbh,095h,054h,025h,0ffh,0fbh,0b9h,0bbh,022h,029h,002h	; 4860  .#RI...T%....").
	defb 032h,05ch,030h,080h,089h,002h,021h,03bh,040h,042h,0a0h,01fh,070h,00eh,0b0h,08dh	; 4870  2\0...!.@B..p...
	defb 09dh,0ffh,035h,022h,035h,0bbh,0c9h,042h,053h,02dh,0ffh,0c9h,0bbh,0c9h,01dh,0f1h	; 4880  ..5"5..BS-......
	defb 00fh,004h,002h,020h,082h,022h,054h,042h,070h,0a1h,02dh,0e0h,004h,040h,011h,020h	; 4890  ... ."TBp.-..@.
	defb 08dh,092h,029h,0fbh,0dbh,053h,025h,039h,0ffh,055h,099h,055h,053h,025h,099h,002h	; 48a0  ..)..S%9.U.US%..
	defb 022h,079h,050h,008h,090h,02bh,040h,01ah,0c1h,047h,071h,090h,093h,045h,0fch,0f5h	; 48b0  "yP..+@..Gq..E..
	defb 042h,035h,0dfh,0ddh,092h,094h,02fh,0ffh,0b9h,0bbh,099h,092h,034h,002h,022h,082h	; 48c0  B5..../.....4.".
	defb 02bh,0cdh,059h,013h,041h,088h,005h,055h,054h,052h,022h,024h,059h,0bch,0b5h,00ch	; 48d0  +.Y.A..UTR"$Y...
	defb 051h,0c0h,023h,08bh,09dh,0b5h,032h,024h,05fh,0fbh,055h,099h,0b9h,052h,023h,059h	; 48e0  Q.#...2$_.U..R#Y
	defb 002h,031h,085h,043h,0bdh,0f4h,00ah,020h,059h,002h,022h,008h,010h,055h,0f0h,028h	; 48f0  .1.C... Y."..U.(
	defb 020h,0b1h,0f3h,023h,053h,059h,034h,032h,032h,0bfh,0f9h,055h,0bch,0cbh,052h,024h	; 4900   ..#SY422..U..R$
	defb 053h,000h,017h,0d2h,043h,0ffh,084h,009h,021h,003h,099h,0b9h,055h,032h,024h,045h	; 4910  S...C...!...U2$E
	defb 09bh,0cch,0cbh,0bdh,0ffh,0f5h,025h,032h,035h,035h,032h,04ch,0ffh,0cbh,0bch,0ddh	; 4920  ......%2552L....
	defb 0cbh,052h,045h,033h,004h,051h,088h,03dh,09dh,0d4h,009h,022h,009h,0bch,0dbh,094h	; 4930  .RE3.Q.=..."....
	defb 03eh,011h,00ah,0d0h,091h,0cbh,09dh,0ffh,0f5h,022h,053h,032h,049h,032h,045h,0ffh	; 4940  >........"S2I2E.
	defb 0dbh,0bch,0dch,0cch,032h,045h,022h,002h,031h,098h,031h,0dfh,0f3h,030h,009h,021h	; 4950  ....2E".1.1..0.!
	defb 09fh,0fdh,0fdh,095h,032h,023h,045h,05ch,0ddh,0dch,0bdh,0ffh,0fbh,025h,0b5h,024h	; 4960  ....2#E\.....%.$
	defb 05bh,032h,059h,002h,041h,07ch,040h,081h,0c5h,025h,002h,042h,085h,029h,0d9h,0f3h	; 4970  [2Y.A|@..%.B.)..
	defb 009h,021h,03bh,002h,031h,017h,0c0h,067h,030h,01dh,0d1h,088h,0dfh,0d3h,023h,059h	; 4980  .!..1..g0.....#Y
	defb 0b5h,0d5h,032h,05fh,0ffh,05dh,081h,002h,030h,053h,050h,002h,031h,0c0h,0dfh,080h	; 4990  ..2_.]..0SP.1...
	defb 054h,004h,061h,082h,0fch,0fdh,0b5h,019h,0f1h,002h,031h,08fh,0c9h,0cfh,0f0h,005h	; 49a0  T.a.......1.....
	defb 0b5h,09ch,0d9h,032h,0fdh,0ffh,0d9h,0cch,0cdh,0dch,0cbh,055h,002h,032h,089h,051h	; 49b0  ...2.......U.2.Q
	defb 0ffh,094h,009h,021h,0bfh,0ffh,0fdh,0b5h,053h,024h,0b1h,0c0h,0ddh,086h,0cch,0dfh	; 49c0  ...!....S$......
	defb 0f9h,003h,05bh,0bfh,0bfh,02ah,0e1h,054h,080h,070h,0f1h,01eh,0c0h,006h,092h,01eh	; 49d0  ..[..*.T.p......
	defb 050h,083h,008h,022h,003h,0fdh,002h,041h,090h,093h,024h,045h,059h,0bdh,0ddh,0c9h	; 49e0  P.."...A..$EY...
	defb 0dfh,0f4h,025h,0b5h,0dbh,0f9h,035h,0dfh,0ffh,0bbh,002h,041h,080h,0cbh,002h,043h	; 49f0  ..%...5....A...C
	defb 08ah,04dh,0ffh,0b5h,008h,022h,009h,0dfh,0ffh,0ddh,0b9h,053h,00fh,081h,04ah,001h	; 4a00  .M...".....S..J.
	defb 082h,0cdh,0f9h,022h,004h,081h,012h,020h,080h,0fch,002h,042h,053h,000h,080h,034h	; 4a10  ..."... ...BS..4
	defb 011h,0b1h,081h,049h,0fdh,004h,081h,081h,009h,0dch,002h,044h,04ah,041h,04bh,0a0h	; 4a20  ...I.......DJAK.
	defb 019h,0e0h,004h,080h,084h,0fch,05dh,0fdh,0f9h,09bh,002h,042h,080h,0b2h,011h,0c2h	; 4a30  ......]....B....
	defb 082h,04ch,0ddh,054h,002h,043h,082h,0dch,099h,042h,002h,043h,087h,0dch,0cfh,0ffh	; 4a40  .L.T.C...B.C....
	defb 0f5h,05bh,0bfh,0b3h,05bh,01ah,061h,002h,042h,081h,0c3h,023h,004h,081h,082h,03fh	; 4a50  .[..[.a.B..#...?
	defb 0c8h,0d4h,009h,001h,084h,0dfh,0cfh,0dbh,059h,042h,066h,0f1h,074h,0d1h,088h,0bbh	; 4a60  ........YBf.t...
	defb 0ffh,0c5h,045h,05dh,0b3h,05fh,0fch,055h,002h,043h,080h,0c5h,009h,001h,081h,0d2h	; 4a70  ..E]._.U.C......
	defb 0d9h,00fh,0a2h,008h,080h,086h,0c9h,055h,040h,034h,045h,099h,0bdh,014h,012h,00bh	; 4a80  .......U@4E.....
	defb 000h,050h,090h,083h,0dfh,0fch,099h,0bbh,078h,031h,009h,0e0h,002h,032h,087h,023h	; 4a90  .P......x1...2.#
	defb 0d8h,0d3h,009h,022h,04bh,0ddh,095h,002h,032h,004h,062h,088h,0bch,0dfh,0ffh,023h	; 4aa0  ..."K...2.b....#
	defb 0d4h,022h,05fh,0ffh,055h,008h,0e2h,010h,090h,045h,030h,008h,0e0h,039h,030h,080h	; 4ab0  ."_.U....E0..90.
	defb 0d3h,018h,071h,081h,09bh,09fh,014h,0e1h,002h,040h,008h,0e1h,08ah,0ddh,0cdh,0bfh	; 4ac0  ..q......@......
	defb 0ffh,052h,053h,003h,0cfh,0f9h,055h,09ch,07eh,0b2h,080h,0dch,027h,0a2h,083h,02dh	; 4ad0  .RS...U.~...'..-
	defb 0ddh,09dh,009h,027h,051h,0c0h,049h,002h,035h,014h,020h,004h,020h,051h,090h,00bh	; 4ae0  ...'Q.I.5. . Q..
	defb 060h,004h,071h,006h,0b1h,081h,0dbh,042h,002h,031h,083h,09dh,0cfh,04dh,030h,002h	; 4af0  `.q....B.1...M0.
	defb 041h,082h,094h,0bch,059h,002h,041h,025h,0a0h,079h,092h,087h,0ffh,0d4h,032h,04bh	; 4b00  A...Y.A%.y....2K
	defb 0ffh,0fch,055h,09bh,008h,0f2h,00bh,020h,008h,0e1h,089h,025h,0d9h,0d4h,040h,009h	; 4b10  ..U.... ...%..@.
	defb 022h,035h,099h,0bdh,04bh,00dh,052h,002h,043h,037h,011h,084h,03dh,0ffh,0f9h,045h	; 4b20  "5..K.R.C7..=..E
	defb 05bh,00bh,034h,080h,020h,014h,011h,02bh,010h,004h,081h,083h,039h,0bbh,0dfh,049h	; 4b30  [.4. ..+....9..I
	defb 002h,046h,00bh,040h,084h,0f4h,023h,05fh,0ffh,0b5h,05eh,061h,002h,042h,080h,0c2h	; 4b40  .F.@..#_..^a.B..
	defb 002h,041h,082h,04bh,0cdh,089h,006h,0c3h,085h,06bh,0b9h,030h,034h,045h,055h,00ch	; 4b50  .A.K.....k.04EU.
	defb 0a2h,080h,0cbh,014h,031h,009h,040h,044h,0a0h,00fh,0b0h,000h,0e3h,002h,041h,082h	; 4b60  ....1.@D......A.
	defb 02fh,0d8h,095h,006h,0c1h,005h,090h,081h,0ffh,0b4h,002h,041h,06ch,000h,00bh,051h	; 4b70  /..........Al..Q
	defb 029h,0d0h,0c1h,0ffh,083h,0fbh,035h,055h,059h,002h,043h,00fh,0c0h,07dh,001h,081h	; 4b80  ).....5UY.C..}..
	defb 0dch,0d9h,004h,082h,083h,04bh,0fdh,0c5h,033h,004h,081h,080h,09bh,012h,001h,074h	; 4b90  .....K..3......t
	defb 0d0h,021h,050h,051h,000h,042h,060h,079h,061h,003h,022h,08dh,054h,017h,0d2h,02bh	; 4ba0  .!PQ.B`ya.".T..+
	defb 0ddh,0f9h,090h,009h,022h,034h,04bh,0fdh,0d5h,043h,002h,041h,06ah,090h,001h,061h	; 4bb0  ...."4K..C.Aj..a
	defb 086h,055h,0bfh,0ffh,0f5h,032h,024h,055h,00dh,091h,002h,042h,080h,0b5h,002h,041h	; 4bc0  .U...2$U...B...A
	defb 081h,0cfh,088h,004h,081h,083h,003h,05dh,0fdh,0f5h,028h,041h,002h,040h,013h,062h	; 4bd0  .......]..(A.@.b
	defb 082h,0b5h,05dh,0ffh,071h,0c1h,002h,042h,012h,012h,002h,041h,089h,024h,0ddh,098h	; 4be0  ..].q..B...A.$..
	defb 043h,00ah,021h,03bh,0dfh,0fdh,030h,002h,031h,028h,051h,002h,030h,087h,0bbh,049h	; 4bf0  C.!...0.1(Q.0..I
	defb 0cdh,052h,023h,045h,055h,095h,01ah,0f3h,003h,010h,002h,030h,082h,02ch,0dfh,018h	; 4c00  .R#EU......0.,..
	defb 002h,031h,091h,03dh,0ddh,0d6h,030h,023h,054h,055h,09bh,0cdh,0cch,0ddh,0dbh,0b9h	; 4c10  .1.=..0#TU......
	defb 034h,033h,030h,023h,044h,06eh,011h,004h,063h,083h,09bh,017h,0d2h,039h,008h,0e1h	; 4c20  430#Dn..c....9..
	defb 002h,030h,084h,05fh,0dfh,0fdh,040h,023h,00dh,051h,011h,0e2h,083h,0b5h,034h,000h	; 4c30  .0._..@#.Q....4.
	defb 000h,07ah,061h,00dh,065h,080h,0cbh,01fh,031h,054h,020h,048h,0e1h,085h,036h,0cdh	; 4c40  .za.e...1T H..6.
	defb 0f9h,040h,003h,054h,022h,0d3h,081h,0dbh,095h,002h,031h,052h,060h,004h,070h,00dh	; 4c50  .@.T".....1R`.p.
	defb 050h,01dh,012h,085h,0dbh,017h,0d4h,023h,01ch,0ffh,004h,061h,083h,004h,0cdh,0bdh	; 4c60  P......#...a....
	defb 0b3h,068h,031h,020h,0a2h,03ch,0a0h,04eh,0a1h,073h,0c0h,006h,0a1h,00dh,043h,080h	; 4c70  .h1 .<.N.s....C.
	defb 0dch,03eh,031h,088h,04fh,0dbh,044h,00ah,021h,00dh,0fdh,0bdh,043h,004h,061h,002h	; 4c80  .>1.O.D.!...C.a.
	defb 034h,080h,043h,0c1h,000h,008h,0d2h,00bh,000h,002h,034h,08bh,029h,04bh,0fdh,099h	; 4c90  4.C.......4.)K..
	defb 00ah,021h,009h,0f9h,0dbh,094h,003h,044h,007h,0e3h,028h,090h,041h,0d0h,06eh,021h	; 4ca0  .!.....D..(.A.n!
	defb 003h,000h,008h,0d4h,080h,0cdh,00fh,051h,011h,030h,008h,0c1h,085h,003h,04dh,0dfh	; 4cb0  .......Q.0....M.
	defb 0d9h,002h,034h,007h,0e1h,007h,0d1h,004h,064h,00bh,001h,028h,024h,002h,031h,01fh	; 4cc0  ..4.....d..($.1.
	defb 0e0h,00fh,051h,083h,009h,0ddh,0bfh,0f6h,002h,031h,00ah,0f4h,06ch,072h,070h,010h	; 4cd0  ..Q......1..lrp.
	defb 004h,070h,00bh,004h,042h,091h,082h,0cfh,0fbh,040h,00ah,0f1h,059h,020h,082h,0fdh	; 4ce0  .p..B....@..Y ..
	defb 002h,035h,008h,0c5h,002h,032h,059h,030h,00bh,002h,002h,031h,008h,0c1h,082h,034h	; 4cf0  .5...2Y0...1...4
	defb 0fdh,0b4h,002h,031h,086h,003h,0cch,0dfh,0d1h,042h,034h,04bh,006h,093h,004h,063h	; 4d00  ...1.....B4K...c
	defb 00bh,001h,00eh,011h,013h,0d1h,002h,031h,083h,094h,0bfh,0d9h,050h,004h,061h,085h	; 4d10  .......1....P.a.
	defb 05ch,0cfh,0ddh,042h,045h,045h,00fh,057h,002h,032h,004h,070h,018h,033h,02ah,001h	; 4d20  \..BEE.W.2.p.3*.
	defb 00ah,080h,080h,033h,002h,031h,082h,0cfh,0bfh,0d4h,027h,0c1h,080h,099h,002h,032h	; 4d30  ...3.1....'....2
	defb 0c0h,054h,077h,053h,00bh,001h,025h,0a3h,006h,091h,081h,0dfh,085h,002h,031h,083h	; 4d40  .TwS..%.......1.
	defb 005h,046h,06dh,0f1h,025h,071h,004h,062h,00fh,050h,013h,0b2h,068h,061h,006h,0a0h	; 4d50  .Fm.%q.b.P..ha..
	defb 023h,053h,002h,030h,066h,010h,081h,099h,030h,008h,0c1h,050h,0e0h,025h,0d0h,01ah	; 4d60  #S.0f...0..P.%..
	defb 051h,00fh,053h,002h,031h,081h,003h,020h,008h,0d2h,01eh,0d1h,002h,032h,047h,0b0h	; 4d70  Q.S.1.. .....2G.
	defb 081h,095h,053h,002h,031h,082h,054h,0fdh,0d9h,01ch,082h,020h,0e1h,00dh,023h,084h	; 4d80  ..S.1.T.... ..#.
	defb 003h,023h,000h,003h,043h,01ah,072h,006h,092h,06eh,081h,006h,091h,084h,003h,04fh	; 4d90  .#..C.r..n.....O
	defb 0dfh,091h,090h,002h,032h,046h,0e1h,00dh,022h,07dh,060h,07dh,0d0h,002h,032h,03eh	; 4da0  ....2F.."}`}..2>
	defb 0f1h,01eh,0a1h,063h,020h,002h,032h,083h,04ch,0fch,0d9h,090h,019h,081h,058h,090h	; 4db0  ...c .2.L.....X.
	defb 051h,0f0h,004h,062h,07dh,080h,062h,040h,06ah,0b0h,011h,0a1h,04fh,0e0h,00dh,021h	; 4dc0  Q..b}.b@j...O..!
	defb 081h,0c8h,0f9h,00fh,052h,085h,04ch,06fh,0dbh,040h,023h,044h,015h,001h,080h,0cch	; 4dd0  ....R.Lo.@#D....
	defb 002h,033h,002h,000h,066h,090h,01ch,0a4h,080h,0bch,01ch,071h,082h,09fh,0f9h,034h	; 4de0  .3..f......q...4
	defb 002h,031h,054h,010h,082h,059h,090h,024h,007h,0d2h,080h,0cbh,002h,033h,080h,033h	; 4df0  .1T..Y.$.....3.3
	defb 006h,091h,002h,032h,002h,041h,008h,0c1h,045h,040h,01ch,071h,084h,009h,041h,09fh	; 4e00  ...2.A..E@.q..A.
	defb 0ddh,043h,001h,041h,001h,020h,008h,0b0h,080h,054h,01ch,071h,05bh,060h,00dh,030h	; 4e10  .C.A. ...T.q[`.0
	defb 03eh,0c0h,0c1h,055h,003h,040h,00fh,051h,058h,020h,023h,000h,085h,022h,004h,091h	; 4e20  >..U.@.QX #.."..
	defb 0dfh,0cdh,0b4h,07dh,011h,01ch,090h,08ah,0bbh,0b9h,054h,033h,000h,003h,022h,020h	; 4e30  ...}......T3.."
	defb 000h,003h,032h,027h,0a1h,001h,011h,004h,061h,08ah,09dh,0c9h,044h,040h,00ah,022h	; 4e40  ..2'....a...D@."
	defb 009h,01ch,0d9h,019h,044h,004h,072h,0c0h,09bh,05dh,060h,082h,042h,003h,022h,00bh	; 4e50  ....D.r..]`.B.".
	defb 001h,00dh,060h,01ch,0b0h,02ch,021h,004h,070h,048h,0d1h,081h,0dfh,099h,002h,041h	; 4e60  ..`..,!.pH.....A
	defb 084h,004h,014h,0dfh,0d9h,094h,008h,0e3h,080h,0b9h,002h,041h,089h,032h,022h,022h	; 4e70  ...........A.2""
	defb 023h,030h,002h,023h,033h,044h,035h,008h,0f1h,00fh,071h,082h,01dh,0fdh,0f4h,002h	; 4e80  #0.#3D5...q.....
	defb 041h,083h,003h,049h,09dh,0f9h,004h,082h,086h,059h,0b9h,0b9h,094h,034h,052h,023h	; 4e90  A..I.....Y...4R#
	defb 07eh,021h,006h,0d0h,0c0h,033h,004h,082h,002h,040h,08ah,0d5h,035h,01fh,0dfh,05fh	; 4ea0  ~!...3...@..5.._
	defb 030h,00bh,021h,09fh,0cdh,0d1h,00bh,021h,013h,0f1h,080h,09bh,002h,031h,0c0h,032h	; 4eb0  0.!....!.....1.2
	defb 073h,090h,004h,070h,004h,0d0h,027h,0d3h,030h,050h,083h,055h,0cfh,0dfh,0bbh,006h	; 4ec0  s..p..'.0P.U....
	defb 0b2h,084h,049h,0cfh,098h,060h,022h,002h,042h,0c0h,0b9h,081h,044h,052h,0c2h,023h	; 4ed0  ..I..`".B...DR.#
	defb 005h,0a0h,0c0h,033h,01ch,0e1h,002h,042h,083h,05bh,0cfh,08fh,094h,01ch,0c1h,002h	; 4ee0  ...3...B.[......
	defb 040h,090h,09dh,0f8h,050h,022h,043h,043h,059h,099h,0b9h,094h,045h,032h,022h,033h	; 4ef0  @...P"CCY...E2"3
	defb 042h,022h,030h,012h,011h,006h,0c0h,000h,010h,006h,0b1h,002h,040h,088h,0fdh,0d4h	; 4f00  B"0.........@...
	defb 00bh,021h,095h,018h,0f1h,094h,022h,00eh,0a1h,011h,0d0h,089h,094h,054h,032h,022h	; 4f10  .!...."......T2"
	defb 032h,054h,043h,032h,022h,023h,004h,071h,004h,062h,084h,0d5h,09bh,0dfh,0dbh,0b9h	; 4f20  2TC2"#.q.b......
	defb 008h,0d1h,082h,04ch,08dh,0f5h,002h,032h,025h,090h,004h,050h,080h,055h,0c1h,022h	; 4f30  ...L...2%..P.U."
	defb 083h,045h,043h,022h,022h,009h,021h,099h,035h,044h,055h,0bbh,017h,0d5h,045h,0bfh	; 4f40  .EC"".!.5DU...E.
	defb 0bbh,0b9h,040h,00bh,021h,044h,0dfh,0ddh,0b3h,022h,034h,034h,039h,059h,0bbh,059h	; 4f50  ..@.!D..."449Y.Y
	defb 055h,042h,002h,032h,00dh,040h,006h,080h,007h,000h,004h,063h,083h,059h,0bfh,0fbh	; 4f60  UB.2.@.....c.Y..
	defb 0d4h,002h,031h,084h,001h,0fdh,0fdh,0d4h,022h,00eh,071h,004h,060h,05dh,050h,0c0h	; 4f70  ..1.....".q.`]P.
	defb 032h,02ch,0b0h,080h,043h,01eh,0e1h,006h,0a0h,016h,052h,085h,017h,0d3h,055h,0cfh	; 4f80  2,..C.....R...U.
	defb 0bdh,0b4h,006h,091h,080h,034h,009h,021h,003h,051h,081h,049h,099h,07ah,022h,004h	; 4f90  .....4.!.Q.I.z".
	defb 050h,037h,030h,016h,040h,00ah,0d0h,008h,0d1h,087h,053h,044h,017h,0d3h,045h,09fh	; 4fa0  P70.@.....SD..E.
	defb 0b4h,0b4h,004h,061h,083h,04bh,01dh,0f9h,0f4h,01eh,001h,044h,041h,004h,070h,008h	; 4fb0  ...a.K.....DA.p.
	defb 050h,016h,0a0h,00ah,0f0h,006h,081h,00bh,011h,02fh,080h,01ah,081h,082h,04ch,0fbh	; 4fc0  P......../....L.
	defb 044h,004h,062h,084h,01dh,0ffh,094h,022h,023h,032h,0b1h,07bh,0e0h,086h,099h,032h	; 4fd0  D.b...."#2.{...2
	defb 023h,055h,044h,043h,030h,004h,051h,0c0h,032h,002h,030h,080h,024h,004h,061h,099h	; 4fe0  #UDC0.Q.2.0.$.a.
	defb 045h,0fdh,0b3h,030h,00bh,020h,034h,0cfh,0dfh,094h,022h,033h,035h,045h,05bh,0cch	; 4ff0  E..0. 4..."35E[.
	defb 0b9h,094h,032h,034h,034h,044h,042h,023h,023h,034h,01ah,0e1h,002h,032h,004h,060h	; 5000  ..244DB##4...2.`
	defb 08eh,045h,0dbh,043h,00bh,020h,041h,0cfh,0fdh,0f4h,023h,033h,045h,054h,059h,0bch	; 5010  .E.C. A...#3ETY.
	defb 025h,061h,004h,0d0h,006h,081h,002h,020h,006h,0c1h,01ch,0b1h,004h,050h,002h,020h	; 5020  %a..... .....P.
	defb 088h,04bh,0b3h,00bh,020h,031h,0fch,0ffh,01bh,022h,041h,012h,018h,000h,00ah,090h	; 5030  .K.. 1..."A.....
	defb 01ch,0f1h,084h,044h,032h,003h,034h,043h,008h,0b1h,081h,044h,034h,002h,022h,087h	; 5040  ...D2.4C...D4.".
	defb 0b3h,040h,00bh,020h,044h,049h,0fdh,0c3h,00ch,0f1h,087h,054h,045h,099h,055h,055h	; 5050  .@. DI.....TE.UU
	defb 043h,024h,034h,002h,061h,002h,0f0h,084h,034h,023h,032h,033h,045h,008h,092h,088h	; 5060  C$4.a...4#23E...
	defb 055h,0d4h,033h,00bh,020h,004h,09dh,0dfh,0b4h,001h,001h,01bh,041h,002h,021h,002h	; 5070  U.3. .......A.!.
	defb 010h,006h,061h,011h,001h,00ah,0d1h,000h,050h,011h,041h,082h,055h,0fdh,050h,002h	; 5080  ..a.....P.A.U.P.
	defb 021h,082h,01dh,0dfh,092h,008h,081h,001h,0b0h,0c1h,055h,008h,080h,086h,055h,045h	; 5090  !.........U...UE
	defb 042h,022h,033h,034h,043h,01ah,012h,006h,061h,001h,060h,080h,0ffh,002h,021h,087h	; 50a0  B"34C...a.`...!.
	defb 034h,0bdh,0ffh,0d2h,023h,033h,054h,055h,004h,051h,01eh,030h,083h,025h,044h,034h	; 50b0  4...#3TU.Q.0.%D4
	defb 054h,00ah,0a2h,002h,021h,092h,032h,053h,017h,0d3h,034h,05dh,0fch,0f0h,00bh,020h	; 50c0  T...!.2S..4]...
	defb 049h,01dh,0ffh,0ddh,022h,024h,054h,045h,043h,004h,071h,01bh,071h,000h,080h,007h	; 50d0  I..."$TEC.q.q...
	defb 032h,0c1h,033h,006h,070h,002h,022h,080h,0bch,002h,021h,084h,004h,0c8h,0bch,052h	; 50e0  2.3.p."...!....R
	defb 032h,011h,001h,082h,054h,034h,054h,0c2h,043h,011h,000h,004h,040h,0c0h,044h,002h	; 50f0  2...T4T.C...@.D.
	defb 012h,064h,081h,091h,034h,058h,0bch,090h,00ch,01fh,01dh,0ffh,04dh,033h,033h,055h	; 5100  .d..4X......M33U
	defb 055h,054h,034h,045h,045h,043h,021h,0e1h,00eh,090h,00ah,030h,002h,011h,060h,061h	; 5110  UT4EEC!....0..`a
	defb 029h,001h,090h,0fbh,0f9h,045h,00bh,021h,004h,01fh,0f8h,0f4h,033h,034h,055h,054h	; 5120  )....E.!....34UT
	defb 054h,034h,059h,034h,004h,021h,004h,080h,0c0h,023h,0c0h,044h,030h,011h,087h,035h	; 5130  T4Y4.!...#.D0..5
	defb 095h,017h,0d5h,0d5h,0f8h,0d9h,035h,019h,091h,03ch,0e0h,081h,0f8h,0d4h,00eh,051h	; 5140  ......5..<.....Q
	defb 08dh,054h,053h,045h,045h,035h,044h,034h,035h,055h,053h,023h,023h,045h,054h,0c1h	; 5150  .TSEE5D45US##ET.
	defb 033h,088h,044h,06bh,017h,0ddh,0cfh,0cbh,043h,09ch,090h,002h,031h,082h,0dfh,088h	; 5160  3.Dk....C...1...
	defb 094h,00ah,0a1h,00eh,0e0h,006h,020h,080h,096h,06bh,072h,012h,0e0h,006h,083h,006h	; 5170  ...... ..kr.....
	defb 0e0h,087h,04ch,017h,0ddh,0bdh,0cbh,054h,05ch,050h,026h,0b1h,082h,04ch,0dfh,04dh	; 5180  ..L....T\P&..L.M
	defb 013h,001h,042h,090h,004h,080h,081h,0cdh,053h,042h,0f1h,02dh,001h,003h,000h,007h	; 5190  ..B.....SB.-....
	defb 030h,011h,031h,002h,030h,08eh,0bbh,054h,045h,08ch,053h,00bh,021h,045h,0c8h,0dfh	; 51a0  0.1.0..TE.S.!E..
	defb 0d4h,005h,0b4h,054h,043h,00dh,001h,084h,0f6h,053h,043h,054h,054h,015h,062h,004h	; 51b0  ...TC....SCTT.b.
	defb 060h,083h,045h,023h,024h,033h,02bh,011h,08bh,045h,0f5h,0dch,095h,00bh,022h,044h	; 51c0  `.E#$3+..E...."D
	defb 0b1h,0dfh,0d4h,006h,0b4h,00ah,0e1h,083h,044h,038h,0ddh,0b3h,031h,011h,00fh,010h	; 51d0  ........D8..1...
	defb 000h,051h,004h,030h,002h,090h,097h,05bh,017h,0d4h,054h,055h,0fbh,0fch,095h,030h	; 51e0  .Q.0...[..TU...0
	defb 00bh,022h,004h,018h,0dch,0d9h,006h,09dh,0c4h,054h,033h,045h,0bch,0fbh,062h,004h	; 51f0  .".......T3E..b.
	defb 0d1h,019h,082h,002h,040h,002h,0b0h,080h,035h,02dh,051h,084h,0dfh,05bh,0f8h,0c8h	; 5200  ....@...5-Q..[..
	defb 0c3h,002h,041h,08ah,049h,041h,0fch,0d4h,006h,09ch,0dfh,05fh,0dch,0d5h,0ffh,002h	; 5210  ..A.IA....._....
	defb 041h,01ch,021h,080h,033h,029h,041h,018h,0e0h,014h,0c0h,086h,09ch,017h,0dch,0fdh	; 5220  A.!.3)A.........
	defb 0bbh,0fdh,0cbh,002h,042h,086h,099h,05dh,09fh,059h,036h,091h,0dfh,0c1h,0fch,086h	; 5230  ....B..].Y6.....
	defb 0f8h,0fbh,043h,034h,044h,054h,032h,0c1h,044h,000h,080h,081h,053h,033h,004h,081h	; 5240  ..C4DT2.D...S3..
	defb 085h,0ddh,0fdh,0ffh,0cfh,0b8h,0c9h,004h,082h,08ch,01ch,0dbh,032h,024h,088h,0cfh	; 5250  ............2$..
	defb 08fh,0fch,0f8h,0ffh,08bh,034h,034h,06dh,012h,00eh,000h,01eh,0a1h,08ah,032h,045h	; 5260  .....44m......2E
	defb 09ch,017h,0dbh,0fdh,0ffh,0c8h,085h,093h,020h,009h,001h,08bh,0cfh,089h,039h,024h	; 5270  ........ .....9$
	defb 038h,0cch,08fh,0f8h,0f6h,08fh,014h,034h,01ch,0d1h,03bh,040h,086h,0cdh,054h,044h	; 5280  8......4...@..TD
	defb 033h,043h,032h,04bh,002h,041h,084h,08dh,0dfh,0cbh,0c5h,053h,002h,041h,08ch,005h	; 5290  3C2K.A.....S.A..
	defb 09fh,0f9h,0b2h,023h,034h,01bh,0f8h,0ffh,08fh,0d1h,095h,045h,06dh,011h,083h,05bh	; 52a0  ...#4......Em..[
	defb 0bbh,0dfh,0f5h,00eh,051h,089h,033h,03bh,0cbh,017h,0dbh,0dch,0dfh,0cbh,085h,032h	; 52b0  ....Q.3........2
	defb 004h,082h,082h,04fh,0f5h,032h,006h,021h,084h,09bh,0c8h,0dch,0b5h,095h,023h,061h	; 52c0  ...O.2.!......#a
	defb 001h,060h,090h,0bch,0dfh,0fdh,0cch,053h,042h,032h,034h,09bh,017h,0d9h,08ch,0ddh	; 52d0  .`.....SB24.....
	defb 0c5h,093h,022h,020h,034h,051h,083h,018h,0ffh,043h,05bh,001h,0e1h,002h,070h,08ah	; 52e0  .." 4Q...C[...p.
	defb 095h,0dbh,055h,055h,05dh,0ffh,0cbh,0bbh,0dfh,0ffh,0fdh,021h,091h,00bh,041h,083h	; 52f0  ..UU]......!..A.
	defb 0dbh,0b8h,0dbh,095h,006h,0b1h,087h,021h,039h,0bfh,0d5h,042h,05bh,08ch,0d5h,0c1h	; 5300  .......!9..B[...
	defb 055h,08bh,0dfh,0fbh,0bdh,0dch,0ffh,0ffh,0cbh,09bh,0cch,0ffh,0fbh,054h,012h,021h	; 5310  U............T.!
	defb 008h,0f0h,083h,0d9h,09bh,0bbh,055h,006h,0a1h,021h,051h,086h,0dbh,052h,05bh,089h	; 5320  ......U..!Q..R[.
	defb 0ddh,05dh,0f5h,0c1h,0ffh,004h,000h,0c0h,0ffh,004h,0b0h,082h,059h,0dch,0fch,0c2h	; 5330  .]..........Y...
	defb 055h,002h,030h,041h,070h,052h,010h,002h,032h,087h,034h,0bch,0fbh,052h,049h,085h	; 5340  U.0ApR..2.4..RI.
	defb 0fdh,0ddh,0c5h,0ffh,06bh,0a1h,03bh,090h,06dh,040h,083h,0c5h,0cbh,055h,05ch,02eh	; 5350  ....k...m@...U\.
	defb 011h,083h,053h,022h,022h,020h	; 5360

; ----------------------------------------------------------------------
; DATOS pantalla_02: Pantalla 0x02, comprimida
;   0x5366..0x6000  (3226 bytes)
DATA_pantalla_02:
	defb 098h,014h,096h,014h,0bfh,000h,0c8h,014h,00fh,078h,07ah,0e0h,000h,008h,066h,000h	; 5366  .........xz...f.
	defb 068h,0e8h,088h,08eh,00fh,0aeh,08eh,0a0h,013h,010h,006h,066h,087h,0aeh,000h,080h	; 5376  h..........f....
	defb 006h,070h,08eh,087h,0aeh,0eeh,0e8h,0a8h,08ah,0a0h,014h,00fh,066h,078h,068h,0aeh	; 5386  .p..........fxh.
	defb 0e0h,000h,070h,0aeh,0f6h,08ah,0aeh,0a8h,0a7h,07ah,070h,014h,00fh,006h,068h,067h	; 5396  ..p......zp...hg
	defb 08ah,0e0h,067h,070h,08dh,0a4h,0eeh,08eh,0aah,077h,086h,078h,070h,015h,00dh,068h	; 53a6  ..gp.....w.xp..h
	defb 087h,088h,0a0h,066h,006h,08ah,08fh,0deh,0a8h,078h,077h,088h,015h,00dh,066h,078h	; 53b6  ...f.....xw...fx
	defb 067h,080h,006h,007h,08eh,068h,0eah,0a1h,078h,067h,0eah,000h,0f1h,0a7h,076h,077h	; 53c6  g....h..xg....vw
	defb 080h,000h,008h,0eah,088h,0a6h,017h,081h,088h,0a7h,016h,00dh,086h,068h,000h,000h	; 53d6  .............h..
	defb 007h,068h,08ah,086h,016h,088h,078h,0a7h,060h,016h,00dh,066h,077h,006h,000h,060h	; 53e6  .h....x.`..fw..`
	defb 067h,0a6h,010h,016h,078h,08ah,000h,0f2h,08bh,001h,016h,066h,000h,007h,0a8h,061h	; 53f6  g...x......f...a
	defb 000h,016h,078h,0aah,0e7h,000h,0f1h,098h,006h,060h,000h,060h,078h,086h,060h,001h	; 5406  ..x......`.`x.`.
	defb 067h,078h,08ah,0beh,060h,019h,00ah,006h,077h,086h,017h,011h,016h,077h,088h,0a8h	; 5416  gx..`...w....w..
	defb 070h,002h,0a1h,08ah,000h,006h,006h,068h,081h,017h,001h,016h,068h,08ah,0aeh,000h	; 5426  p......h....h...
	defb 0f3h,089h,074h,011h,078h,081h,016h,070h,017h,077h,08ah,08ah,000h,0f2h,089h,001h	; 5436  ..t.x..p.w......
	defb 017h,011h,078h,087h,076h,078h,018h,088h,0deh,001h,0e2h,081h,031h,011h,0c1h,033h	; 5446  ..x.vx......1..3
	defb 087h,044h,088h,088h,0c7h,0b8h,0cah,08eh,0e6h,000h,0f1h,080h,013h,0c1h,033h,0a5h	; 5456  .D............3.
	defb 034h,044h,08ah,088h,0dbh,0abh,08eh,0e6h,015h,00eh,001h,000h,001h,035h,055h,033h	; 5466  4D...........5U3
	defb 053h,033h,044h,05eh,0eeh,0deh,0eeh,0e7h,017h,00ch,001h,034h,059h,0d5h,09dh,0fdh	; 5476  S3D^.......4Y...
	defb 053h,045h,0eeh,0ddh,088h,0e0h,001h,0e2h,08bh,011h,013h,035h,095h,09ch,043h,031h	; 5486  SE.........5..C1
	defb 033h,045h,0edh,0ceh,070h,001h,001h,08bh,010h,011h,000h,003h,033h,031h,010h,000h	; 5496  3E..p.......31..
	defb 013h,044h,05eh,0dah,001h,002h,08ch,000h,010h,000h,000h,040h,000h,000h,045h,013h	; 54a6  .D^........@..E.
	defb 045h,0bdh,0eeh,080h,001h,002h,0aah,034h,043h,045h,05bh,054h,035h,053h,013h,035h	; 54b6  E......4CE[T5S.5
	defb 0bbh,0b9h,0a0h,015h,00dh,001h,003h,035h,055h,093h,05bh,0b5h,05bh,0dfh,011h,033h	; 54c6  .......5U.[.[..3
	defb 055h,0bbh,015h,00eh,011h,003h,044h,0b5h,034h,0cdh,0fdh,09bh,0cfh,001h,003h,044h	; 54d6  U.....D.4......D
	defb 059h,030h,002h,0f3h,0a5h,0cbh,034h,05dh,0fdh,0fbh,0dfh,050h,010h,034h,059h,0b0h	; 54e6  Y0....4]...P.4Y.
	defb 017h,00ch,003h,05ch,054h,05bh,0dch,0dfh,0dfh,090h,003h,003h,045h,093h,018h,00bh	; 54f6  ...\T[......E...
	defb 045h,033h,05fh,0ddh,0fdh,0ffh,090h,013h,054h,045h,055h,007h,0a2h,003h,030h,0bdh	; 5506  E3_.....TEU...0.
	defb 034h,05fh,0fbh,0bfh,0dbh,090h,003h,045h,044h,045h,015h,00fh,001h,000h,000h,055h	; 5516  4_.....EDE.....U
	defb 003h,05fh,0c9h,0bfh,0c9h,055h,003h,054h,043h,055h,050h,015h,00fh,011h,000h,000h	; 5526  ._...U.TCUP.....
	defb 030h,003h,043h,033h,05dh,0fch,0cdh,001h,033h,043h,045h,033h,015h,00fh,010h,010h	; 5536  0.C3]...3CE3....
	defb 000h,030h,000h,000h,003h,04bh,0fdh,0dfh,050h,013h,034h,045h,043h,015h,001h,001h	; 5546  .0...K..P.4EC...
	defb 003h,051h,08ah,000h,033h,035h,0dfh,0ffh,0f0h,001h,045h,034h,055h,040h,001h,021h	; 5556  .Q..35....E4U@.!
	defb 080h,010h,001h,022h,08dh,000h,004h,0bfh,0fdh,0d0h,001h,05bh,033h,045h,0b3h,015h	; 5566  ...".......[3E..
	defb 011h,011h,030h,004h,081h,08fh,045h,000h,003h,05bh,0fdh,0f0h,003h,045h,0b4h,05bh	; 5576  ..0...E..[...E.[
	defb 0c3h,030h,015h,010h,001h,031h,002h,021h,080h,0bdh,000h,0f1h,004h,081h,086h,059h	; 5586  .0...1.!.......Y
	defb 0b3h,045h,099h,015h,010h,013h,00fh,061h,008h,0e0h,08ch,055h,000h,045h,0dfh,010h	; 5596  .E.....a...U.E..
	defb 034h,054h,053h,034h,095h,015h,011h,013h,010h,071h,009h,000h,085h,050h,003h,034h	; 55a6  4TS4.....q...P.4
	defb 055h,011h,044h,0c8h,034h,045h,085h,030h,014h,012h,001h,031h,010h,00eh,0f1h,08fh	; 55b6  U.D.4E.0...1....
	defb 09fh,0ffh,0f3h,034h,000h,001h,044h,055h,055h,034h,059h,030h,014h,011h,001h,030h	; 55c6  ...4..DUU4Y0...0
	defb 001h,061h,08bh,035h,0bfh,0f0h,000h,034h,034h,010h,015h,0b5h,044h,034h,055h,008h	; 55d6  .a.5...44...D4U.
	defb 031h,0c0h,001h,003h,060h,0b1h,05dh,0dfh,003h,034h,044h,000h,013h,055h,044h,053h	; 55e6  1...`.]..4D..UDS
	defb 050h,016h,00fh,001h,011h,010h,034h,055h,05bh,0b0h,033h,034h,000h,015h,054h,035h	; 55f6  P.....4U[.34..T5
	defb 045h,053h,015h,010h,060h,013h,031h,000h,003h,045h,045h,034h,003h,034h,010h,003h	; 5606  ES..`.1..EE4.4..
	defb 033h,044h,053h,053h,014h,011h,008h,060h,00ch,0d1h,00ch,0a0h,002h,030h,08bh,053h	; 5616  3DSS...`.....0.S
	defb 044h,051h,010h,043h,035h,035h,030h,013h,012h,00eh,086h,00ch,0b3h,00ah,0a0h,003h	; 5626  DQ.C550.........
	defb 020h,002h,040h,08bh,003h,056h,044h,053h,033h,013h,013h,08eh,060h,000h,000h,001h	; 5636   .@..VDS3...`...
	defb 00eh,031h,08eh,034h,04bh,0b0h,034h,050h,033h,045h,044h,044h,031h,040h,012h,014h	; 5646  .1.4K.4P3EDD1@..
	defb 008h,0e6h,0c2h,000h,091h,044h,054h,055h,034h,05bh,093h,045h,095h,004h,054h,054h	; 5656  .....DTU4[.E..TT
	defb 05dh,0b6h,014h,011h,016h,0e8h,0aeh,002h,0c1h,0c0h,000h,094h,014h,015h,05dh,034h	; 5666  ].............]4
	defb 05dh,055h,05bh,055h,003h,034h,057h,09bh,0b6h,058h,044h,010h,018h,00eh,066h,07eh	; 5676  ]U[U.4W..XD...f~
	defb 0a0h,0c2h,000h,0bfh,011h,045h,090h,004h,059h,0dbh,095h,033h,030h,037h,079h,0bbh	; 5686  .....E..Y..307y.
	defb 0ddh,0ddh,0aeh,0ddh,010h,019h,0a6h,066h,08ah,060h,000h,007h,006h,000h,010h,045h	; 5696  .......f.`.....E
	defb 090h,000h,05bh,0dbh,055h,030h,000h,064h,049h,07ah,0deh,0edh,0aah,0edh,0d0h,00fh	; 56a6  ..[.U0.dIz......
	defb 01ah,00ah,070h,066h,086h,000h,000h,008h,088h,061h,001h,015h,055h,005h,055h,0b3h	; 56b6  ..pf.....a..U.U.
	defb 004h,030h,006h,034h,082h,053h,08ah,0aeh,0c2h,0ddh,096h,00fh,01bh,0a8h,060h,067h	; 56c6  .0.4.S........`g
	defb 000h,000h,078h,088h,088h,086h,000h,011h,055h,004h,045h,050h,004h,006h,034h,043h	; 56d6  ..x.....U.EP..4C
	defb 037h,088h,001h,0c3h,003h,090h,0b9h,01bh,077h,000h,070h,000h,007h,08ah,088h,086h	; 56e6  7.......w.p.....
	defb 016h,017h,075h,0bch,0b5h,055h,000h,030h,065h,043h,043h,066h,078h,0aah,0aah,077h	; 56f6  ..u..U.0eCCfx..w
	defb 066h,078h,0adh,00eh,01ch,006h,070h,000h,066h,086h,067h,088h,078h,076h,000h,017h	; 5706  fx....p.f.g.xv..
	defb 017h,059h,059h,0b9h,000h,060h,035h,043h,033h,000h,066h,078h,087h,060h,006h,068h	; 5716  .YY..`5C3.fx.`.h
	defb 0edh,001h,0e1h,031h,030h,084h,067h,087h,088h,077h,086h,00ch,071h,0c0h,011h,030h	; 5726  ...10.g..w..q..0
	defb 090h,083h,006h,063h,043h,014h,000h,0b1h,00ah,030h,001h,0c0h,005h,090h,088h,010h	; 5736  ...cC....0......
	defb 01ah,006h,066h,086h,076h,077h,077h,066h,001h,0c1h,086h,016h,011h,070h,010h,061h	; 5746  ..f.vwwf.....p.a
	defb 013h,016h,006h,091h,083h,086h,006h,088h,0efh,009h,021h,097h,01dh,006h,066h,066h	; 5756  ..........!...ff
	defb 068h,066h,066h,078h,060h,007h,078h,088h,066h,078h,088h,087h,043h,011h,046h,007h	; 5766  hffx`.x.fx..C.F.
	defb 088h,060h,086h,006h,007h,081h,009h,042h,086h,01eh,066h,067h,086h,067h,066h,078h	; 5776  .`.....B..fg.gfx
	defb 00dh,001h,007h,0b0h,0c0h,088h,087h,0a8h,063h,033h,046h,076h,066h,080h,077h,007h	; 5786  ........c3Fvf.w.
	defb 041h,082h,08ah,0aah,0edh,002h,002h,091h,01fh,066h,077h,086h,066h,088h,077h,000h	; 5796  A........fw.f.w.
	defb 000h,006h,087h,077h,067h,078h,076h,011h,015h,066h,00ah,021h,002h,0e0h,086h,060h	; 57a6  ...wgxv..f.!...`
	defb 066h,067h,088h,0adh,0eah,0aah,002h,016h,084h,066h,060h,000h,006h,068h,00fh,061h	; 57b6  fg.......f`..h.a
	defb 006h,020h,027h,0f0h,001h,000h,000h,014h,006h,060h,00ch,0a0h,085h,066h,06ah,0edh	; 57c6  . '......`...fj.
	defb 00fh,01fh,087h,0c1h,066h,0c2h,000h,088h,088h,07ah,08ah,078h,0a8h,063h,034h,057h	; 57d6  ....f....z.x.c4W
	defb 076h,007h,031h,00ah,001h,083h,060h,008h,087h,086h,006h,081h,083h,0adh,00fh,01fh	; 57e6  v.1...`.........
	defb 008h,00ah,031h,00ch,0d1h,08dh,008h,08ah,08ah,088h,08dh,0feh,063h,035h,066h,080h	; 57f6  ..1.........c5f.
	defb 000h,087h,067h,077h,012h,0a1h,00fh,000h,00ah,090h,04bh,0f0h,085h,08dh,010h,01eh	; 5806  ..gw......K.....
	defb 088h,086h,067h,002h,002h,08eh,088h,08ah,0ddh,0ffh,0f6h,033h,056h,006h,067h,088h	; 5816  ..g........3V.g.
	defb 087h,068h,088h,088h,080h,007h,001h,08ch,0a8h,076h,000h,068h,0d0h,010h,01eh,066h	; 5826  .h.......v.h...f
	defb 066h,086h,006h,006h,008h,00dh,0f1h,08ah,0adh,078h,086h,013h,056h,000h,007h,077h	; 5836  f........x..V..w
	defb 060h,007h,087h,00eh,0b1h,045h,090h,083h,0eah,067h,060h,068h,00ah,031h,013h,0d0h	; 5846  `....E...g`h.1..
	defb 00bh,0b0h,0c0h,060h,00ch,060h,088h,070h,067h,0a8h,0e8h,081h,014h,050h,000h,000h	; 5856  ...`.`.pg....P..
	defb 009h,0a1h,0c0h,067h,002h,020h,085h,08ah,0adh,0ffh,0f8h,066h,07ah,010h,051h,008h	; 5866  ...g. .....fz.Q.
	defb 010h,002h,080h,04eh,060h,088h,076h,068h,066h,078h,08fh,0a8h,013h,033h,05eh,00eh	; 5876  ...N`.vhfx...3^.
	defb 0e1h,00eh,010h,080h,077h,04fh,011h,085h,0eeh,0eah,0edh,0d8h,066h,08dh,002h,002h	; 5886  ....wO......f...
	defb 04dh,0b0h,003h,020h,015h,010h,003h,020h,093h,0afh,073h,013h,045h,08ah,000h,066h	; 5896  M.. ... ..s.E..f
	defb 088h,067h,006h,078h,087h,068h,0edh,0dfh,0ddh,0ffh,0ffh,088h,08ah,004h,003h,055h	; 58a6  .g.x.h.........U
	defb 0c0h,004h,010h,08ch,07ah,0edh,0a8h,0afh,081h,033h,058h,0a8h,08fh,006h,078h,006h	; 58b6  ....z....3X...x.
	defb 077h,008h,0f1h,086h,0aah,0dfh,0ddh,0ddh,0ffh,0e8h,080h,002h,001h,005h,000h,095h	; 58c6  w...............
	defb 068h,077h,066h,066h,088h,0aah,0aah,0f8h,014h,035h,08dh,0f7h,08dh,086h,088h,086h	; 58d6  hwff.....5......
	defb 077h,066h,068h,08ah,0eeh,0edh,0c1h,0ffh,081h,0fah,0a0h,002h,001h,00ch,070h,011h	; 58e6  wfh...........p.
	defb 060h,00eh,010h,007h,030h,087h,08ah,011h,033h,058h,0aah,0d8h,07ah,086h,00dh,0c1h	; 58f6  `...0...3X..z...
	defb 000h,0c0h,087h,0adh,0eeh,0a8h,077h,088h,0dfh,0d8h,086h,01ah,051h,00dh,040h,013h	; 5906  ......w.....Q.@.
	defb 021h,011h,000h,005h,030h,0c0h,034h,084h,058h,0aeh,0edh,088h,0aah,002h,001h,027h	; 5916  !...0.4.X......'
	defb 020h,086h,0fah,086h,066h,000h,066h,0aeh,0f8h,002h,001h,004h,000h,001h,0f0h,014h	; 5926   ...f.f.........
	defb 0c0h,006h,000h,087h,086h,084h,014h,035h,01ah,0fdh,0fah,0a7h,00dh,0d1h,003h,0a0h	; 5936  .......5........
	defb 01ah,000h,001h,020h,00ch,090h,082h,08ah,0dfh,076h,002h,003h,000h,0b1h,000h,0c0h	; 5946  ... .....v......
	defb 031h,080h,092h,043h,018h,0efh,0ffh,0fah,0a8h,00ah,076h,068h,077h,067h,08eh,0a0h	; 5956  1..C......vhwg..
	defb 006h,076h,000h,006h,08eh,0fdh,002h,001h,015h,0e1h,0c0h,060h,08ah,000h,077h,08ah	; 5966  .v.........`..w.
	defb 0a0h,034h,041h,088h,0eah,0afh,0ffh,080h,00eh,0f1h,0c0h,067h,002h,0e0h,05ah,031h	; 5976  .4A........g..Z1
	defb 00fh,0e0h,00eh,010h,014h,010h,002h,001h,004h,001h,08dh,068h,0aah,085h,033h,038h	; 5986  ...........h..38
	defb 0adh,0d8h,0ffh,0ffh,076h,068h,0a8h,078h,088h,015h,021h,089h,068h,060h,000h,067h	; 5996  ....vh.x..!.h`.g
	defb 08ah,0ffh,0d8h,060h,00eh,020h,006h,011h,004h,021h,001h,010h,087h,0aah,031h,013h	; 59a6  ...`. ...!....1.
	defb 03ah,0fdh,0fah,0eeh,0ffh,02eh,071h,01eh,0c0h,030h,0a0h,002h,023h,016h,050h,002h	; 59b6  :.....q..0..#.P.
	defb 021h,018h,041h,004h,041h,005h,010h,011h,040h,040h,0a0h,085h,05dh,0eah,0ffh,0aah	; 59c6  !.A.A...@@..]...
	defb 0afh,000h,016h,0f1h,002h,022h,004h,070h,002h,020h,006h,040h,080h,0a8h,002h,015h	; 59d6  .....".p. .@....
	defb 001h,060h,088h,078h,0a3h,014h,044h,08ah,0efh,0ffh,0eeh,0dfh,000h,0b1h,08ch,0a8h	; 59e6  .`.x..D.........
	defb 086h,067h,006h,060h,076h,060h,006h,078h,08ah,0ffh,0a6h,00eh,008h,052h,0c8h,000h	; 59f6  .g.`v`.x.....R..
	defb 060h,085h,088h,074h,014h,058h,0ebh,0afh,017h,0a1h,025h,021h,082h,0dah,076h,076h	; 5a06  `..t.X....%!..vv
	defb 002h,013h,00eh,0c0h,081h,0fah,076h,002h,013h,0c8h,006h,060h,090h,078h,033h,043h	; 5a16  ......v....`.x3C
	defb 08ah,0ffh,0dfh,0ffh,0ffh,0fdh,000h,006h,088h,0afh,080h,060h,006h,000h,034h,031h	; 5a26  ...........`..41
	defb 083h,078h,0aeh,0ffh,0d7h,002h,013h,02ah,0a2h,014h,050h,086h,031h,08ah,0eeh,0dfh	; 5a36  .x.....*..P.1...
	defb 0ffh,0edh,0ffh,025h,031h,081h,0fah,088h,03eh,041h,080h,087h,002h,0a1h,00ah,060h	; 5a46  ...%1...>A.....`
	defb 080h,0f6h,002h,013h,010h,081h,01ch,0b0h,043h,020h,08eh,0afh,0eah,0afh,0fah,0aah	; 5a56  ........C ......
	defb 0feh,000h,068h,0a6h,0a8h,077h,077h,006h,006h,086h,003h,051h,002h,010h,080h,0e0h	; 5a66  ..h..ww....Q....
	defb 002h,014h,03eh,001h,083h,031h,034h,058h,0adh,0c8h,0fdh,0edh,088h,0feh,006h,07eh	; 5a76  ..>..14X.......~
	defb 087h,0a8h,066h,067h,076h,007h,002h,011h,01fh,0d0h,081h,0ffh,0a0h,002h,015h,072h	; 5a86  ..fgv..........r
	defb 020h,030h,070h,00ch,040h,08ch,0dah,0efh,0fdh,0eeh,0d7h,000h,08eh,0a6h,078h,000h	; 5a96   0p.@.........x.
	defb 000h,086h,008h,002h,011h,001h,020h,083h,0fdh,0a0h,00dh,020h,0d0h,006h,060h,000h	; 5aa6  ...... .... ..`.
	defb 006h,040h,08eh,034h,035h,08ah,0adh,0aah,0ddh,0fdh,0adh,0e8h,066h,08dh,0e6h,08ah	; 5ab6  .@.45.......f...
	defb 060h,060h,002h,024h,082h,0afh,0f8h,080h,002h,023h,004h,041h,090h,007h,081h,043h	; 5ac6  ``.$.....#.A...C
	defb 047h,0aah,0afh,0deh,0a7h,0feh,0aah,0e8h,006h,07ah,0aeh,066h,076h,080h,002h,023h	; 5ad6  G........z.fv..#
	defb 086h,077h,0adh,0f8h,070h,00dh,020h,007h,010h,0a3h,002h,020h,08dh,033h,077h,08ah	; 5ae6  .w..p. .... .3w.
	defb 0aah,0dfh,0feh,0efh,0edh,0a8h,007h,08ah,0dfh,007h,087h,002h,023h,037h,060h,084h	; 5af6  ............#7`.
	defb 0efh,087h,070h,00dh,01fh,002h,024h,09ah,066h,031h,041h,018h,0aeh,0cah,0aeh,0ffh	; 5b06  ..p...$.f1A.....
	defb 0feh,0eeh,0a7h,066h,08eh,0f8h,080h,066h,000h,076h,006h,087h,000h,008h,0aeh,0dfh	; 5b16  ...f...f.v......
	defb 077h,00dh,01fh,039h,021h,017h,011h,08dh,063h,014h,088h,0afh,0afh,0cah,0aah,0dah	; 5b26  w..9!...c.......
	defb 0ffh,0eeh,078h,066h,08dh,0eah,022h,021h,025h,020h,021h,030h,086h,008h,0adh,0dfh	; 5b36  ..xf.."!% !0....
	defb 087h,00ch,020h,006h,004h,031h,002h,051h,08dh,061h,036h,066h,078h,0efh,0aah,0efh	; 5b46  .. ..1.Q.a6fx...
	defb 0ddh,0dfh,0f0h,066h,078h,08ah,0dah,0c1h,000h,036h,0a0h,006h,051h,087h,08bh,0ffh	; 5b56  ...fx....6..Q...
	defb 0d0h,00ch,020h,060h,076h,070h,004h,042h,08bh,001h,037h,086h,068h,0dfh,0d8h,0aah	; 5b66  .. `vp.B..7.h...
	defb 0eah,0aeh,0e8h,076h,068h,018h,071h,082h,088h,070h,086h,010h,0e1h,087h,008h,0bdh	; 5b76  ...vh.q..p......
	defb 0ffh,0a0h,00ch,020h,007h,007h,050h,0d1h,002h,040h,083h,011h,036h,08ah,088h,0c8h	; 5b86  ... ..P..@..6...
	defb 0adh,0feh,08ah,0adh,0a8h,088h,068h,0adh,0a8h,006h,068h,006h,070h,067h,027h,091h	; 5b96  ......h...h.pg'.
	defb 082h,0abh,0dfh,0e0h,004h,041h,0c0h,070h,01bh,062h,002h,020h,081h,08eh,0aeh,01bh	; 5ba6  .....A.p.b. ....
	defb 021h,029h,0a0h,022h,0a0h,049h,081h,01ch,051h,002h,022h,082h,068h,0beh,0ffh,002h	; 5bb6  !).".I..Q.".h...
	defb 021h,0c3h,066h,04dh,092h,043h,0e0h,002h,020h,085h,0feh,0ddh,0dfh,080h,066h,067h	; 5bc6  !.fM.C.. .....fg
	defb 008h,081h,005h,090h,086h,070h,075h,050h,000h,068h,0edh,0fdh,006h,061h,03ah,0a1h	; 5bd6  .....puP.h...a:.
	defb 042h,091h,065h,070h,010h,020h,016h,020h,084h,0eah,0dah,0eah,0adh,0d0h,011h,061h	; 5be6  B.ep. . .......a
	defb 08fh,0aeh,000h,075h,065h,05ch,0ddh,0ddh,0d5h,055h,0cdh,0ffh,080h,00ch,020h,067h	; 5bf6  ...ue\...U.... g
	defb 066h,002h,042h,002h,021h,0c0h,088h,08dh,08fh,0aah,0edh,0eah,0edh,088h,076h,078h	; 5c06  f.B.!.........vx
	defb 0aah,0a8h,000h,055h,0dbh,0bch,0c3h,0ddh,080h,0f9h,002h,022h,022h,031h,048h,0f0h	; 5c16  ...U.......""1H.
	defb 002h,020h,042h,010h,08dh,087h,0adh,0aeh,0dfh,0eah,0a8h,088h,077h,08ah,0ach,0a8h	; 5c26  . B.........w...
	defb 089h,0bbh,0bdh,0c4h,0ddh,083h,0dfh,0b5h,00ch,021h,008h,041h,047h,051h,066h,0d0h	; 5c36  .........!.AGQf.
	defb 083h,008h,0a8h,076h,0ddh,02ch,001h,015h,010h,052h,021h,081h,089h,095h,002h,015h	; 5c46  ...v.,...R!.....
	defb 0c0h,0ddh,081h,0dch,0b0h,002h,032h,00dh,0c0h,002h,031h,02fh,050h,031h,0c0h,085h	; 5c56  ......2...1/P1..
	defb 0aeh,0aah,0aah,0deh,0a7h,070h,002h,031h,080h,099h,002h,027h,0c0h,0ddh,082h,0d9h	; 5c66  .....p.1...'....
	defb 00ch,022h,00eh,0d1h,044h,090h,087h,087h,001h,000h,07ah,088h,087h,0aah,0dah,011h	; 5c76  ."..D.....z.....
	defb 001h,007h,070h,081h,08ah,0a9h,0c1h,0cdh,081h,0ddh,0cdh,0c6h,0ddh,080h,090h,002h	; 5c86  ..p.............
	defb 042h,046h,0b1h,031h,070h,05ah,0d1h,048h,000h,08ah,0dah,0afh,0eah,0a8h,000h,007h	; 5c96  BF.1pZ.H........
	defb 089h,099h,0cdh,0dch,0cch,004h,088h,082h,0dbh,00bh,024h,032h,0d2h,062h,0c1h,002h	; 5ca6  ..........$2.b..
	defb 050h,004h,090h,013h,0a0h,017h,0b0h,087h,0eah,0e8h,066h,074h,040h,00bh,0cbh,0cch	; 5cb6  P.........ft@...
	defb 06bh,0c1h,002h,067h,080h,0c0h,002h,063h,015h,001h,019h,020h,01bh,0b1h,032h,0b0h	; 5cc6  k..g...c... ..2.
	defb 05ah,0e0h,089h,088h,0a6h,006h,040h,000h,05bh,0cbh,0dch,0bbh,0cch,006h,0f7h,007h	; 5cd6  Z.....@.[.......
	defb 000h,002h,065h,082h,08ah,087h,070h,04bh,031h,053h,010h,087h,0a8h,08ah,0a7h,000h	; 5ce6  ..e...pK1S......
	defb 004h,055h,054h,04bh,002h,061h,0c0h,0bbh,082h,095h,055h,059h,005h,024h,007h,020h	; 5cf6  .UTK.a....UY.$.
	defb 080h,025h,044h,032h,00dh,090h,054h,030h,068h,071h,002h,061h,05dh,0c1h,002h,060h	; 5d06  .%D2..T0hq.a]..`
	defb 0c0h,05bh,089h,0cbh,0bbh,0bbh,0b5h,031h,011h,031h,033h,033h,045h,00eh,073h,080h	; 5d16  .[.....1.133E.s.
	defb 050h,002h,073h,002h,080h,082h,064h,055h,011h,052h,0c1h,014h,030h,052h,060h,002h	; 5d26  P.s...dU.R..0R`.
	defb 070h,087h,045h,059h,0bdh,0cbh,0bbh,095h,0b9h,033h,0c3h,011h,002h,080h,007h,0a2h	; 5d36  p.EY.....3......
	defb 09eh,0d5h,00fh,021h,033h,004h,044h,051h,006h,066h,087h,068h,0aah,088h,087h,087h	; 5d46  ...!3.DQ.f.h....
	defb 060h,055h,059h,09bh,0cch,0bbh,045h,041h,011h,013h,043h,014h,044h,055h,011h,013h	; 5d56  `UY...EA..C.DU..
	defb 002h,042h,08ch,0d5h,00ch,025h,060h,000h,031h,013h,044h,055h,055h,010h,007h,080h	; 5d66  .B...%`.1.DUU...
	defb 069h,0a1h,052h,0e0h,076h,090h,08eh,099h,09bh,0bbh,095h,033h,031h,011h,045h,043h	; 5d76  i.R.v......31.EC
	defb 044h,045h,044h,055h,041h,035h,007h,021h,082h,0dch,050h,00ch,007h,011h,003h,021h	; 5d86  DEDUA5.!..P....!
	defb 082h,059h,055h,030h,062h,0e1h,06ch,071h,08ch,060h,045h,055h,099h,0bbh,0bbh,0b3h	; 5d96  .YU0b.lq.`EU....
	defb 031h,011h,033h,044h,034h,054h,0c2h,055h,001h,0c0h,002h,081h,080h,0c5h,002h,071h	; 5da6  1.3D4T.U.......q
	defb 08fh,006h,013h,034h,055h,055h,044h,010h,006h,076h,078h,080h,076h,070h,060h,045h	; 5db6  ...4UUD..vx.vp`E
	defb 059h,004h,0e1h,086h,050h,011h,011h,043h,034h,041h,035h,004h,0e1h,0c0h,055h,081h	; 5dc6  Y...P..C4A5...U.
	defb 045h,05bh,007h,052h,087h,026h,006h,061h,033h,044h,045h,055h,041h,002h,071h,08ch	; 5dd6  E[.R.&.a3DEUA.q.
	defb 088h,000h,067h,066h,065h,059h,0b9h,099h,099h,095h,011h,013h,034h,0c3h,044h,085h	; 5de6  ..gfeY......4.D.
	defb 045h,054h,045h,055h,055h,059h,0c1h,0ddh,08bh,0b0h,00dh,025h,011h,033h,034h,035h	; 5df6  ETEUUY.....%.345
	defb 055h,045h,010h,000h,066h,05dh,061h,00eh,0f0h,007h,0f0h,0c0h,099h,004h,0d0h,082h	; 5e06  UE..f]a.........
	defb 013h,059h,033h,0c2h,044h,0c3h,055h,081h,035h,09dh,002h,071h,004h,0f1h,002h,080h	; 5e16  .Y3.D.U.5..q....
	defb 080h,043h,003h,051h,080h,051h,004h,0c1h,0c0h,000h,00fh,030h,0c0h,059h,086h,099h	; 5e26  .C.Q.Q.....0.Y..
	defb 053h,031h,031h,033h,045h,014h,0c1h,044h,008h,0e0h,001h,091h,081h,055h,053h,007h	; 5e36  S113E..D.....US.
	defb 071h,087h,0c0h,00ch,026h,011h,011h,013h,033h,035h,002h,082h,013h,000h,013h,0e2h	; 5e46  q...&...35......
	defb 005h,000h,085h,09bh,050h,011h,031h,011h,035h,007h,095h,0c1h,055h,007h,0b0h,00ch	; 5e56  ....P.1.5...U...
	defb 070h,037h,030h,002h,081h,012h,021h,082h,053h,033h,043h,037h,081h,0c0h,066h,08ah	; 5e66  p70...!.S3C7..f.
	defb 065h,055h,09bh,099h,0b9h,031h,011h,044h,054h,043h,043h,009h,0e2h,00bh,092h,00ch	; 5e76  eU...1.DTCC.....
	defb 081h,013h,0d0h,083h,0dch,00ch,026h,001h,00bh,041h,00ch,060h,007h,0d0h,080h,010h	; 5e86  ......&..A.`....
	defb 024h,0c1h,018h,020h,016h,001h,080h,0b5h,00bh,011h,0c0h,055h,086h,034h,043h,034h	; 5e96  $.. .......U.4C4
	defb 055h,05dh,0d5h,055h,00fh,013h,00ah,010h,002h,080h,081h,027h,003h,001h,071h,001h	; 5ea6  U].U.......'..q.
	defb 081h,081h,053h,016h,002h,081h,089h,004h,059h,0b9h,09bh,0bbh,090h,011h,034h,034h	; 5eb6  ..S.....Y.....44
	defb 053h,007h,032h,01dh,002h,081h,0d5h,034h,002h,091h,020h,011h,00fh,000h,00ah,012h	; 5ec6  S.2....4.. .....
	defb 002h,081h,081h,043h,010h,0c1h,000h,081h,065h,05bh,013h,0b1h,017h,050h,082h,014h	; 5ed6  ...C....e[...P..
	defb 034h,043h,00dh,0b1h,080h,05dh,0c3h,0ddh,003h,020h,010h,010h,00fh,012h,002h,080h	; 5ee6  4C...]... ......
	defb 008h,0f0h,01ah,000h,008h,090h,081h,043h,031h,002h,082h,084h,09bh,0b9h,09bh,0b5h	; 5ef6  .......C1.......
	defb 001h,00ch,031h,083h,043h,033h,055h,05bh,027h,015h,004h,040h,0c0h,09bh,005h,0a0h	; 5f06  ..1.C3U['..@....
	defb 083h,090h,00dh,026h,003h,0c2h,011h,01dh,0f0h,080h,011h,0c1h,000h,001h,0d0h,0c0h	; 5f16  ...&............
	defb 0bbh,00eh,0e0h,0c0h,033h,002h,080h,081h,034h,059h,037h,016h,00bh,021h,084h,0d3h	; 5f26  ....3...4Y7..!..
	defb 05ch,0ddh,0bbh,00dh,00ch,091h,00fh,032h,05bh,000h,0c1h,000h,001h,0d0h,0c0h,0bbh	; 5f36  \......2[.......
	defb 005h,0f0h,081h,013h,011h,01fh,0e1h,008h,000h,0c6h,0ddh,08dh,0d5h,099h,0c5h,09bh	; 5f46  ................
	defb 0ddh,0dbh,00eh,025h,013h,014h,043h,043h,031h,013h,002h,072h,00bh,010h,002h,090h	; 5f56  ...%..CC1..r....
	defb 080h,0b1h,026h,0b3h,081h,045h,0bbh,03eh,004h,0c1h,0ddh,087h,0b5h,055h,055h,09bh	; 5f66  ..&..E.>.....UU.
	defb 0ddh,0d5h,00eh,025h,001h,071h,013h,0d0h,0c0h,031h,00ch,071h,002h,070h,0c0h,0bbh	; 5f76  ...%.q...1.q.p..
	defb 012h,010h,00ah,0e1h,081h,059h,05bh,002h,078h,023h,020h,0c0h,05bh,03ah,060h,004h	; 5f86  .....Y[.x# .[:`.
	defb 0e1h,009h,0c1h,010h,091h,082h,041h,000h,005h,002h,071h,080h,0b1h,00dh,041h,004h	; 5f96  ......A...q...A.
	defb 0d0h,004h,020h,00bh,091h,007h,056h,084h,045h,09ch,0bdh,0ddh,095h,004h,0e2h,001h	; 5fa6  .. ...V.E.......
	defb 090h,00ch,040h,00dh,0f0h,085h,000h,009h,059h,099h,0bbh,0b3h,00ah,0a2h,083h,055h	; 5fb6  ..@.....Y......U
	defb 095h,055h,09bh,035h,0c7h,082h,0d4h,045h,09bh,005h,0a1h,004h,0e4h,00dh,0e1h,018h	; 5fc6  .U.5...E........
	defb 0d0h,018h,092h,009h,0b3h,01ah,0a1h,081h,0bbh,0cdh,03dh,016h,004h,0e0h,005h,0a2h	; 5fd6  ..........=.....
	defb 00eh,0b4h,018h,0e0h,0c0h,044h,083h,011h,010h,055h,059h,002h,085h,003h,011h,009h	; 5fe6  .....D...UY.....
	defb 0d8h,009h,0e0h,080h,05bh,000h,0c1h,002h,082h,0c0h	; 5ff6  ....[.....
