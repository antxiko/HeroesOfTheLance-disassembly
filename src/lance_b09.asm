; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x09
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS pieza_2D_2: Pieza de decorado 0x2D: 48 x 82 puntos, dos bits por punto
;   (sigue)
;   0xa000..0xa228  (552 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x09: piezas de decorado =====
; ----------------------------------------------------------------------
DATA_pieza_2D_2:
	defb 001h,056h,040h,000h,000h,000h,000h,000h,000h,015h,069h,000h,002h,096h,080h,000h	; a000  .V@.......i.....
	defb 000h,000h,000h,000h,000h,00ah,05ah,000h,001h,0f5h,050h,000h,000h,000h,000h,000h	; a010  ......Z...P.....
	defb 000h,007h,0d5h,040h,000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h	; a020  ...@.iP.........
	defb 001h,05fh,040h,000h,000h,000h,000h,000h,000h,015h,0f4h,000h,001h,056h,040h,000h	; a030  ._@..........V@.
	defb 000h,000h,000h,000h,000h,015h,069h,000h,002h,096h,080h,000h,000h,000h,000h,000h	; a040  ......i.........
	defb 000h,00ah,05ah,000h,001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h	; a050  ..Z...P........@
	defb 000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h,001h,05fh,040h,000h	; a060  .iP.........._@.
	defb 000h,000h,000h,000h,000h,015h,0f4h,000h,001h,056h,040h,000h,000h,000h,000h,000h	; a070  .........V@.....
	defb 000h,015h,069h,000h,002h,096h,080h,000h,000h,000h,000h,000h,000h,00ah,05ah,000h	; a080  ..i...........Z.
	defb 001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h,000h,069h,050h,000h	; a090  ..P........@.iP.
	defb 000h,000h,000h,000h,000h,001h,095h,000h,001h,05fh,040h,000h,000h,000h,000h,000h	; a0a0  ........._@.....
	defb 000h,015h,0f4h,000h,001h,056h,040h,000h,000h,000h,000h,000h,000h,015h,069h,000h	; a0b0  .....V@.......i.
	defb 002h,096h,080h,000h,000h,000h,000h,000h,000h,00ah,05ah,000h,001h,0f5h,050h,000h	; a0c0  ..........Z...P.
	defb 000h,000h,000h,000h,000h,007h,0d5h,040h,000h,069h,050h,000h,000h,000h,000h,000h	; a0d0  .......@.iP.....
	defb 000h,001h,095h,000h,001h,05fh,040h,000h,000h,000h,000h,000h,000h,015h,0f4h,000h	; a0e0  ....._@.........
	defb 001h,056h,040h,000h,000h,000h,000h,000h,000h,015h,069h,000h,002h,096h,080h,000h	; a0f0  .V@.......i.....
	defb 000h,000h,000h,000h,000h,00ah,05ah,000h,001h,0f5h,050h,000h,000h,000h,000h,000h	; a100  ......Z...P.....
	defb 000h,007h,0d5h,040h,000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h	; a110  ...@.iP.........
	defb 001h,05fh,040h,000h,000h,000h,000h,000h,000h,015h,0f4h,000h,001h,056h,040h,000h	; a120  ._@..........V@.
	defb 000h,000h,000h,000h,000h,015h,069h,000h,002h,096h,080h,000h,000h,000h,000h,000h	; a130  ......i.........
	defb 000h,00ah,05ah,000h,001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h	; a140  ..Z...P........@
	defb 000h,069h,050h,000h,000h,000h,000h,000h,000h,001h,095h,000h,001h,05fh,044h,045h	; a150  .iP.........._DE
	defb 011h,015h,055h,055h,015h,055h,0f4h,000h,001h,056h,040h,000h,000h,000h,000h,000h	; a160  ..UU.U...V@.....
	defb 000h,015h,069h,000h,002h,096h,081h,011h,055h,055h,055h,055h,055h,00ah,05ah,000h	; a170  ..i.....UUUUU.Z.
	defb 001h,0f5h,050h,000h,000h,000h,000h,000h,000h,007h,0d5h,040h,000h,069h,050h,000h	; a180  ..P........@.iP.
	defb 000h,000h,000h,000h,000h,001h,095h,000h,000h,000h,001h,055h,055h,0a5h,0aah,0aah	; a190  ...........UU...
	defb 0a9h,000h,000h,000h,005h,065h,064h,045h,056h,0aah,0aah,0aah,0a2h,045h,096h,040h	; a1a0  .....edEV....E.@
	defb 015h,065h,065h,000h,000h,000h,000h,000h,000h,055h,096h,050h,023h,09eh,058h,06ah	; a1b0  .ee......U.P#.Xj
	defb 0afh,0ffh,0ffh,0ffh,0ffh,09eh,079h,080h,015h,065h,065h,055h,0aah,06ah,06ah,0a6h	; a1c0  ......y..eeU.jj.
	defb 069h,055h,096h,050h,023h,09eh,059h,051h,0aah,09ah,09ah,06ah,0a9h,09eh,079h,090h	; a1d0  iU.P#.YQ...j..y.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0feh,0fbh,0ffh	; a1e0  ................
	defb 0abh,0fbh,0bbh,0feh,0efh,0eeh,0fbh,0b9h,07ah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a1f0  ........z.......
	defb 0aah,09ah,0abh,0aah,0aeh,06ah,0aah,0abh,06ah,0aah,0aah,0aah,0aeh,06ah,0abh,06bh	; a200  .....j..j....j.k
	defb 06ah,0a9h,0aah,0bfh,06ah,0aah,0aah,0a2h,01ah,0aah,0a9h,046h,09ah,05ah,06ah,0e6h	; a210  j...j......F.Zj.
	defb 0bah,0aah,0a5h,096h,06ah,0aah,0e9h,0a5h	; a220  ....j...

; ----------------------------------------------------------------------
; DATOS pieza_2E: Pieza de decorado 0x2E: 48 x 28 puntos, dos bits por punto
;   0xa228..0xa378  (336 bytes)
DATA_pieza_2E:
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; a228  ............
	defb 004h,060h,011h,050h,004h,050h,011h,040h,061h,040h,014h,051h	; a234  .`.P.P.@a@.Q
	defb 001h,000h,018h,010h,018h,010h,010h,000h,060h,040h,018h,010h	; a240  ........`@..
	defb 010h,040h,028h,040h,011h,000h,044h,001h,084h,000h,061h,001h	; a24c  .@(@..D...a.
	defb 001h,000h,011h,010h,000h,000h,010h,000h,048h,040h,011h,011h	; a258  ........H@..
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; a264  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a270  ............
	defb 000h,005h,040h,015h,010h,014h,000h,051h,000h,054h,040h,015h	; a27c  ..@....Q.T@.
	defb 050h,019h,000h,044h,040h,01ah,001h,010h,001h,054h,000h,054h	; a288  P..D@....T.T
	defb 000h,058h,050h,058h,040h,052h,001h,064h,045h,081h,011h,061h	; a294  .XPX@R.dE..a
	defb 010h,062h,000h,060h,001h,010h,001h,090h,006h,014h,001h,084h	; a2a0  .b.`........
	defb 040h,041h,000h,040h,000h,000h,001h,004h,004h,001h,001h,000h	; a2ac  @A.@........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2b8  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a2c4  ............
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; a2d0  ............
	defb 004h,050h,011h,054h,006h,050h,004h,000h,051h,000h,014h,051h	; a2dc  .P.T.P..Q..Q
	defb 001h,000h,018h,010h,016h,010h,091h,004h,051h,040h,018h,010h	; a2e8  ........Q@..
	defb 010h,040h,018h,040h,011h,000h,044h,001h,044h,000h,061h,000h	; a2f4  .@.@..D.D.a.
	defb 001h,000h,011h,010h,000h,000h,010h,004h,044h,000h,011h,010h	; a300  ........D...
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; a30c  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a318  ............
	defb 000h,005h,040h,001h,040h,014h,000h,051h,000h,054h,040h,014h	; a324  ..@.@..Q.T@.
	defb 050h,011h,000h,044h,005h,015h,001h,010h,001h,054h,000h,054h	; a330  P..D.....T.T
	defb 010h,054h,050h,055h,004h,051h,001h,0a4h,045h,085h,011h,060h	; a33c  .TPU.Q..E..`
	defb 010h,061h,000h,010h,001h,010h,001h,090h,006h,044h,001h,044h	; a348  .a.......D.D
	defb 010h,041h,000h,054h,000h,000h,002h,004h,004h,001h,001h,000h	; a354  .A.T........
	defb 000h,000h,000h,014h,000h,000h,000h,000h,000h,000h,000h,000h	; a360  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a36c  ............

; ----------------------------------------------------------------------
; DATOS pieza_2F: Pieza de decorado 0x2F: 48 x 64 puntos, dos bits por punto
;   0xa378..0xa678  (768 bytes)
DATA_pieza_2F:
	defb 015h,015h,055h,045h,095h,055h,065h,055h,055h,055h,055h,015h	; a378  ..UE.UeUUUU.
	defb 000h,0aah,0aah,0aah,0a9h,0aah,0aah,0aah,0aah,0aah,0a8h,000h	; a384  ............
	defb 056h,06bh,07fh,095h,07fh,0e5h,055h,0feh,055h,07fh,099h,065h	; a390  Vk....U.U..e
	defb 056h,095h,0a9h,095h,0eah,065h,05ah,096h,057h,0e9h,098h,0a6h	; a39c  V....eZ.W...
	defb 056h,0b5h,0e5h,055h,0b9h,055h,05eh,055h,057h,095h,058h,0b6h	; a3a8  V..U.U^UW.X.
	defb 056h,0d5h,0e5h,055h,0b9h,055h,05eh,055h,057h,095h,058h,0d9h	; a3b4  V..U.U^UW.X.
	defb 056h,095h,0e5h,081h,079h,065h,056h,056h,055h,0a5h,094h,015h	; a3c0  V...yeVVU...
	defb 056h,0afh,03fh,0e5h,03fh,0ffh,0ffh,0fdh,05fh,0ffh,0e8h,015h	; a3cc  V.?.?..._...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a3d8  ............
	defb 045h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h	; a3e4  EP..........
	defb 059h,05eh,079h,020h,000h,000h,000h,000h,008h,0e7h,096h,019h	; a3f0  Y^y ........
	defb 055h,055h,065h,050h,044h,014h,050h,041h,045h,059h,055h,015h	; a3fc  UUePD.PAEYU.
	defb 065h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; a408  e@..........
	defb 055h,009h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,015h	; a414  U.........`.
	defb 014h,049h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,005h	; a420  .I........`.
	defb 000h,009h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,000h	; a42c  ..........`.
	defb 054h,009h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,026h	; a438  T.........`&
	defb 055h,065h,054h,000h,000h,000h,000h,000h,000h,005h,050h,059h	; a444  UeT.......PY
	defb 055h,090h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0b6h	; a450  U...........
	defb 056h,0b0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d5h	; a45c  V...........
	defb 056h,0d9h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,015h	; a468  V.........`.
	defb 056h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,005h	; a474  VY........`.
	defb 001h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,000h	; a480  .Y........`.
	defb 046h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,055h	; a48c  FY........`U
	defb 019h,055h,054h,000h,000h,000h,000h,000h,000h,005h,051h,099h	; a498  .UT.......Q.
	defb 015h,050h,000h,000h,000h,000h,000h,000h,000h,000h,001h,065h	; a4a4  .P.........e
	defb 065h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,056h	; a4b0  eP.........V
	defb 055h,019h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,065h	; a4bc  U.........`e
	defb 005h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,015h	; a4c8  .Y........`.
	defb 000h,009h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,000h	; a4d4  ..........`.
	defb 054h,0a9h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,065h	; a4e0  T.........`e
	defb 096h,0e5h,054h,000h,000h,000h,000h,000h,000h,005h,050h,09bh	; a4ec  ..T.......P.
	defb 067h,090h,000h,000h,000h,000h,000h,000h,000h,000h,000h,09dh	; a4f8  g...........
	defb 056h,060h,000h,000h,000h,000h,000h,000h,000h,000h,002h,0e5h	; a504  V`..........
	defb 056h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,062h,019h	; a510  VY........b.
	defb 055h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,015h	; a51c  UY........`.
	defb 000h,009h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,000h	; a528  ..........`.
	defb 056h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,055h	; a534  VY........`U
	defb 059h,055h,054h,000h,000h,000h,000h,000h,000h,005h,051h,099h	; a540  YUT.......Q.
	defb 055h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,065h	; a54c  UP.........e
	defb 065h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,056h	; a558  eP.........V
	defb 055h,019h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,065h	; a564  U.........`e
	defb 055h,059h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,015h	; a570  UY........`.
	defb 000h,009h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,000h	; a57c  ..........`.
	defb 054h,069h,098h,000h,000h,000h,000h,000h,000h,00ah,060h,065h	; a588  Ti........`e
	defb 0a5h,065h,054h,000h,000h,000h,000h,000h,000h,005h,050h,0a7h	; a594  .eT.......P.
	defb 066h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,099h	; a5a0  fP..........
	defb 011h,09ah,0aah,09ah,0aah,0a6h,066h,0aah,0aah,0aah,0aah,0e5h	; a5ac  ......f.....
	defb 055h,05ah,0aah,0a6h,0a9h,0aah,0aah,0aah,0a5h,06ah,0aah,065h	; a5b8  UZ.......j.e
	defb 065h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a5c4  eUUUUUUUUUUU
	defb 000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h	; a5d0  ............
	defb 055h,052h,0d9h,041h,095h,0cah,095h,044h,069h,094h,079h,055h	; a5dc  UR.A...Di.yU
	defb 059h,056h,0b9h,055h,095h,056h,065h,055h,095h,065h,079h,099h	; a5e8  YV.U.VeU.ey.
	defb 055h,052h,079h,05ah,0d5h,05ah,065h,056h,059h,096h,065h,05eh	; a5f4  URyZ.ZeVY.e^
	defb 065h,043h,099h,05bh,055h,055h,095h,05ah,055h,056h,056h,055h	; a600  eC.[UU.ZUVVU
	defb 055h,001h,08dh,059h,054h,059h,095h,056h,055h,066h,076h,065h	; a60c  U..YTY.VUfve
	defb 014h,040h,013h,055h,055h,055h,095h,055h,055h,055h,055h,055h	; a618  .@.UUU.UUUUU
	defb 000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,020h,008h	; a624  .......... .
	defb 015h,055h,080h,041h,052h,065h,0d4h,044h,000h,095h,055h,055h	; a630  .U.ARe.D..UU
	defb 055h,057h,041h,006h,096h,055h,099h,051h,002h,065h,065h,055h	; a63c  UWA..U.Q.eeU
	defb 065h,097h,091h,054h,057h,066h,076h,015h,010h,066h,064h,099h	; a648  e..TWfv..fd.
	defb 011h,057h,090h,065h,08bh,055h,066h,056h,011h,065h,055h,055h	; a654  .W.e.UfV.eUU
	defb 015h,056h,071h,09ch,05bh,055h,0deh,054h,052h,065h,064h,059h	; a660  .Vq.[U.TRedY
	defb 045h,04ch,071h,010h,0d1h,011h,064h,045h,041h,055h,015h,054h	; a66c  ELq...dEAU.T

; ----------------------------------------------------------------------
; DATOS pieza_30: Pieza de decorado 0x30: 24 x 58 puntos, dos bits por punto
;   0xa678..0xa7d4  (348 bytes)
DATA_pieza_30:
	defb 080h,000h,000h,000h,000h,001h	; a678
	defb 080h,000h,000h,000h,000h,001h	; a67e
	defb 080h,040h,000h,000h,004h,001h	; a684
	defb 080h,000h,000h,000h,000h,001h	; a68a
	defb 080h,040h,000h,000h,004h,001h	; a690
	defb 080h,040h,000h,000h,000h,001h	; a696
	defb 080h,000h,000h,000h,004h,001h	; a69c
	defb 080h,040h,000h,010h,004h,001h	; a6a2
	defb 080h,000h,000h,000h,040h,001h	; a6a8
	defb 080h,040h,000h,001h,044h,001h	; a6ae
	defb 080h,000h,050h,040h,000h,001h	; a6b4
	defb 080h,000h,014h,001h,050h,001h	; a6ba
	defb 080h,000h,004h,010h,014h,001h	; a6c0
	defb 080h,000h,051h,000h,000h,011h	; a6c6
	defb 080h,005h,050h,010h,004h,015h	; a6cc
	defb 080h,00ah,051h,000h,001h,001h	; a6d2
	defb 080h,026h,041h,054h,001h,001h	; a6d8
	defb 082h,0a5h,044h,045h,001h,001h	; a6de
	defb 082h,054h,004h,004h,014h,001h	; a6e4
	defb 086h,050h,000h,001h,004h,041h	; a6ea
	defb 081h,045h,044h,000h,054h,041h	; a6f0
	defb 081h,000h,000h,001h,044h,011h	; a6f6
	defb 080h,000h,000h,000h,040h,011h	; a6fc
	defb 080h,080h,010h,000h,040h,0a1h	; a702
	defb 080h,000h,051h,004h,00ah,0a1h	; a708
	defb 080h,001h,054h,010h,02ah,081h	; a70e
	defb 080h,001h,004h,042h,0aah,091h	; a714
	defb 081h,011h,010h,05bh,0bch,051h	; a71a
	defb 080h,015h,050h,0ffh,0f5h,011h	; a720
	defb 085h,014h,054h,0dfh,0f5h,051h	; a726
	defb 080h,010h,054h,0feh,055h,051h	; a72c
	defb 080h,012h,005h,0eeh,055h,041h	; a732
	defb 080h,00ah,001h,0fah,054h,011h	; a738
	defb 080h,01ah,001h,0deh,050h,011h	; a73e
	defb 080h,008h,015h,0aah,044h,065h	; a744
	defb 080h,000h,014h,000h,045h,095h	; a74a
	defb 080h,000h,000h,001h,015h,095h	; a750
	defb 080h,000h,015h,050h,00ah,055h	; a756
	defb 080h,000h,05ah,000h,026h,095h	; a75c
	defb 080h,001h,055h,000h,02eh,0d5h	; a762
	defb 084h,005h,096h,000h,06fh,0d1h	; a768
	defb 081h,085h,095h,051h,07fh,001h	; a76e
	defb 081h,080h,026h,055h,0bch,007h	; a774
	defb 046h,020h,081h,065h,0f2h,004h	; a77a
	defb 012h,020h,005h,0d4h,070h,011h	; a780
	defb 000h,088h,017h,094h,014h,051h	; a786
	defb 04ah,04eh,00bh,094h,015h,051h	; a78c
	defb 009h,0eeh,086h,055h,010h,004h	; a792
	defb 046h,0f0h,06eh,055h,055h,044h	; a798
	defb 012h,0f4h,0e9h,065h,056h,044h	; a79e
	defb 011h,0c4h,055h,09fh,05ah,044h	; a7a4
	defb 012h,0c4h,096h,06ch,019h,044h	; a7aa
	defb 050h,0c4h,008h,0f5h,00eh,045h	; a7b0
	defb 010h,00ch,0efh,054h,0b7h,091h	; a7b6
	defb 010h,00ch,0ffh,002h,0f4h,0e5h	; a7bc
	defb 0aah,00bh,0f2h,0aah,0f2h,0aah	; a7c2
	defb 055h,065h,0d5h,057h,0c5h,059h	; a7c8
	defb 065h,095h,055h,057h,055h,096h	; a7ce

; ----------------------------------------------------------------------
; DATOS pieza_31: Pieza de decorado 0x31: 48 x 24 puntos, dos bits por punto
;   0xa7d4..0xa8f4  (288 bytes)
DATA_pieza_31:
	defb 000h,005h,098h,000h,000h,000h,000h,000h,000h,009h,0a0h,000h	; a7d4  ............
	defb 000h,009h,008h,000h,000h,000h,000h,000h,000h,009h,050h,000h	; a7e0  ..........P.
	defb 000h,009h,044h,000h,000h,000h,000h,000h,000h,00ah,060h,014h	; a7ec  ..D.......`.
	defb 055h,059h,098h,000h,000h,000h,000h,000h,000h,009h,090h,055h	; a7f8  UY.........U
	defb 055h,055h,054h,000h,000h,000h,000h,000h,000h,005h,050h,016h	; a804  UUT.......P.
	defb 055h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h	; a810  UP..........
	defb 000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a81c  ............
	defb 040h,005h,091h,000h,000h,000h,000h,000h,000h,009h,090h,000h	; a828  @...........
	defb 000h,009h,084h,000h,000h,000h,000h,000h,000h,009h,0a0h,000h	; a834  ............
	defb 000h,009h,090h,000h,000h,000h,000h,000h,000h,005h,0a0h,000h	; a840  ............
	defb 055h,049h,0a4h,000h,000h,000h,000h,000h,000h,009h,0a0h,026h	; a84c  UI.........&
	defb 0a5h,055h,054h,000h,000h,000h,000h,000h,000h,005h,050h,099h	; a858  .UT.......P.
	defb 055h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,019h	; a864  U ..........
	defb 091h,06ah,0eeh,09eh,0aeh,0a6h,066h,0aah,0aah,0aah,0aah,099h	; a870  .j....f.....
	defb 095h,06ah,0aeh,0e6h,0a9h,0aah,09fh,0aah,0a4h,06ah,05ah,095h	; a87c  .j.......jZ.
	defb 044h,015h,055h,055h,055h,055h,055h,055h,055h,054h,005h,005h	; a888  D.UUUUUUUT..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a894  ............
	defb 004h,007h,05dh,055h,019h,044h,047h,054h,05fh,055h,015h,055h	; a8a0  ..]U.DGT_U.U
	defb 058h,024h,066h,065h,059h,080h,00fh,0d5h,0a6h,095h,069h,099h	; a8ac  X$feY.....i.
	defb 050h,0d5h,06dh,065h,079h,061h,025h,095h,0b5h,095h,06dh,065h	; a8b8  P.meya%...me
	defb 012h,068h,06dh,095h,066h,044h,099h,0d6h,0d9h,055h,0b6h,055h	; a8c4  .hm.fD...U.U
	defb 051h,095h,06eh,065h,055h,051h,065h,0d5h,099h,095h,066h,065h	; a8d0  Q.neUQe...fe
	defb 055h,089h,055h,054h,059h,055h,056h,075h,055h,055h,055h,055h	; a8dc  U.UTYUVuUUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a8e8  ............

; ----------------------------------------------------------------------
; DATOS pieza_32: Pieza de decorado 0x32: 48 x 9 puntos, dos bits por punto
;   0xa8f4..0xa960  (108 bytes)
DATA_pieza_32:
	defb 0e8h,03fh,0a0h,0feh,08fh,0fah,03fh,0a0h,0feh,083h,0fah,03fh	; a8f4  .?....?....?
	defb 0a5h,0eah,097h,0aah,05eh,0a5h,0eah,097h,0aah,05eh,0a9h,079h	; a900  ....^....^.y
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a90c  UUUUUUUUUUUU
	defb 07ah,067h,0a9h,09eh,0a6h,07ah,065h,0eah,067h,0a9h,09eh,099h	; a918  zg...ze.g...
	defb 07ah,097h,0aah,05eh,069h,07ah,097h,06ah,057h,0aah,059h,0a5h	; a924  z..^iz.jW.Y.
	defb 055h,055h,050h,055h,055h,055h,055h,055h,055h,041h,055h,055h	; a930  UUPUUUUUUAUU
	defb 09ah,066h,044h,06ah,0aah,099h,0aah,09ah,09ah,055h,0aah,066h	; a93c  .fDj.....U.f
	defb 0aah,065h,06ah,096h,06ah,0a9h,06ah,06ah,0a6h,095h,099h,099h	; a948  .ej.j.jj....
	defb 099h,096h,056h,09ah,066h,059h,065h,099h,065h,066h,069h,099h	; a954  ..V.fYe.efi.

; ----------------------------------------------------------------------
; DATOS pieza_33: Pieza de decorado 0x33: 24 x 9 puntos, dos bits por punto
;   0xa960..0xa996  (54 bytes)
DATA_pieza_33:
	defb 0e8h,03fh,055h,040h,000h,000h	; a960
	defb 0a5h,0e9h,044h,000h,000h,000h	; a966
	defb 055h,055h,044h,040h,000h,000h	; a96c
	defb 07ah,067h,0a5h,000h,000h,000h	; a972
	defb 07ah,097h,095h,040h,000h,000h	; a978
	defb 055h,054h,010h,010h,000h,000h	; a97e
	defb 09ah,066h,040h,010h,000h,000h	; a984
	defb 0aah,065h,048h,010h,000h,000h	; a98a
	defb 099h,096h,056h,000h,000h,000h	; a990

; ----------------------------------------------------------------------
; DATOS pieza_34: Pieza de decorado 0x34: 24 x 9 puntos, dos bits por punto
;   0xa996..0xa9cc  (54 bytes)
DATA_pieza_34:
	defb 000h,000h,004h,007h,0fah,03fh	; a996
	defb 000h,000h,000h,01eh,0a9h,079h	; a99c
	defb 000h,000h,004h,045h,055h,055h	; a9a2
	defb 000h,000h,004h,069h,09eh,099h	; a9a8
	defb 000h,000h,000h,06ah,059h,0a5h	; a9ae
	defb 000h,000h,011h,011h,055h,055h	; a9b4
	defb 000h,000h,054h,011h,0aah,066h	; a9ba
	defb 000h,000h,004h,051h,099h,099h	; a9c0
	defb 000h,000h,045h,042h,069h,099h	; a9c6

; ----------------------------------------------------------------------
; DATOS pieza_35: Pieza de decorado 0x35: 36 x 19 puntos, dos bits por punto
;   0xa9cc..0xaa77  (171 bytes)
DATA_pieza_35:
	defb 000h,000h,004h,055h,040h,000h,000h,000h,000h	; a9cc  ...U@....
	defb 000h,000h,001h,011h,054h,000h,000h,000h,000h	; a9d5  ....T....
	defb 000h,000h,055h,010h,001h,000h,000h,000h,000h	; a9de  ..U......
	defb 000h,000h,015h,044h,040h,000h,000h,000h,000h	; a9e7  ...D@....
	defb 000h,000h,014h,044h,040h,000h,000h,000h,000h	; a9f0  ...D@....
	defb 000h,000h,011h,044h,040h,000h,000h,000h,000h	; a9f9  ...D@....
	defb 000h,005h,051h,044h,044h,050h,000h,000h,000h	; aa02  ..QDDP...
	defb 000h,005h,051h,004h,010h,004h,000h,000h,000h	; aa0b  ..Q......
	defb 000h,005h,041h,050h,000h,004h,000h,000h,000h	; aa14  ..AP.....
	defb 000h,055h,001h,055h,000h,000h,0a8h,040h,000h	; aa1d  .U.U...@.
	defb 001h,055h,045h,010h,040h,000h,0bah,005h,000h	; aa26  .UE.@....
	defb 005h,055h,054h,050h,011h,002h,0bah,0a1h,040h	; aa2f  .UTP....@
	defb 011h,011h,001h,095h,000h,00ah,0e9h,068h,000h	; aa38  .......h.
	defb 041h,040h,016h,055h,045h,02bh,0b5h,05ah,000h	; aa41  A@.UE+.Z.
	defb 000h,000h,015h,045h,050h,02eh,0e5h,055h,080h	; aa4a  ...EP..U.
	defb 000h,000h,056h,055h,050h,0aeh,0e5h,055h,040h	; aa53  ..VUP..U@
	defb 000h,000h,054h,010h,015h,0afh,055h,015h,040h	; aa5c  ..T...U.@
	defb 000h,005h,065h,055h,055h,0a5h,055h,055h,054h	; aa65  ..eUU.UUT
	defb 000h,000h,059h,056h,056h,055h,055h,050h,015h	; aa6e  ..YVVUUP.

; ----------------------------------------------------------------------
; DATOS pieza_36: Pieza de decorado 0x36: 24 x 15 puntos, dos bits por punto
;   0xaa77..0xaad1  (90 bytes)
DATA_pieza_36:
	defb 000h,000h,000h,001h,000h,000h	; aa77
	defb 000h,000h,000h,0f1h,040h,000h	; aa7d
	defb 000h,000h,02ah,0b9h,040h,000h	; aa83
	defb 000h,000h,0fbh,0eeh,0d0h,000h	; aa89
	defb 000h,000h,0aeh,0bah,0d0h,014h	; aa8f
	defb 000h,000h,0efh,0efh,0b4h,054h	; aa95
	defb 000h,000h,0aeh,0bah,0e4h,055h	; aa9b
	defb 000h,002h,0fbh,0efh,0b5h,055h	; aaa1
	defb 000h,043h,0aeh,0bah,0e5h,055h	; aaa7
	defb 001h,04eh,0fbh,0efh,0f5h,055h	; aaad
	defb 001h,05bh,0beh,0fdh,055h,055h	; aab3
	defb 005h,05ah,0efh,0d5h,0a9h,045h	; aab9
	defb 015h,05bh,0f5h,06ah,0a9h,095h	; aabf
	defb 015h,0f9h,056h,0aah,0a5h,055h	; aac5
	defb 057h,056h,0aah,0bah,0a5h,055h	; aacb

; ----------------------------------------------------------------------
; DATOS pieza_37: Pieza de decorado 0x37: 24 x 16 puntos, dos bits por punto
;   0xaad1..0xab31  (96 bytes)
DATA_pieza_37:
	defb 000h,000h,014h,000h,000h,000h	; aad1
	defb 000h,000h,035h,000h,000h,000h	; aad7
	defb 000h,000h,0f5h,050h,000h,000h	; aadd
	defb 000h,002h,0f5h,054h,000h,000h	; aae3
	defb 000h,003h,0b8h,055h,000h,000h	; aae9
	defb 000h,00ah,0b4h,051h,050h,000h	; aaef
	defb 000h,00bh,0b6h,015h,054h,000h	; aaf5
	defb 000h,036h,099h,0e1h,044h,000h	; aafb
	defb 000h,0feh,05bh,0dch,004h,000h	; ab01
	defb 000h,0a5h,05bh,0bdh,005h,000h	; ab07
	defb 003h,0a6h,02ah,0dah,0b5h,000h	; ab0d
	defb 003h,0a6h,0ffh,0fch,005h,000h	; ab13
	defb 002h,0eeh,0efh,0ffh,0f0h,040h	; ab19
	defb 001h,0afh,0d9h,0ffh,0ffh,050h	; ab1f
	defb 052h,0abh,0afh,09eh,0bdh,004h	; ab25
	defb 015h,0ddh,0d5h,0ffh,0ffh,045h	; ab2b

; ----------------------------------------------------------------------
; DATOS pieza_38: Pieza de decorado 0x38: 12 x 7 puntos, dos bits por punto
;   0xab31..0xab46  (21 bytes)
DATA_pieza_38:
	defb 045h,008h,014h	; ab31
	defb 041h,0a6h,015h	; ab34
	defb 001h,06eh,051h	; ab37
	defb 046h,0d6h,044h	; ab3a
	defb 045h,0d9h,051h	; ab3d
	defb 045h,0b5h,050h	; ab40
	defb 001h,055h,044h	; ab43

; ----------------------------------------------------------------------
; DATOS pieza_39: Pieza de decorado 0x39: 12 x 8 puntos, dos bits por punto
;   0xab46..0xab5e  (24 bytes)
DATA_pieza_39:
	defb 03eh,050h,004h	; ab46
	defb 07fh,098h,055h	; ab49
	defb 06fh,0e5h,046h	; ab4c
	defb 06bh,07ah,051h	; ab4f
	defb 04ah,0d9h,044h	; ab52
	defb 055h,095h,051h	; ab55
	defb 055h,054h,051h	; ab58
	defb 011h,050h,004h	; ab5b

; ----------------------------------------------------------------------
; DATOS pieza_3A: Pieza de decorado 0x3A: 24 x 13 puntos, dos bits por punto
;   0xab5e..0xabac  (78 bytes)
DATA_pieza_3A:
	defb 050h,040h,015h,014h,000h,044h	; ab5e
	defb 009h,0a1h,026h,068h,001h,000h	; ab64
	defb 046h,055h,02dh,064h,008h,054h	; ab6a
	defb 066h,0f0h,02fh,0fdh,002h,044h	; ab70
	defb 06bh,0b0h,01bh,0ffh,0f0h,051h	; ab76
	defb 07fh,0b8h,03fh,0ffh,0f9h,010h	; ab7c
	defb 00fh,0a8h,0fbh,0eeh,0fch,004h	; ab82
	defb 03fh,0adh,0ebh,0feh,0feh,040h	; ab88
	defb 076h,0f9h,0eah,0afh,0fah,005h	; ab8e
	defb 0aah,0a5h,0b6h,0aah,0a8h,000h	; ab94
	defb 08ah,050h,036h,06ah,091h,000h	; ab9a
	defb 016h,040h,01dh,0a9h,065h,000h	; aba0
	defb 000h,000h,001h,055h,054h,014h	; aba6

; ----------------------------------------------------------------------
; DATOS pieza_3B: Pieza de decorado 0x3B: 12 x 70 puntos, dos bits por punto
;   0xabac..0xac7e  (210 bytes)
DATA_pieza_3B:
	defb 000h,000h,000h	; abac
	defb 005h,055h,055h	; abaf
	defb 059h,0a4h,066h	; abb2
	defb 056h,07dh,06dh	; abb5
	defb 066h,064h,06dh	; abb8
	defb 057h,065h,066h	; abbb
	defb 017h,065h,055h	; abbe
	defb 000h,030h,000h	; abc1
	defb 054h,079h,09dh	; abc4
	defb 055h,079h,0fdh	; abc7
	defb 055h,0b6h,06dh	; abca
	defb 055h,0b6h,074h	; abcd
	defb 055h,0b6h,074h	; abd0
	defb 054h,075h,055h	; abd3
	defb 000h,000h,000h	; abd6
	defb 045h,075h,075h	; abd9
	defb 059h,0b4h,066h	; abdc
	defb 056h,075h,06dh	; abdf
	defb 066h,074h,06dh	; abe2
	defb 056h,075h,066h	; abe5
	defb 015h,055h,05dh	; abe8
	defb 000h,030h,030h	; abeb
	defb 054h,079h,0b5h	; abee
	defb 055h,076h,075h	; abf1
	defb 055h,0b6h,075h	; abf4
	defb 055h,0beh,05ch	; abf7
	defb 055h,0b6h,05ch	; abfa
	defb 054h,075h,05dh	; abfd
	defb 000h,000h,00ch	; ac00
	defb 045h,0e5h,05dh	; ac03
	defb 01ah,069h,06eh	; ac06
	defb 016h,065h,0edh	; ac09
	defb 065h,0b5h,0edh	; ac0c
	defb 055h,095h,0e7h	; ac0f
	defb 005h,065h,0f9h	; ac12
	defb 000h,02bh,030h	; ac15
	defb 054h,05dh,0b6h	; ac18
	defb 095h,067h,05fh	; ac1b
	defb 065h,0aeh,0e7h	; ac1e
	defb 055h,0adh,0dfh	; ac21
	defb 055h,0dah,0dbh	; ac24
	defb 054h,066h,0d7h	; ac27
	defb 000h,0a2h,0c8h	; ac2a
	defb 055h,0d5h,099h	; ac2d
	defb 059h,0a4h,07ah	; ac30
	defb 056h,0d5h,079h	; ac33
	defb 066h,074h,065h	; ac36
	defb 056h,065h,066h	; ac39
	defb 055h,055h,079h	; ac3c
	defb 000h,000h,008h	; ac3f
	defb 054h,069h,0d9h	; ac42
	defb 0a5h,06eh,055h	; ac45
	defb 065h,0a6h,075h	; ac48
	defb 011h,0a6h,074h	; ac4b
	defb 075h,0b6h,0d4h	; ac4e
	defb 064h,065h,0f5h	; ac51
	defb 030h,020h,0c0h	; ac54
	defb 075h,075h,0d5h	; ac57
	defb 059h,0a5h,0e6h	; ac5a
	defb 0d6h,0b5h,0edh	; ac5d
	defb 0e6h,064h,075h	; ac60
	defb 0d6h,065h,0e6h	; ac63
	defb 0d5h,065h,0fdh	; ac66
	defb 000h,083h,033h	; ac69
	defb 054h,09dh,0b7h	; ac6c
	defb 065h,0a7h,077h	; ac6f
	defb 0b5h,0aeh,077h	; ac72
	defb 0d9h,0b7h,074h	; ac75
	defb 065h,096h,074h	; ac78
	defb 044h,055h,055h	; ac7b

; ----------------------------------------------------------------------
; DATOS pieza_3C: Pieza de decorado 0x3C: 48 x 56 puntos, dos bits por punto
;   0xac7e..0xaf1e  (672 bytes)
DATA_pieza_3C:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac7e  ............
	defb 045h,055h,025h,050h,069h,055h,055h,054h,055h,055h,015h,055h	; ac8a  EU%PiUUTUU.U
	defb 059h,095h,05dh,055h,059h,0a5h,099h,0a5h,0a6h,095h,069h,099h	; ac96  Y.]UY.....i.
	defb 056h,055h,09dh,044h,0a9h,065h,05dh,055h,0b5h,095h,06dh,065h	; aca2  VU.D.e]U..me
	defb 065h,094h,099h,056h,096h,055h,065h,096h,0d9h,055h,0b6h,055h	; acae  e..V.Ue..U.U
	defb 056h,054h,05dh,056h,055h,051h,059h,055h,099h,095h,066h,065h	; acba  VT]VUQYU..fe
	defb 015h,055h,059h,055h,059h,055h,05dh,055h,055h,055h,055h,055h	; acc6  .UYUYU]UUUUU
	defb 000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acd2  ............
	defb 054h,04ah,0adh,016h,054h,069h,05dh,0a6h,042h,055h,055h,066h	; acde  TJ..Ti].BUUf
	defb 055h,06eh,059h,067h,055h,059h,09ah,065h,055h,0a6h,055h,099h	; acea  UnYgUY.eU.U.
	defb 055h,0b9h,095h,075h,055h,099h,09ah,0d6h,056h,095h,056h,0a6h	; acf6  U..uU...V.V.
	defb 055h,0a6h,05dh,095h,092h,065h,05fh,065h,055h,0b5h,052h,0e5h	; ad02  U.]..e_eU.R.
	defb 055h,0a5h,095h,059h,091h,059h,099h,059h,056h,0d5h,052h,055h	; ad0e  U..Y.Y.YV.RU
	defb 054h,055h,099h,055h,055h,055h,055h,055h,056h,055h,055h,055h	; ad1a  TU.UUUUUVUUU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h	; ad26  ............
	defb 045h,055h,076h,054h,059h,055h,015h,054h,0a6h,005h,055h,055h	; ad32  EUvTYU.T..UU
	defb 01ah,055h,0a6h,055h,099h,0a5h,05dh,095h,099h,056h,069h,099h	; ad3e  .U.U..]..Vi.
	defb 015h,095h,099h,095h,0a9h,065h,099h,055h,09bh,05ah,06dh,065h	; ad4a  .....e.U.Zme
	defb 065h,094h,09dh,055h,066h,055h,095h,056h,056h,056h,076h,056h	; ad56  e..UfU.VVVvV
	defb 055h,094h,059h,045h,0a5h,055h,09fh,055h,057h,059h,0a6h,065h	; ad62  U.YE.U.UWY.e
	defb 005h,055h,004h,0d5h,059h,055h,057h,055h,057h,055h,095h,055h	; ad6e  .U..YUWUWU.U
	defb 000h,000h,030h,000h,000h,000h,008h,000h,000h,000h,000h,000h	; ad7a  ..0.........
	defb 054h,049h,095h,015h,054h,065h,055h,0a6h,055h,099h,055h,065h	; ad86  TI..TeU.U.Ue
	defb 095h,056h,055h,06eh,065h,05bh,05eh,065h,056h,065h,055h,09bh	; ad92  .VUne[^eVeU.
	defb 065h,0a5h,051h,065h,075h,099h,066h,0d6h,05ah,0d5h,056h,09dh	; ad9e  e.Qeu.f.Z.V.
	defb 055h,097h,055h,066h,053h,059h,09fh,065h,05bh,055h,052h,0e5h	; adaa  U.UfSY.e[UR.
	defb 055h,097h,051h,055h,071h,055h,0bdh,059h,059h,055h,012h,059h	; adb6  U.QUqU.YYU.Y
	defb 054h,055h,05dh,059h,077h,055h,07dh,055h,055h,055h,055h,055h	; adc2  TU]YwU}UUUUU
	defb 000h,000h,000h,000h,000h,008h,000h,000h,002h,000h,000h,000h	; adce  ............
	defb 055h,054h,039h,094h,079h,0d5h,01ah,053h,097h,00ah,055h,055h	; adda  UT9.y..S..UU
	defb 059h,065h,05dh,055h,079h,0e5h,07dh,055h,057h,067h,069h,099h	; ade6  Ye]Uy.}UWgi.
	defb 056h,054h,09dh,044h,0a9h,0adh,05dh,095h,096h,02ah,06dh,065h	; adf2  VT.D..]..*me
	defb 065h,095h,099h,056h,0a6h,075h,065h,056h,0d7h,02dh,076h,056h	; adfe  e..V.ueV.-vV
	defb 056h,054h,05dh,056h,067h,0f9h,079h,095h,054h,015h,066h,065h	; ae0a  VT]Vg.y.T.fe
	defb 055h,054h,059h,055h,069h,09dh,05dh,094h,056h,005h,055h,055h	; ae16  UTYUi.].V.UU
	defb 000h,000h,00ch,000h,023h,00ch,030h,000h,0c0h,000h,000h,000h	; ae22  ....#.0.....
	defb 054h,04ah,0adh,016h,057h,06bh,09dh,0a9h,0c2h,055h,055h,065h	; ae2e  TJ..Wk...UUe
	defb 0a5h,06eh,059h,067h,05fh,059h,07bh,095h,095h,0a6h,055h,0a7h	; ae3a  .nYg_Y{...U.
	defb 065h,0b9h,095h,075h,069h,09bh,0dah,0e6h,0b6h,095h,056h,0a9h	; ae46  e..ui.....V.
	defb 011h,0a6h,05dh,095h,09eh,066h,0ddh,0d5h,0b5h,0b5h,052h,0e5h	; ae52  ..]..f....R.
	defb 055h,0a5h,095h,059h,093h,05bh,099h,079h,066h,0d5h,052h,055h	; ae5e  U..Y.[.yf.RU
	defb 064h,055h,099h,055h,065h,057h,066h,075h,056h,055h,055h,055h	; ae6a  dU.UeWfuVUUU
	defb 000h,000h,0ach,000h,000h,006h,000h,030h,080h,000h,000h,000h	; ae76  .......0....
	defb 055h,054h,059h,055h,067h,057h,066h,054h,099h,045h,055h,055h	; ae82  UTYUgWfT.EUU
	defb 059h,094h,06eh,055h,099h,099h,0edh,095h,0f5h,056h,069h,099h	; ae8e  Y.nU.....Vi.
	defb 056h,054h,067h,096h,0b7h,05eh,06dh,075h,095h,05ah,06dh,05eh	; ae9a  VTg..^mu.Zm^
	defb 065h,090h,039h,096h,0d6h,069h,0dbh,076h,0b5h,016h,076h,055h	; aea6  e.9..i.v..vU
	defb 056h,054h,058h,0d6h,055h,05fh,0e7h,055h,091h,019h,0a6h,065h	; aeb2  VTX.U_.U...e
	defb 015h,054h,004h,0d5h,059h,05dh,057h,07dh,095h,055h,095h,055h	; aebe  .T..Y]W}.U.U
	defb 000h,000h,030h,000h,000h,00ch,006h,0c0h,000h,000h,000h,008h	; aeca  ..0.........
	defb 015h,055h,060h,010h,051h,0f5h,077h,075h,082h,065h,0d5h,055h	; aed6  .U`.Q.wu.e.U
	defb 055h,096h,074h,011h,086h,019h,0d9h,059h,096h,055h,0e9h,055h	; aee2  U.t....Y.U.U
	defb 065h,065h,079h,055h,004h,0d9h,0dbh,0ddh,097h,066h,0d4h,099h	; aeee  eeyU.....f..
	defb 011h,095h,079h,006h,059h,069h,0d5h,0d5h,08bh,055h,094h,055h	; aefa  ..y.Yi...U.U
	defb 016h,055h,067h,049h,0c5h,0d9h,059h,016h,05bh,055h,0d9h,059h	; af06  .UgI..Y.[U.Y
	defb 044h,054h,0dch,044h,000h,015h,045h,059h,0d1h,011h,055h,054h	; af12  DT.D..EY..UT

; ----------------------------------------------------------------------
; DATOS pieza_3D: Pieza de decorado 0x3D: 48 x 8 puntos, dos bits por punto
;   0xaf1e..0xaf7e  (96 bytes)
DATA_pieza_3D:
	defb 000h,016h,0ffh,0f9h,0bfh,0feh,07fh,0f9h,0ffh,0f9h,0bfh,0f9h	; af1e  ............
	defb 000h,05ah,0aah,0a6h,0aah,0a9h,0aah,0a9h,0aah,0a9h,0aah,0a5h	; af2a  .Z..........
	defb 001h,06eh,0ffh,0e6h,0ffh,0e6h,0ffh,0f6h,0ffh,0edh,0bfh,0b9h	; af36  .n..........
	defb 001h,0bfh,0ffh,09bh,0ffh,0e7h,0ffh,0f9h,0ffh,0fdh,0bfh,0fdh	; af42  ............
	defb 005h,0a6h,0a9h,05ah,0aah,0a6h,0a9h,099h,0a6h,095h,0a9h,0a5h	; af4e  ...Z........
	defb 016h,0feh,0ffh,06fh,0ffh,0e7h,0ffh,0e6h,0ffh,0b6h,0ffh,0f9h	; af5a  ...o........
	defb 05bh,0feh,0eeh,06fh,0ffh,09bh,0ffh,0e7h,0ffh,0f6h,0ffh,0f9h	; af66  [..o........
	defb 06fh,0ffh,0b9h,07fh,0ffh,09fh,0ffh,0e7h,0ffh,0e6h,0ffh,0f9h	; af72  o...........

; ----------------------------------------------------------------------
; DATOS pieza_3E: Pieza de decorado 0x3E: 36 x 9 puntos, dos bits por punto
;   0xaf7e..0xafcf  (81 bytes)
DATA_pieza_3E:
	defb 000h,000h,000h,000h,000h,015h,050h,000h,000h	; af7e  ......P..
	defb 005h,040h,000h,000h,000h,01ah,094h,000h,000h	; af87  .@.......
	defb 02ah,0e0h,000h,000h,000h,01bh,0a4h,008h,080h	; af90  *........
	defb 06bh,080h,000h,000h,000h,01bh,0a6h,0d7h,030h	; af99  k.......0
	defb 0afh,0a0h,028h,080h,000h,023h,020h,0b2h,030h	; afa2  ..(..# .0
	defb 0a9h,0ech,033h,022h,000h,022h,030h,024h,0a5h	; afab  ..3"."0$.
	defb 06ah,050h,05eh,0cch,038h,01bh,0b5h,014h,025h	; afb4  jP^.8...%
	defb 019h,094h,05eh,0cch,03ah,01eh,0d0h,00bh,041h	; afbd  ..^.:...A
	defb 005h,014h,062h,0a5h,04ah,084h,012h,0ffh,091h	; afc6  ..b.J....

; ----------------------------------------------------------------------
; DATOS pieza_3F: Pieza de decorado 0x3F: 24 x 11 puntos, dos bits por punto
;   0xafcf..0xb011  (66 bytes)
DATA_pieza_3F:
	defb 000h,004h,000h,000h,000h,000h	; afcf
	defb 000h,020h,000h,088h,000h,000h	; afd5
	defb 002h,078h,06dh,073h,000h,000h	; afdb
	defb 008h,0cdh,0cbh,023h,000h,000h	; afe1
	defb 018h,085h,002h,04ah,054h,000h	; afe7
	defb 06fh,0d1h,011h,042h,068h,000h	; afed
	defb 06fh,095h,006h,000h,079h,040h	; aff3
	defb 05ah,094h,017h,0a5h,0b9h,098h	; aff9
	defb 055h,091h,027h,021h,064h,058h	; afff
	defb 005h,050h,01ah,062h,006h,084h	; b005
	defb 044h,000h,000h,000h,008h,080h	; b00b

; ----------------------------------------------------------------------
; DATOS pieza_40: Pieza de decorado 0x40: 48 x 8 puntos, dos bits por punto
;   0xb011..0xb071  (96 bytes)
DATA_pieza_40:
	defb 09fh,0f9h,0bfh,0fdh,0bfh,0feh,06eh,0feh,06fh,0ffh,094h,000h	; b011  ......n.o...
	defb 06ah,0a9h,0aah,0aah,06ah,0aah,06ah,05ah,09ah,0aah,0a5h,000h	; b01d  j...j.jZ....
	defb 0bah,0f9h,0aeh,0ffh,06fh,0ffh,06fh,0ebh,09bh,0ffh,0b9h,040h	; b029  ....o.o....@
	defb 0bfh,0fdh,0bfh,0ffh,06fh,0ffh,0dbh,0ffh,0dbh,0ffh,0feh,040h	; b035  ....o......@
	defb 06ah,069h,06ah,09ah,06ah,0aah,09ah,0a9h,099h,06ah,09ah,050h	; b041  jij.j....j.P
	defb 0efh,0feh,06fh,0ffh,0dbh,0ffh,0dah,0ffh,0e6h,0ffh,0ffh,094h	; b04d  ..o.........
	defb 0bfh,0feh,06fh,0ffh,0dbh,0ffh,0f6h,0fbh,0f9h,0bbh,0ffh,0e5h	; b059  ..o.........
	defb 0bfh,0feh,06fh,0ffh,0dbh,0ffh,0f6h,0efh,0fdh,06eh,0ffh,0f9h	; b065  ..o......n..

; ----------------------------------------------------------------------
; DATOS pieza_41: Pieza de decorado 0x41: 36 x 35 puntos, dos bits por punto
;   0xb071..0xb1ac  (315 bytes)
DATA_pieza_41:
	defb 000h,004h,099h,058h,000h,000h,000h,000h,000h	; b071  ...X.....
	defb 000h,004h,092h,094h,000h,000h,000h,000h,000h	; b07a  .........
	defb 000h,004h,080h,001h,000h,000h,000h,000h,000h	; b083  .........
	defb 000h,001h,040h,080h,040h,000h,000h,000h,000h	; b08c  ..@.@....
	defb 000h,001h,040h,001h,050h,000h,000h,000h,000h	; b095  ..@.P....
	defb 000h,001h,040h,001h,050h,000h,000h,000h,000h	; b09e  ..@.P....
	defb 000h,000h,000h,015h,090h,000h,040h,000h,000h	; b0a7  ......@..
	defb 001h,001h,054h,056h,050h,000h,000h,000h,000h	; b0b0  ..TVP....
	defb 000h,045h,055h,067h,090h,040h,040h,000h,000h	; b0b9  .EUg.@@..
	defb 010h,001h,055h,047h,090h,000h,000h,000h,000h	; b0c2  ..UG.....
	defb 000h,000h,015h,057h,090h,000h,000h,000h,000h	; b0cb  ...W.....
	defb 010h,040h,015h,066h,050h,000h,000h,000h,000h	; b0d4  .@.fP....
	defb 050h,040h,005h,057h,090h,000h,001h,000h,000h	; b0dd  P@.W.....
	defb 050h,000h,000h,050h,040h,000h,009h,000h,000h	; b0e6  P..P@....
	defb 050h,040h,000h,050h,005h,000h,01bh,001h,000h	; b0ef  P@.P.....
	defb 050h,000h,000h,013h,000h,001h,02eh,000h,040h	; b0f8  P.......@
	defb 011h,001h,000h,013h,000h,000h,06eh,000h,040h	; b101  ......n.@
	defb 014h,001h,014h,017h,000h,000h,08eh,000h,040h	; b10a  ........@
	defb 010h,000h,019h,002h,040h,000h,00eh,000h,010h	; b113  ....@....
	defb 010h,034h,051h,002h,0d0h,018h,001h,010h,004h	; b11c  .4Q......
	defb 010h,0e5h,049h,002h,050h,038h,050h,041h,004h	; b125  ..I.P8PA.
	defb 013h,085h,059h,080h,041h,018h,015h,041h,000h	; b12e  ..Y.A..A.
	defb 000h,085h,01ah,054h,041h,018h,005h,000h,040h	; b137  ...TA...@
	defb 002h,081h,0aeh,092h,041h,037h,0a0h,040h,050h	; b140  ....A7.@P
	defb 00eh,000h,04ch,080h,051h,036h,000h,040h,010h	; b149  ..L.Q6.@.
	defb 008h,050h,05ch,000h,002h,034h,009h,055h,000h	; b152  .P\..4.U.
	defb 008h,040h,024h,000h,000h,075h,002h,055h,040h	; b15b  .@$..u.U@
	defb 001h,040h,02dh,000h,002h,05bh,000h,055h,050h	; b164  .@-..[.UP
	defb 005h,020h,009h,040h,001h,077h,000h,005h,050h	; b16d  . .@.w..P
	defb 005h,0aah,001h,011h,011h,056h,000h,000h,010h	; b176  .....V...
	defb 069h,069h,051h,010h,015h,023h,080h,080h,000h	; b17f  iiQ..#...
	defb 08ah,04ah,059h,010h,005h,026h,080h,02ah,080h	; b188  .JY..&.*.
	defb 002h,009h,051h,044h,006h,0a9h,0a0h,002h,005h	; b191  ..QD.....
	defb 002h,040h,050h,000h,000h,01ah,068h,002h,000h	; b19a  .@P...h..
	defb 000h,000h,010h,000h,001h,002h,000h,002h,000h	; b1a3  .........

; ----------------------------------------------------------------------
; DATOS pieza_42: Pieza de decorado 0x42: 24 x 20 puntos, dos bits por punto
;   0xb1ac..0xb224  (120 bytes)
DATA_pieza_42:
	defb 000h,000h,055h,060h,000h,000h	; b1ac
	defb 004h,040h,091h,054h,000h,000h	; b1b2
	defb 000h,001h,090h,055h,000h,000h	; b1b8
	defb 045h,042h,0a0h,015h,0a0h,000h	; b1be
	defb 000h,006h,090h,005h,050h,000h	; b1c4
	defb 000h,00ah,050h,000h,054h,000h	; b1ca
	defb 000h,009h,0e4h,010h,004h,000h	; b1d0
	defb 000h,029h,0e6h,000h,000h,000h	; b1d6
	defb 040h,0a9h,0e6h,010h,041h,000h	; b1dc
	defb 042h,0a7h,0a4h,000h,000h,000h	; b1e2
	defb 001h,09dh,0aah,000h,000h,000h	; b1e8
	defb 001h,05dh,096h,000h,041h,000h	; b1ee
	defb 002h,055h,096h,000h,001h,000h	; b1f4
	defb 005h,095h,046h,080h,005h,028h	; b1fa
	defb 005h,055h,055h,080h,044h,0a5h	; b200
	defb 014h,055h,055h,040h,005h,065h	; b206
	defb 051h,054h,015h,040h,000h,05ah	; b20c
	defb 051h,050h,000h,001h,001h,040h	; b212
	defb 041h,010h,044h,010h,004h,010h	; b218
	defb 010h,000h,000h,000h,000h,000h	; b21e

; ----------------------------------------------------------------------
; DATOS pieza_43: Pieza de decorado 0x43: 24 x 16 puntos, dos bits por punto
;   0xb224..0xb284  (96 bytes)
DATA_pieza_43:
	defb 000h,010h,020h,064h,000h,000h	; b224
	defb 000h,000h,000h,011h,000h,000h	; b22a
	defb 000h,000h,080h,060h,000h,000h	; b230
	defb 000h,001h,000h,099h,000h,000h	; b236
	defb 000h,005h,004h,065h,010h,000h	; b23c
	defb 000h,018h,000h,08eh,090h,000h	; b242
	defb 000h,010h,021h,00ch,040h,000h	; b248
	defb 000h,0d4h,009h,04dh,005h,000h	; b24e
	defb 001h,01bh,000h,058h,001h,000h	; b254
	defb 001h,0d3h,000h,078h,000h,050h	; b25a
	defb 001h,052h,000h,060h,002h,014h	; b260
	defb 044h,02eh,000h,090h,02ah,054h	; b266
	defb 004h,096h,080h,000h,059h,05ah	; b26c
	defb 006h,029h,080h,064h,068h,068h	; b272
	defb 000h,019h,0a0h,045h,060h,020h	; b278
	defb 000h,000h,000h,001h,040h,060h	; b27e

; ----------------------------------------------------------------------
; DATOS pieza_44: Pieza de decorado 0x44: 12 x 114 puntos, dos bits por punto
;   0xb284..0xb3da  (342 bytes)
DATA_pieza_44:
	defb 000h,000h,000h	; b284
	defb 000h,000h,000h	; b287
	defb 000h,008h,000h	; b28a
	defb 055h,025h,055h	; b28d
	defb 055h,025h,059h	; b290
	defb 055h,025h,055h	; b293
	defb 000h,000h,000h	; b296
	defb 040h,000h,000h	; b299
	defb 000h,000h,000h	; b29c
	defb 000h,000h,000h	; b29f
	defb 055h,015h,055h	; b2a2
	defb 0a5h,069h,0a5h	; b2a5
	defb 055h,0a6h,065h	; b2a8
	defb 091h,0b6h,055h	; b2ab
	defb 095h,096h,054h	; b2ae
	defb 054h,055h,055h	; b2b1
	defb 000h,000h,000h	; b2b4
	defb 005h,055h,054h	; b2b7
	defb 059h,0a4h,059h	; b2ba
	defb 056h,055h,06dh	; b2bd
	defb 065h,094h,06dh	; b2c0
	defb 056h,055h,059h	; b2c3
	defb 055h,055h,055h	; b2c6
	defb 000h,000h,000h	; b2c9
	defb 054h,059h,094h	; b2cc
	defb 095h,066h,054h	; b2cf
	defb 065h,0a6h,064h	; b2d2
	defb 095h,0b6h,054h	; b2d5
	defb 065h,096h,054h	; b2d8
	defb 054h,055h,050h	; b2db
	defb 000h,000h,000h	; b2de
	defb 045h,055h,055h	; b2e1
	defb 059h,09ah,059h	; b2e4
	defb 055h,095h,06dh	; b2e7
	defb 065h,065h,06dh	; b2ea
	defb 055h,095h,059h	; b2ed
	defb 015h,054h,055h	; b2f0
	defb 000h,000h,000h	; b2f3
	defb 054h,059h,095h	; b2f6
	defb 095h,066h,055h	; b2f9
	defb 055h,0a6h,066h	; b2fc
	defb 014h,0b6h,055h	; b2ff
	defb 054h,016h,056h	; b302
	defb 011h,045h,055h	; b305
	defb 000h,000h,000h	; b308
	defb 005h,055h,055h	; b30b
	defb 059h,0a4h,059h	; b30e
	defb 056h,055h,06dh	; b311
	defb 065h,094h,06dh	; b314
	defb 056h,055h,059h	; b317
	defb 015h,055h,055h	; b31a
	defb 000h,000h,000h	; b31d
	defb 054h,059h,095h	; b320
	defb 055h,066h,055h	; b323
	defb 055h,0a6h,065h	; b326
	defb 055h,0b6h,055h	; b329
	defb 055h,096h,054h	; b32c
	defb 054h,055h,055h	; b32f
	defb 000h,000h,000h	; b332
	defb 005h,055h,055h	; b335
	defb 059h,0a4h,059h	; b338
	defb 056h,055h,06dh	; b33b
	defb 065h,094h,06dh	; b33e
	defb 056h,055h,059h	; b341
	defb 015h,055h,055h	; b344
	defb 000h,000h,000h	; b347
	defb 054h,059h,095h	; b34a
	defb 055h,066h,055h	; b34d
	defb 055h,0a6h,066h	; b350
	defb 055h,0b6h,055h	; b353
	defb 055h,096h,056h	; b356
	defb 054h,055h,055h	; b359
	defb 000h,000h,000h	; b35c
	defb 045h,055h,015h	; b35f
	defb 01ah,069h,019h	; b362
	defb 015h,094h,02dh	; b365
	defb 065h,094h,02dh	; b368
	defb 055h,090h,019h	; b36b
	defb 005h,051h,015h	; b36e
	defb 000h,000h,000h	; b371
	defb 054h,059h,095h	; b374
	defb 095h,066h,055h	; b377
	defb 065h,0a6h,065h	; b37a
	defb 055h,0b6h,056h	; b37d
	defb 055h,096h,055h	; b380
	defb 044h,055h,055h	; b383
	defb 000h,000h,000h	; b386
	defb 055h,054h,055h	; b389
	defb 059h,0a5h,059h	; b38c
	defb 056h,055h,06dh	; b38f
	defb 065h,094h,06dh	; b392
	defb 016h,050h,059h	; b395
	defb 005h,050h,055h	; b398
	defb 000h,000h,000h	; b39b
	defb 054h,059h,095h	; b39e
	defb 0a5h,066h,055h	; b3a1
	defb 065h,0a6h,065h	; b3a4
	defb 011h,0b6h,056h	; b3a7
	defb 055h,096h,055h	; b3aa
	defb 064h,055h,055h	; b3ad
	defb 000h,000h,000h	; b3b0
	defb 015h,055h,014h	; b3b3
	defb 059h,0a4h,019h	; b3b6
	defb 056h,055h,02dh	; b3b9
	defb 065h,094h,02dh	; b3bc
	defb 056h,055h,019h	; b3bf
	defb 015h,054h,015h	; b3c2
	defb 000h,000h,000h	; b3c5
	defb 085h,065h,055h	; b3c8
	defb 091h,056h,056h	; b3cb
	defb 065h,025h,095h	; b3ce
	defb 054h,055h,055h	; b3d1
	defb 054h,005h,055h	; b3d4
	defb 055h,014h,050h	; b3d7

; ----------------------------------------------------------------------
; DATOS pieza_45: Pieza de decorado 0x45: 48 x 74 puntos, dos bits por punto
;   0xb3da..0xb752  (888 bytes)
DATA_pieza_45:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; b3da  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3e6  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,040h,004h,010h,011h	; b3f2  ........@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b3fe  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b40a  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b416  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b422  ............
	defb 000h,000h,000h,000h,000h,004h,000h,004h,050h,005h,010h,040h	; b42e  ........P..@
	defb 000h,000h,000h,010h,000h,000h,010h,000h,000h,000h,000h,000h	; b43a  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b446  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h,000h	; b452  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h,000h	; b45e  ............
	defb 000h,000h,004h,010h,001h,000h,044h,011h,004h,050h,001h,004h	; b46a  ......D..P..
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h	; b476  .......@....
	defb 000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; b482  ............
	defb 000h,000h,000h,004h,000h,000h,000h,040h,000h,000h,001h,000h	; b48e  .......@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b49a  ............
	defb 000h,001h,040h,010h,000h,044h,000h,044h,011h,000h,040h,045h	; b4a6  ..@..D.D..@E
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h,000h	; b4b2  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4be  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h,000h	; b4ca  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; b4d6  ............
	defb 000h,044h,000h,000h,040h,041h,044h,004h,041h,004h,041h,011h	; b4e2  .D..@AD.A.A.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b4ee  ............
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h	; b4fa  .......@....
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,001h,000h	; b506  .......@....
	defb 000h,000h,000h,004h,000h,000h,000h,040h,000h,000h,000h,000h	; b512  .......@....
	defb 000h,001h,000h,044h,000h,004h,011h,041h,001h,054h,041h,015h	; b51e  ...D...A.TA.
	defb 000h,000h,000h,000h,004h,000h,010h,000h,000h,001h,000h,000h	; b52a  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h	; b536  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h,000h	; b542  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; b54e  ............
	defb 004h,000h,004h,000h,001h,011h,011h,055h,004h,010h,011h,014h	; b55a  .......U....
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,040h	; b566  .......@...@
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,040h	; b572  .......@...@
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,040h	; b57e  ...........@
	defb 000h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,040h	; b58a  .......@...@
	defb 010h,000h,050h,001h,014h,011h,045h,045h,015h,051h,045h,014h	; b596  ..P...EE.QE.
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h	; b5a2  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,040h,000h	; b5ae  ..........@.
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,040h,000h	; b5ba  ..........@.
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,040h,000h	; b5c6  ..........@.
	defb 000h,040h,011h,000h,041h,011h,001h,015h,055h,050h,045h,055h	; b5d2  .@..A...UPEU
	defb 000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h	; b5de  ............
	defb 000h,000h,000h,000h,001h,000h,000h,010h,000h,000h,001h,000h	; b5ea  ............
	defb 000h,000h,000h,000h,005h,000h,000h,010h,000h,000h,001h,000h	; b5f6  ............
	defb 000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h	; b602  ............
	defb 004h,010h,011h,000h,041h,014h,045h,055h,041h,045h,055h,055h	; b60e  ....A.EUAEUU
	defb 000h,000h,000h,004h,004h,000h,010h,000h,000h,001h,000h,000h	; b61a  ............
	defb 000h,000h,000h,000h,000h,000h,010h,000h,000h,001h,000h,000h	; b626  ............
	defb 000h,000h,000h,004h,000h,000h,010h,000h,000h,001h,000h,000h	; b632  ............
	defb 000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; b63e  ............
	defb 010h,040h,004h,010h,041h,011h,045h,015h,055h,015h,014h,055h	; b64a  .@..A.E.U..U
	defb 000h,001h,000h,000h,001h,000h,000h,004h,000h,000h,001h,000h	; b656  ............
	defb 000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,001h,000h	; b662  ............
	defb 000h,001h,000h,000h,001h,000h,000h,004h,000h,000h,001h,000h	; b66e  ............
	defb 000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,001h,000h	; b67a  ............
	defb 001h,004h,005h,051h,004h,051h,051h,055h,055h,055h,015h,055h	; b686  ...Q.QQUUU.U
	defb 000h,000h,000h,004h,000h,000h,004h,000h,000h,000h,040h,000h	; b692  ..........@.
	defb 000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,040h,000h	; b69e  ..........@.
	defb 000h,000h,000h,004h,000h,000h,004h,000h,000h,000h,040h,000h	; b6aa  ..........@.
	defb 000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; b6b6  ............
	defb 010h,014h,010h,040h,041h,015h,011h,055h,055h,011h,015h,055h	; b6c2  ...@A..UU..U
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h	; b6ce  ............
	defb 000h,001h,000h,000h,001h,000h,000h,004h,000h,000h,000h,000h	; b6da  ............
	defb 000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,001h,000h	; b6e6  ............
	defb 000h,001h,000h,000h,001h,000h,000h,004h,000h,000h,001h,000h	; b6f2  ............
	defb 050h,044h,001h,001h,011h,011h,055h,014h,055h,045h,055h,015h	; b6fe  PD....U.UEU.
	defb 000h,000h,000h,010h,000h,004h,000h,000h,000h,000h,040h,000h	; b70a  ..........@.
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h	; b716  ............
	defb 000h,000h,000h,010h,000h,000h,001h,000h,000h,000h,040h,000h	; b722  ..........@.
	defb 000h,000h,000h,010h,000h,000h,001h,000h,000h,000h,000h,000h	; b72e  ............
	defb 045h,010h,044h,011h,041h,015h,055h,045h,015h,045h,051h,044h	; b73a  E.D.A.UE.EQD
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b746  ............

; ----------------------------------------------------------------------
; DATOS pieza_46: Pieza de decorado 0x46: 36 x 28 puntos, dos bits por punto
;   0xb752..0xb84e  (252 bytes)
DATA_pieza_46:
	defb 000h,000h,000h,000h,004h,000h,000h,000h,000h	; b752  .........
	defb 001h,054h,014h,001h,040h,014h,001h,050h,000h	; b75b  .T..@..P.
	defb 000h,054h,004h,001h,054h,056h,000h,044h,000h	; b764  .T..TV.D.
	defb 005h,054h,000h,000h,054h,089h,081h,050h,000h	; b76d  .T..T..P.
	defb 005h,054h,000h,000h,010h,004h,060h,045h,000h	; b776  .T....`E.
	defb 001h,050h,000h,000h,016h,096h,021h,054h,000h	; b77f  .P....!T.
	defb 005h,000h,000h,001h,011h,000h,020h,044h,000h	; b788  ...... D.
	defb 000h,054h,010h,001h,010h,040h,000h,001h,000h	; b791  .T...@...
	defb 001h,014h,000h,011h,055h,002h,000h,045h,000h	; b79a  ....U..E.
	defb 005h,014h,000h,055h,055h,045h,000h,005h,000h	; b7a3  ...UUE...
	defb 001h,054h,000h,011h,014h,011h,001h,051h,000h	; b7ac  .T.....Q.
	defb 001h,054h,001h,044h,074h,052h,041h,051h,000h	; b7b5  .T.DtRAQ.
	defb 001h,054h,000h,054h,03dh,000h,081h,051h,000h	; b7be  .T.T=..Q.
	defb 001h,054h,000h,011h,051h,022h,080h,055h,000h	; b7c7  .T..Q".U.
	defb 000h,000h,001h,057h,0ddh,008h,088h,000h,000h	; b7d0  ...W.....
	defb 000h,054h,011h,057h,0b1h,014h,010h,001h,000h	; b7d9  .T.W.....
	defb 005h,064h,005h,057h,058h,00ah,058h,005h,040h	; b7e2  .d.WX.X.@
	defb 001h,054h,000h,0d5h,095h,049h,0a1h,050h,000h	; b7eb  .T...I.P.
	defb 001h,094h,045h,05ah,075h,0e4h,0a1h,051h,000h	; b7f4  ..EZu..Q.
	defb 000h,000h,080h,045h,055h,085h,050h,050h,000h	; b7fd  ...EU.PP.
	defb 001h,054h,080h,0ddh,061h,008h,051h,051h,000h	; b806  .T..a.QQ.
	defb 005h,054h,025h,0e5h,0d1h,002h,04ch,011h,000h	; b80f  .T%...L..
	defb 001h,056h,0d1h,0dfh,060h,00ch,07bh,040h,000h	; b818  .V..`.{@.
	defb 005h,05bh,054h,077h,051h,040h,09ch,0c5h,000h	; b821  .[TwQ@...
	defb 001h,05fh,0fch,074h,031h,003h,0edh,0d1h,010h	; b82a  ._.t1....
	defb 005h,0bdh,05dh,0ddh,000h,055h,04ah,0f5h,040h	; b833  ..]..UJ.@
	defb 001h,06dh,044h,0d5h,051h,000h,002h,0d5h,040h	; b83c  .mD.Q...@
	defb 000h,001h,044h,030h,075h,0fch,000h,000h,000h	; b845  ..D0u....

; ----------------------------------------------------------------------
; DATOS pieza_47: Pieza de decorado 0x47: 48 x 26 puntos, dos bits por punto
;   0xb84e..0xb986  (312 bytes)
DATA_pieza_47:
	defb 0efh,0bbh,0efh,0ffh,0fbh,0ffh,0feh,0feh,0efh,0bfh,0ffh,0ffh	; b84e  ............
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; b85a  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b866  ............
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; b872  UUUUUUUUUUUU
	defb 09ah,08ah,0a6h,0aah,06ah,0aah,09ah,0aah,0a9h,0aah,0a9h,0aah	; b87e  ....j.......
	defb 068h,0a6h,0a9h,0aah,06ah,0a9h,06ah,0a6h,0a9h,06ah,0a9h,06ah	; b88a  h...j.j..j.j
	defb 09ah,0a2h,069h,065h,0a6h,0fah,069h,0a7h,09ah,099h,0aah,09bh	; b896  ..ie..i.....
	defb 069h,0aah,06ah,059h,0aah,0aah,099h,0aah,0aah,09ah,06ah,0a6h	; b8a2  i.jY......j.
	defb 0aah,098h,01ah,09ah,06ah,09ah,0aah,0aah,0a9h,06ah,0a9h,0a7h	; b8ae  ....j....j..
	defb 06ah,0bah,02ah,09ah,0fah,09ah,0aah,0aah,0afh,0a6h,0abh,0efh	; b8ba  j.*.........
	defb 09ah,090h,0a8h,0aah,0d6h,0a6h,0aah,0eah,0a5h,0e5h,0a6h,0aeh	; b8c6  ............
	defb 0aah,0a6h,0a9h,00ah,065h,0aah,0aah,0eah,099h,0bah,069h,0aah	; b8d2  ....e.....i.
	defb 06ah,0a6h,02ah,051h,0a8h,0aah,0b9h,0dah,0aah,056h,06bh,0eah	; b8de  j.*Q.....Vk.
	defb 0aah,0aah,06ah,0a9h,092h,0aeh,0eah,0abh,085h,09ah,0abh,05ah	; b8ea  ..j........Z
	defb 096h,0e6h,0aah,0a5h,096h,099h,0aah,0a6h,096h,064h,029h,099h	; b8f6  .........d).
	defb 09eh,097h,09ah,09ah,0a8h,0e9h,066h,05bh,02ah,0a9h,046h,0a6h	; b902  ......f[*.F.
	defb 06ah,069h,0aah,0bah,0aah,066h,099h,04ah,06ah,0aah,0a6h,045h	; b90e  ji...f.Jj..E
	defb 078h,05bh,06ah,0aah,0ddh,099h,016h,0a6h,0b7h,0bah,096h,056h	; b91a  x[j........V
	defb 09ah,06ah,062h,06ah,0bah,095h,0b9h,092h,0aeh,0aah,06ah,0aah	; b926  .jbj......j.
	defb 066h,0abh,0aah,0aah,0abh,066h,0adh,069h,0eeh,0aeh,0eah,0aah	; b932  f....f.i....
	defb 0aah,0a9h,0a1h,0aah,0a9h,0aah,06bh,0a6h,06ah,0aah,0abh,076h	; b93e  ......k.j..v
	defb 068h,0aah,026h,0eah,0aah,0e9h,0a5h,0abh,0aah,0a9h,0aah,0eah	; b94a  h.&.........
	defb 0aah,0aah,0aah,0a5h,09ah,0e9h,09ah,0a7h,0a5h,09ah,0aah,0bah	; b956  ............
	defb 069h,0a6h,0aah,09ah,06ah,0a8h,09ah,09ah,0a9h,0aah,0aah,0a7h	; b962  i...j.......
	defb 0aah,06ah,0aeh,096h,0aah,0eah,0a5h,0abh,0aah,09bh,0aah,0a8h	; b96e  .j..........
	defb 09ah,08ah,0a9h,0a6h,0aah,0aah,0a9h,0aah,0aah,09ah,096h,06ah	; b97a  ...........j

; ----------------------------------------------------------------------
; DATOS pieza_48: Pieza de decorado 0x48: 48 x 52 puntos, dos bits por punto
;   0xb986..0xbbf6  (624 bytes)
DATA_pieza_48:
	defb 000h,000h,024h,004h,040h,040h,091h,000h,000h,000h,000h,001h	; b986  ..$.@@......
	defb 000h,000h,019h,065h,040h,063h,090h,000h,000h,000h,000h,005h	; b992  ...e@c......
	defb 000h,000h,02dh,06dh,045h,061h,098h,000h,000h,000h,000h,005h	; b99e  ..-mEa......
	defb 001h,0a4h,015h,059h,040h,063h,090h,009h,040h,004h,004h,005h	; b9aa  ...Y@c..@...
	defb 000h,085h,059h,06dh,004h,063h,090h,006h,041h,040h,040h,039h	; b9b6  ..Ym.c..A@@9
	defb 000h,049h,055h,069h,000h,063h,094h,00ah,0c1h,040h,042h,019h	; b9c2  .IUi.c...@B.
	defb 000h,045h,055h,068h,041h,008h,095h,005h,042h,040h,002h,019h	; b9ce  .EUhA...B@..
	defb 015h,009h,059h,061h,041h,063h,094h,001h,010h,000h,004h,0b9h	; b9da  ..YaAc......
	defb 06eh,045h,055h,075h,044h,063h,045h,000h,040h,010h,014h,0b9h	; b9e6  nEUuDcE.@...
	defb 06fh,099h,059h,069h,001h,048h,091h,050h,013h,0d4h,014h,0b9h	; b9f2  o.Yi.H.P....
	defb 06eh,095h,055h,069h,055h,063h,001h,050h,015h,055h,016h,079h	; b9fe  n.UiUc.P.U.y
	defb 06ah,099h,078h,06dh,045h,063h,084h,054h,006h,095h,012h,015h	; ba0a  j.xmEc.T....
	defb 06ah,045h,058h,069h,055h,041h,000h,055h,016h,0d5h,014h,095h	; ba16  jEXiUA.U....
	defb 015h,009h,054h,065h,051h,063h,064h,025h,056h,095h,012h,019h	; ba22  ..TeQcd%V...
	defb 000h,005h,040h,000h,001h,000h,000h,004h,040h,040h,000h,000h	; ba2e  ..@.....@@..
	defb 02ah,0aah,0aah,0aah,0aah,0aah,0aah,086h,0a6h,0aah,0aah,0aah	; ba3a  *...........
	defb 000h,000h,014h,000h,014h,011h,040h,041h,000h,000h,001h,010h	; ba46  ......@A....
	defb 044h,000h,000h,000h,000h,000h,000h,041h,000h,040h,000h,000h	; ba52  D......A.@..
	defb 000h,000h,014h,000h,041h,042h,090h,000h,010h,000h,000h,040h	; ba5e  ....AB.....@
	defb 000h,000h,044h,026h,005h,046h,094h,040h,000h,000h,040h,001h	; ba6a  ..D&.F.@..@.
	defb 001h,0a4h,011h,06ah,005h,042h,090h,040h,004h,048h,005h,000h	; ba76  ...j.B.@.H..
	defb 000h,085h,051h,06ah,004h,042h,087h,091h,014h,050h,006h,096h	; ba82  ..Qj.B...P..
	defb 000h,049h,051h,06ah,004h,042h,095h,091h,045h,052h,056h,082h	; ba8e  .IQj.B..ERV.
	defb 000h,045h,050h,06ah,014h,042h,095h,0e0h,041h,056h,0a2h,002h	; ba9a  .EPj.B..AV..
	defb 015h,009h,051h,068h,040h,046h,095h,065h,050h,054h,0a9h,04ah	; baa6  ..Qh@F.ePT.J
	defb 06eh,044h,051h,020h,044h,042h,095h,074h,014h,055h,022h,009h	; bab2  nDQ DB.t.U".
	defb 06fh,098h,011h,022h,014h,042h,091h,060h,004h,059h,00ah,015h	; babe  o..".B.`.Y..
	defb 06eh,095h,051h,06ah,004h,046h,095h,01ch,014h,019h,061h,024h	; baca  n.Qj.F....a$
	defb 06ah,099h,011h,068h,041h,002h,095h,015h,005h,016h,069h,065h	; bad6  j..hA.....ie
	defb 06ah,045h,051h,04ah,011h,002h,095h,057h,081h,045h,061h,027h	; bae2  jEQJ...W.Ea'
	defb 015h,009h,051h,020h,0cch,002h,094h,014h,040h,051h,067h,0f5h	; baee  ..Q ....@Qg.
	defb 000h,005h,040h,000h,000h,000h,000h,005h,040h,010h,000h,010h	; bafa  ..@.....@...
	defb 02ah,0aah,0aah,0aah,0aah,0aah,0aah,06ah,0a6h,0aah,09ah,0aah	; bb06  *......j....
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,040h,009h,040h	; bb12  .........@.@
	defb 000h,000h,000h,000h,000h,000h,000h,015h,071h,023h,040h,040h	; bb1e  ........q#@@
	defb 000h,000h,000h,020h,000h,000h,000h,000h,001h,027h,066h,040h	; bb2a  ... .....'f@
	defb 000h,000h,000h,024h,000h,000h,000h,044h,054h,049h,0d1h,000h	; bb36  ...$...DTI..
	defb 000h,000h,02ah,02fh,000h,000h,044h,000h,01ch,040h,089h,043h	; bb42  ..*/..D..@.C
	defb 000h,000h,02ah,024h,02eh,040h,084h,000h,050h,021h,0feh,041h	; bb4e  ..*$.@..P!.A
	defb 001h,0a4h,02eh,088h,0fah,000h,094h,040h,000h,0e2h,02dh,043h	; bb5a  .......@..-C
	defb 000h,085h,06eh,02ch,02eh,079h,054h,041h,001h,00eh,0edh,043h	; bb66  ..n,.yTA...C
	defb 000h,049h,06eh,0a8h,02fh,0a8h,055h,047h,055h,058h,0e0h,004h	; bb72  .In./.UGUX..
	defb 000h,045h,06ah,02ah,099h,0f9h,094h,041h,000h,000h,0cdh,000h	; bb7e  .Ej*...A....
	defb 015h,009h,06ah,02eh,039h,0bdh,054h,00dh,0d1h,000h,0d9h,032h	; bb8a  ..j.9.T....2
	defb 06eh,045h,06eh,02ch,07eh,05fh,0d5h,045h,075h,056h,0d9h,013h	; bb96  nEn,~_.EuV..
	defb 06fh,099h,06ah,0e0h,026h,065h,0fdh,014h,03ch,04ch,0ddh,014h	; bba2  o.j.&e..<L..
	defb 06eh,095h,06eh,0b0h,06bh,0a5h,055h,05eh,0aeh,088h,0d9h,079h	; bbae  n.n.k.U^...y
	defb 06ah,09dh,043h,0d5h,027h,055h,094h,04dh,0abh,0c4h,0deh,073h	; bbba  j.C.'U.M...s
	defb 06ah,047h,07fh,024h,000h,0adh,055h,03ah,022h,0f9h,00bh,07bh	; bbc6  jG.$..U:"..{
	defb 015h,009h,0feh,024h,050h,079h,055h,0cah,0aah,0bah,096h,0f3h	; bbd2  ...$PyU.....
	defb 000h,005h,04fh,000h,000h,000h,003h,080h,000h,000h,000h,0fch	; bbde  ..O.........
	defb 02ah,0aah,0aah,0a9h,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; bbea  *...........

; ----------------------------------------------------------------------
; DATOS pieza_49: Pieza de decorado 0x49: 24 x 52 puntos, dos bits por punto
;   0xbbf6..0xbd2e  (312 bytes)
DATA_pieza_49:
	defb 041h,044h,040h,094h,000h,000h	; bbf6
	defb 045h,054h,023h,090h,000h,000h	; bbfc
	defb 045h,054h,021h,091h,040h,000h	; bc02
	defb 045h,054h,023h,091h,05ah,040h	; bc08
	defb 047h,054h,01bh,095h,052h,000h	; bc0e
	defb 04bh,081h,01bh,095h,061h,000h	; bc14
	defb 047h,095h,057h,095h,055h,000h	; bc1a
	defb 001h,094h,05bh,095h,064h,054h	; bc20
	defb 041h,094h,05bh,095h,051h,0b9h	; bc26
	defb 049h,014h,059h,095h,066h,0f9h	; bc2c
	defb 049h,094h,055h,055h,056h,0b9h	; bc32
	defb 04bh,094h,067h,095h,066h,0a9h	; bc38
	defb 049h,094h,019h,095h,051h,0a9h	; bc3e
	defb 023h,094h,01bh,095h,060h,054h	; bc44
	defb 000h,000h,011h,001h,050h,000h	; bc4a
	defb 0aah,0aah,0a9h,0aah,0aah,0a8h	; bc50
	defb 000h,040h,041h,040h,000h,000h	; bc56
	defb 005h,000h,000h,040h,000h,000h	; bc5c
	defb 08dh,068h,006h,0c0h,000h,000h	; bc62
	defb 066h,068h,01ah,0c0h,000h,000h	; bc68
	defb 09ah,068h,08bh,060h,01ah,040h	; bc6e
	defb 099h,0aah,09ah,065h,052h,000h	; bc74
	defb 091h,0aah,09eh,065h,061h,000h	; bc7a
	defb 052h,0eeh,09eh,065h,051h,000h	; bc80
	defb 052h,0eeh,0bah,065h,060h,054h	; bc86
	defb 012h,0eeh,0dah,065h,051h,0b9h	; bc8c
	defb 052h,0feh,05ah,095h,066h,0f9h	; bc92
	defb 043h,0eeh,05ah,065h,056h,0b9h	; bc98
	defb 07dh,0eeh,05ah,065h,066h,0a9h	; bc9e
	defb 021h,0eeh,05ah,095h,051h,0a9h	; bca4
	defb 001h,0eeh,05ah,065h,060h,054h	; bcaa
	defb 000h,000h,000h,000h,040h,000h	; bcb0
	defb 0aah,099h,0a6h,095h,055h,058h	; bcb6
	defb 000h,000h,001h,005h,000h,000h	; bcbc
	defb 000h,000h,000h,002h,000h,000h	; bcc2
	defb 000h,000h,000h,002h,000h,000h	; bcc8
	defb 010h,011h,001h,01ch,080h,000h	; bcce
	defb 011h,099h,003h,054h,000h,000h	; bcd4
	defb 051h,028h,011h,0e4h,080h,000h	; bcda
	defb 010h,0aah,043h,0e4h,02ah,040h	; bce0
	defb 050h,0bbh,013h,065h,058h,080h	; bce6
	defb 030h,029h,01eh,065h,06ah,000h	; bcec
	defb 075h,088h,077h,079h,051h,000h	; bcf2
	defb 07bh,041h,01bh,065h,060h,0a4h	; bcf8
	defb 0adh,0ffh,09fh,075h,051h,0bah	; bcfe
	defb 0aah,0eeh,083h,020h,066h,0f9h	; bd04
	defb 041h,029h,01fh,045h,056h,0b9h	; bd0a
	defb 0d1h,073h,037h,0b4h,046h,0a9h	; bd10
	defb 0c9h,055h,050h,084h,051h,0a9h	; bd16
	defb 010h,080h,015h,065h,060h,054h	; bd1c
	defb 000h,000h,011h,041h,010h,000h	; bd22
	defb 0aah,0aah,0aah,09ah,0aah,0a8h	; bd28

; ----------------------------------------------------------------------
; DATOS pieza_4A: Pieza de decorado 0x4A: 36 x 32 puntos, dos bits por punto
;   0xbd2e..0xbe4e  (288 bytes)
DATA_pieza_4A:
	defb 000h,000h,000h,000h,010h,000h,044h,040h,000h	; bd2e  ......D@.
	defb 000h,000h,000h,000h,041h,001h,054h,050h,000h	; bd37  ....A.TP.
	defb 000h,000h,000h,010h,040h,005h,001h,050h,000h	; bd40  ....@..P.
	defb 001h,000h,010h,010h,000h,094h,001h,060h,000h	; bd49  .......`.
	defb 000h,040h,004h,000h,000h,014h,006h,06ah,000h	; bd52  .@.....j.
	defb 000h,000h,000h,001h,000h,018h,005h,016h,080h	; bd5b  .........
	defb 000h,040h,004h,004h,000h,010h,009h,046h,081h	; bd64  .@.....F.
	defb 000h,000h,000h,001h,004h,041h,014h,005h,044h	; bd6d  .....A..D
	defb 000h,000h,000h,010h,041h,000h,054h,000h,004h	; bd76  ....A.T..
	defb 000h,000h,000h,000h,010h,004h,044h,000h,000h	; bd7f  ......D..
	defb 000h,000h,000h,000h,000h,000h,09ah,000h,011h	; bd88  .........
	defb 000h,010h,001h,000h,014h,011h,045h,090h,059h	; bd91  ......E.Y
	defb 040h,004h,000h,000h,044h,041h,001h,060h,058h	; bd9a  @...DA.`X
	defb 000h,000h,000h,010h,000h,015h,000h,051h,004h	; bda3  .......Q.
	defb 001h,000h,010h,015h,010h,004h,000h,001h,014h	; bdac  .........
	defb 000h,000h,000h,000h,000h,024h,000h,044h,050h	; bdb5  .....$.DP
	defb 000h,000h,000h,000h,040h,011h,001h,044h,044h	; bdbe  ....@..DD
	defb 000h,000h,000h,010h,000h,010h,041h,054h,066h	; bdc7  ......ATf
	defb 000h,000h,000h,000h,004h,000h,010h,008h,012h	; bdd0  .........
	defb 000h,000h,000h,000h,001h,000h,015h,000h,080h	; bdd9  .........
	defb 010h,001h,000h,010h,000h,040h,004h,044h,091h	; bde2  .....@.D.
	defb 000h,000h,000h,001h,001h,010h,010h,014h,055h	; bdeb  ........U
	defb 000h,000h,000h,000h,001h,014h,011h,014h,014h	; bdf4  .........
	defb 000h,000h,000h,000h,041h,001h,040h,051h,000h	; bdfd  ....A.@Q.
	defb 000h,000h,000h,000h,014h,000h,041h,018h,040h	; be06  ......A.@
	defb 000h,000h,000h,000h,001h,000h,001h,058h,000h	; be0f  .......X.
	defb 000h,000h,000h,000h,000h,040h,045h,015h,000h	; be18  .....@E..
	defb 000h,000h,000h,000h,000h,014h,001h,054h,040h	; be21  .......T@
	defb 000h,000h,000h,000h,000h,004h,011h,080h,000h	; be2a  .........
	defb 000h,000h,000h,000h,000h,000h,056h,011h,000h	; be33  ......V..
	defb 000h,000h,000h,000h,001h,000h,011h,011h,011h	; be3c  .........
	defb 000h,000h,000h,000h,000h,004h,045h,001h,004h	; be45  ......E..

; ----------------------------------------------------------------------
; DATOS pieza_4B: Pieza de decorado 0x4B: 36 x 42 puntos, dos bits por punto
;   0xbe4e..0xbfc8  (378 bytes)
DATA_pieza_4B:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; be4e  .........
	defb 000h,000h,000h,000h,001h,040h,000h,000h,000h	; be57  .....@...
	defb 000h,000h,000h,000h,000h,050h,000h,000h,000h	; be60  .....P...
	defb 000h,002h,001h,000h,000h,010h,000h,000h,011h	; be69  .........
	defb 000h,00ah,000h,000h,000h,014h,006h,000h,010h	; be72  .........
	defb 000h,000h,029h,000h,000h,054h,002h,000h,050h	; be7b  ..)..T..P
	defb 00ah,0aah,0a0h,000h,000h,046h,006h,089h,040h	; be84  .....F..@
	defb 000h,0a8h,005h,000h,000h,044h,001h,094h,000h	; be8d  .....D...
	defb 000h,008h,0aah,0a0h,000h,044h,002h,0a5h,040h	; be96  .....D..@
	defb 000h,000h,086h,0aah,080h,016h,000h,085h,000h	; be9f  .........
	defb 000h,000h,0aah,000h,004h,007h,080h,005h,000h	; bea8  .........
	defb 000h,000h,004h,060h,004h,001h,080h,010h,000h	; beb1  ...`.....
	defb 000h,000h,055h,068h,000h,000h,0d4h,050h,000h	; beba  ..Uh...P.
	defb 000h,010h,00ah,064h,001h,000h,0c4h,000h,000h	; bec3  ...d.....
	defb 000h,001h,056h,098h,010h,000h,0c4h,000h,000h	; becc  ..V......
	defb 000h,000h,040h,094h,050h,050h,005h,000h,000h	; bed5  ..@.PP...
	defb 000h,005h,040h,0c8h,041h,004h,005h,000h,000h	; bede  ..@.A....
	defb 000h,001h,040h,085h,055h,004h,001h,000h,000h	; bee7  ..@.U....
	defb 000h,001h,000h,0c5h,041h,004h,000h,040h,000h	; bef0  ....A..@.
	defb 000h,001h,000h,0e5h,081h,006h,000h,000h,000h	; bef9  .........
	defb 000h,000h,000h,015h,040h,001h,000h,040h,000h	; bf02  ....@..@.
	defb 000h,000h,000h,005h,020h,011h,040h,015h,000h	; bf0b  .... .@..
	defb 000h,000h,000h,025h,000h,012h,040h,001h,000h	; bf14  ...%..@..
	defb 000h,000h,000h,035h,000h,000h,044h,000h,000h	; bf1d  ...5..D..
	defb 000h,000h,000h,009h,000h,035h,001h,000h,000h	; bf26  .....5...
	defb 000h,000h,000h,009h,000h,0a6h,055h,050h,000h	; bf2f  ......UP.
	defb 000h,000h,000h,009h,001h,055h,054h,014h,000h	; bf38  .....UT..
	defb 000h,000h,000h,009h,001h,0b5h,054h,001h,000h	; bf41  ......T..
	defb 000h,000h,000h,000h,005h,0a6h,055h,001h,000h	; bf4a  ......U..
	defb 000h,000h,000h,000h,004h,0b5h,055h,000h,000h	; bf53  ......U..
	defb 000h,000h,000h,000h,006h,0b1h,055h,050h,000h	; bf5c  ......UP.
	defb 000h,000h,000h,000h,006h,0b6h,055h,054h,040h	; bf65  ......UT@
	defb 000h,000h,000h,000h,005h,0a5h,015h,040h,010h	; bf6e  .......@.
	defb 000h,000h,000h,000h,004h,095h,000h,000h,000h	; bf77  .........
	defb 000h,000h,000h,000h,005h,050h,001h,040h,000h	; bf80  .....P.@.
	defb 000h,000h,000h,000h,005h,040h,001h,040h,000h	; bf89  .....@.@.
	defb 000h,000h,000h,000h,001h,000h,081h,040h,000h	; bf92  .......@.
	defb 000h,000h,000h,000h,000h,010h,002h,010h,000h	; bf9b  .........
	defb 000h,000h,000h,000h,000h,011h,089h,090h,000h	; bfa4  .........
	defb 000h,000h,000h,000h,000h,021h,059h,090h,000h	; bfad  .....!Y..
	defb 000h,000h,000h,000h,000h,008h,0d7h,000h,004h	; bfb6  .........
	defb 000h,000h,000h,000h,000h,000h,002h,028h,000h	; bfbf  .......(.

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 0xFF
;   0xbfc8..0xc000  (56 bytes)
DATA_libre:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff8  ........
