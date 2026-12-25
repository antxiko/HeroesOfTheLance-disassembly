; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x3C
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS pantalla_0B_2: Pantalla 0x0B, comprimida (sigue)
;   0x4000..0x4779  (1913 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x3C: el final de la pantalla de la escalera, la tabla de textos y los textos en ingles =====
; ----------------------------------------------------------------------
DATA_pantalla_0B_2:
	defb 002h,024h,042h,0c0h,022h,048h,091h,04dh,013h,035h,061h,03dh,083h,007h,051h,007h	; 4000  .$B."H.M.5a=..Q.
	defb 060h,001h,030h,016h,021h,074h,0a5h,069h,022h,002h,032h,001h,006h,009h,0b5h,008h	; 4010  `.0.!t.i".2.....
	defb 0e0h,006h,0e2h,018h,021h,054h,031h,007h,025h,017h,07fh,009h,016h,080h,003h,01eh	; 4020  ....!T1.%.......
	defb 0a2h,05eh,0e3h,023h,0e3h,000h,040h,006h,020h,05fh,061h,01fh,0a1h,059h,001h,009h	; 4030  .^.#..@. _a..Y..
	defb 051h,072h,063h,036h,0c3h,04ch,022h,034h,061h,027h,0b1h,001h,011h,000h,030h,001h	; 4040  Qrc6.L"4a'....0.
	defb 001h,06ch,0a1h,00eh,0f2h,009h,0bah,008h,091h,049h,042h,011h,092h,05bh,0d0h,00ch	; 4050  .l.......IB..[..
	defb 0b1h,015h,0b2h,007h,0bfh,0c6h,000h,00fh,051h,00eh,0e2h,02ch,0a0h,05ah,0a1h,005h	; 4060  ........Q..,.Z..
	defb 081h,014h,083h,007h,0f0h,046h,032h,05ch,090h,004h,081h,06ah,0c1h,015h,003h,025h	; 4070  .....F2\...j...%
	defb 0a1h,03eh,011h,059h,091h,06ah,040h,055h,0f3h,026h,0a2h,018h,0f1h,001h,003h,009h	; 4080  .>.Y.j@U.&......
	defb 0b9h,01bh,033h,047h,002h,06bh,020h,044h,0c5h,007h,09fh,009h,071h,01eh,0e4h,06bh	; 4090  ..3G.k D....q..k
	defb 025h,00bh,0c1h,01fh,032h,00eh,072h,005h,031h,07eh,0c0h,04dh,012h,027h,072h,04ch	; 40a0  %...2.r.1~.M.'rL
	defb 041h,001h,081h,064h,053h,001h,081h,03eh,071h,062h,063h,02ch,084h,016h,0c1h,026h	; 40b0  A..dS..>qbc,...&
	defb 031h,009h,0bbh,072h,013h,032h,0b2h,06bh,022h,054h,033h,079h,0a8h,063h,0e6h,054h	; 40c0  1..r.2.k"T3y.c.T
	defb 036h,016h,0f3h,07dh,033h,00dh,011h,02ah,031h,002h,091h,01ch,0f2h,027h,0f1h,000h	; 40d0  6..}3..*1....'..
	defb 0c0h,017h,080h,072h,061h,02ch,0a3h,004h,0c2h,00dh,040h,032h,0e0h,018h,032h,015h	; 40e0  ...ra,....@2..2.
	defb 042h,006h,0b1h,06ch,0a1h,017h,0d0h,006h,010h,009h,071h,009h,0b8h,000h,012h,020h	; 40f0  B..l......q....
	defb 020h,018h,0b1h,007h,0a1h,00fh,050h,044h,0e2h,07fh,0f7h,01eh,047h,07ch,0a2h,07ah	; 4100   .....PD....G|.z
	defb 07ah,05fh,011h,017h,051h,032h,080h,003h,020h,009h,052h,04dh,002h,004h,041h,03dh	; 4110  z_..Q2.. .RM..A=
	defb 002h,02ch,001h,078h,022h,02fh,0d2h,04eh,021h,036h,0f2h,00fh,042h,00eh,083h,03bh	; 4120  .,.x"/.N!6..B...
	defb 081h,001h,001h,009h,0bah,03dh,001h,050h,061h,036h,0b2h,00fh,054h,007h,0b2h,006h	; 4130  .....=.Pa6..T...
	defb 085h,04dh,01dh,006h,052h,00fh,050h,058h,083h,021h,0d3h,00ch,050h,01bh,051h,07ah	; 4140  .M..R.PX.!..P.Qz
	defb 0c2h,07fh,051h,001h,0b1h,01eh,082h,027h,081h,01dh,092h,045h,0a2h,04ah,032h,0c0h	; 4150  ..Q....'...E.J2.
	defb 010h,001h,0c0h,005h,0c1h,065h,091h,021h,061h,001h,001h,002h,020h,009h,0bah,00ch	; 4160  .....e.!a... ...
	defb 022h,083h,012h,002h,020h,002h,01eh,0a4h,009h,0b1h,063h,09ah,044h,055h,008h,059h	; 4170  "... .....c.DU.Y
	defb 035h,095h,007h,0a2h,035h,0c2h,028h,0d3h,004h,031h,000h,062h,00fh,041h,07ah,072h	; 4180  5...5.(..1.b.Azr
	defb 007h,071h,0c1h,012h,01bh,0f0h,078h,031h,001h,0d1h,007h,061h,026h,061h,001h,001h	; 4190  .q....x1...a&a..
	defb 056h,0e2h,06eh,053h,009h,0b8h,01ah,0f1h,01ch,065h,07ah,072h,00fh,004h,01eh,0abh	; 41a0  V.nS.....ezr....
	defb 079h,013h,0c6h,000h,025h,0b3h,02fh,0f3h,009h,022h,013h,001h,003h,0b4h,0c1h,000h	; 41b0  y...%./.."......
	defb 00fh,043h,032h,0d2h,052h,0c1h,027h,032h,006h,011h,026h,020h,000h,073h,028h,0a4h	; 41c0  .C2.R.'2..& .s(.
	defb 000h,061h,0c0h,002h,009h,0bah,013h,021h,03dh,030h,0c9h,001h,000h,00ah,010h,007h	; 41d0  .a.....!=0......
	defb 0a0h,063h,085h,04ah,035h,016h,0cah,000h,083h,006h,0b0h,00fh,050h,025h,072h,012h	; 41e0  .c.J5.......P%r.
	defb 030h,045h,034h,011h,067h,052h,072h,081h,003h,074h,02ch,083h,019h,003h,061h,052h	; 41f0  0E4.gRr..t,...aR
	defb 008h,082h,043h,071h,001h,00bh,009h,086h,007h,071h,0c1h,012h,036h,042h,00ch,061h	; 4200  ..Cq.....q..6B.a
	defb 016h,0c1h,02eh,0c2h,02dh,059h,04ch,0feh,035h,060h,009h,031h,022h,0a0h,05bh,094h	; 4210  ....-YL.5`.1".[.
	defb 016h,0a1h,001h,0d1h,01ch,0c2h,004h,041h,082h,020h,003h,072h,058h,072h,058h,0d1h	; 4220  .......A. .rXrX.
	defb 001h,0b1h,005h,0d2h,078h,011h,03ch,092h,001h,001h,01eh,0c1h,05eh,064h,009h,078h	; 4230  ....x.<.....^d.x
	defb 056h,0f0h,002h,0a1h,007h,0c2h,036h,0d2h,00eh,0e1h,01eh,00ch,051h,0f3h,000h,0e9h	; 4240  V.....6.....Q...
	defb 053h,0c1h,034h,0a1h,07eh,052h,000h,020h,053h,061h,026h,041h,001h,040h,052h,020h	; 4250  S.4.~R. Sa&A.@R
	defb 005h,050h,082h,002h,005h,073h,001h,0d1h,023h,051h,01bh,0b2h,013h,060h,007h,021h	; 4260  .P...s..#Q...`.!
	defb 03dh,0c2h,06bh,0b2h,01ch,096h,009h,037h,025h,0b0h,039h,002h,001h,091h,013h,022h	; 4270  =.k....7%.9...."
	defb 025h,052h,00ch,071h,006h,04bh,00fh,06bh,006h,071h,080h,003h,006h,062h,05eh,023h	; 4280  %R.q.K.k.q...b^#
	defb 0c8h,011h,002h,000h,0c1h,07eh,041h,000h,011h,00bh,090h,082h,011h,004h,074h,004h	; 4290  .....~A.......t.
	defb 031h,05bh,092h,005h,032h,02bh,091h,020h,094h,06bh,071h,01eh,042h,002h,0b0h,00bh	; 42a0  1[..2+. .kq.B...
	defb 046h,009h,072h,002h,020h,021h,0a2h,052h,052h,06eh,012h,01dh,074h,014h,073h,034h	; 42b0  F.r. !.RRn..t.s4
	defb 00fh,008h,012h,006h,0f1h,062h,051h,007h,052h,0c0h,012h,00bh,0f1h,052h,091h,004h	; 42c0  .....bQ.R....R..
	defb 031h,005h,0d2h,030h,0f1h,000h,080h,080h,077h,005h,0d1h,006h,050h,01fh,021h,070h	; 42d0  1..0....w...P.!p
	defb 022h,00dh,050h,030h,036h,010h,0b1h,007h,0a2h,024h,0c0h,05eh,0c5h,009h,0b5h,010h	; 42e0  ".P06....$.^....
	defb 0d2h,030h,013h,030h,092h,001h,041h,080h,013h,00ah,0a1h,025h,018h,045h,063h,03ch	; 42f0  .0.0..A....%.Ec<
	defb 09bh,000h,010h,043h,0b3h,078h,072h,071h,0f2h,047h,011h,014h,081h,01ah,011h,014h	; 4300  ...C.xrq.G......
	defb 061h,02ch,080h,063h,022h,052h,001h,06eh,0a1h,067h,0a1h,002h,030h,001h,001h,046h	; 4310  a,.c"R.n.g..0..F
	defb 021h,002h,081h,019h,051h,07fh,023h,009h,0aah,007h,093h,002h,041h,000h,062h,02fh	; 4320  !...Q.#.....A.b/
	defb 042h,081h,021h,030h,071h,084h,016h,025h,01eh,09bh,006h,0e1h,000h,041h,00fh,040h	; 4330  B.!0q..%.....A.@
	defb 047h,012h,014h,080h,012h,091h,009h,0e2h,039h,041h,014h,0d0h,022h,082h,000h,090h	; 4340  G.......9A.."...
	defb 052h,0a0h,009h,081h,00fh,0d1h,000h,021h,001h,011h,032h,0f1h,048h,0c2h,06bh,0d1h	; 4350  R......!..2.H.k.
	defb 055h,094h,025h,051h,04dh,090h,009h,0b9h,031h,012h,00bh,0d2h,0c8h,012h,011h,06bh	; 4360  U.%QM...1......k
	defb 032h,010h,081h,007h,049h,026h,03bh,008h,0d2h,019h,0a1h,043h,0a3h,04ah,042h,04ah	; 4370  2...I&.....C.JBJ
	defb 0d4h,005h,0e1h,006h,0b0h,034h,072h,000h,0f0h,02ch,0c1h,071h,0e1h,004h,0f1h,00ch	; 4380  .....4r..,.q....
	defb 011h,03ah,091h,005h,0e1h,018h,051h,005h,064h,001h,002h,000h,011h,009h,0bbh,015h	; 4390  .:....Q.d.......
	defb 0a3h,021h,0c0h,004h,0c2h,07ah,033h,080h,023h,006h,0d5h,00fh,054h,044h,00fh,02ch	; 43a0  .!...z3.#...TD.,
	defb 081h,080h,033h,00ah,043h,06dh,051h,024h,042h,004h,001h,008h,051h,069h,020h,049h	; 43b0  ..3.CmQ$B...Qi I
	defb 061h,013h,0e2h,050h,012h,034h,052h,00fh,042h,020h,0e2h,0c4h,011h,007h,0a0h,002h	; 43c0  a..P.4R.B ......
	defb 081h,009h,058h,006h,004h,06ah,091h,080h,021h,029h,0d1h,034h,062h,019h,0a1h,025h	; 43d0  ..X..j..!).4b..%
	defb 0dch,000h,079h,059h,042h,00eh,061h,01eh,032h,02ch,0f2h,048h,092h,022h,004h,073h	; 43e0  ..yYB.a.2,.H.".s
	defb 004h,052h,040h,040h,042h,07dh,063h,017h,0b0h,006h,062h,070h,022h,034h,0f3h,06bh	; 43f0  .R@@B}c...bp"4.k
	defb 001h,000h,0c0h,00fh,0f0h,001h,006h,009h,0b3h,042h,025h,07ch,071h,00ah,094h,02dh	; 4400  .........B%|q..-
	defb 081h,015h,0d8h,05ah,0adh,002h,0c3h,04dh,041h,080h,003h,00ch,0d2h,013h,0d4h,022h	; 4410  ...Z...MA......"
	defb 015h,001h,0d3h,081h,001h,076h,07dh,056h,02eh,0c1h,024h,051h,027h,0a1h,027h,072h	; 4420  .....v}V..$Q'.'r
	defb 037h,072h,000h,0d1h,015h,0d0h,021h,0f1h,009h,0ach,003h,063h,043h,091h,043h,0a1h	; 4430  7r....!....cC.C.
	defb 020h,000h,007h,091h,018h,060h,030h,065h,078h,0cch,053h,047h,025h,0d3h,01dh,0d2h	; 4440   ....`0ex.SG%...
	defb 075h,0e2h,010h,0b4h,00dh,0d0h,008h,070h,034h,0d0h,0c0h,001h,023h,0c1h,009h,0d3h	; 4450  u......p4...#...
	defb 067h,001h,063h,0b3h,06eh,092h,060h,0e4h,06ch,051h,062h,063h,009h,0a7h,031h,082h	; 4460  g.c.n.`.lQbc..1.
	defb 003h,0b1h,063h,082h,000h,0c1h,00fh,081h,001h,050h,069h,061h,007h,094h,008h,014h	; 4470  ..c......Pia....
	defb 01eh,028h,001h,006h,016h,0d3h,016h,0b0h,002h,0a0h,029h,0f0h,039h,096h,00fh,001h	; 4480  .(........).9...
	defb 01eh,051h,010h,0e1h,03bh,0c4h,015h,0d0h,05bh,0a4h,06ah,051h,024h,014h,001h,002h	; 4490  .Q......[.jQ$...
	defb 043h,002h,009h,0a8h,008h,042h,029h,0a2h,0c1h,012h,072h,0d2h,044h,051h,0c0h,022h	; 44a0  C....B)...r.DQ."
	defb 035h,001h,034h,099h,061h,06bh,001h,094h,078h,0a0h,028h,072h,00ah,0e0h,007h,095h	; 44b0  5.4.ak..x.(r....
	defb 00ch,090h,07bh,082h,01ch,040h,080h,06ch,00eh,082h,022h,034h,009h,070h,043h,041h	; 44c0  ..{..@.l.."4.pCA
	defb 03ah,041h,005h,001h,004h,073h,00fh,031h,001h,002h,009h,0bah,062h,072h,002h,092h	; 44d0  :A...s.1....br..
	defb 01bh,072h,053h,071h,002h,0a1h,016h,0d0h,080h,023h,035h,00ah,016h,076h,01fh,008h	; 44e0  .rSq.....#5..v..
	defb 06bh,021h,078h,0a3h,041h,072h,081h,000h,075h,03dh,0a2h,014h,013h,00ch,051h,000h	; 44f0  k!x.Ar..u=....Q.
	defb 0a0h,008h,0c0h,005h,012h,022h,082h,05ah,001h,059h,031h,064h,012h,008h,0f9h,05dh	; 4500  .....".Z.Y1d...]
	defb 032h,008h,083h,048h,023h,06ah,0b1h,01eh,0c1h,055h,021h,017h,062h,04ah,0bch,025h	; 4510  2..H#j...U!.bJ.%
	defb 0fah,043h,095h,005h,0d1h,001h,005h,005h,0f0h,081h,000h,076h,00dh,051h,02bh,011h	; 4520  .C.........v.Q+.
	defb 001h,081h,022h,040h,006h,0b2h,0c1h,001h,003h,031h,057h,0c2h,07eh,0c2h,055h,061h	; 4530  .."@.....1W.~.Ua
	defb 047h,023h,009h,086h,056h,022h,001h,011h,002h,060h,042h,0c1h,047h,030h,025h,011h	; 4540  G#..V"...`B.G0%.
	defb 000h,021h,00eh,062h,020h,072h,04ah,0aah,008h,02ah,004h,0e1h,034h,073h,003h,041h	; 4550  .!.b rJ..*..4s.A
	defb 00bh,0e4h,04fh,0f2h,00eh,0f0h,014h,031h,029h,061h,062h,041h,008h,0d2h,033h,032h	; 4560  ..O....1)abA..32
	defb 037h,052h,001h,091h,060h,0f3h,034h,033h,009h,099h,043h,042h,02dh,091h,0c5h,011h	; 4570  7R..`.43..CB-...
	defb 071h,074h,0c0h,022h,080h,031h,007h,073h,02ch,06ch,077h,0cbh,034h,052h,007h,0b0h	; 4580  qt.".1.s,lw.4R..
	defb 02ah,061h,011h,034h,045h,071h,024h,0e1h,007h,070h,029h,032h,02dh,060h,03bh,041h	; 4590  *a.4Eq$..p)2-`.A
	defb 00ch,0b1h,02ch,052h,067h,060h,00ah,001h,006h,050h,03ah,0b3h,007h,011h,009h,088h	; 45a0  ..,Rg`...P:.....
	defb 07eh,0d2h,080h,020h,016h,0a1h,06dh,031h,010h,0e2h,0c1h,011h,000h,060h,069h,041h	; 45b0  ~.. ..m1.....`iA
	defb 060h,0bbh,011h,092h,01dh,049h,00fh,0c2h,016h,076h,064h,014h,0c3h,000h,059h,0b1h	; 45c0  `....I...vd...Y.
	defb 008h,072h,00eh,002h,03bh,021h,038h,061h,049h,062h,003h,090h,036h,061h,05ah,051h	; 45d0  .r...!8aIb..6aZQ
	defb 007h,0f1h,030h,002h,009h,0bbh,01eh,011h,03dh,0a1h,000h,051h,079h,064h,02ch,071h	; 45e0  ..0.....=..Qyd,q
	defb 01eh,0e1h,069h,040h,029h,0a2h,00fh,019h,0d8h,010h,000h,000h,000h,001h,016h,04bh	; 45f0  ..i@)..........K
	defb 014h,020h,042h,02ch,0c3h,006h,061h,015h,051h,068h,0f0h,045h,053h,0c0h,002h,004h	; 4600  . B,..a.Qh.ES...
	defb 0d0h,022h,071h,001h,010h,067h,080h,058h,0a2h,0d0h,010h,011h,022h,00fh,052h,001h	; 4610  ."q..g.X....".R.
	defb 001h,009h,0bah,01eh,072h,00ch,002h,029h,071h,005h,043h,001h,020h,026h,011h,034h	; 4620  ....r..)q.C. &.4
	defb 050h,06eh,042h,00eh,049h,0d8h,001h,000h,000h,000h,034h,05bh,02bh,032h,037h,0c1h	; 4630  PnB.I.....4[+27.
	defb 020h,0f1h,020h,0e1h,060h,051h,043h,050h,012h,0f0h,002h,051h,029h,0f0h,014h,002h	; 4640   . .`QCP...Q)...
	defb 018h,092h,063h,0a2h,067h,054h,001h,002h,071h,072h,009h,0b9h,061h,072h,034h,082h	; 4650  ..c.gT..qr..ar4.
	defb 02eh,055h,002h,072h,003h,021h,025h,0f1h,020h,0a1h,052h,009h,05ah,0edh,00fh,055h	; 4660  .U.r.!%. .R.Z..U
	defb 001h,071h,01bh,0b2h,022h,041h,007h,090h,016h,0d0h,081h,077h,010h,07fh,021h,030h	; 4670  .q.."A.....w..!0
	defb 094h,007h,0b1h,02ah,072h,039h,001h,01dh,041h,001h,004h,01eh,021h,008h,091h,009h	; 4680  ...*r9..A...!...
	defb 0a8h,07ch,055h,045h,071h,005h,0e3h,018h,0b1h,004h,061h,000h,0f1h,080h,031h,006h	; 4690  .|UEq.....a...1.
	defb 0cah,03fh,0c1h,007h,09dh,078h,097h,047h,081h,080h,020h,007h,0d1h,022h,081h,01eh	; 46a0  .?...x.G.. .."..
	defb 061h,007h,090h,005h,050h,010h,030h,021h,0c5h,027h,0a3h,059h,0f1h,04dh,029h,009h	; 46b0  a...P.0!.'.Y.M).
	defb 0aah,03dh,071h,0c3h,011h,01eh,061h,069h,032h,079h,001h,06bh,0f0h,011h,0c2h,080h	; 46c0  .=q...ai2y.k....
	defb 013h,00ah,0e1h,070h,01ch,069h,0feh,00fh,033h,004h,0b0h,078h,021h,003h,060h,02ah	; 46d0  ...p.i..3..x!.`*
	defb 012h,01ah,0c0h,080h,076h,02bh,092h,034h,0c3h,00eh,0b2h,006h,031h,008h,091h,00eh	; 46e0  ....v+.4....1...
	defb 040h,001h,004h,033h,092h,009h,09ah,053h,021h,01eh,032h,003h,090h,07ah,073h,022h	; 46f0  @..3...S!.2..zs"
	defb 0d1h,026h,0e3h,0c0h,011h,05ah,040h,0c8h,010h,000h,035h,01dh,027h,019h,0c0h,001h	; 4700  .&...Z@...5.'...
	defb 069h,074h,06fh,000h,05fh,001h,087h,022h,002h,020h,001h,001h,022h,002h,076h,004h	; 4710  ito._..". ..".v.
	defb 0a1h,06ah,023h,01ch,0a2h,015h,082h,052h,0d2h,023h,0a3h,001h,002h,00bh,0c2h,009h	; 4720  .j#....R.#......
	defb 098h,012h,0b1h,035h,032h,079h,0b4h,039h,0a2h,00ch,0a1h,017h,032h,081h,012h,030h	; 4730  ...52y.9....2..0
	defb 034h,00bh,007h,08dh,01bh,0c2h,035h,035h,000h,0e2h,07ch,021h,003h,0c1h,081h,00eh	; 4740  4.....55..|!....
	defb 06ah,062h,0b1h,057h,084h,0c5h,000h,06dh,0a3h,008h,0d8h,035h,0c2h,043h,013h,0c0h	; 4750  jb.W...m...5.C..
	defb 002h,00eh,0a1h,034h,063h,009h,070h,037h,032h,07ah,011h,025h,006h,03bh,08bh,07fh	; 4760  ...4c.p72z.%....
	defb 097h,025h,005h,011h,012h,020h,081h,01dh,0e1h	; 4770  .%... ...

; ----------------------------------------------------------------------
; DATOS resto_4779: Cuatro bytes detras de la ultima pantalla
;   0x4779..0x477d  (4 bytes)
DATA_resto_4779:
	defb 0ffh,0ffh,0ffh,0ffh	; 4779

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 0xFF
;   0x477d..0x5000  (2179 bytes)
DATA_libre:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 477d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 478d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 479d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 47fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 480d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 481d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 482d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 483d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 484d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 485d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 486d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 487d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 488d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 489d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 48fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 490d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 491d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 492d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 493d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 494d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 495d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 496d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 497d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 498d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 499d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 49fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4a9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4aad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4abd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4acd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4add  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4aed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4afd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4b9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4bfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4c9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ccd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ced  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4cfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4d9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ddd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ded  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4dfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4e9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ead  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ebd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4ecd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4edd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4eed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4efd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4f9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 4fed  ................
	defb 0ffh,0ffh,0ffh	; 4ffd

; ----------------------------------------------------------------------
; DATOS tabla_textos: Los textos: donde esta en ingles y donde en japones
;   0x5000..0x52cc  (716 bytes)
DATA_tabla_textos:
	defw 052cch,0695ch	; 5000  -> DATA_texto_00_en 0x695c
	defw 05380h,069e5h	; 5004  -> DATA_texto_01_en 0x69e5
	defw 0547fh,06a91h	; 5008  -> DATA_texto_02_en 0x6a91
	defw 054fah,06af7h	; 500c  -> DATA_texto_03_en 0x6af7
	defw 05576h,06b5bh	; 5010  -> DATA_texto_04_en 0x6b5b
	defw 05618h,06bcah	; 5014  -> DATA_texto_05_en 0x6bca
	defw 056d7h,06c4fh	; 5018  -> DATA_texto_06_en 0x6c4f
	defw 05799h,06cc8h	; 501c  -> DATA_texto_07_en 0x6cc8
	defw 05837h,05837h	; 5020  -> DATA_texto_08_en DATA_texto_08_en
	defw 05962h,05962h	; 5024  -> DATA_texto_09_en DATA_texto_09_en
	defw 05b9ah,0694ch	; 5028  -> DATA_texto_0A_en 0x694c
	defw 05b9eh,0694fh	; 502c  -> DATA_texto_0B_en 0x694f
	defw 05baeh,06d4ch	; 5030  -> DATA_texto_0C_en 0x6d4c
	defw 05bb0h,06d4eh	; 5034  -> DATA_texto_0D_en 0x6d4e
	defw 05bb9h,06d58h	; 5038  -> DATA_texto_0E_en 0x6d58
	defw 05bbbh,06d5ah	; 503c  -> DATA_texto_0F_en 0x6d5a
	defw 05bcdh,06d6bh	; 5040  -> DATA_texto_10_en 0x6d6b
	defw 05bcfh,06d6dh	; 5044  -> DATA_texto_11_en 0x6d6d
	defw 05bdeh,06d7ah	; 5048  -> DATA_texto_12_en 0x6d7a
	defw 05be0h,06d7ch	; 504c  -> DATA_texto_13_en 0x6d7c
	defw 05bf0h,06d8ah	; 5050  -> DATA_texto_14_en 0x6d8a
	defw 05bf2h,06d8ch	; 5054  -> DATA_texto_15_en 0x6d8c
	defw 05bf8h,06d90h	; 5058  -> DATA_texto_16_en 0x6d90
	defw 05bfah,06d92h	; 505c  -> DATA_texto_17_en 0x6d92
	defw 05c0eh,06da1h	; 5060  -> DATA_texto_18_en 0x6da1
	defw 05c10h,06da3h	; 5064  -> DATA_texto_19_en 0x6da3
	defw 05c1ah,06daeh	; 5068  -> DATA_texto_1A_en 0x6dae
	defw 05c1ch,06db0h	; 506c  -> DATA_texto_1B_en 0x6db0
	defw 05c2ch,0681ch	; 5070  -> DATA_texto_1C_en 0x681c
	defw 05c40h,06f8fh	; 5074  -> DATA_texto_1D_en 0x6f8f
	defw 05c78h,06fd6h	; 5078  -> DATA_texto_1E_en 0x6fd6
	defw 05c95h,06ff3h	; 507c  -> DATA_texto_1F_en 0x6ff3
	defw 05cbeh,0700bh	; 5080  -> DATA_texto_20_en 0x700b
	defw 05ce2h,0701fh	; 5084  -> DATA_texto_21_en 0x701f
	defw 05d02h,07041h	; 5088  -> DATA_texto_22_en 0x7041
	defw 05d1fh,0705eh	; 508c  -> DATA_texto_23_en 0x705e
	defw 05d60h,0707ch	; 5090  -> DATA_texto_24_en 0x707c
	defw 05d85h,0708ch	; 5094  -> DATA_texto_25_en 0x708c
	defw 05da6h,070adh	; 5098  -> DATA_texto_26_en 0x70ad
	defw 05d85h,0709dh	; 509c  -> DATA_texto_25_en 0x709d
	defw 00000h,00000h	; 50a0
	defw 05dcdh,070c5h	; 50a4  -> DATA_texto_29_en 0x70c5
	defw 05df4h,070f3h	; 50a8  -> DATA_texto_2A_en 0x70f3
	defw 05e2dh,07111h	; 50ac  -> DATA_texto_2B_en 0x7111
	defw 05e62h,07138h	; 50b0  -> DATA_texto_2C_en 0x7138
	defw 05e8eh,0715bh	; 50b4  -> DATA_texto_2D_en 0x715b
	defw 00000h,00000h	; 50b8
	defw 05ea9h,0716bh	; 50bc  -> DATA_texto_2F_en 0x716b
	defw 05ed9h,0718eh	; 50c0  -> DATA_texto_30_en 0x718e
	defw 05f0bh,071bbh	; 50c4  -> DATA_texto_31_en 0x71bb
	defw 05f3bh,071edh	; 50c8  -> DATA_texto_32_en 0x71ed
	defw 05f74h,0720ah	; 50cc  -> DATA_texto_33_en 0x720a
	defw 05fb0h,0722bh	; 50d0  -> DATA_texto_34_en 0x722b
	defw 05fd9h,07279h	; 50d4  -> DATA_texto_35_en 0x7279
	defw 0600dh,072a3h	; 50d8
	defw 06035h,072beh	; 50dc
	defw 0604dh,072d5h	; 50e0
	defw 06071h,072e6h	; 50e4
	defw 0608bh,072fch	; 50e8
	defw 060b7h,07322h	; 50ec
	defw 060ceh,0733bh	; 50f0
	defw 060fdh,0736ch	; 50f4
	defw 06124h,0738ch	; 50f8
	defw 06130h,07393h	; 50fc
	defw 0613eh,073a0h	; 5100
	defw 06152h,073b3h	; 5104
	defw 0616ah,073c4h	; 5108
	defw 06170h,073cah	; 510c
	defw 06177h,073cfh	; 5110
	defw 0617eh,073d5h	; 5114
	defw 06185h,073dbh	; 5118
	defw 06191h,073e4h	; 511c
	defw 061a0h,073f9h	; 5120
	defw 061b0h,073ffh	; 5124
	defw 061b2h,07401h	; 5128
	defw 061bch,0740ch	; 512c
	defw 061d1h,0741dh	; 5130
	defw 061d7h,07422h	; 5134
	defw 061ddh,07428h	; 5138
	defw 061ebh,07433h	; 513c
	defw 061efh,07439h	; 5140
	defw 061fch,07447h	; 5144
	defw 0620dh,0745ah	; 5148
	defw 0621ah,07466h	; 514c
	defw 06228h,07473h	; 5150
	defw 06241h,07482h	; 5154
	defw 06253h,07490h	; 5158
	defw 06268h,074a4h	; 515c
	defw 06274h,074b2h	; 5160
	defw 06280h,074beh	; 5164
	defw 06291h,074cdh	; 5168
	defw 06298h,074d4h	; 516c
	defw 062adh,074e5h	; 5170
	defw 062b8h,074f0h	; 5174
	defw 062ceh,07512h	; 5178
	defw 062d5h,07519h	; 517c
	defw 062ddh,07520h	; 5180
	defw 062e5h,07526h	; 5184
	defw 062edh,0752dh	; 5188
	defw 062feh,0753eh	; 518c
	defw 06399h,075c3h	; 5190
	defw 06469h,06e09h	; 5194
	defw 0647fh,06e14h	; 5198
	defw 0648ch,06e1eh	; 519c
	defw 06498h,06e28h	; 51a0
	defw 064cfh,06e4bh	; 51a4
	defw 0650dh,06e6ch	; 51a8
	defw 06553h,06553h	; 51ac
	defw 0655ch,06f7eh	; 51b0
	defw 06574h,07741h	; 51b4
	defw 065e4h,06ea0h	; 51b8
	defw 065f5h,065f5h	; 51bc
	defw 065f8h,06each	; 51c0
	defw 06609h,06ed1h	; 51c4
	defw 06620h,06eedh	; 51c8
	defw 06649h,06f05h	; 51cc
	defw 06655h,06f14h	; 51d0
	defw 06665h,06f21h	; 51d4
	defw 0666fh,06f2fh	; 51d8
	defw 0667ch,06f3fh	; 51dc
	defw 0668ch,06f4eh	; 51e0
	defw 06698h,06f5ch	; 51e4
	defw 066aah,06f6bh	; 51e8
	defw 066beh,06f75h	; 51ec
	defw 066d0h,06dbeh	; 51f0
	defw 066d9h,06dc8h	; 51f4
	defw 066dfh,06dcdh	; 51f8
	defw 066e7h,06dd3h	; 51fc
	defw 066f0h,06ddah	; 5200
	defw 066f6h,06ddeh	; 5204
	defw 06701h,06de6h	; 5208
	defw 0670bh,06df1h	; 520c
	defw 06711h,06df6h	; 5210
	defw 06730h,0772bh	; 5214
	defw 0674bh,07246h	; 5218
	defw 0677ah,0725ah	; 521c
	defw 067a7h,07712h	; 5220
	defw 06464h,06464h	; 5224
	defw 05a5ah,0682dh	; 5228  -> DATA_texto_8A_en 0x682d
	defw 05a6ah,06836h	; 522c  -> DATA_texto_8B_en 0x6836
	defw 05a70h,0683bh	; 5230  -> DATA_texto_8C_en 0x683b
	defw 05a77h,06841h	; 5234  -> DATA_texto_8D_en 0x6841
	defw 05a7dh,06847h	; 5238  -> DATA_texto_8E_en 0x6847
	defw 05a86h,06852h	; 523c  -> DATA_texto_8F_en 0x6852
	defw 05a97h,06861h	; 5240  -> DATA_texto_90_en 0x6861
	defw 05aa0h,0686bh	; 5244  -> DATA_texto_91_en 0x686b
	defw 05aabh,06875h	; 5248  -> DATA_texto_92_en 0x6875
	defw 05ab8h,06880h	; 524c  -> DATA_texto_93_en 0x6880
	defw 05abeh,0688dh	; 5250  -> DATA_texto_94_en 0x688d
	defw 05ac7h,06895h	; 5254  -> DATA_texto_95_en 0x6895
	defw 05aceh,0689bh	; 5258  -> DATA_texto_96_en 0x689b
	defw 05ad2h,068a0h	; 525c  -> DATA_texto_97_en 0x68a0
	defw 05adbh,068abh	; 5260  -> DATA_texto_98_en 0x68ab
	defw 05ae6h,068b5h	; 5264  -> DATA_texto_99_en 0x68b5
	defw 05af3h,068c0h	; 5268  -> DATA_texto_9A_en 0x68c0
	defw 05b02h,068c9h	; 526c  -> DATA_texto_9B_en 0x68c9
	defw 05b08h,068cdh	; 5270  -> DATA_texto_9C_en 0x68cd
	defw 05b16h,068d9h	; 5274  -> DATA_texto_9D_en 0x68d9
	defw 05b1dh,068dfh	; 5278  -> DATA_texto_9E_en 0x68df
	defw 05b2ah,068ech	; 527c  -> DATA_texto_9F_en 0x68ec
	defw 05b37h,068f9h	; 5280  -> DATA_texto_A0_en 0x68f9
	defw 05b42h,06905h	; 5284  -> DATA_texto_A1_en 0x6905
	defw 05b4eh,06911h	; 5288  -> DATA_texto_A2_en 0x6911
	defw 05b5ch,0691dh	; 528c  -> DATA_texto_A3_en 0x691d
	defw 05b61h,06922h	; 5290  -> DATA_texto_A4_en 0x6922
	defw 05b6ah,0692ch	; 5294  -> DATA_texto_A5_en 0x692c
	defw 05b6fh,06931h	; 5298  -> DATA_texto_A6_en 0x6931
	defw 05b81h,0693dh	; 529c  -> DATA_texto_A7_en 0x693d
	defw 05b94h,06949h	; 52a0  -> DATA_texto_A8_en 0x6949
	defw 067c0h,07503h	; 52a4
	defw 0768dh,0768dh	; 52a8
	defw 076a3h,076a3h	; 52ac
	defw 076b7h,076b7h	; 52b0
	defw 076c2h,076c2h	; 52b4
	defw 076ceh,076ceh	; 52b8
	defw 076dch,076dch	; 52bc
	defw 076ebh,076ebh	; 52c0
	defw 067d1h,07797h	; 52c4
	defw 067f5h,077c2h	; 52c8

; ----------------------------------------------------------------------
; DATOS texto_00_en: Texto 0x00, en ingles
;   0x52cc..0x5380  (180 bytes)
DATA_texto_00_en:
	defb 00ch,012h,047h,04fh,04ch,044h,04dh,04fh,04fh,04eh,00dh,00dh,044h,061h,075h,067h	; 52cc  ..GOLDMOON..Daug
	defb 068h,074h,065h,072h,020h,06fh,066h,020h,074h,068h,065h,00dh,043h,068h,069h,065h	; 52dc  hter of the.Chie
	defb 066h,074h,061h,069h,06eh,020h,06fh,066h,020h,074h,068h,065h,00dh,051h,075h,065h	; 52ec  ftain of the.Que
	defb 02dh,053h,068h,075h,020h,074h,072h,069h,062h,065h,02eh,00dh,041h,020h,068h,075h	; 52fc  -Shu tribe..A hu
	defb 06dh,061h,06eh,020h,043h,06ch,065h,072h,069h,063h,020h,061h,06eh,064h,00dh,062h	; 530c  man Cleric and.b
	defb 065h,074h,072h,06fh,074h,068h,065h,064h,020h,06fh,066h,00dh,052h,069h,076h,065h	; 531c  etrothed of.Rive
	defb 072h,077h,069h,06eh,064h,02eh,00dh,053h,068h,065h,020h,063h,061h,072h,072h,069h	; 532c  rwind..She carri
	defb 065h,073h,020h,061h,020h,062h,06ch,075h,065h,00dh,043h,072h,079h,073h,074h,061h	; 533c  es a blue.Crysta
	defb 06ch,020h,053h,074h,061h,066h,066h,02ch,020h,074h,068h,065h,00dh,070h,06fh,077h	; 534c  l Staff, the.pow
	defb 065h,072h,020h,06fh,066h,020h,077h,068h,069h,063h,068h,020h,069h,073h,00dh,061h	; 535c  er of which is.a
	defb 073h,020h,079h,065h,074h,00dh,075h,06eh,064h,069h,073h,063h,06fh,076h,065h,072h	; 536c  s yet.undiscover
	defb 065h,064h,02eh,000h	; 537c

; ----------------------------------------------------------------------
; DATOS texto_01_en: Texto 0x01, en ingles
;   0x5380..0x547f  (255 bytes)
DATA_texto_01_en:
	defb 00dh,012h,053h,054h,055h,052h,04dh,020h,042h,052h,049h,047h,048h,054h,042h,04ch	; 5380  ..STURM BRIGHTBL
	defb 041h,044h,045h,00dh,00dh,020h,041h,020h,068h,075h,06dh,061h,06eh,020h,046h,069h	; 5390  ADE.. A human Fi
	defb 067h,068h,074h,065h,072h,00dh,020h,074h,068h,065h,020h,073h,06fh,06eh,020h,06fh	; 53a0  ghter. the son o
	defb 066h,020h,061h,00dh,020h,04bh,06eh,069h,067h,068h,074h,020h,06fh,066h,00dh,020h	; 53b0  f a. Knight of.
	defb 053h,06fh,06ch,061h,06dh,06eh,069h,061h,02eh,00dh,020h,048h,065h,020h,06ch,065h	; 53c0  Solamnia.. He le
	defb 061h,072h,06eh,065h,064h,020h,068h,069h,073h,00dh,020h,073h,075h,072h,076h,069h	; 53d0  arned his. survi
	defb 076h,061h,06ch,020h,073h,06bh,069h,06ch,06ch,073h,00dh,020h,066h,072h,06fh,06dh	; 53e0  val skills. from
	defb 020h,046h,06ch,069h,06eh,074h,02dh,00dh,020h,046h,069h,072h,065h,066h,06fh,072h	; 53f0   Flint-. Firefor
	defb 067h,065h,02eh,00dh,020h,048h,065h,020h,063h,06fh,06eh,073h,069h,064h,065h,072h	; 5400  ge.. He consider
	defb 073h,020h,074h,068h,065h,00dh,020h,075h,073h,065h,020h,06fh,066h,020h,072h,061h	; 5410  s the. use of ra
	defb 06eh,067h,065h,00dh,020h,077h,065h,061h,070h,06fh,06eh,073h,020h,074h,06fh,020h	; 5420  nge. weapons to
	defb 062h,065h,00dh,020h,063h,06fh,077h,061h,072h,064h,06ch,079h,020h,061h,06eh,064h	; 5430  be. cowardly and
	defb 00dh,020h,070h,072h,065h,066h,065h,072h,073h,020h,074h,06fh,020h,075h,073h,065h	; 5440  . prefers to use
	defb 00dh,020h,068h,069h,073h,020h,074h,077h,06fh,02dh,068h,061h,06eh,064h,065h,064h	; 5450  . his two-handed
	defb 00dh,020h,042h,072h,06fh,061h,064h,073h,077h,06fh,072h,064h,020h,069h,06eh,00dh	; 5460  . Broadsword in.
	defb 020h,063h,06ch,06fh,073h,065h,020h,063h,06fh,06dh,062h,061h,074h,02eh,000h	; 5470   close combat..

; ----------------------------------------------------------------------
; DATOS texto_02_en: Texto 0x02, en ingles
;   0x547f..0x54fa  (123 bytes)
DATA_texto_02_en:
	defb 00fh,012h,043h,041h,052h,041h,04dh,04fh,04eh,020h,04dh,041h,04ah,045h,052h,045h	; 547f  ..CARAMON MAJERE
	defb 00dh,00dh,041h,020h,077h,065h,06ch,06ch,020h,074h,072h,061h,069h,06eh,065h,064h	; 548f  ..A well trained
	defb 00dh,066h,069h,067h,068h,074h,065h,072h,02eh,020h,041h,072h,06dh,065h,064h,00dh	; 549f  .fighter. Armed.
	defb 077h,069h,074h,068h,020h,068h,069h,073h,020h,053h,070h,065h,061h,072h,00dh,061h	; 54af  with his Spear.a
	defb 06eh,064h,020h,04ch,06fh,06eh,067h,073h,077h,06fh,072h,064h,00dh,068h,065h,020h	; 54bf  nd Longsword.he
	defb 06dh,061h,06bh,065h,073h,020h,061h,00dh,076h,061h,06ch,075h,061h,062h,06ch,065h	; 54cf  makes a.valuable
	defb 020h,06dh,065h,06dh,062h,065h,072h,00dh,06fh,066h,020h,074h,068h,065h,00dh,063h	; 54df   member.of the.c
	defb 06fh,06dh,070h,061h,06eh,069h,06fh,06eh,073h,02eh,000h	; 54ef  ompanions..

; ----------------------------------------------------------------------
; DATOS texto_03_en: Texto 0x03, en ingles
;   0x54fa..0x5576  (124 bytes)
DATA_texto_03_en:
	defb 00eh,012h,052h,041h,049h,053h,054h,04ch,049h,04eh,020h,04dh,041h,04ah,045h,052h	; 54fa  ..RAISTLIN MAJER
	defb 045h,00dh,00dh,041h,020h,04dh,061h,067h,069h,063h,020h,075h,073h,065h,072h,020h	; 550a  E..A Magic user
	defb 077h,068h,06fh,00dh,077h,061h,073h,020h,074h,068h,065h,020h,079h,06fh,075h,06eh	; 551a  who.was the youn
	defb 067h,065h,073h,074h,00dh,04dh,061h,067h,065h,020h,074h,06fh,020h,074h,061h,06bh	; 552a  gest.Mage to tak
	defb 065h,020h,061h,06eh,064h,00dh,070h,061h,073h,073h,020h,022h,054h,068h,065h,020h	; 553a  e and.pass "The
	defb 054h,065h,073h,074h,022h,00dh,077h,068h,069h,063h,068h,020h,065h,061h,072h,06eh	; 554a  Test".which earn
	defb 065h,064h,020h,068h,069h,06dh,00dh,074h,068h,065h,020h,053h,074h,061h,066h,066h	; 555a  ed him.the Staff
	defb 020h,06fh,066h,00dh,04dh,061h,067h,069h,075h,073h,02eh,000h	; 556a   of.Magius..

; ----------------------------------------------------------------------
; DATOS texto_04_en: Texto 0x04, en ingles
;   0x5576..0x5618  (162 bytes)
DATA_texto_04_en:
	defb 00ch,012h,054h,041h,04eh,054h,048h,041h,04ch,041h,053h,00dh,00dh,042h,065h,074h	; 5576  ..TANTHALAS..Bet
	defb 074h,065h,072h,020h,06bh,06eh,06fh,077h,06eh,020h,061h,073h,00dh,054h,061h,06eh	; 5586  ter known as.Tan
	defb 069h,073h,02eh,00dh,041h,020h,068h,061h,06ch,066h,02dh,068h,075h,06dh,061h,06eh	; 5596  is..A half-human
	defb 00dh,068h,061h,06ch,066h,02dh,065h,06ch,076h,065h,06eh,00dh,046h,069h,067h,068h	; 55a6  .half-elven.Figh
	defb 074h,065h,072h,02eh,00dh,041h,020h,06dh,061h,073h,074h,065h,072h,020h,073h,077h	; 55b6  ter..A master sw
	defb 06fh,072h,064h,073h,06dh,061h,06eh,00dh,061h,06eh,064h,020h,061h,072h,063h,068h	; 55c6  ordsman.and arch
	defb 065h,072h,02eh,00dh,054h,068h,065h,072h,065h,020h,061h,072h,065h,020h,066h,065h	; 55d6  er..There are fe
	defb 077h,00dh,066h,069h,067h,068h,074h,065h,072h,073h,020h,073h,06bh,069h,06ch,06ch	; 55e6  w.fighters skill
	defb 065h,064h,00dh,065h,06eh,06fh,075h,067h,068h,020h,074h,06fh,020h,06dh,061h,074h	; 55f6  ed.enough to mat
	defb 063h,068h,00dh,068h,069h,06dh,020h,069h,06eh,020h,063h,06fh,06dh,062h,061h,074h	; 5606  ch.him in combat
	defb 02eh,000h	; 5616

; ----------------------------------------------------------------------
; DATOS texto_05_en: Texto 0x05, en ingles
;   0x5618..0x56d7  (191 bytes)
DATA_texto_05_en:
	defb 00bh,012h,054h,041h,053h,053h,04ch,045h,048h,04fh,046h,046h,020h,042h,055h,052h	; 5618  ..TASSLEHOFF BUR
	defb 052h,046h,04fh,04fh,054h,00dh,00dh,042h,065h,06ch,06fh,06eh,067h,073h,020h,074h	; 5628  RFOOT..Belongs t
	defb 06fh,020h,074h,068h,065h,00dh,04bh,065h,06eh,064h,065h,072h,020h,072h,061h,063h	; 5638  o the.Kender rac
	defb 065h,03bh,020h,061h,020h,06dh,075h,063h,068h,00dh,06dh,061h,06ch,069h,067h,06eh	; 5648  e. a much.malign
	defb 065h,064h,020h,070h,065h,06fh,070h,06ch,065h,020h,064h,075h,065h,00dh,06dh,061h	; 5658  ed people due.ma
	defb 069h,06eh,06ch,079h,020h,074h,06fh,020h,074h,068h,065h,069h,072h,00dh,069h,06eh	; 5668  inly to their.in
	defb 073h,061h,074h,069h,061h,062h,06ch,065h,00dh,063h,075h,072h,069h,06fh,073h,069h	; 5678  satiable.curiosi
	defb 074h,079h,020h,072h,065h,067h,061h,072h,064h,069h,06eh,067h,00dh,074h,068h,065h	; 5688  ty regarding.the
	defb 020h,070h,06fh,073h,073h,065h,073h,073h,069h,06fh,06eh,073h,020h,06fh,066h,00dh	; 5698   possessions of.
	defb 06fh,074h,068h,065h,072h,020h,070h,065h,06fh,070h,06ch,065h,02eh,00dh,055h,073h	; 56a8  other people..Us
	defb 065h,073h,020h,061h,020h,048h,06fh,06fh,070h,061h,06bh,020h,061h,073h,020h,061h	; 56b8  es a Hoopak as a
	defb 00dh,072h,061h,06eh,067h,065h,020h,077h,065h,061h,070h,06fh,06eh,02eh,000h	; 56c8  .range weapon..

; ----------------------------------------------------------------------
; DATOS texto_06_en: Texto 0x06, en ingles
;   0x56d7..0x5799  (194 bytes)
DATA_texto_06_en:
	defb 00fh,012h,052h,049h,056h,045h,052h,057h,049h,04eh,044h,00dh,00dh,041h,020h,074h	; 56d7  ..RIVERWIND..A t
	defb 072h,069h,062h,061h,06ch,00dh,06fh,075h,074h,063h,061h,073h,074h,020h,066h,072h	; 56e7  ribal.outcast fr
	defb 06fh,06dh,00dh,074h,068h,065h,020h,051h,075h,065h,02dh,053h,068h,075h,00dh,074h	; 56f7  om.the Que-Shu.t
	defb 072h,069h,062h,065h,02eh,00dh,048h,065h,020h,069h,073h,020h,061h,020h,068h,075h	; 5707  ribe..He is a hu
	defb 06dh,061h,06eh,00dh,052h,061h,06eh,067h,065h,072h,020h,077h,068h,06fh,073h,065h	; 5717  man.Ranger whose
	defb 00dh,077h,065h,061h,070h,06fh,06eh,072h,079h,00dh,063h,06fh,06eh,073h,069h,073h	; 5727  .weaponry.consis
	defb 074h,073h,020h,06fh,066h,020h,061h,00dh,042h,06fh,077h,020h,061h,06eh,064h,00dh	; 5737  ts of a.Bow and.
	defb 04ch,06fh,06eh,067h,073h,077h,06fh,072h,064h,02eh,00dh,054h,06fh,067h,065h,074h	; 5747  Longsword..Toget
	defb 068h,065h,072h,020h,077h,069h,074h,068h,00dh,047h,06fh,06ch,064h,06dh,06fh,06fh	; 5757  her with.Goldmoo
	defb 06eh,020h,068h,065h,00dh,073h,065h,065h,06bh,073h,020h,074h,068h,065h,00dh,073h	; 5767  n he.seeks the.s
	defb 065h,063h,072h,065h,074h,073h,020h,06fh,066h,020h,074h,068h,065h,00dh,062h,06ch	; 5777  ecrets of the.bl
	defb 075h,065h,020h,043h,072h,079h,073h,074h,061h,06ch,00dh,053h,074h,061h,066h,066h	; 5787  ue Crystal.Staff
	defb 02eh,000h	; 5797

; ----------------------------------------------------------------------
; DATOS texto_07_en: Texto 0x07, en ingles
;   0x5799..0x5837  (158 bytes)
DATA_texto_07_en:
	defb 00fh,012h,046h,04ch,049h,04eh,054h,020h,046h,049h,052h,045h,046h,04fh,052h,047h	; 5799  ..FLINT FIREFORG
	defb 045h,00dh,00dh,042h,06fh,072h,06eh,020h,061h,06eh,064h,020h,062h,072h,065h,064h	; 57a9  E..Born and bred
	defb 020h,061h,00dh,048h,069h,06ch,06ch,020h,044h,077h,061h,072h,066h,02ch,020h,061h	; 57b9   a.Hill Dwarf, a
	defb 00dh,073h,06bh,069h,06ch,06ch,065h,064h,00dh,04dh,065h,074h,061h,06ch,073h,06dh	; 57c9  .skilled.Metalsm
	defb 069h,074h,068h,020h,061h,06eh,064h,00dh,066h,065h,061h,072h,06ch,065h,073h,073h	; 57d9  ith and.fearless
	defb 00dh,046h,069h,067h,068h,074h,065h,072h,02eh,00dh,044h,075h,072h,069h,06eh,067h	; 57e9  .Fighter..During
	defb 020h,063h,06fh,06dh,062h,061h,074h,00dh,068h,065h,020h,075h,073h,065h,073h,020h	; 57f9   combat.he uses
	defb 061h,00dh,063h,06fh,06dh,062h,069h,06eh,061h,074h,069h,06fh,06eh,00dh,06fh,066h	; 5809  a.combination.of
	defb 020h,062h,061h,074h,074h,06ch,065h,061h,078h,065h,00dh,061h,06eh,064h,020h,074h	; 5819   battleaxe.and t
	defb 068h,072h,06fh,077h,069h,06eh,067h,00dh,061h,078h,065h,073h,02eh,000h	; 5829  hrowing.axes..

; ----------------------------------------------------------------------
; DATOS texto_08_en: Texto 0x08, en ingles
;   0x5837..0x5962  (299 bytes)
DATA_texto_08_en:
	defb 000h,02dh,020h,020h,020h,020h,020h,020h,048h,045h,052h,04fh,045h,053h,020h,04fh	; 5837  .-      HEROES O
	defb 046h,020h,054h,048h,045h,020h,04ch,041h,04eh,043h,045h,00dh,020h,020h,020h,020h	; 5847  F THE LANCE.
	defb 020h,020h,020h,020h,020h,020h,056h,065h,072h,073h,069h,06fh,06eh,020h,031h,02eh	; 5857        Version 1.
	defb 030h,00dh,00dh,020h,020h,020h,020h,020h,04ah,061h,070h,061h,06eh,065h,073h,065h	; 5867  0..     Japanese
	defb 020h,04dh,053h,058h,032h,020h,056h,065h,072h,073h,069h,06fh,06eh,00dh,00dh,020h	; 5877   MSX2 Version..
	defb 020h,050h,072h,06fh,067h,072h,061h,06dh,06dh,065h,072h,020h,053h,061h,074h,06fh	; 5887   Programmer Sato
	defb 072h,075h,020h,04dh,069h,06bh,069h,00dh,020h,020h,020h,020h,020h,020h,020h,020h	; 5897  ru Miki.
	defb 020h,020h,020h,020h,020h,048h,069h,072h,06fh,079h,075h,06bh,069h,020h,046h,075h	; 58a7       Hiroyuki Fu
	defb 06ah,069h,077h,061h,072h,061h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 58b7  jiwara.
	defb 020h,020h,020h,020h,048h,069h,072h,06fh,066h,075h,06dh,069h,020h,049h,06eh,06fh	; 58c7      Hirofumi Ino
	defb 00dh,020h,020h,053h,075h,070h,065h,072h,076h,069h,073h,06fh,072h,020h,048h,069h	; 58d7  .  Supervisor Hi
	defb 074h,06fh,073h,068h,069h,020h,059h,061h,073h,075h,064h,061h,00dh,020h,020h,020h	; 58e7  toshi Yasuda.
	defb 020h,020h,020h,020h,04dh,075h,073h,069h,063h,020h,053h,065h,069h,06ah,069h,020h	; 58f7      Music Seiji
	defb 054h,06fh,064h,061h,00dh,043h,06fh,02dh,06fh,072h,064h,069h,06eh,061h,074h,06fh	; 5907  Toda.Co-ordinato
	defb 072h,020h,04bh,061h,07ah,075h,068h,069h,06bh,06fh,020h,041h,072h,069h,06dh,06fh	; 5917  r Kazuhiko Arimo
	defb 074h,06fh,00dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5927  to.
	defb 04dh,061h,073h,075h,06bh,06fh,020h,04dh,06fh,072h,069h,00dh,00dh,020h,050h,072h	; 5937  Masuko Mori.. Pr
	defb 065h,073h,065h,06eh,074h,065h,064h,020h,062h,079h,020h,050h,04fh,04eh,059h,043h	; 5947  esented by PONYC
	defb 041h,04eh,059h,04fh,04eh,020h,049h,04eh,043h,02eh,000h	; 5957  ANYON INC..

; ----------------------------------------------------------------------
; DATOS texto_09_en: Texto 0x09, en ingles
;   0x5962..0x5a5a  (248 bytes)
DATA_texto_09_en:
	defb 000h,02dh,020h,020h,020h,020h,020h,020h,047h,061h,06dh,065h,020h,064h,065h,076h	; 5962  .-      Game dev
	defb 065h,06ch,06fh,070h,065h,064h,020h,062h,079h,00dh,020h,020h,020h,020h,020h,020h	; 5972  eloped by.
	defb 055h,02eh,053h,02eh,020h,047h,06fh,06ch,064h,020h,04ch,074h,064h,020h,061h,06eh	; 5982  U.S. Gold Ltd an
	defb 064h,00dh,020h,053h,074h,072h,061h,074h,065h,067h,069h,063h,020h,053h,069h,06dh	; 5992  d. Strategic Sim
	defb 075h,06ch,061h,074h,069h,06fh,06eh,073h,02ch,020h,049h,06eh,063h,02eh,00dh,00dh	; 59a2  ulations, Inc...
	defb 028h,063h,029h,031h,039h,038h,038h,02ch,031h,039h,038h,039h,02ch,031h,039h,039h	; 59b2  (c)1988,1989,199
	defb 030h,02ch,031h,039h,039h,031h,020h,054h,053h,052h,02ch,049h,06eh,063h,02eh,00dh	; 59c2  0,1991 TSR,Inc..
	defb 020h,020h,020h,020h,020h,041h,06ch,06ch,020h,052h,069h,067h,068h,074h,073h,020h	; 59d2       All Rights
	defb 052h,065h,073h,065h,072h,076h,065h,064h,00dh,00dh,020h,020h,020h,020h,028h,063h	; 59e2  Reserved..    (c
	defb 029h,031h,039h,038h,038h,02ch,031h,039h,038h,039h,02ch,031h,039h,039h,030h,02ch	; 59f2  )1988,1989,1990,
	defb 031h,039h,039h,031h,00dh,020h,053h,074h,072h,061h,074h,065h,067h,069h,063h,020h	; 5a02  1991. Strategic
	defb 053h,069h,06dh,075h,06ch,061h,074h,069h,06fh,06eh,073h,02ch,020h,049h,06eh,063h	; 5a12  Simulations, Inc
	defb 02eh,00dh,020h,020h,020h,020h,020h,041h,06ch,06ch,020h,052h,069h,067h,068h,074h	; 5a22  ..     All Right
	defb 073h,020h,052h,065h,073h,065h,072h,076h,065h,064h,00dh,00dh,00dh,020h,020h,020h	; 5a32  s Reserved...
	defb 050h,072h,065h,073h,073h,020h,053h,050h,041h,043h,045h,020h,074h,06fh,020h,063h	; 5a42  Press SPACE to c
	defb 06fh,06eh,074h,069h,06eh,075h,065h,000h	; 5a52  ontinue.

; ----------------------------------------------------------------------
; DATOS texto_8A_en: Texto 0x8A, en ingles
;   0x5a5a..0x5a6a  (16 bytes)
DATA_texto_8A_en:
	defb 053h,074h,061h,066h,066h,020h,06fh,066h,020h,04dh,061h,067h,069h,075h,073h,000h	; 5a5a  Staff of Magius.

; ----------------------------------------------------------------------
; DATOS texto_8B_en: Texto 0x8B, en ingles
;   0x5a6a..0x5a70  (6 bytes)
DATA_texto_8B_en:
	defb 053h,077h,06fh,072h,064h,000h	; 5a6a

; ----------------------------------------------------------------------
; DATOS texto_8C_en: Texto 0x8C, en ingles
;   0x5a70..0x5a77  (7 bytes)
DATA_texto_8C_en:
	defb 044h,061h,067h,067h,065h,072h,000h	; 5a70

; ----------------------------------------------------------------------
; DATOS texto_8D_en: Texto 0x8D, en ingles
;   0x5a77..0x5a7d  (6 bytes)
DATA_texto_8D_en:
	defb 053h,06ch,069h,06eh,067h,000h	; 5a77

; ----------------------------------------------------------------------
; DATOS texto_8E_en: Texto 0x8E, en ingles
;   0x5a7d..0x5a86  (9 bytes)
DATA_texto_8E_en:
	defb 04ah,06fh,02dh,073h,074h,069h,063h,06bh,000h	; 5a7d  Jo-stick.

; ----------------------------------------------------------------------
; DATOS texto_8F_en: Texto 0x8F, en ingles
;   0x5a86..0x5a97  (17 bytes)
DATA_texto_8F_en:
	defb 054h,077h,06fh,02dh,068h,061h,06eh,064h,065h,064h,020h,053h,077h,06fh,072h,064h	; 5a86  Two-handed Sword
	defb 000h	; 5a96

; ----------------------------------------------------------------------
; DATOS texto_90_en: Texto 0x90, en ingles
;   0x5a97..0x5aa0  (9 bytes)
DATA_texto_90_en:
	defb 048h,061h,06eh,064h,020h,061h,078h,065h,000h	; 5a97  Hand axe.

; ----------------------------------------------------------------------
; DATOS texto_91_en: Texto 0x91, en ingles
;   0x5aa0..0x5aab  (11 bytes)
DATA_texto_91_en:
	defb 052h,065h,064h,020h,051h,075h,069h,076h,065h,072h,000h	; 5aa0  Red Quiver.

; ----------------------------------------------------------------------
; DATOS texto_92_en: Texto 0x92, en ingles
;   0x5aab..0x5ab8  (13 bytes)
DATA_texto_92_en:
	defb 047h,072h,065h,065h,06eh,020h,051h,075h,069h,076h,065h,072h,000h	; 5aab  Green Quiver.

; ----------------------------------------------------------------------
; DATOS texto_93_en: Texto 0x93, en ingles
;   0x5ab8..0x5abe  (6 bytes)
DATA_texto_93_en:
	defb 050h,06fh,075h,063h,068h,000h	; 5ab8

; ----------------------------------------------------------------------
; DATOS texto_94_en: Texto 0x94, en ingles
;   0x5abe..0x5ac7  (9 bytes)
DATA_texto_94_en:
	defb 042h,072h,061h,063h,065h,06ch,065h,074h,000h	; 5abe  Bracelet.

; ----------------------------------------------------------------------
; DATOS texto_95_en: Texto 0x95, en ingles
;   0x5ac7..0x5ace  (7 bytes)
DATA_texto_95_en:
	defb 053h,068h,069h,065h,06ch,064h,000h	; 5ac7

; ----------------------------------------------------------------------
; DATOS texto_96_en: Texto 0x96, en ingles
;   0x5ace..0x5ad2  (4 bytes)
DATA_texto_96_en:
	defb 047h,065h,06dh,000h	; 5ace

; ----------------------------------------------------------------------
; DATOS texto_97_en: Texto 0x97, en ingles
;   0x5ad2..0x5adb  (9 bytes)
DATA_texto_97_en:
	defb 047h,06fh,06ch,064h,020h,042h,061h,072h,000h	; 5ad2  Gold Bar.

; ----------------------------------------------------------------------
; DATOS texto_98_en: Texto 0x98, en ingles
;   0x5adb..0x5ae6  (11 bytes)
DATA_texto_98_en:
	defb 053h,069h,06ch,076h,065h,072h,020h,042h,061h,072h,000h	; 5adb  Silver Bar.

; ----------------------------------------------------------------------
; DATOS texto_99_en: Texto 0x99, en ingles
;   0x5ae6..0x5af3  (13 bytes)
DATA_texto_99_en:
	defb 047h,06fh,06ch,064h,020h,043h,068h,061h,06ch,069h,063h,065h,000h	; 5ae6  Gold Chalice.

; ----------------------------------------------------------------------
; DATOS texto_9A_en: Texto 0x9A, en ingles
;   0x5af3..0x5b02  (15 bytes)
DATA_texto_9A_en:
	defb 053h,069h,06ch,076h,065h,072h,020h,043h,068h,061h,06ch,069h,063h,065h,000h	; 5af3  Silver Chalice.

; ----------------------------------------------------------------------
; DATOS texto_9B_en: Texto 0x9B, en ingles
;   0x5b02..0x5b08  (6 bytes)
DATA_texto_9B_en:
	defb 043h,06fh,069h,06eh,073h,000h	; 5b02

; ----------------------------------------------------------------------
; DATOS texto_9C_en: Texto 0x9C, en ingles
;   0x5b08..0x5b16  (14 bytes)
DATA_texto_9C_en:
	defb 048h,075h,06eh,074h,069h,06eh,067h,020h,04bh,06eh,069h,066h,065h,000h	; 5b08  Hunting Knife.

; ----------------------------------------------------------------------
; DATOS texto_9D_en: Texto 0x9D, en ingles
;   0x5b16..0x5b1d  (7 bytes)
DATA_texto_9D_en:
	defb 053h,063h,072h,06fh,06ch,06ch,000h	; 5b16

; ----------------------------------------------------------------------
; DATOS texto_9E_en: Texto 0x9E, en ingles
;   0x5b1d..0x5b2a  (13 bytes)
DATA_texto_9E_en:
	defb 047h,072h,065h,065h,06eh,020h,050h,06fh,074h,069h,06fh,06eh,000h	; 5b1d  Green Potion.

; ----------------------------------------------------------------------
; DATOS texto_9F_en: Texto 0x9F, en ingles
;   0x5b2a..0x5b37  (13 bytes)
DATA_texto_9F_en:
	defb 042h,072h,06fh,077h,06eh,020h,050h,06fh,074h,069h,06fh,06eh,000h	; 5b2a  Brown Potion.

; ----------------------------------------------------------------------
; DATOS texto_A0_en: Texto 0xA0, en ingles
;   0x5b37..0x5b42  (11 bytes)
DATA_texto_A0_en:
	defb 052h,065h,064h,020h,050h,06fh,074h,069h,06fh,06eh,000h	; 5b37  Red Potion.

; ----------------------------------------------------------------------
; DATOS texto_A1_en: Texto 0xA1, en ingles
;   0x5b42..0x5b4e  (12 bytes)
DATA_texto_A1_en:
	defb 042h,06ch,075h,065h,020h,050h,06fh,074h,069h,06fh,06eh,000h	; 5b42  Blue Potion.

; ----------------------------------------------------------------------
; DATOS texto_A2_en: Texto 0xA2, en ingles
;   0x5b4e..0x5b5c  (14 bytes)
DATA_texto_A2_en:
	defb 059h,065h,06ch,06ch,06fh,077h,020h,050h,06fh,074h,069h,06fh,06eh,000h	; 5b4e  Yellow Potion.

; ----------------------------------------------------------------------
; DATOS texto_A3_en: Texto 0xA3, en ingles
;   0x5b5c..0x5b61  (5 bytes)
DATA_texto_A3_en:
	defb 052h,069h,06eh,067h,000h	; 5b5c

; ----------------------------------------------------------------------
; DATOS texto_A4_en: Texto 0xA4, en ingles
;   0x5b61..0x5b6a  (9 bytes)
DATA_texto_A4_en:
	defb 047h,065h,06dh,020h,052h,069h,06eh,067h,000h	; 5b61  Gem Ring.

; ----------------------------------------------------------------------
; DATOS texto_A5_en: Texto 0xA5, en ingles
;   0x5b6a..0x5b6f  (5 bytes)
DATA_texto_A5_en:
	defb 057h,061h,06eh,064h,000h	; 5b6a

; ----------------------------------------------------------------------
; DATOS texto_A6_en: Texto 0xA6, en ingles
;   0x5b6f..0x5b81  (18 bytes)
DATA_texto_A6_en:
	defb 044h,069h,073h,06bh,073h,020h,06fh,066h,020h,04dh,069h,073h,068h,061h,06bh,061h	; 5b6f  Disks of Mishaka
	defb 06ch,000h	; 5b7f

; ----------------------------------------------------------------------
; DATOS texto_A7_en: Texto 0xA7, en ingles
;   0x5b81..0x5b94  (19 bytes)
DATA_texto_A7_en:
	defb 042h,06ch,075h,065h,020h,043h,072h,079h,073h,074h,061h,06ch,020h,053h,074h,061h	; 5b81  Blue Crystal Sta
	defb 066h,066h,000h	; 5b91

; ----------------------------------------------------------------------
; DATOS texto_A8_en: Texto 0xA8, en ingles
;   0x5b94..0x5b9a  (6 bytes)
DATA_texto_A8_en:
	defb 053h,070h,065h,061h,072h,000h	; 5b94

; ----------------------------------------------------------------------
; DATOS texto_0A_en: Texto 0x0A, en ingles
;   0x5b9a..0x5b9e  (4 bytes)
DATA_texto_0A_en:
	defb 042h,06fh,077h,000h	; 5b9a

; ----------------------------------------------------------------------
; DATOS texto_0B_en: Texto 0x0B, en ingles
;   0x5b9e..0x5bae  (16 bytes)
DATA_texto_0B_en:
	defb 04eh,06fh,020h,072h,061h,06eh,067h,065h,020h,057h,065h,061h,070h,06fh,06eh,000h	; 5b9e  No range Weapon.

; ----------------------------------------------------------------------
; DATOS texto_0C_en: Texto 0x0C, en ingles
;   0x5bae..0x5bb0  (2 bytes)
DATA_texto_0C_en:
	defb 009h,010h	; 5bae

; ----------------------------------------------------------------------
; DATOS texto_0D_en: Texto 0x0D, en ingles
;   0x5bb0..0x5bb9  (9 bytes)
DATA_texto_0D_en:
	defb 047h,06fh,06ch,064h,06dh,06fh,06fh,06eh,000h	; 5bb0  Goldmoon.

; ----------------------------------------------------------------------
; DATOS texto_0E_en: Texto 0x0E, en ingles
;   0x5bb9..0x5bbb  (2 bytes)
DATA_texto_0E_en:
	defb 004h,010h	; 5bb9

; ----------------------------------------------------------------------
; DATOS texto_0F_en: Texto 0x0F, en ingles
;   0x5bbb..0x5bcd  (18 bytes)
DATA_texto_0F_en:
	defb 053h,074h,075h,072h,06dh,020h,042h,072h,069h,067h,068h,074h,062h,06ch,061h,064h	; 5bbb  Sturm Brightblad
	defb 065h,000h	; 5bcb

; ----------------------------------------------------------------------
; DATOS texto_10_en: Texto 0x10, en ingles
;   0x5bcd..0x5bcf  (2 bytes)
DATA_texto_10_en:
	defb 009h,010h	; 5bcd

; ----------------------------------------------------------------------
; DATOS texto_11_en: Texto 0x11, en ingles
;   0x5bcf..0x5bde  (15 bytes)
DATA_texto_11_en:
	defb 043h,061h,072h,061h,06dh,06fh,06eh,020h,04dh,061h,06ah,065h,072h,065h,000h	; 5bcf  Caramon Majere.

; ----------------------------------------------------------------------
; DATOS texto_12_en: Texto 0x12, en ingles
;   0x5bde..0x5be0  (2 bytes)
DATA_texto_12_en:
	defb 008h,010h	; 5bde

; ----------------------------------------------------------------------
; DATOS texto_13_en: Texto 0x13, en ingles
;   0x5be0..0x5bf0  (16 bytes)
DATA_texto_13_en:
	defb 052h,061h,069h,073h,074h,06ch,069h,06eh,020h,04dh,061h,06ah,065h,072h,065h,000h	; 5be0  Raistlin Majere.

; ----------------------------------------------------------------------
; DATOS texto_14_en: Texto 0x14, en ingles
;   0x5bf0..0x5bf2  (2 bytes)
DATA_texto_14_en:
	defb 00ah,010h	; 5bf0

; ----------------------------------------------------------------------
; DATOS texto_15_en: Texto 0x15, en ingles
;   0x5bf2..0x5bf8  (6 bytes)
DATA_texto_15_en:
	defb 054h,061h,06eh,069h,073h,000h	; 5bf2

; ----------------------------------------------------------------------
; DATOS texto_16_en: Texto 0x16, en ingles
;   0x5bf8..0x5bfa  (2 bytes)
DATA_texto_16_en:
	defb 003h,010h	; 5bf8

; ----------------------------------------------------------------------
; DATOS texto_17_en: Texto 0x17, en ingles
;   0x5bfa..0x5c0e  (20 bytes)
DATA_texto_17_en:
	defb 054h,061h,073h,073h,06ch,065h,068h,06fh,066h,066h,020h,042h,075h,072h,072h,066h	; 5bfa  Tasslehoff Burrf
	defb 06fh,06fh,074h,000h	; 5c0a

; ----------------------------------------------------------------------
; DATOS texto_18_en: Texto 0x18, en ingles
;   0x5c0e..0x5c10  (2 bytes)
DATA_texto_18_en:
	defb 008h,010h	; 5c0e

; ----------------------------------------------------------------------
; DATOS texto_19_en: Texto 0x19, en ingles
;   0x5c10..0x5c1a  (10 bytes)
DATA_texto_19_en:
	defb 052h,069h,076h,065h,072h,077h,069h,06eh,064h,000h	; 5c10  Riverwind.

; ----------------------------------------------------------------------
; DATOS texto_1A_en: Texto 0x1A, en ingles
;   0x5c1a..0x5c1c  (2 bytes)
DATA_texto_1A_en:
	defb 005h,010h	; 5c1a

; ----------------------------------------------------------------------
; DATOS texto_1B_en: Texto 0x1B, en ingles
;   0x5c1c..0x5c2c  (16 bytes)
DATA_texto_1B_en:
	defb 046h,06ch,069h,06eh,074h,020h,046h,069h,072h,065h,066h,06fh,072h,067h,065h,000h	; 5c1c  Flint Fireforge.

; ----------------------------------------------------------------------
; DATOS texto_1C_en: Texto 0x1C, en ingles
;   0x5c2c..0x5c40  (20 bytes)
DATA_texto_1C_en:
	defb 003h,010h,043h,068h,061h,072h,061h,063h,074h,065h,072h,020h,069h,073h,020h,044h	; 5c2c  ..Character is D
	defb 065h,061h,064h,000h	; 5c3c

; ----------------------------------------------------------------------
; DATOS texto_1D_en: Texto 0x1D, en ingles
;   0x5c40..0x5c78  (56 bytes)
DATA_texto_1D_en:
	defb 004h,02fh,04fh,06eh,06ch,079h,020h,064h,065h,061h,074h,068h,020h,077h,069h,06ch	; 5c40  ./Only death wil
	defb 06ch,020h,066h,06fh,072h,063h,065h,00dh,00dh,047h,06fh,06ch,064h,06dh,06fh,06fh	; 5c50  l force..Goldmoo
	defb 06eh,020h,074h,06fh,020h,067h,069h,076h,065h,020h,075h,070h,020h,074h,068h,065h	; 5c60  n to give up the
	defb 00dh,00dh,053h,074h,061h,066h,066h,000h	; 5c70  ..Staff.

; ----------------------------------------------------------------------
; DATOS texto_1E_en: Texto 0x1E, en ingles
;   0x5c78..0x5c95  (29 bytes)
DATA_texto_1E_en:
	defb 004h,038h,047h,06fh,06ch,064h,06dh,06fh,06fh,06eh,020h,06bh,065h,065h,070h,073h	; 5c78  .8Goldmoon keeps
	defb 020h,068h,065h,072h,00dh,00dh,077h,065h,061h,070h,06fh,06eh,000h	; 5c88   her..weapon.

; ----------------------------------------------------------------------
; DATOS texto_1F_en: Texto 0x1F, en ingles
;   0x5c95..0x5cbe  (41 bytes)
DATA_texto_1F_en:
	defb 005h,038h,052h,061h,069h,073h,074h,06ch,069h,06eh,020h,077h,069h,06ch,06ch,020h	; 5c95  .8Raistlin will
	defb 06eh,06fh,074h,00dh,00dh,070h,061h,072h,074h,020h,077h,069h,074h,068h,020h,074h	; 5ca5  not..part with t
	defb 068h,065h,020h,053h,074h,061h,066h,066h,000h	; 5cb5  he Staff.

; ----------------------------------------------------------------------
; DATOS texto_20_en: Texto 0x20, en ingles
;   0x5cbe..0x5ce2  (36 bytes)
DATA_texto_20_en:
	defb 005h,038h,053h,074h,075h,072h,06dh,020h,077h,069h,06ch,06ch,020h,06eh,06fh,074h	; 5cbe  .8Sturm will not
	defb 020h,067h,069h,076h,065h,00dh,00dh,075h,070h,020h,068h,069h,073h,020h,053h,077h	; 5cce   give..up his Sw
	defb 06fh,072h,064h,000h	; 5cde

; ----------------------------------------------------------------------
; DATOS texto_21_en: Texto 0x21, en ingles
;   0x5ce2..0x5d02  (32 bytes)
DATA_texto_21_en:
	defb 005h,038h,054h,061h,073h,073h,06ch,065h,068h,06fh,066h,020h,06bh,065h,065h,070h	; 5ce2  .8Tasslehof keep
	defb 073h,020h,068h,069h,073h,00dh,00dh,04ah,06fh,02dh,073h,074h,069h,063h,06bh,000h	; 5cf2  s his..Jo-stick.

; ----------------------------------------------------------------------
; DATOS texto_22_en: Texto 0x22, en ingles
;   0x5d02..0x5d1f  (29 bytes)
DATA_texto_22_en:
	defb 005h,038h,054h,061h,073h,073h,06ch,065h,068h,06fh,066h,020h,06bh,065h,065h,070h	; 5d02  .8Tasslehof keep
	defb 073h,020h,068h,069h,073h,00dh,00dh,053h,06ch,069h,06eh,067h,000h	; 5d12  s his..Sling.

; ----------------------------------------------------------------------
; DATOS texto_23_en: Texto 0x23, en ingles
;   0x5d1f..0x5d60  (65 bytes)
DATA_texto_23_en:
	defb 003h,02fh,054h,068h,065h,020h,053h,074h,061h,066h,066h,020h,066h,06ch,061h,072h	; 5d1f  ./The Staff flar
	defb 065h,073h,020h,061h,073h,020h,079h,06fh,075h,00dh,00dh,061h,074h,074h,065h,06dh	; 5d2f  es as you..attem
	defb 070h,074h,020h,074h,06fh,020h,067h,069h,076h,065h,020h,069h,074h,020h,074h,06fh	; 5d3f  pt to give it to
	defb 00dh,00dh,074h,068h,069h,073h,020h,063h,068h,061h,072h,061h,063h,074h,065h,072h	; 5d4f  ..this character
	defb 000h	; 5d5f

; ----------------------------------------------------------------------
; DATOS texto_24_en: Texto 0x24, en ingles
;   0x5d60..0x5d85  (37 bytes)
DATA_texto_24_en:
	defb 005h,038h,054h,068h,065h,072h,065h,020h,061h,072h,065h,020h,06eh,06fh,020h,069h	; 5d60  .8There are no i
	defb 074h,065h,06dh,073h,020h,074h,06fh,00dh,00dh,062h,065h,020h,064h,072h,06fh,070h	; 5d70  tems to..be drop
	defb 070h,065h,064h,02eh,000h	; 5d80

; ----------------------------------------------------------------------
; DATOS texto_25_en: Texto 0x25, en ingles
;   0x5d85..0x5da6  (33 bytes)
DATA_texto_25_en:
	defb 005h,038h,054h,068h,065h,072h,065h,020h,061h,072h,065h,020h,06eh,06fh,020h,069h	; 5d85  .8There are no i
	defb 074h,065h,06dh,073h,00dh,00dh,061h,076h,061h,069h,06ch,061h,062h,06ch,065h,02eh	; 5d95  tems..available.
	defb 000h	; 5da5

; ----------------------------------------------------------------------
; DATOS texto_26_en: Texto 0x26, en ingles
;   0x5da6..0x5dcd  (39 bytes)
DATA_texto_26_en:
	defb 005h,038h,054h,068h,065h,072h,065h,020h,069h,073h,020h,06eh,06fh,074h,068h,069h	; 5da6  .8There is nothi
	defb 06eh,067h,020h,074h,06fh,00dh,00dh,067h,069h,076h,065h,020h,074h,06fh,020h,061h	; 5db6  ng to..give to a
	defb 06eh,079h,06fh,06eh,065h,02eh,000h	; 5dc6

; ----------------------------------------------------------------------
; DATOS texto_29_en: Texto 0x29, en ingles
;   0x5dcd..0x5df4  (39 bytes)
DATA_texto_29_en:
	defb 004h,038h,050h,072h,065h,073h,073h,020h,053h,050h,041h,043h,045h,020h,074h,06fh	; 5dcd  .8Press SPACE to
	defb 020h,070h,072h,06fh,063h,065h,065h,064h,00dh,00dh,045h,053h,043h,020h,074h,06fh	; 5ddd   proceed..ESC to
	defb 020h,061h,062h,06fh,072h,074h,000h	; 5ded

; ----------------------------------------------------------------------
; DATOS texto_2A_en: Texto 0x2A, en ingles
;   0x5df4..0x5e2d  (57 bytes)
DATA_texto_2A_en:
	defb 004h,02fh,054h,068h,065h,020h,053h,074h,061h,066h,066h,020h,06fh,066h,020h,04dh	; 5df4  ./The Staff of M
	defb 061h,067h,069h,075h,073h,00dh,00dh,062h,075h,072h,06eh,073h,020h,079h,06fh,075h	; 5e04  agius..burns you
	defb 072h,020h,068h,061h,06eh,064h,073h,020h,061h,073h,00dh,00dh,079h,06fh,075h,020h	; 5e14  r hands as..you
	defb 074h,06fh,075h,063h,068h,020h,069h,074h,000h	; 5e24  touch it.

; ----------------------------------------------------------------------
; DATOS texto_2B_en: Texto 0x2B, en ingles
;   0x5e2d..0x5e62  (53 bytes)
DATA_texto_2B_en:
	defb 004h,02fh,041h,020h,062h,072h,069h,065h,066h,020h,062h,06ch,075h,065h,020h,066h	; 5e2d  ./A brief blue f
	defb 06ch,061h,072h,065h,00dh,00dh,066h,072h,06fh,06dh,020h,074h,068h,065h,020h,053h	; 5e3d  lare..from the S
	defb 074h,061h,066h,066h,020h,062h,075h,072h,06eh,073h,00dh,00dh,079h,06fh,075h,072h	; 5e4d  taff burns..your
	defb 020h,061h,072h,06dh,000h	; 5e5d

; ----------------------------------------------------------------------
; DATOS texto_2C_en: Texto 0x2C, en ingles
;   0x5e62..0x5e8e  (44 bytes)
DATA_texto_2C_en:
	defb 004h,038h,054h,068h,065h,020h,064h,065h,061h,064h,020h,070h,065h,072h,073h,06fh	; 5e62  .8The dead perso
	defb 06eh,020h,077h,069h,06ch,06ch,00dh,00dh,06eh,06fh,074h,020h,061h,063h,063h,065h	; 5e72  n will..not acce
	defb 070h,074h,020h,074h,068h,065h,020h,069h,074h,065h,06dh,000h	; 5e82  pt the item.

; ----------------------------------------------------------------------
; DATOS texto_2D_en: Texto 0x2D, en ingles
;   0x5e8e..0x5ea9  (27 bytes)
DATA_texto_2D_en:
	defb 003h,041h,043h,061h,06eh,06eh,06fh,074h,020h,063h,061h,072h,072h,079h,02ch,020h	; 5e8e  .ACannot carry,
	defb 06fh,076h,065h,072h,06ch,06fh,061h,064h,065h,064h,000h	; 5e9e  overloaded.

; ----------------------------------------------------------------------
; DATOS texto_2F_en: Texto 0x2F, en ingles
;   0x5ea9..0x5ed9  (48 bytes)
DATA_texto_2F_en:
	defb 004h,038h,052h,061h,069h,073h,074h,06ch,069h,06eh,020h,069h,073h,020h,06eh,06fh	; 5ea9  .8Raistlin is no
	defb 074h,020h,06fh,06eh,065h,020h,06fh,066h,00dh,00dh,074h,068h,065h,020h,066h,069h	; 5eb9  t one of..the fi
	defb 072h,073h,074h,020h,066h,06fh,075h,072h,020h,068h,065h,072h,06fh,065h,073h,000h	; 5ec9  rst four heroes.

; ----------------------------------------------------------------------
; DATOS texto_30_en: Texto 0x30, en ingles
;   0x5ed9..0x5f0b  (50 bytes)
DATA_texto_30_en:
	defb 004h,038h,04eh,06fh,06eh,065h,020h,06fh,066h,020h,068h,065h,072h,06fh,065h,073h	; 5ed9  .8None of heroes
	defb 020h,031h,02dh,034h,020h,068h,061h,076h,065h,00dh,00dh,074h,068h,065h,020h,042h	; 5ee9   1-4 have..the B
	defb 06ch,075h,065h,020h,043h,072h,079h,073h,074h,061h,06ch,020h,053h,074h,061h,066h	; 5ef9  lue Crystal Staf
	defb 066h,000h	; 5f09

; ----------------------------------------------------------------------
; DATOS texto_31_en: Texto 0x31, en ingles
;   0x5f0b..0x5f3b  (48 bytes)
DATA_texto_31_en:
	defb 004h,038h,052h,061h,069h,073h,074h,06ch,069h,06eh,020h,06dh,075h,073h,074h,020h	; 5f0b  .8Raistlin must
	defb 062h,065h,020h,070h,061h,072h,074h,079h,00dh,00dh,06ch,065h,061h,064h,065h,072h	; 5f1b  be party..leader
	defb 020h,066h,06fh,072h,020h,074h,068h,069h,073h,020h,053h,070h,065h,06ch,06ch,000h	; 5f2b   for this Spell.

; ----------------------------------------------------------------------
; DATOS texto_32_en: Texto 0x32, en ingles
;   0x5f3b..0x5f74  (57 bytes)
DATA_texto_32_en:
	defb 003h,02fh,054h,068h,065h,020h,053h,074h,061h,066h,066h,020h,06fh,066h,020h,04dh	; 5f3b  ./The Staff of M
	defb 061h,067h,069h,075h,073h,020h,068h,061h,073h,00dh,00dh,06eh,06fh,020h,070h,06fh	; 5f4b  agius has..no po
	defb 077h,065h,072h,020h,061h,074h,020h,074h,068h,065h,020h,070h,072h,065h,073h,065h	; 5f5b  wer at the prese
	defb 06eh,074h,00dh,00dh,074h,069h,06dh,065h,000h	; 5f6b  nt..time.

; ----------------------------------------------------------------------
; DATOS texto_33_en: Texto 0x33, en ingles
;   0x5f74..0x5fb0  (60 bytes)
DATA_texto_33_en:
	defb 003h,02fh,054h,068h,065h,020h,042h,06ch,075h,065h,020h,043h,072h,079h,073h,074h	; 5f74  ./The Blue Cryst
	defb 061h,06ch,020h,053h,074h,061h,066h,066h,00dh,00dh,068h,061h,073h,020h,06eh,06fh	; 5f84  al Staff..has no
	defb 020h,070h,06fh,077h,065h,072h,020h,061h,074h,020h,074h,068h,065h,00dh,00dh,070h	; 5f94   power at the..p
	defb 072h,065h,073h,065h,06eh,074h,020h,074h,069h,06dh,065h,000h	; 5fa4  resent time.

; ----------------------------------------------------------------------
; DATOS texto_34_en: Texto 0x34, en ingles
;   0x5fb0..0x5fd9  (41 bytes)
DATA_texto_34_en:
	defb 005h,038h,054h,061h,073h,073h,06ch,065h,068h,06fh,066h,066h,020h,06ch,06fh,063h	; 5fb0  .8Tasslehoff loc
	defb 061h,074h,065h,073h,00dh,00dh,061h,06eh,064h,020h,072h,065h,06dh,06fh,076h,065h	; 5fc0  ates..and remove
	defb 073h,020h,061h,020h,074h,072h,061h,070h,000h	; 5fd0  s a trap.

; ----------------------------------------------------------------------
; DATOS texto_35_en: Texto 0x35, en ingles
;   0x5fd9..0x6000  (39 bytes)
DATA_texto_35_en:
	defb 003h,038h,052h,069h,076h,065h,072h,077h,069h,06eh,064h,020h,06dh,06fh,076h,065h	; 5fd9  .8Riverwind move
	defb 073h,020h,074h,06fh,020h,074h,068h,065h,00dh,00dh,066h,072h,06fh,06eh,074h,020h	; 5fe9  s to the..front
	defb 074h,06fh,020h,070h,072h,06fh,074h	; 5ff9
