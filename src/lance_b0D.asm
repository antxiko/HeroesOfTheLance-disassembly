; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x0D
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS pieza_75_2: Pieza de decorado 0x75: 48 x 64 puntos, dos bits por punto
;   (sigue)
;   0xa000..0xa252  (594 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x0D: piezas de decorado =====
; ----------------------------------------------------------------------
DATA_pieza_75_2:
	defb 000h,000h,000h,098h,0a2h,009h,022h,0cah,024h,040h,000h,000h,000h,000h,000h,058h	; a000  ......".$@.....X
	defb 0b2h,088h,05ah,0c9h,02ch,080h,000h,000h,000h,000h,000h,098h,0b2h,04ah,05ah,0c2h	; a010  ..Z.,........JZ.
	defb 02ch,080h,000h,000h,000h,000h,000h,088h,0b2h,009h,059h,089h,008h,000h,000h,000h	; a020  ,.........Y.....
	defb 000h,000h,000h,008h,062h,04ah,048h,082h,024h,040h,000h,000h,000h,000h,000h,048h	; a030  ....bJH.$@.....H
	defb 082h,009h,05ah,0c9h,02ch,040h,000h,000h,000h,000h,000h,058h,0b2h,049h,05ah,0c2h	; a040  ..Z.,@.....X.IZ.
	defb 02ch,080h,000h,000h,000h,000h,000h,098h,0b2h,009h,022h,0c9h,028h,040h,000h,000h	; a050  ,.........".(@..
	defb 000h,000h,000h,058h,0b2h,048h,062h,0c2h,028h,080h,000h,000h,000h,000h,000h,098h	; a060  ...X.Hb.(.......
	defb 0b2h,009h,021h,0c9h,028h,040h,000h,000h,000h,000h,000h,058h,072h,049h,022h,0c2h	; a070  ..!.(@.....XrI".
	defb 008h,000h,000h,000h,000h,000h,000h,008h,0b2h,009h,062h,0c9h,008h,000h,000h,000h	; a080  ..........b.....
	defb 000h,000h,000h,008h,0b2h,04ah,062h,0c2h,024h,000h,000h,000h,000h,000h,000h,008h	; a090  .....Jb.$.......
	defb 0b2h,009h,022h,0c9h,02ch,080h,000h,000h,000h,000h,000h,098h,0b2h,049h,022h,0c2h	; a0a0  ..".,........I".
	defb 02ch,080h,000h,000h,000h,000h,000h,098h,0b2h,008h,05ah,089h,02ch,040h,000h,000h	; a0b0  ,.........Z.,@..
	defb 000h,000h,000h,058h,0a2h,049h,089h,0c2h,024h,080h,000h,000h,000h,000h,000h,098h	; a0c0  ...X.I..$.......
	defb 072h,00bh,05ah,089h,02ch,080h,000h,000h,000h,000h,000h,098h,0a2h,049h,062h,089h	; a0d0  r.Z.,........Ib.
	defb 02ch,080h,000h,000h,000h,000h,000h,098h,072h,009h,05ah,082h,028h,080h,000h,000h	; a0e0  ,.......r.Z.(...
	defb 000h,000h,000h,098h,0a2h,049h,05ah,0c9h,028h,000h,000h,000h,000h,000h,000h,008h	; a0f0  .....IZ.(.......
	defb 0b2h,049h,022h,082h,02ch,080h,000h,000h,000h,000h,000h,098h,0b2h,009h,062h,0cah	; a100  .I".,.........b.
	defb 028h,080h,000h,000h,000h,000h,000h,098h,032h,008h,062h,0c9h,024h,000h,000h,000h	; a110  (.......2.b.$...
	defb 000h,000h,000h,008h,022h,04ah,062h,0c2h,008h,000h,000h,000h,000h,000h,000h,008h	; a120  ...."Jb.........
	defb 032h,009h,061h,089h,008h,000h,000h,000h,000h,000h,000h,028h,002h,04ah,060h,082h	; a130  2.a........(.J`.
	defb 024h,040h,000h,000h,000h,000h,000h,068h,082h,009h,062h,0c9h,02ch,080h,000h,000h	; a140  $@.....h..b.,...
	defb 000h,000h,000h,088h,0b2h,049h,022h,0c2h,02ch,080h,000h,000h,000h,000h,000h,088h	; a150  .....I".,.......
	defb 0a2h,009h,05ah,0c1h,028h,080h,000h,000h,000h,000h,000h,0a8h,0b0h,049h,0aah,080h	; a160  ..Z.(........I..
	defb 008h,000h,000h,000h,000h,000h,000h,008h,0a0h,00bh,06ah,0c2h,02ah,000h,000h,000h	; a170  ..........j.*...
	defb 000h,000h,000h,068h,0b2h,009h,011h,09ah,0aah,09ah,0eah,0a6h,066h,0ebh,0aah,0aeh	; a180  ...h........f...
	defb 0aah,0e5h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0adh,06ah,0aah	; a190  ..............j.
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,000h,000h,000h,000h,000h,000h	; a1a0  ................
	defb 000h,000h,000h,000h,000h,000h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a1b0  ......P.........
	defb 000h,000h,064h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0aeh,069h	; a1c0  ..d............i
	defb 090h,0b5h,050h,099h,003h,066h,052h,066h,042h,09eh,0b6h,055h,052h,0d5h,055h,095h	; a1d0  ..P..fRfB..UR.U.
	defb 051h,095h,045h,095h,045h,095h,095h,096h,052h,055h,015h,055h,059h,065h,059h,065h	; a1e0  Q.E.E...RU.UYeYe
	defb 049h,0a5h,055h,055h,055h,055h,055h,055h,045h,055h,055h,095h,055h,095h,000h,000h	; a1f0  I.UUUUUUEUU.U...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,015h,065h,015h,054h,065h,054h	; a200  ...........e.TeT
	defb 055h,051h,055h,055h,055h,055h,055h,095h,059h,095h,059h,095h,065h,096h,066h,055h	; a210  UQUUUUU.Y.Y.e.fU
	defb 096h,055h,065h,065h,06dh,065h,0a5h,095h,099h,056h,0d6h,055h,0a7h,099h,011h,095h	; a220  .Ueeme...V.U....
	defb 0b6h,055h,096h,056h,056h,05bh,059h,011h,065h,055h,016h,055h,059h,065h,055h,051h	; a230  .U.VV[Y.eU.UYeUQ
	defb 099h,056h,066h,052h,069h,059h,044h,054h,055h,051h,065h,055h,055h,055h,055h,055h	; a240  .VfRiYDTUQeUUUUU
	defb 065h,054h	; a250

; ----------------------------------------------------------------------
; DATOS pieza_76: Pieza de decorado 0x76: 48 x 23 puntos, dos bits por punto
;   0xa252..0xa366  (276 bytes)
DATA_pieza_76:
	defb 000h,000h,000h,000h,000h,000h,015h,000h,000h,000h,000h,000h	; a252  ............
	defb 000h,000h,000h,050h,000h,000h,06ah,040h,000h,000h,000h,000h	; a25e  ...P..j@....
	defb 000h,000h,001h,058h,000h,006h,0b7h,065h,080h,000h,000h,000h	; a26a  ...X...e....
	defb 000h,001h,09ah,0b4h,000h,016h,0e9h,0e9h,050h,000h,000h,000h	; a276  ........P...
	defb 000h,000h,07fh,0b5h,040h,01bh,09eh,067h,095h,000h,000h,000h	; a282  ....@..g....
	defb 000h,001h,079h,075h,080h,01dh,0b9h,0e6h,0e5h,000h,000h,000h	; a28e  ..yu........
	defb 000h,003h,055h,066h,050h,019h,069h,0e5h,0aeh,014h,000h,000h	; a29a  ..UfP.i.....
	defb 000h,005h,05dh,0a6h,050h,005h,05dh,0b5h,06dh,055h,000h,000h	; a2a6  ..].P.].mU..
	defb 000h,006h,05dh,0b5h,050h,015h,0b9h,097h,0adh,055h,001h,040h	; a2b2  ..].P....U.@
	defb 000h,027h,075h,055h,054h,056h,099h,09bh,095h,055h,015h,090h	; a2be  .'uUTV...U..
	defb 000h,0aeh,0a5h,0a5h,05ah,055h,079h,097h,059h,006h,06bh,0d0h	; a2ca  ....ZUy.Y.k.
	defb 000h,0b7h,0b5h,095h,0ebh,0a5h,06eh,069h,059h,001h,0feh,0d5h	; a2d6  ......niY...
	defb 000h,095h,05eh,05ah,0feh,0a5h,056h,055h,0a5h,046h,0e7h,0d6h	; a2e2  ..^Z..VU.F..
	defb 001h,06ah,09ah,06bh,0beh,0d9h,055h,055h,055h,00dh,056h,059h	; a2ee  .j.k..UUU.VY
	defb 000h,05bh,096h,06eh,0eeh,0a9h,041h,055h,051h,045h,096h,099h	; a2fa  .[.n..AUQE..
	defb 001h,06bh,099h,05ah,07ah,0adh,090h,005h,051h,05ah,0ebh,055h	; a306  .k.Zz...QZ.U
	defb 015h,05eh,059h,09ah,0edh,099h,055h,059h,055h,09dh,0e5h,055h	; a312  .^Y...UYU..U
	defb 0a9h,095h,059h,0a7h,0aah,065h,095h,069h,051h,0bah,056h,095h	; a31e  ..Y..e.iQ.V.
	defb 06dh,069h,094h,059h,0b9h,095h,055h,019h,056h,0deh,0d6h,059h	; a32a  mi.Y..U.V..Y
	defb 06eh,05ah,058h,056h,05bh,059h,051h,055h,046h,06ah,0f9h,079h	; a336  nZXV[YQUFj.y
	defb 07ah,059h,051h,055h,099h,059h,055h,0d2h,015h,06dh,0e9h,0a5h	; a342  zYQU.YU..m..
	defb 055h,065h,051h,069h,055h,065h,06dh,0a9h,091h,069h,0b9h,055h	; a34e  UeQiUem..i.U
	defb 076h,079h,0ddh,0a9h,06ah,0ddh,095h,0d9h,0d5h,075h,0d4h,05fh	; a35a  vy..j....u._

; ----------------------------------------------------------------------
; DATOS pieza_77: Pieza de decorado 0x77: 48 x 64 puntos, dos bits por punto
;   0xa366..0xa666  (768 bytes)
DATA_pieza_77:
	defb 015h,015h,055h,055h,095h,055h,041h,050h,055h,055h,055h,015h	; a366  ..UU.UAPUUU.
	defb 05fh,0aeh,0eeh,09bh,0abh,0bbh,0b5h,0afh,0eah,0a6h,0e9h,084h	; a372  _...........
	defb 0bah,066h,0a6h,09bh,0aah,069h,065h,0bah,0aah,067h,066h,0a5h	; a37e  .f...ie..gf.
	defb 011h,09ah,0aah,09ah,0e4h,055h,056h,0ebh,0aah,0aeh,0aah,0e5h	; a38a  .....UV.....
	defb 07fh,0ffh,0ffh,0ffh,04fh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0adh	; a396  ....O.......
	defb 06ah,0aah,0aah,094h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a3a2  j...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3ae  ............
	defb 050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3ba  P...........
	defb 001h,0adh,055h,055h,055h,06dh,0a5h,055h,055h,055h,0edh,000h	; a3c6  ..UUUm.UUU..
	defb 045h,0adh,090h,000h,000h,06dh,0b4h,000h,000h,019h,0edh,015h	; a3d2  E....m......
	defb 059h,055h,080h,000h,000h,055h,054h,000h,000h,009h,055h,019h	; a3de  YU...UT...U.
	defb 055h,055h,090h,000h,000h,055h,054h,000h,000h,019h,055h,015h	; a3ea  UU...UT...U.
	defb 065h,065h,080h,000h,000h,069h,0b4h,000h,000h,009h,065h,005h	; a3f6  ee...i....e.
	defb 055h,0aeh,0a0h,000h,000h,06eh,0b4h,000h,000h,02ah,0eeh,015h	; a402  U....n...*..
	defb 015h,0adh,090h,000h,000h,06dh,0b4h,000h,000h,019h,0edh,005h	; a40e  .....m......
	defb 001h,0adh,080h,000h,000h,01dh,0b4h,000h,000h,009h,0edh,000h	; a41a  ............
	defb 055h,0adh,090h,000h,000h,045h,0b4h,000h,000h,019h,0edh,026h	; a426  U....E.....&
	defb 055h,0adh,080h,000h,000h,065h,0b4h,000h,000h,009h,0edh,059h	; a432  U....e.....Y
	defb 055h,0aeh,090h,000h,000h,066h,0b4h,000h,000h,01ah,0e9h,0b6h	; a43e  U....f......
	defb 055h,0adh,080h,000h,000h,068h,0b4h,000h,000h,009h,0edh,0d5h	; a44a  U....h......
	defb 055h,0adh,090h,000h,000h,06bh,074h,000h,000h,019h,0edh,015h	; a456  U....kt.....
	defb 055h,0adh,080h,000h,000h,06bh,0b4h,000h,000h,009h,0edh,005h	; a462  U....k......
	defb 001h,0adh,090h,000h,000h,06bh,034h,000h,000h,019h,0edh,000h	; a46e  .....k4.....
	defb 046h,06dh,080h,000h,000h,06bh,094h,000h,000h,009h,0edh,055h	; a47a  Fm...k.....U
	defb 019h,0a9h,090h,000h,000h,069h,094h,000h,000h,019h,0a9h,099h	; a486  .....i......
	defb 015h,0adh,080h,000h,000h,06dh,0a8h,000h,000h,009h,0edh,065h	; a492  .....m.....e
	defb 065h,0bdh,090h,000h,000h,06dh,0ach,000h,000h,019h,0fdh,056h	; a49e  e....m.....V
	defb 055h,0adh,080h,000h,000h,06dh,0ach,000h,000h,009h,0edh,065h	; a4aa  U....m.....e
	defb 005h,0adh,090h,000h,000h,06dh,0b4h,000h,000h,019h,0edh,015h	; a4b6  .....m......
	defb 001h,09dh,080h,000h,000h,05dh,0b4h,000h,000h,009h,0ddh,000h	; a4c2  .....]......
	defb 055h,0adh,090h,000h,000h,06dh,0b4h,000h,000h,019h,0edh,065h	; a4ce  U....m.....e
	defb 095h,0adh,090h,000h,000h,06dh,0b8h,000h,000h,019h,0edh,09bh	; a4da  .....m......
	defb 065h,0adh,080h,000h,000h,06dh,0b4h,000h,000h,009h,0edh,09dh	; a4e6  e....m......
	defb 055h,0adh,090h,000h,000h,06dh,0b4h,000h,000h,019h,0e6h,0e5h	; a4f2  U....m......
	defb 055h,0adh,080h,000h,000h,06dh,0b4h,000h,000h,009h,0edh,099h	; a4fe  U....m......
	defb 055h,0adh,0a0h,000h,000h,06dh,0b4h,000h,000h,029h,0edh,015h	; a50a  U....m...)..
	defb 001h,0adh,090h,000h,000h,06dh,0b8h,000h,000h,019h,0edh,000h	; a516  .....m......
	defb 056h,06dh,080h,000h,000h,06dh,0a4h,000h,000h,009h,0edh,055h	; a522  Vm...m.....U
	defb 059h,0a9h,090h,000h,000h,069h,0a4h,000h,000h,019h,0a9h,099h	; a52e  Y....i......
	defb 055h,0adh,080h,000h,000h,06dh,0b4h,000h,000h,009h,0edh,065h	; a53a  U....m.....e
	defb 065h,0adh,090h,000h,000h,06dh,0b4h,000h,000h,019h,0edh,056h	; a546  e....m.....V
	defb 055h,0a9h,080h,000h,000h,069h,0a4h,000h,000h,009h,0a9h,065h	; a552  U....i.....e
	defb 055h,0adh,010h,000h,000h,06dh,0b4h,000h,000h,011h,0edh,015h	; a55e  U....m......
	defb 001h,0adh,090h,000h,000h,06dh,0b4h,000h,000h,019h,0edh,000h	; a56a  .....m......
	defb 055h,0adh,080h,000h,000h,06dh,0b4h,000h,000h,009h,0edh,065h	; a576  U....m.....e
	defb 0a5h,0adh,010h,000h,000h,06dh,0b4h,000h,000h,011h,0edh,0a7h	; a582  .....m......
	defb 044h,066h,0aah,0a6h,0fah,0a5h,099h,0bbh,0aah,0abh,0aah,0b9h	; a58e  Df..........
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0afh	; a59a  ............
	defb 06ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a5a6  j...........
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5b2  @...........
	defb 014h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a5be  ............
	defb 05ah,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h	; a5ca  Z@..........
	defb 066h,056h,064h,099h,050h,099h,057h,069h,042h,065h,046h,059h	; a5d6  fVd.P.WiBeFY
	defb 0aeh,069h,0adh,0b5h,096h,0b5h,055h,099h,05ah,066h,056h,09eh	; a5e2  .i....U.ZfV.
	defb 0b6h,059h,0b5h,0d9h,052h,0d5h,051h,095h,05bh,065h,045h,095h	; a5ee  .Y..R.Q.[eE.
	defb 095h,095h,095h,096h,052h,055h,000h,055h,059h,065h,049h,0a5h	; a5fa  ....RU.UYeI.
	defb 055h,055h,054h,055h,051h,055h,040h,055h,045h,055h,055h,095h	; a606  UUTUQU@UEUU.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; a612  ............
	defb 015h,065h,05ah,065h,059h,095h,099h,051h,066h,055h,055h,055h	; a61e  .eZeY..QfUUU
	defb 055h,096h,066h,055h,066h,055h,0dah,055h,099h,055h,096h,055h	; a62a  U.fUfU.U.U.U
	defb 065h,065h,06dh,065h,0adh,055h,066h,056h,099h,095h,0a7h,099h	; a636  eeme.UfV....
	defb 011h,095h,076h,054h,0b5h,054h,065h,056h,0d9h,051h,065h,055h	; a642  ..vT.TeV.QeU
	defb 016h,054h,065h,094h,095h,044h,055h,056h,059h,052h,069h,059h	; a64e  .Te..DUVYRiY
	defb 044h,051h,015h,055h,055h,055h,055h,051h,055h,055h,065h,054h	; a65a  DQ.UUUUQUUeT

; ----------------------------------------------------------------------
; DATOS pieza_78: Pieza de decorado 0x78: 48 x 9 puntos, dos bits por punto
;   0xa666..0xa6d2  (108 bytes)
DATA_pieza_78:
	defb 0fah,0e6h,0a4h,000h,000h,000h,000h,000h,000h,06ah,0afh,0ffh	; a666  .........j..
	defb 08bh,0b9h,0a9h,000h,000h,000h,000h,000h,000h,069h,06eh,0e2h	; a672  .........in.
	defb 08bh,0b8h,069h,000h,000h,000h,000h,000h,001h,095h,0bbh,0a4h	; a67e  ..i.........
	defb 046h,0ech,09ah,090h,000h,000h,000h,000h,01ah,056h,0ech,091h	; a68a  F........V..
	defb 04ah,03bh,025h,064h,000h,000h,000h,000h,059h,05bh,0b8h,084h	; a696  J.%d....Y[..
	defb 011h,09eh,0c9h,055h,050h,000h,000h,005h,055h,0bah,0d8h,055h	; a6a2  ...UP...U..U
	defb 046h,017h,0bch,095h,055h,055h,055h,055h,058h,0feh,068h,041h	; a6ae  F...UUUUX.hA
	defb 011h,066h,0efh,0f2h,0aah,0aah,0aah,0aah,08fh,0e9h,099h,054h	; a6ba  .f.........T
	defb 040h,045h,05ah,0a3h,0feh,0fbh,0bah,0ffh,0eah,095h,061h,010h	; a6c6  @EZ.......a.

; ----------------------------------------------------------------------
; DATOS pieza_79: Pieza de decorado 0x79: 48 x 9 puntos, dos bits por punto
;   0xa6d2..0xa73e  (108 bytes)
DATA_pieza_79:
	defb 0c0h,0c5h,095h,05ah,0afh,0ffh,0ffh,0a8h,001h,056h,069h,020h	; a6d2  ...Z.....Vi
	defb 08bh,0b1h,065h,054h,02ah,0aah,0aah,0a5h,095h,069h,0a4h,088h	; a6de  ..eT*....i..
	defb 08bh,022h,05ah,056h,055h,099h,095h,017h,055h,095h,092h,024h	; a6ea  ."ZVU...U..$
	defb 046h,0b8h,025h,05fh,055h,055h,055h,069h,0d2h,05ah,042h,02dh	; a6f6  F.%_UUUi.ZB-
	defb 04bh,0b2h,009h,0b9h,065h,055h,055h,055h,0b9h,065h,063h,0b0h	; a702  K...eUUU.ec.
	defb 011h,0efh,025h,0e9h,056h,059h,096h,069h,06eh,055h,08eh,0d9h	; a70e  ..%.VY.inU..
	defb 045h,09eh,0c2h,055h,0a9h,055h,055h,055h,05ah,058h,0feh,061h	; a71a  E..U.UUUZX.a
	defb 011h,09bh,0bfh,00ah,0aah,0aah,0aah,0aah,08eh,00fh,0a6h,058h	; a726  ...........X
	defb 040h,055h,06ah,08ch,0ceh,0ffh,0b8h,0cch,0ebh,0eah,095h,080h	; a732  @Uj.........

; ----------------------------------------------------------------------
; DATOS pieza_7A: Pieza de decorado 0x7A: 24 x 88 puntos, dos bits por punto
;   0xa73e..0xa94e  (528 bytes)
DATA_pieza_7A:
	defb 000h,000h,000h,000h,0bah,080h	; a73e
	defb 000h,000h,000h,000h,0ebh,080h	; a744
	defb 000h,000h,000h,064h,09dh,080h	; a74a
	defb 000h,000h,000h,07eh,09dh,080h	; a750
	defb 000h,000h,001h,0c2h,07dh,080h	; a756
	defb 000h,000h,006h,0ceh,086h,080h	; a75c
	defb 000h,000h,00ah,033h,095h,000h	; a762
	defb 000h,000h,00ah,033h,095h,000h	; a768
	defb 000h,000h,01ah,002h,05dh,000h	; a76e
	defb 000h,000h,039h,0abh,055h,000h	; a774
	defb 000h,080h,029h,082h,055h,040h	; a77a
	defb 000h,080h,029h,082h,055h,040h	; a780
	defb 001h,0c0h,01dh,0afh,055h,040h	; a786
	defb 001h,0c0h,039h,0e7h,066h,040h	; a78c
	defb 000h,0b0h,095h,0e9h,0beh,040h	; a792
	defb 000h,070h,0e4h,0cdh,0bah,040h	; a798
	defb 000h,070h,0e4h,0cdh,0bah,040h	; a79e
	defb 000h,030h,090h,05eh,07ah,040h	; a7a4
	defb 000h,02fh,090h,095h,0edh,000h	; a7aa
	defb 000h,01fh,091h,0a7h,0a9h,000h	; a7b0
	defb 000h,01fh,091h,0a7h,0a4h,000h	; a7b6
	defb 000h,00bh,0ebh,0ffh,094h,000h	; a7bc
	defb 000h,006h,0d6h,0a5h,050h,000h	; a7c2
	defb 000h,007h,015h,055h,0c0h,000h	; a7c8
	defb 000h,007h,015h,055h,0c0h,000h	; a7ce
	defb 000h,005h,027h,0edh,0a0h,000h	; a7d4
	defb 000h,002h,099h,0aah,0e0h,000h	; a7da
	defb 000h,002h,099h,083h,090h,000h	; a7e0
	defb 000h,005h,097h,066h,054h,000h	; a7e6
	defb 000h,005h,097h,066h,054h,000h	; a7ec
	defb 000h,005h,05fh,0dch,0d4h,000h	; a7f2
	defb 000h,004h,07ch,0d9h,0a4h,000h	; a7f8
	defb 000h,001h,06ch,056h,0e0h,000h	; a7fe
	defb 000h,001h,06ch,056h,0e0h,000h	; a804
	defb 000h,001h,06ch,057h,0a0h,000h	; a80a
	defb 000h,002h,05fh,05bh,040h,000h	; a810
	defb 000h,001h,097h,09ah,040h,000h	; a816
	defb 000h,001h,097h,09ah,040h,000h	; a81c
	defb 000h,000h,057h,09ah,040h,000h	; a822
	defb 000h,000h,096h,09eh,040h,000h	; a828
	defb 000h,000h,057h,09eh,040h,000h	; a82e
	defb 000h,001h,096h,06ch,080h,000h	; a834
	defb 000h,001h,096h,06ch,080h,000h	; a83a
	defb 000h,002h,05bh,06eh,080h,000h	; a840
	defb 000h,002h,05ah,06eh,0c0h,000h	; a846
	defb 000h,000h,059h,06fh,080h,000h	; a84c
	defb 000h,000h,059h,06fh,080h,000h	; a852
	defb 000h,000h,029h,06eh,040h,000h	; a858
	defb 000h,000h,0b9h,06eh,060h,000h	; a85e
	defb 000h,000h,0e5h,06dh,0e0h,000h	; a864
	defb 000h,000h,0e5h,06dh,0e0h,000h	; a86a
	defb 000h,002h,0f5h,06dh,09dh,000h	; a870
	defb 000h,003h,0b5h,079h,06eh,000h	; a876
	defb 000h,002h,0e5h,069h,056h,000h	; a87c
	defb 000h,000h,015h,07fh,054h,000h	; a882
	defb 000h,000h,015h,07fh,054h,000h	; a888
	defb 000h,001h,055h,07fh,0e0h,000h	; a88e
	defb 000h,001h,055h,055h,050h,000h	; a894
	defb 000h,00bh,049h,079h,0a4h,000h	; a89a
	defb 000h,00bh,049h,079h,0a4h,000h	; a8a0
	defb 000h,009h,066h,0d5h,094h,000h	; a8a6
	defb 000h,00bh,079h,079h,0a0h,000h	; a8ac
	defb 000h,005h,056h,055h,094h,000h	; a8b2
	defb 000h,005h,056h,055h,094h,000h	; a8b8
	defb 000h,001h,056h,055h,090h,000h	; a8be
	defb 000h,001h,055h,055h,050h,000h	; a8c4
	defb 000h,001h,0eah,0aah,050h,000h	; a8ca
	defb 000h,001h,095h,056h,050h,000h	; a8d0
	defb 000h,001h,095h,056h,050h,000h	; a8d6
	defb 000h,001h,0bbh,0eeh,050h,000h	; a8dc
	defb 000h,001h,09eh,0bah,050h,000h	; a8e2
	defb 000h,001h,0b7h,0eeh,050h,000h	; a8e8
	defb 000h,001h,0b7h,0eeh,050h,000h	; a8ee
	defb 000h,001h,0aeh,0bah,050h,000h	; a8f4
	defb 000h,001h,09eh,0eeh,050h,000h	; a8fa
	defb 000h,001h,0a6h,0bah,050h,000h	; a900
	defb 000h,001h,0a6h,0bah,050h,000h	; a906
	defb 000h,001h,0bbh,0aeh,050h,000h	; a90c
	defb 000h,001h,0eeh,0bah,050h,000h	; a912
	defb 000h,001h,09bh,0eeh,050h,000h	; a918
	defb 000h,001h,0aeh,0bah,050h,000h	; a91e
	defb 000h,001h,0aeh,0bah,050h,000h	; a924
	defb 000h,001h,09bh,0eeh,050h,000h	; a92a
	defb 000h,001h,0aah,0aah,050h,000h	; a930
	defb 000h,007h,0deh,0bfh,050h,000h	; a936
	defb 000h,007h,0deh,0bfh,050h,000h	; a93c
	defb 000h,006h,0a9h,06ah,054h,000h	; a942
	defb 000h,00fh,0ffh,0d7h,0d4h,000h	; a948

; ----------------------------------------------------------------------
; DATOS pieza_7B: Pieza de decorado 0x7B: 24 x 91 puntos, dos bits por punto
;   0xa94e..0xab70  (546 bytes)
DATA_pieza_7B:
	defb 000h,000h,00fh,000h,000h,000h	; a94e
	defb 000h,000h,035h,07ch,000h,000h	; a954
	defb 000h,000h,028h,06ch,000h,000h	; a95a
	defb 000h,000h,028h,06ch,000h,000h	; a960
	defb 000h,000h,019h,09ch,000h,000h	; a966
	defb 000h,000h,027h,0e4h,000h,000h	; a96c
	defb 000h,000h,01ah,064h,000h,000h	; a972
	defb 000h,000h,01ah,064h,000h,000h	; a978
	defb 000h,000h,019h,074h,000h,000h	; a97e
	defb 000h,000h,005h,0e9h,000h,000h	; a984
	defb 000h,000h,00ah,0cah,080h,000h	; a98a
	defb 000h,000h,00ah,0cah,080h,000h	; a990
	defb 000h,000h,00bh,0c8h,080h,000h	; a996
	defb 000h,000h,020h,0ebh,0e0h,000h	; a99c
	defb 000h,000h,00ch,0fah,0e0h,000h	; a9a2
	defb 00ch,000h,0bch,0deh,0e0h,000h	; a9a8
	defb 00ch,000h,0bch,0deh,0e0h,000h	; a9ae
	defb 02bh,000h,0bfh,0f5h,0f8h,000h	; a9b4
	defb 000h,082h,03ah,0fah,0f8h,000h	; a9ba
	defb 000h,0c0h,0e7h,0e9h,0b8h,000h	; a9c0
	defb 000h,0c0h,0e7h,0e9h,0b8h,000h	; a9c6
	defb 000h,07bh,0dfh,0e9h,0a8h,000h	; a9cc
	defb 000h,01fh,05bh,0e5h,050h,000h	; a9d2
	defb 000h,009h,05bh,0e5h,000h,000h	; a9d8
	defb 000h,009h,05bh,0e5h,000h,000h	; a9de
	defb 000h,000h,01bh,0e5h,000h,000h	; a9e4
	defb 000h,000h,03ah,0eah,040h,000h	; a9ea
	defb 000h,000h,01eh,0bah,080h,000h	; a9f0
	defb 000h,000h,026h,0abh,080h,000h	; a9f6
	defb 000h,000h,025h,0abh,080h,000h	; a9fc
	defb 000h,000h,026h,00eh,080h,000h	; aa02
	defb 000h,000h,025h,09ah,050h,000h	; aa08
	defb 000h,000h,016h,05fh,080h,000h	; aa0e
	defb 000h,000h,016h,05fh,080h,000h	; aa14
	defb 000h,000h,029h,065h,0a0h,000h	; aa1a
	defb 000h,000h,02eh,055h,040h,000h	; aa20
	defb 000h,000h,02fh,05eh,040h,000h	; aa26
	defb 000h,000h,02fh,05eh,040h,000h	; aa2c
	defb 000h,000h,01ah,09ah,090h,000h	; aa32
	defb 000h,000h,01ah,06eh,090h,000h	; aa38
	defb 000h,000h,018h,06eh,040h,000h	; aa3e
	defb 000h,000h,018h,06fh,040h,000h	; aa44
	defb 000h,000h,018h,06fh,040h,000h	; aa4a
	defb 000h,000h,018h,06eh,040h,000h	; aa50
	defb 000h,000h,008h,09bh,020h,000h	; aa56
	defb 000h,000h,00ah,09ah,0a0h,000h	; aa5c
	defb 000h,000h,00ah,09ah,0a0h,000h	; aa62
	defb 000h,000h,00eh,0eah,0a0h,000h	; aa68
	defb 000h,000h,00bh,0e6h,0e0h,000h	; aa6e
	defb 000h,000h,006h,0e6h,0e0h,000h	; aa74
	defb 000h,000h,006h,0e6h,0e0h,000h	; aa7a
	defb 000h,000h,002h,0e6h,0e0h,000h	; aa80
	defb 000h,000h,001h,0e2h,0e0h,000h	; aa86
	defb 000h,000h,001h,0e2h,0e0h,000h	; aa8c
	defb 000h,000h,000h,0b1h,0e0h,000h	; aa92
	defb 000h,000h,000h,0b1h,0e0h,000h	; aa98
	defb 000h,000h,000h,0a2h,0d0h,000h	; aa9e
	defb 000h,000h,000h,0b5h,0b4h,000h	; aaa4
	defb 000h,000h,002h,0f5h,07dh,000h	; aaaa
	defb 000h,000h,002h,0f5h,07dh,000h	; aab0
	defb 000h,000h,00bh,0d0h,059h,000h	; aab6
	defb 000h,000h,09fh,09eh,05ah,040h	; aabc
	defb 000h,000h,055h,065h,065h,040h	; aac2
	defb 000h,000h,055h,065h,065h,040h	; aac8
	defb 000h,000h,09fh,09eh,05ah,000h	; aace
	defb 000h,000h,055h,065h,065h,040h	; aad4
	defb 000h,000h,015h,065h,065h,000h	; aada
	defb 000h,000h,015h,055h,054h,000h	; aae0
	defb 000h,000h,015h,055h,054h,000h	; aae6
	defb 000h,000h,01eh,0aah,094h,000h	; aaec
	defb 000h,000h,019h,055h,094h,000h	; aaf2
	defb 000h,000h,027h,0efh,094h,000h	; aaf8
	defb 000h,000h,027h,0efh,094h,000h	; aafe
	defb 000h,000h,026h,0bbh,094h,000h	; ab04
	defb 000h,000h,027h,0bfh,094h,000h	; ab0a
	defb 000h,000h,026h,0bbh,094h,000h	; ab10
	defb 000h,000h,026h,0bbh,094h,000h	; ab16
	defb 000h,000h,027h,0e7h,094h,000h	; ab1c
	defb 000h,000h,026h,0bbh,094h,000h	; ab22
	defb 000h,000h,027h,06fh,094h,000h	; ab28
	defb 000h,000h,036h,0bbh,094h,000h	; ab2e
	defb 000h,000h,036h,0bbh,094h,000h	; ab34
	defb 000h,000h,027h,0edh,094h,000h	; ab3a
	defb 000h,000h,026h,09bh,094h,000h	; ab40
	defb 000h,000h,027h,0edh,094h,000h	; ab46
	defb 000h,000h,027h,0edh,094h,000h	; ab4c
	defb 000h,000h,01ah,0aah,095h,000h	; ab52
	defb 000h,000h,07fh,0ffh,0f5h,000h	; ab58
	defb 000h,000h,06ah,0aah,0a5h,040h	; ab5e
	defb 000h,000h,06ah,0aah,0a5h,040h	; ab64
	defb 000h,000h,0ffh,0ffh,0fdh,040h	; ab6a

; ----------------------------------------------------------------------
; DATOS pieza_7C: Pieza de decorado 0x7C: 24 x 91 puntos, dos bits por punto
;   0xab70..0xad92  (546 bytes)
DATA_pieza_7C:
	defb 000h,000h,000h,0f0h,000h,000h	; ab70
	defb 000h,000h,00fh,05ch,000h,000h	; ab76
	defb 000h,000h,039h,08ah,000h,000h	; ab7c
	defb 000h,000h,039h,08ah,000h,000h	; ab82
	defb 000h,000h,036h,099h,000h,000h	; ab88
	defb 000h,000h,01bh,0b6h,000h,000h	; ab8e
	defb 002h,050h,019h,0a9h,000h,000h	; ab94
	defb 002h,050h,019h,0a9h,000h,000h	; ab9a
	defb 003h,042h,01ch,064h,000h,000h	; aba0
	defb 000h,0e7h,0dah,0d4h,000h,000h	; aba6
	defb 00ah,063h,0a8h,0e8h,000h,000h	; abac
	defb 00ah,063h,0a8h,0e8h,000h,000h	; abb2
	defb 008h,05ch,0a3h,02ah,000h,000h	; abb8
	defb 002h,0f8h,0ffh,030h,080h,000h	; abbe
	defb 001h,057h,0afh,0ffh,020h,000h	; abc4
	defb 002h,0f2h,01ah,0fbh,020h,000h	; abca
	defb 002h,0f2h,01ah,0fbh,020h,000h	; abd0
	defb 001h,0aah,0dah,0cfh,020h,000h	; abd6
	defb 001h,0b9h,0eeh,0bfh,040h,000h	; abdc
	defb 001h,0b9h,0afh,06ch,080h,000h	; abe2
	defb 001h,0b9h,0afh,06ch,080h,000h	; abe8
	defb 001h,0b9h,06fh,09ah,080h,000h	; abee
	defb 000h,065h,05bh,0e5h,000h,000h	; abf4
	defb 000h,08eh,05bh,024h,000h,000h	; abfa
	defb 000h,08eh,05bh,024h,000h,000h	; ac00
	defb 000h,016h,06fh,0c4h,000h,000h	; ac06
	defb 000h,02eh,06fh,0cch,000h,000h	; ac0c
	defb 000h,09bh,0afh,0c2h,000h,000h	; ac12
	defb 000h,0a6h,0b3h,032h,000h,000h	; ac18
	defb 000h,0a6h,0b3h,032h,000h,000h	; ac1e
	defb 000h,027h,0afh,03fh,000h,000h	; ac24
	defb 000h,01eh,06eh,098h,0c0h,000h	; ac2a
	defb 000h,00eh,0c0h,0d4h,0c0h,000h	; ac30
	defb 000h,00eh,0c0h,0d4h,0c0h,000h	; ac36
	defb 000h,006h,096h,04fh,0c0h,000h	; ac3c
	defb 000h,00eh,075h,0b8h,000h,000h	; ac42
	defb 000h,00dh,0b5h,07ah,000h,000h	; ac48
	defb 000h,00dh,0b5h,07ah,000h,000h	; ac4e
	defb 000h,00dh,085h,0b4h,000h,000h	; ac54
	defb 000h,009h,089h,0a4h,000h,000h	; ac5a
	defb 000h,005h,089h,0a4h,000h,000h	; ac60
	defb 000h,009h,0c9h,0e4h,000h,000h	; ac66
	defb 000h,009h,0c9h,0e4h,000h,000h	; ac6c
	defb 000h,001h,0b9h,0e4h,000h,000h	; ac72
	defb 000h,002h,026h,0c8h,000h,000h	; ac78
	defb 000h,002h,0a6h,0e8h,000h,000h	; ac7e
	defb 000h,002h,0a6h,0e8h,000h,000h	; ac84
	defb 000h,002h,096h,0ech,000h,000h	; ac8a
	defb 000h,00ah,092h,0f8h,000h,000h	; ac90
	defb 000h,00eh,042h,0e4h,000h,000h	; ac96
	defb 000h,00eh,042h,0e4h,000h,000h	; ac9c
	defb 000h,00eh,082h,0e0h,000h,000h	; aca2
	defb 000h,02fh,002h,0d0h,000h,000h	; aca8
	defb 000h,03bh,002h,0d0h,000h,000h	; acae
	defb 000h,02eh,003h,080h,000h,000h	; acb4
	defb 000h,02eh,003h,080h,000h,000h	; acba
	defb 000h,000h,002h,080h,000h,000h	; acc0
	defb 000h,000h,007h,0f0h,000h,000h	; acc6
	defb 000h,000h,007h,0f9h,000h,000h	; accc
	defb 000h,000h,007h,0f9h,000h,000h	; acd2
	defb 000h,000h,000h,06ah,000h,000h	; acd8
	defb 000h,009h,0f9h,0e5h,090h,000h	; acde
	defb 000h,005h,059h,056h,050h,000h	; ace4
	defb 000h,005h,059h,056h,050h,000h	; acea
	defb 000h,009h,0f9h,0e5h,0a0h,000h	; acf0
	defb 000h,005h,059h,056h,050h,000h	; acf6
	defb 000h,004h,059h,056h,050h,000h	; acfc
	defb 000h,005h,055h,055h,040h,000h	; ad02
	defb 000h,005h,055h,055h,040h,000h	; ad08
	defb 000h,007h,09ah,0a9h,040h,000h	; ad0e
	defb 000h,006h,055h,059h,040h,000h	; ad14
	defb 000h,006h,06eh,0d9h,040h,000h	; ad1a
	defb 000h,006h,06eh,0d9h,040h,000h	; ad20
	defb 000h,006h,079h,0b9h,040h,000h	; ad26
	defb 000h,006h,06eh,099h,040h,000h	; ad2c
	defb 000h,006h,07bh,0b9h,040h,000h	; ad32
	defb 000h,006h,079h,0b9h,040h,000h	; ad38
	defb 000h,006h,066h,0b9h,040h,000h	; ad3e
	defb 000h,006h,05bh,079h,040h,000h	; ad44
	defb 000h,006h,06eh,0b9h,040h,000h	; ad4a
	defb 000h,007h,07bh,0b9h,040h,000h	; ad50
	defb 000h,007h,07bh,0b9h,040h,000h	; ad56
	defb 000h,006h,07bh,079h,040h,000h	; ad5c
	defb 000h,006h,07bh,0b9h,040h,000h	; ad62
	defb 000h,006h,06eh,0b9h,040h,000h	; ad68
	defb 000h,006h,06eh,0b9h,040h,000h	; ad6e
	defb 000h,006h,0aah,0a9h,050h,000h	; ad74
	defb 000h,007h,0ffh,0ffh,050h,000h	; ad7a
	defb 000h,006h,0aah,0aah,050h,000h	; ad80
	defb 000h,006h,0aah,0aah,050h,000h	; ad86
	defb 000h,00fh,0ffh,0ffh,050h,000h	; ad8c

; ----------------------------------------------------------------------
; DATOS pieza_7D: Pieza de decorado 0x7D: 24 x 91 puntos, dos bits por punto
;   0xad92..0xafb4  (546 bytes)
DATA_pieza_7D:
	defb 000h,000h,000h,030h,000h,000h	; ad92
	defb 000h,000h,000h,0b8h,000h,000h	; ad98
	defb 000h,000h,006h,0ech,005h,000h	; ad9e
	defb 000h,000h,006h,0ech,005h,000h	; ada4
	defb 000h,000h,00ah,0ech,008h,080h	; adaa
	defb 000h,000h,00ah,0fbh,0c8h,0a0h	; adb0
	defb 000h,000h,001h,0beh,00dh,0c0h	; adb6
	defb 000h,000h,001h,0beh,00dh,0c0h	; adbc
	defb 000h,000h,000h,06bh,038h,080h	; adc2
	defb 000h,000h,000h,072h,069h,072h	; adc8
	defb 000h,000h,001h,0bch,03fh,03fh	; adce
	defb 000h,000h,001h,0bch,03ch,03fh	; add4
	defb 000h,000h,006h,0c0h,030h,0feh	; adda
	defb 000h,000h,01bh,000h,00bh,0a4h	; ade0
	defb 000h,000h,02fh,00ch,039h,000h	; ade6
	defb 000h,000h,02eh,0ceh,0f9h,000h	; adec
	defb 000h,000h,02eh,0ceh,0f9h,000h	; adf2
	defb 000h,000h,01eh,0bfh,0a4h,000h	; adf8
	defb 000h,000h,06dh,0afh,0e4h,000h	; adfe
	defb 000h,000h,079h,0feh,0e4h,000h	; ae04
	defb 000h,000h,079h,0feh,0e4h,000h	; ae0a
	defb 000h,000h,0b5h,0fch,0d4h,000h	; ae10
	defb 000h,002h,0f5h,0b0h,0e4h,000h	; ae16
	defb 000h,003h,0e0h,07eh,024h,000h	; ae1c
	defb 000h,003h,0e0h,07eh,024h,000h	; ae22
	defb 000h,00ch,080h,06fh,0f5h,000h	; ae28
	defb 000h,00ch,081h,07fh,0a9h,000h	; ae2e
	defb 033h,02eh,001h,07bh,0eah,000h	; ae34
	defb 003h,0ach,001h,0b6h,0aeh,000h	; ae3a
	defb 003h,0ach,001h,097h,0aeh,000h	; ae40
	defb 022h,0d4h,001h,098h,03ah,040h	; ae46
	defb 05dh,090h,001h,076h,069h,040h	; ae4c
	defb 051h,0a1h,05dh,0f9h,0ddh,040h	; ae52
	defb 051h,0a1h,05dh,0fdh,0ddh,040h	; ae58
	defb 0a6h,0ebh,09bh,0cdh,096h,040h	; ae5e
	defb 063h,06ch,0e6h,0c1h,055h,000h	; ae64
	defb 01dh,06eh,0eah,0c1h,079h,000h	; ae6a
	defb 01dh,06eh,0eah,0c1h,079h,000h	; ae70
	defb 001h,076h,09dh,0f2h,051h,000h	; ae76
	defb 014h,04eh,09bh,071h,0b1h,000h	; ae7c
	defb 0a6h,07dh,099h,071h,0b1h,000h	; ae82
	defb 0cdh,025h,055h,061h,0b1h,000h	; ae88
	defb 0cdh,025h,055h,061h,0b1h,000h	; ae8e
	defb 0ddh,0a0h,026h,071h,0b1h,000h	; ae94
	defb 004h,050h,015h,06dh,06ch,080h	; ae9a
	defb 004h,000h,025h,0b9h,06ah,080h	; aea0
	defb 004h,000h,025h,0b9h,06ah,080h	; aea6
	defb 000h,000h,009h,0a5h,0a8h,080h	; aeac
	defb 000h,000h,001h,097h,058h,080h	; aeb2
	defb 000h,000h,002h,095h,058h,080h	; aeb8
	defb 000h,000h,002h,095h,058h,080h	; aebe
	defb 000h,000h,00bh,095h,098h,080h	; aec4
	defb 000h,000h,00eh,097h,08bh,080h	; aeca
	defb 000h,000h,02fh,057h,09bh,080h	; aed0
	defb 000h,000h,03bh,056h,0d7h,080h	; aed6
	defb 000h,000h,03bh,056h,0d7h,080h	; aedc
	defb 000h,000h,02eh,056h,09bh,040h	; aee2
	defb 000h,000h,005h,056h,0d6h,0d0h	; aee8
	defb 000h,000h,015h,057h,055h,0f4h	; aeee
	defb 000h,000h,015h,057h,055h,0f4h	; aef4
	defb 000h,000h,015h,055h,035h,054h	; aefa
	defb 002h,01eh,05eh,065h,0e6h,090h	; af00
	defb 001h,045h,095h,099h,056h,050h	; af06
	defb 001h,045h,095h,099h,056h,050h	; af0c
	defb 002h,01eh,05eh,065h,0e6h,080h	; af12
	defb 001h,045h,095h,099h,056h,050h	; af18
	defb 000h,045h,095h,099h,056h,040h	; af1e
	defb 000h,055h,055h,055h,055h,040h	; af24
	defb 000h,055h,055h,055h,055h,040h	; af2a
	defb 000h,07ah,0aah,0aah,0a9h,040h	; af30
	defb 000h,065h,055h,055h,059h,040h	; af36
	defb 000h,06eh,0f6h,0eeh,0d9h,040h	; af3c
	defb 000h,06eh,0f6h,0eeh,0d9h,040h	; af42
	defb 000h,06bh,09bh,07ah,0e9h,040h	; af48
	defb 000h,06eh,0eeh,0efh,099h,040h	; af4e
	defb 000h,06bh,0bbh,0bah,0e9h,040h	; af54
	defb 000h,06bh,0bbh,0bah,0e9h,040h	; af5a
	defb 000h,06eh,06eh,067h,0b9h,040h	; af60
	defb 000h,06bh,0a7h,0bah,079h,040h	; af66
	defb 000h,06eh,0e6h,0edh,0b9h,040h	; af6c
	defb 000h,07bh,0bbh,0bah,0e9h,040h	; af72
	defb 000h,07bh,0bbh,0bah,0e9h,040h	; af78
	defb 000h,06eh,0f6h,0efh,079h,040h	; af7e
	defb 000h,06bh,0bbh,0bbh,0b9h,040h	; af84
	defb 000h,06eh,0eeh,0efh,0b9h,040h	; af8a
	defb 000h,06eh,0eeh,0efh,0b9h,040h	; af90
	defb 000h,06ah,0aah,0aah,0a9h,040h	; af96
	defb 001h,0ffh,0bfh,0fbh,0edh,040h	; af9c
	defb 001h,0aah,0aah,0aah,0a9h,050h	; afa2
	defb 001h,0aah,0aah,0aah,0a9h,050h	; afa8
	defb 003h,0ffh,0fbh,0ffh,0bbh,050h	; afae

; ----------------------------------------------------------------------
; DATOS pieza_7E: Pieza de decorado 0x7E: 24 x 93 puntos, dos bits por punto
;   0xafb4..0xb1e2  (558 bytes)
DATA_pieza_7E:
	defb 000h,00bh,0b8h,000h,000h,000h	; afb4
	defb 000h,016h,05ah,000h,000h,000h	; afba
	defb 000h,02eh,06dh,000h,000h,000h	; afc0
	defb 000h,02eh,06dh,000h,000h,000h	; afc6
	defb 000h,026h,0d9h,07fh,000h,000h	; afcc
	defb 000h,02dh,0b6h,040h,0c0h,000h	; afd2
	defb 000h,025h,0f9h,00fh,030h,000h	; afd8
	defb 000h,025h,0c9h,03fh,030h,000h	; afde
	defb 000h,009h,066h,033h,060h,000h	; afe4
	defb 000h,005h,05bh,08ch,0e8h,000h	; afea
	defb 000h,005h,0d6h,080h,0e8h,000h	; aff0
	defb 000h,005h,0d6h,080h,0e8h,000h	; aff6
	defb 000h,005h,06dh,0afh,06ah,000h	; affc
	defb 000h,005h,055h,0e2h,05bh,000h	; b002
	defb 000h,005h,059h,082h,09ah,000h	; b008
	defb 000h,005h,05bh,00eh,0d7h,080h	; b00e
	defb 000h,005h,05bh,00eh,0d7h,080h	; b014
	defb 000h,016h,05bh,0ebh,096h,0c0h	; b01a
	defb 000h,017h,0adh,0dbh,096h,0c0h	; b020
	defb 000h,01bh,0feh,06bh,016h,0e0h	; b026
	defb 000h,01bh,0feh,06bh,016h,0e0h	; b02c
	defb 000h,01ah,0f9h,0bfh,015h,0b0h	; b032
	defb 000h,00bh,0b9h,0beh,051h,0f0h	; b038
	defb 000h,006h,0adh,0b9h,041h,070h	; b03e
	defb 000h,006h,0adh,0e5h,041h,070h	; b044
	defb 000h,006h,0ebh,056h,090h,06ch	; b04a
	defb 000h,001h,0aah,0dah,090h,06ch	; b050
	defb 000h,000h,06eh,0b0h,00eh,01bh	; b056
	defb 000h,000h,01ah,0aah,0f8h,0bch	; b05c
	defb 000h,000h,01ah,0aah,0f8h,0bch	; b062
	defb 000h,000h,015h,05ah,0a6h,0b3h	; b068
	defb 000h,000h,007h,055h,055h,08ch	; b06e
	defb 000h,000h,035h,066h,055h,08ch	; b074
	defb 000h,000h,035h,0d5h,095h,08ch	; b07a
	defb 000h,001h,0aah,0d9h,0f5h,09ch	; b080
	defb 000h,006h,0eeh,072h,0a9h,05bh	; b086
	defb 000h,01bh,03bh,097h,0bah,06eh	; b08c
	defb 000h,01bh,03bh,097h,0beh,06eh	; b092
	defb 000h,06ch,03eh,0e7h,0bfh,088h	; b098
	defb 001h,082h,0fah,0b7h,08eh,004h	; b09e
	defb 002h,0feh,0aah,057h,0cdh,004h	; b0a4
	defb 001h,0b9h,055h,047h,002h,016h	; b0aa
	defb 001h,0b9h,055h,047h,002h,016h	; b0b0
	defb 001h,0a5h,040h,007h,089h,06dh	; b0b6
	defb 001h,0aah,050h,006h,0e9h,0b4h	; b0bc
	defb 001h,056h,090h,006h,0f9h,098h	; b0c2
	defb 001h,056h,090h,006h,0f9h,098h	; b0c8
	defb 000h,015h,055h,006h,0b5h,050h	; b0ce
	defb 000h,005h,055h,006h,0c9h,060h	; b0d4
	defb 000h,000h,055h,006h,0cdh,060h	; b0da
	defb 000h,000h,055h,006h,0cdh,060h	; b0e0
	defb 000h,000h,015h,002h,0fdh,040h	; b0e6
	defb 000h,000h,015h,002h,0fch,040h	; b0ec
	defb 000h,000h,055h,002h,0bdh,000h	; b0f2
	defb 000h,001h,064h,002h,0f8h,000h	; b0f8
	defb 000h,001h,064h,002h,0f8h,000h	; b0fe
	defb 000h,005h,0d5h,052h,0e0h,000h	; b104
	defb 000h,005h,059h,052h,0e0h,000h	; b10a
	defb 000h,005h,0b9h,056h,0e0h,000h	; b110
	defb 000h,005h,0b9h,056h,0e0h,000h	; b116
	defb 000h,009h,0b6h,056h,030h,000h	; b11c
	defb 000h,015h,09dh,057h,0e0h,000h	; b122
	defb 000h,025h,05bh,058h,080h,000h	; b128
	defb 000h,025h,05bh,058h,080h,000h	; b12e
	defb 000h,069h,099h,06fh,080h,000h	; b134
	defb 001h,069h,099h,05fh,0a0h,000h	; b13a
	defb 001h,09eh,0d9h,063h,081h,064h	; b140
	defb 006h,05bh,059h,072h,0dbh,048h	; b146
	defb 006h,05bh,059h,072h,0dbh,048h	; b14c
	defb 005h,095h,066h,0edh,065h,054h	; b152
	defb 021h,0deh,059h,065h,0e6h,080h	; b158
	defb 015h,055h,099h,059h,056h,050h	; b15e
	defb 015h,055h,099h,059h,056h,050h	; b164
	defb 005h,055h,099h,059h,056h,040h	; b16a
	defb 005h,055h,055h,055h,055h,040h	; b170
	defb 007h,0aah,0aah,0aah,0a9h,040h	; b176
	defb 007h,0aah,0aah,0aah,0a9h,040h	; b17c
	defb 006h,055h,055h,055h,059h,040h	; b182
	defb 005h,0e6h,0eeh,0eeh,0d9h,040h	; b188
	defb 005h,09bh,0b9h,07ah,0e9h,040h	; b18e
	defb 005h,0eeh,0eeh,0efh,099h,040h	; b194
	defb 005h,0eeh,0eeh,0efh,099h,040h	; b19a
	defb 005h,0bbh,0bbh,0bah,0e9h,040h	; b1a0
	defb 005h,0beh,0fbh,0bah,0e9h,040h	; b1a6
	defb 005h,0efh,06eh,0efh,079h,040h	; b1ac
	defb 005h,0efh,06eh,0efh,079h,040h	; b1b2
	defb 005h,0beh,0fbh,0bbh,0b9h,040h	; b1b8
	defb 005h,0ebh,0aeh,0efh,0b9h,040h	; b1be
	defb 006h,0aah,0aah,0a9h,099h,040h	; b1c4
	defb 006h,0aah,0aah,0a9h,099h,040h	; b1ca
	defb 01fh,0bfh,0ffh,0ffh,0adh,040h	; b1d0
	defb 01ah,096h,0aah,069h,099h,050h	; b1d6
	defb 03fh,0beh,0ffh,0f6h,0ffh,050h	; b1dc

; ----------------------------------------------------------------------
; DATOS pieza_7F: Pieza de decorado 0x7F: 24 x 92 puntos, dos bits por punto
;   0xb1e2..0xb40a  (552 bytes)
DATA_pieza_7F:
	defb 000h,00dh,0ddh,040h,000h,000h	; b1e2
	defb 000h,01fh,05eh,040h,000h,000h	; b1e8
	defb 000h,016h,0f5h,040h,000h,000h	; b1ee
	defb 000h,007h,0a5h,080h,000h,000h	; b1f4
	defb 000h,00ch,0f9h,080h,000h,000h	; b1fa
	defb 000h,00dh,099h,040h,000h,000h	; b200
	defb 000h,006h,0e5h,050h,000h,000h	; b206
	defb 000h,007h,0a5h,060h,000h,000h	; b20c
	defb 000h,00ah,066h,050h,000h,000h	; b212
	defb 000h,002h,05bh,0a4h,000h,000h	; b218
	defb 000h,005h,066h,098h,000h,000h	; b21e
	defb 000h,005h,066h,0a4h,000h,000h	; b224
	defb 000h,026h,066h,088h,000h,000h	; b22a
	defb 000h,029h,09ah,081h,000h,000h	; b230
	defb 000h,0bbh,0aah,0eah,040h,000h	; b236
	defb 000h,059h,0bah,0b9h,090h,000h	; b23c
	defb 000h,059h,0afh,039h,0a0h,000h	; b242
	defb 000h,057h,09bh,02dh,090h,000h	; b248
	defb 000h,05bh,0a7h,0e5h,064h,000h	; b24e
	defb 000h,05ah,0e5h,0d5h,064h,000h	; b254
	defb 000h,09ah,0adh,0d5h,059h,000h	; b25a
	defb 000h,095h,0a5h,0dah,059h,000h	; b260
	defb 000h,095h,055h,0adh,095h,040h	; b266
	defb 000h,056h,055h,075h,055h,040h	; b26c
	defb 000h,025h,059h,075h,095h,040h	; b272
	defb 000h,016h,065h,065h,056h,040h	; b278
	defb 000h,006h,055h,0e6h,055h,040h	; b27e
	defb 000h,019h,095h,06ah,055h,040h	; b284
	defb 000h,059h,055h,0b9h,056h,040h	; b28a
	defb 000h,069h,055h,079h,066h,040h	; b290
	defb 000h,06eh,055h,0d6h,066h,080h	; b296
	defb 000h,099h,056h,0e5h,057h,080h	; b29c
	defb 000h,057h,0a8h,055h,096h,040h	; b2a2
	defb 001h,096h,0f0h,0d5h,096h,040h	; b2a8
	defb 00bh,096h,00eh,095h,09ah,040h	; b2ae
	defb 0aah,057h,0efh,096h,065h,040h	; b2b4
	defb 0feh,059h,0f5h,096h,075h,040h	; b2ba
	defb 064h,05bh,095h,069h,0d9h,000h	; b2c0
	defb 055h,05bh,055h,056h,0ddh,000h	; b2c6
	defb 055h,055h,055h,09bh,069h,000h	; b2cc
	defb 002h,065h,095h,06ah,054h,000h	; b2d2
	defb 002h,057h,055h,06dh,094h,000h	; b2d8
	defb 000h,057h,055h,0aeh,054h,000h	; b2de
	defb 000h,026h,056h,0b1h,050h,000h	; b2e4
	defb 000h,00ah,0a6h,081h,090h,000h	; b2ea
	defb 000h,00ah,0a6h,081h,090h,000h	; b2f0
	defb 000h,005h,026h,081h,0a0h,000h	; b2f6
	defb 000h,005h,025h,043h,060h,000h	; b2fc
	defb 000h,005h,025h,073h,060h,000h	; b302
	defb 000h,001h,025h,07dh,090h,000h	; b308
	defb 000h,001h,035h,06fh,0a4h,000h	; b30e
	defb 000h,001h,035h,06ah,064h,000h	; b314
	defb 000h,001h,06dh,099h,058h,000h	; b31a
	defb 000h,001h,06dh,055h,058h,000h	; b320
	defb 000h,000h,0b9h,095h,054h,000h	; b326
	defb 000h,000h,0f9h,095h,056h,000h	; b32c
	defb 000h,001h,0f9h,064h,096h,000h	; b332
	defb 000h,005h,0b9h,064h,016h,000h	; b338
	defb 000h,0b9h,0f9h,054h,019h,040h	; b33e
	defb 001h,0fdh,0b9h,054h,009h,040h	; b344
	defb 001h,0a9h,0b9h,054h,006h,080h	; b34a
	defb 003h,066h,0b9h,054h,00bh,0e0h	; b350
	defb 001h,097h,079h,054h,00ah,0b0h	; b356
	defb 001h,05bh,07ah,054h,00ah,0b4h	; b35c
	defb 001h,076h,07ah,055h,007h,0bah	; b362
	defb 001h,0f9h,0bbh,055h,053h,0ffh	; b368
	defb 001h,0f9h,0bbh,055h,052h,0ffh	; b36e
	defb 001h,055h,0bah,055h,056h,0bah	; b374
	defb 001h,056h,0f7h,095h,054h,0b9h	; b37a
	defb 001h,06ah,0bfh,095h,054h,055h	; b380
	defb 001h,0beh,0ffh,055h,054h,015h	; b386
	defb 00eh,06eh,05bh,0a9h,06dh,080h	; b38c
	defb 001h,099h,0b9h,096h,0d5h,080h	; b392
	defb 001h,055h,0e5h,055h,096h,000h	; b398
	defb 00eh,06eh,09bh,0b9h,0bdh,040h	; b39e
	defb 00ah,05eh,057h,0a9h,079h,040h	; b3a4
	defb 005h,095h,0b9h,057h,096h,000h	; b3aa
	defb 001h,059h,0e6h,065h,094h,000h	; b3b0
	defb 000h,055h,065h,055h,090h,000h	; b3b6
	defb 000h,055h,055h,054h,040h,000h	; b3bc
	defb 000h,045h,055h,055h,000h,000h	; b3c2
	defb 000h,055h,055h,055h,050h,000h	; b3c8
	defb 000h,0aah,0aah,0aah,090h,000h	; b3ce
	defb 001h,055h,055h,055h,054h,000h	; b3d4
	defb 001h,0f3h,0feh,0a9h,098h,000h	; b3da
	defb 001h,055h,055h,055h,054h,000h	; b3e0
	defb 001h,055h,055h,055h,054h,000h	; b3e6
	defb 001h,055h,055h,055h,054h,000h	; b3ec
	defb 001h,0f3h,0feh,0a9h,098h,000h	; b3f2
	defb 001h,0f3h,0f7h,0a9h,099h,000h	; b3f8
	defb 002h,0cfh,0ffh,0eah,055h,000h	; b3fe
	defb 001h,055h,055h,055h,055h,000h	; b404

; ----------------------------------------------------------------------
; DATOS pieza_80: Pieza de decorado 0x80: 48 x 90 puntos, dos bits por punto
;   0xb40a..0xb842  (1080 bytes)
DATA_pieza_80:
	defb 015h,0aah,0eeh,094h,060h,000h,000h,000h,000h,000h,000h,015h	; b40a  ....`.......
	defb 000h,02ah,0aah,020h,000h,000h,000h,000h,000h,000h,007h,0ffh	; b416  .*. ........
	defb 000h,08ah,0aah,084h,000h,000h,000h,000h,000h,000h,07fh,0ffh	; b422  ............
	defb 009h,02ah,0aah,010h,000h,000h,000h,000h,000h,007h,0ffh,0d5h	; b42e  .*..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0fdh,053h	; b43a  ...........S
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,0ffh,055h,0cch	; b446  ..........U.
	defb 023h,0aah,0a8h,020h,000h,000h,000h,000h,07fh,0f5h,0f5h,0ffh	; b452  #.. ........
	defb 037h,0e2h,0a8h,000h,000h,000h,000h,007h,0ffh,05fh,0f4h,0fch	; b45e  7........_..
	defb 0a0h,08ah,0a8h,020h,000h,000h,000h,01fh,0f5h,07fh,074h,03ch	; b46a  ... ......t<
	defb 000h,00ah,0a8h,000h,000h,000h,001h,0ffh,0dfh,07dh,0f7h,01fh	; b476  .........}..
	defb 002h,02ah,080h,000h,000h,000h,007h,0fdh,07fh,07fh,0f7h,07ch	; b482  .*.........|
	defb 00ah,029h,080h,000h,000h,000h,07fh,0f7h,0ffh,07fh,077h,0fch	; b48e  .)........w.
	defb 002h,0aah,040h,000h,000h,001h,0ffh,057h,0ffh,04fh,017h,0dfh	; b49a  ..@....W.O..
	defb 000h,0aah,040h,000h,000h,01fh,0fdh,0f7h,0ffh,04ch,077h,0f3h	; b4a6  ..@......Lw.
	defb 012h,0a9h,000h,000h,000h,01fh,0d7h,0f7h,0ffh,07fh,074h,09ch	; b4b2  ..........t.
	defb 046h,0a4h,000h,000h,000h,07fh,07fh,0f7h,0ffh,07fh,0f6h,01fh	; b4be  F...........
	defb 012h,090h,000h,000h,001h,0fdh,07fh,0f7h,0ffh,07fh,0f4h,07fh	; b4ca  ............
	defb 04ah,090h,000h,000h,007h,0f7h,07fh,0f7h,0dfh,04bh,0f5h,0f3h	; b4d6  J........K..
	defb 020h,000h,000h,000h,007h,0f7h,07fh,0f7h,07fh,07fh,0f4h,0cch	; b4e2   ...........
	defb 008h,000h,000h,000h,01fh,0dfh,07dh,0f7h,0ffh,07fh,0f7h,0cch	; b4ee  ......}.....
	defb 000h,000h,000h,000h,07fh,07fh,07fh,0f7h,0dfh,07fh,0f7h,04ch	; b4fa  ...........L
	defb 010h,000h,000h,001h,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0cch	; b506  ............
	defb 014h,080h,000h,001h,0fdh,0ffh,07fh,0f7h,0f3h,048h,077h,017h	; b512  .........Hw.
	defb 045h,040h,000h,007h,0f7h,0ffh,0ddh,0f7h,0fdh,072h,014h,0fch	; b51e  E@.......r..
	defb 010h,040h,000h,01fh,0ddh,0ffh,07dh,0f7h,0fch,07fh,016h,07ch	; b52a  .@....}....|
	defb 045h,000h,000h,07fh,07dh,0ffh,07fh,0f7h,0f1h,07fh,0d4h,07ch	; b536  E...}......|
	defb 000h,000h,000h,07fh,07dh,0ffh,07fh,0f7h,017h,07fh,0d7h,01fh	; b542  ....}.......
	defb 000h,000h,001h,0fdh,0fdh,0ffh,07fh,0f7h,07fh,07fh,0d7h,07fh	; b54e  ............
	defb 000h,000h,001h,0f7h,0fdh,0ffh,07fh,077h,07fh,07fh,0d7h,0f0h	; b55a  .......w....
	defb 000h,000h,011h,0dfh,0fdh,0ffh,07dh,0f4h,0ffh,07fh,077h,0c0h	; b566  ......}...w.
	defb 000h,000h,011h,0dfh,0fdh,0ffh,07fh,074h,0ffh,07fh,0f4h,080h	; b572  .......t....
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0bfh,07fh,0f4h,000h	; b57e  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07ch,0c7h,001h,07fh,0f5h,008h	; b58a  ......|.....
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,077h,0c1h,07fh,0f7h,010h	; b596  .......w....
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,037h,0d1h,077h,0f7h,004h	; b5a2  .......7.w..
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,077h,0ddh,07fh,0f7h,048h	; b5ae  .......w...H
	defb 000h,000h,000h,07fh,03dh,0ffh,073h,0f7h,03fh,07bh,0f7h,044h	; b5ba  ....=.s.?{.D
	defb 000h,000h,038h,07fh,0ddh,0dfh,07dh,0f7h,0dfh,07dh,0f7h,0d0h	; b5c6  ..8...}..}..
	defb 000h,000h,014h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0f5h	; b5d2  ............
	defb 000h,000h,014h,06ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; b5de  ...j........
	defb 000h,000h,039h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5ea  ..9.........
	defb 000h,000h,029h,0ffh,0cfh,0fch,0ffh,0cfh,0fch,0ffh,0cfh,0ffh	; b5f6  ..).........
	defb 000h,000h,039h,0ffh,0c7h,0fch,07fh,0c7h,0fch,07fh,0c7h,0ffh	; b602  ..9.........
	defb 000h,000h,039h,0ffh,0d7h,0fdh,07fh,0d7h,0fdh,07fh,0d7h,0ffh	; b60e  ..9.........
	defb 000h,000h,029h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b61a  ..).........
	defb 000h,000h,039h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b626  ..9.........
	defb 000h,000h,015h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b632  ............
	defb 000h,000h,014h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; b63e  ...UUUUUUUUU
	defb 000h,000h,038h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b64a  ..8.........
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b656  ............
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,0dah,077h,0ffh	; b662  ..........w.
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07ah,0b7h,0ffh	; b66e  .........z..
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,0e7h,077h,0ffh	; b67a  ..........w.
	defb 000h,000h,004h,07fh,0fdh,0cfh,07fh,0f7h,03fh,075h,037h,03ch	; b686  ........?u7<
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,06ah,027h,0ffh	; b692  .........j'.
	defb 000h,000h,000h,07ch,03dh,0ffh,07ch,0f7h,0feh,0b7h,07bh,0ffh	; b69e  ...|=.|...{.
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0fah,025h,0beh,0ffh	; b6aa  .........%..
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0feh,095h,06eh,0ffh	; b6b6  ..........n.
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0fbh,0aah,0abh,0bfh	; b6c2  ............
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0fah,00ah,0bbh,09fh	; b6ce  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0eeh,01fh,0fbh,09fh	; b6da  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0eah,07fh,0f6h,0a7h	; b6e6  ............
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0eeh,07fh,0fbh,09ch	; b6f2  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0eeh,07fh,0fbh,09ch	; b6fe  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0fbh,09fh,0fbh,09ch	; b70a  ............
	defb 000h,000h,004h,07fh,0fdh,0cfh,07fh,0f7h,03bh,0bfh,0e8h,09ch	; b716  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0fah,0eah,0bah,01fh	; b722  ............
	defb 000h,000h,000h,07ch,03dh,0ffh,07ch,0f7h,0feh,0bfh,0fah,01fh	; b72e  ...|=.|.....
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,06bh,0a0h,07fh	; b73a  .........k..
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07eh,005h,0ffh	; b746  .........~..
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07dh,057h,0ffh	; b752  .........}W.
	defb 000h,000h,038h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b75e  ..8.........
	defb 000h,000h,014h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b76a  ............
	defb 000h,000h,014h,06ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; b776  ...j........
	defb 000h,000h,039h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b782  ..9.........
	defb 000h,000h,029h,0ffh,0cfh,0fch,0ffh,0cfh,0fch,0ffh,0cfh,0ffh	; b78e  ..).........
	defb 000h,000h,039h,0ffh,0c7h,0fch,07fh,0c7h,0fch,07fh,0c7h,0ffh	; b79a  ..9.........
	defb 000h,000h,039h,0ffh,0d7h,0fdh,07fh,0d7h,0fdh,07fh,0d7h,0ffh	; b7a6  ..9.........
	defb 000h,000h,029h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b2  ..).........
	defb 000h,000h,039h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7be  ..9.........
	defb 000h,000h,015h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ca  ............
	defb 000h,000h,014h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; b7d6  ...UUUUUUUUU
	defb 000h,000h,038h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b7e2  ..8.........
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b7ee  ............
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b7fa  ............
	defb 000h,000h,004h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b806  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b812  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b81e  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b82a  ............
	defb 000h,000h,000h,07fh,0fdh,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh	; b836  ............

; ----------------------------------------------------------------------
; DATOS pieza_81: Pieza de decorado 0x81: 48 x 90 puntos, dos bits por punto
;   0xb842..0xbc7a  (1080 bytes)
DATA_pieza_81:
	defb 054h,000h,000h,000h,000h,000h,000h,009h,01ah,0bbh,0a6h,051h	; b842  T..........Q
	defb 0ffh,040h,000h,000h,000h,000h,000h,000h,002h,0aah,099h,080h	; b84e  .@..........
	defb 0ffh,0f4h,000h,000h,000h,000h,000h,000h,002h,0aah,066h,004h	; b85a  ..........f.
	defb 05fh,0ffh,040h,000h,000h,000h,000h,000h,002h,0a9h,099h,091h	; b866  _.@.........
	defb 0d5h,0ffh,0fdh,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b872  ............
	defb 033h,057h,0ffh,0d0h,000h,000h,000h,000h,000h,000h,000h,000h	; b87e  3W..........
	defb 0fdh,07dh,07fh,0f4h,000h,000h,000h,000h,000h,083h,0bbh,0a1h	; b88a  .}..........
	defb 0fch,04fh,0d7h,0ffh,040h,000h,000h,000h,000h,003h,0aah,0a0h	; b896  .O..@.......
	defb 0f0h,077h,0f5h,07fh,0d0h,000h,000h,000h,000h,083h,0a9h,054h	; b8a2  .w.........T
	defb 0f7h,07dh,0f7h,0dfh,0fdh,000h,000h,000h,000h,003h,0aah,061h	; b8ae  .}.........a
	defb 0f7h,07fh,0f7h,0f5h,0ffh,040h,000h,000h,000h,001h,0aah,095h	; b8ba  .....@......
	defb 0f3h,074h,0f7h,0ffh,07fh,0f4h,000h,000h,000h,001h,0a9h,092h	; b8c6  .t..........
	defb 0dfh,053h,037h,0ffh,057h,0fdh,000h,000h,000h,000h,06eh,0a8h	; b8d2  .S7.W.....n.
	defb 0cfh,074h,0c7h,0ffh,07dh,0ffh,0d0h,000h,000h,000h,01bh,0a9h	; b8de  .t..}.......
	defb 0d2h,07dh,0f7h,0ffh,07fh,05fh,0f4h,000h,000h,000h,006h,0a5h	; b8ea  .}..._......
	defb 0f6h,07fh,037h,0ffh,07fh,0f7h,0f4h,000h,000h,000h,006h,098h	; b8f6  ..7.........
	defb 0f4h,07fh,0f7h,0ffh,07fh,0f5h,0fdh,000h,000h,000h,006h,011h	; b902  ............
	defb 0fdh,07fh,027h,0f7h,07fh,0f7h,07fh,040h,000h,000h,001h,0a5h	; b90e  ..'....@....
	defb 0c3h,07fh,0f7h,0f7h,07fh,0f7h,0dfh,0d0h,000h,000h,000h,021h	; b91a  ...........!
	defb 0c3h,07fh,0f7h,0ffh,07dh,0f7h,0dfh,0d0h,000h,000h,000h,022h	; b926  ....}......"
	defb 0c7h,07fh,0f7h,0f7h,07fh,0f7h,0f7h,0f4h,000h,000h,000h,000h	; b932  ............
	defb 0cfh,07fh,0f7h,0ffh,07fh,0f7h,0fdh,0fdh,000h,000h,000h,000h	; b93e  ............
	defb 0d7h,074h,087h,03fh,07ch,0f7h,0ffh,07fh,040h,000h,002h,015h	; b94a  .t.?|...@...
	defb 0f3h,052h,035h,0ffh,07dh,0f7h,0ffh,07fh,040h,000h,001h,051h	; b956  .R5.}...@..Q
	defb 0f6h,053h,0fdh,0ffh,07dh,0f7h,0fdh,0dfh,0d0h,000h,001h,004h	; b962  .S..}.......
	defb 0f1h,05fh,0f5h,0cfh,07fh,0f7h,0ffh,077h,0f4h,000h,000h,051h	; b96e  ._.....w...Q
	defb 0f7h,05fh,0f7h,047h,07fh,0f7h,0ffh,07dh,0fdh,000h,000h,000h	; b97a  ._.G...}....
	defb 0f7h,05fh,0f7h,0f7h,07fh,0f7h,0ffh,07dh,0fdh,000h,000h,000h	; b986  ._.....}....
	defb 03fh,05fh,0f7h,0f7h,077h,0f7h,0ffh,07fh,07dh,000h,000h,000h	; b992  ?_..w...}...
	defb 00fh,074h,0f7h,0fch,07dh,0f7h,0ffh,07fh,0ddh,010h,000h,000h	; b99e  .t..}.......
	defb 008h,07fh,0f7h,0fch,07dh,0f7h,0ffh,07fh,0ddh,010h,000h,000h	; b9aa  ....}.......
	defb 000h,07fh,0fdh,0fbh,07fh,0f7h,0ffh,07fh,0f5h,010h,000h,000h	; b9b6  ............
	defb 021h,07fh,0f5h,003h,04ch,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; b9c2  !...L.......
	defb 013h,07fh,0f5h,003h,077h,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; b9ce  ....w.......
	defb 013h,07fh,07dh,05fh,073h,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; b9da  ..}_s.......
	defb 083h,07fh,0f5h,0dfh,077h,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; b9e6  ....w.......
	defb 047h,07fh,0b7h,0f3h,07fh,037h,0cfh,07fh,0f4h,000h,000h,000h	; b9f2  G....7......
	defb 01fh,07fh,077h,0f7h,07fh,077h,0ddh,0dfh,0f5h,02ch,000h,000h	; b9fe  ..w..w...,..
	defb 07fh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f5h,014h,000h,000h	; ba0a  ............
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0a9h,014h,000h,000h	; ba16  ............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06ch,000h,000h	; ba22  .........l..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,068h,000h,000h	; ba2e  .........h..
	defb 0ffh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,06ch,000h,000h	; ba3a  .........l..
	defb 0ffh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,06ch,000h,000h	; ba46  .........l..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,068h,000h,000h	; ba52  .........h..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,06ch,000h,000h	; ba5e  .........l..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,054h,000h,000h	; ba6a  .........T..
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,014h,000h,000h	; ba76  UUUUUUUUU...
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f5h,02ch,000h,000h	; ba82  .........,..
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f5h,000h,000h,000h	; ba8e  ............
	defb 0ffh,076h,0b7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; ba9a  .v..........
	defb 0ffh,07ah,0b7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; baa6  .z..........
	defb 0ffh,077h,077h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bab2  .ww.........
	defb 0f3h,074h,077h,0f3h,07fh,0f7h,0c3h,07fh,0f4h,010h,000h,000h	; babe  .tw.........
	defb 0ffh,068h,0a7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; baca  .h..........
	defb 0ffh,0b7h,07ah,0ffh,07ch,037h,0ffh,070h,0f4h,000h,000h,000h	; bad6  ..z.|7.p....
	defb 0feh,086h,06eh,0bfh,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; bae2  ..n.........
	defb 0feh,025h,05bh,0bfh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; baee  .%[.........
	defb 0fbh,02ah,0abh,0efh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bafa  .*..........
	defb 0f8h,08ah,0b6h,0efh,07fh,0f7h,0ffh,07fh,004h,010h,000h,000h	; bb06  ............
	defb 0fbh,087h,0f6h,0efh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bb12  ............
	defb 0eah,09fh,0f6h,0a7h,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bb1e  ............
	defb 0fbh,09fh,0f6h,0e7h,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; bb2a  ............
	defb 0fbh,09fh,0f6h,0e7h,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bb36  ............
	defb 0fbh,09fh,0fbh,0e3h,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bb42  ............
	defb 0f2h,0efh,0fah,087h,07fh,0f7h,0c3h,07fh,0f4h,010h,000h,000h	; bb4e  ............
	defb 0feh,0fah,0aeh,087h,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bb5a  ............
	defb 0ffh,0beh,0fah,01fh,07ch,037h,0ffh,070h,0f4h,000h,000h,000h	; bb66  ....|7.p....
	defb 0ffh,06ah,0a8h,07fh,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; bb72  .j..........
	defb 0ffh,07ch,081h,07fh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bb7e  .|..........
	defb 0ffh,07dh,057h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; bb8a  .}W.........
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f5h,02ch,000h,000h	; bb96  .........,..
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f5h,014h,000h,000h	; bba2  ............
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0a9h,014h,000h,000h	; bbae  ............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06ch,000h,000h	; bbba  .........l..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,068h,000h,000h	; bbc6  .........h..
	defb 0ffh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,06ch,000h,000h	; bbd2  .........l..
	defb 0ffh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,06ch,000h,000h	; bbde  .........l..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,068h,000h,000h	; bbea  .........h..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,06ch,000h,000h	; bbf6  .........l..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,054h,000h,000h	; bc02  .........T..
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,014h,000h,000h	; bc0e  UUUUUUUUU...
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f5h,02ch,000h,000h	; bc1a  .........,..
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f5h,000h,000h,000h	; bc26  ............
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; bc32  ............
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,010h,000h,000h	; bc3e  ............
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bc4a  ............
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bc56  ............
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bc62  ............
	defb 0ffh,07fh,0f7h,0ffh,07fh,0f7h,0ffh,07fh,0f4h,000h,000h,000h	; bc6e  ............

; ----------------------------------------------------------------------
; DATOS pieza_sin_ficha: Un trozo de decorado de 48 puntos de ancho que no
;   esta en la tabla
;   0xbc7a..0xbd0a  (144 bytes)
DATA_pieza_sin_ficha:
	defb 015h,0aah,0eeh,094h,060h,000h,000h,000h,000h,000h,000h,000h	; bc7a  ....`.......
	defb 000h,02ah,0aah,020h,000h,000h,000h,000h,000h,000h,000h,000h	; bc86  .*. ........
	defb 000h,08ah,0aah,084h,000h,000h,000h,000h,000h,000h,000h,001h	; bc92  ............
	defb 009h,02ah,0aah,010h,000h,000h,000h,000h,000h,000h,000h,014h	; bc9e  .*..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h	; bcaa  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,050h,001h	; bcb6  ..........P.
	defb 023h,0aah,0a8h,020h,000h,000h,000h,000h,000h,005h,000h,014h	; bcc2  #.. ........
	defb 037h,0e2h,0a8h,000h,000h,000h,000h,000h,000h,050h,005h,000h	; bcce  7........P..
	defb 0a0h,08ah,0a8h,020h,000h,000h,000h,000h,004h,000h,050h,000h	; bcda  ... ......P.
	defb 000h,00ah,0a8h,000h,000h,000h,0d4h,000h,010h,005h,000h,000h	; bce6  ............
	defb 002h,02ah,080h,000h,000h,00fh,0fch,001h,000h,050h,000h,000h	; bcf2  .*.......P..
	defb 00ah,029h,080h,000h,000h,0ffh,0fch,004h,004h,000h,000h,000h	; bcfe  .)..........

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 0xFF
;   0xbd0a..0xc000  (758 bytes)
DATA_libre:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdfa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; befa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf0a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf1a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf2a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf3a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf4a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf5a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf6a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf7a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf8a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf9a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfaa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfda  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bffa
