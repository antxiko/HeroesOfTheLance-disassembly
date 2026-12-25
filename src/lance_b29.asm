; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x29
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS cosas_14_2: objetos y efectos, dibujo 0x14: 20 filas; de cada una,
;   hueco, bytes y puntos (sigue)
;   0xa000..0xa028  (40 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x29: objetos y efectos =====
; ----------------------------------------------------------------------
DATA_cosas_14_2:
	defb 007h,018h,016h,026h,026h,062h,061h,081h,001h,007h,008h,016h,062h,066h,066h,018h	; a000  ...&&ba.....bff.
	defb 010h,001h,007h,001h,081h,016h,066h,066h,018h,010h,002h,005h,018h,011h,011h,011h	; a010  ......ff........
	defb 081h,002h,005h,001h,088h,088h,088h,010h	; a020  ........

; ----------------------------------------------------------------------
; DATOS cosas_15: objetos y efectos, dibujo 0x15: 25 filas; de cada una,
;   hueco, bytes y puntos
;   0xa028..0xa125  (253 bytes)
DATA_cosas_15:
	defb 000h,019h,002h,005h,018h,088h,088h,088h,010h,001h,006h,001h,086h,066h,066h,066h	; a028  .............fff
	defb 081h,001h,007h,008h,062h,022h,026h,066h,068h,010h,001h,007h,01bh,062h,022h,022h	; a038  ....b"&fh....b""
	defb 062h,018h,010h,000h,008h,001h,0b6h,022h,022h,062h,066h,061h,081h,000h,009h,01bh	; a048  b......""bfa....
	defb 062h,062h,026h,066h,066h,026h,018h,010h,000h,009h,01bh,022h,062h,026h,056h,066h	; a058  bb&ff&....."b&Vf
	defb 066h,068h,010h,000h,009h,018h,022h,062h,065h,055h,066h,066h,068h,081h,000h,009h	; a068  fh...."beUffh...
	defb 086h,022h,025h,016h,016h,015h,066h,061h,081h,000h,009h,018h,022h,065h,065h,065h	; a078  ."%...fa...."eee
	defb 015h,066h,061h,081h,000h,009h,018h,022h,056h,065h,015h,011h,056h,061h,081h,000h	; a088  .fa...."Ve..Va..
	defb 009h,018h,022h,051h,015h,015h,011h,056h,021h,081h,000h,009h,018h,022h,056h,055h	; a098  .."Q...V!...."VU
	defb 015h,051h,056h,061h,081h,000h,009h,086h,022h,051h,015h,015h,011h,056h,021h,081h	; a0a8  .QVa...."Q...V!.
	defb 000h,009h,086h,022h,056h,065h,015h,011h,056h,061h,081h,000h,009h,086h,022h,065h	; a0b8  ..."Ve..Va...."e
	defb 065h,015h,015h,066h,061h,081h,000h,009h,018h,062h,065h,051h,011h,055h,062h,021h	; a0c8  e..fa....beQ.Ub!
	defb 081h,000h,009h,081h,062h,026h,065h,055h,066h,066h,061h,081h,000h,009h,018h,066h	; a0d8  ....b&eUffa....f
	defb 022h,066h,056h,066h,026h,018h,010h,000h,009h,018h,016h,062h,062h,066h,062h,066h	; a0e8  "fVf&......bbfbf
	defb 018h,010h,000h,008h,001h,081h,066h,062h,066h,066h,061h,081h,001h,007h,018h,016h	; a0f8  ......fbffa.....
	defb 066h,066h,066h,018h,010h,001h,007h,008h,016h,066h,066h,066h,018h,010h,001h,006h	; a108  fff......fff....
	defb 001h,081h,011h,011h,011h,081h,002h,005h,018h,088h,088h,088h,010h	; a118  .............

; ----------------------------------------------------------------------
; DATOS cosas_16: objetos y efectos, dibujo 0x16: 25 filas; de cada una,
;   hueco, bytes y puntos
;   0xa125..0xa222  (253 bytes)
DATA_cosas_16:
	defb 000h,019h,002h,005h,018h,088h,088h,088h,010h,001h,006h,001h,088h,088h,088h,088h	; a125  ................
	defb 081h,001h,007h,001h,088h,088h,088h,088h,088h,010h,001h,007h,01bh,08bh,08ah,088h	; a135  ................
	defb 088h,018h,010h,000h,008h,001h,0b8h,0aah,0b8h,088h,088h,081h,081h,000h,009h,01bh	; a145  ................
	defb 08ah,06ah,088h,088h,088h,088h,018h,010h,000h,009h,01bh,086h,0a8h,088h,088h,088h	; a155  .j..............
	defb 088h,088h,010h,000h,009h,018h,086h,0a8h,085h,055h,088h,088h,088h,081h,000h,009h	; a165  .........U......
	defb 018h,0bah,085h,018h,018h,015h,088h,081h,081h,000h,009h,018h,0bbh,085h,081h,088h	; a175  ................
	defb 015h,088h,081h,081h,000h,009h,018h,088h,058h,015h,051h,081h,058h,081h,081h,000h	; a185  ........X.Q.X...
	defb 009h,018h,0a8h,051h,085h,065h,011h,058h,081h,081h,000h,009h,018h,0a8h,058h,056h	; a195  ...Q.e.X......XV
	defb 026h,051h,058h,081h,081h,000h,009h,018h,088h,051h,085h,065h,011h,058h,081h,081h	; a1a5  &QX......Q.e.X..
	defb 000h,009h,018h,0b8h,058h,015h,051h,081h,058h,081h,081h,000h,009h,018h,08ah,085h	; a1b5  ....X.Q.X.......
	defb 081h,088h,015h,088h,081h,081h,000h,009h,018h,088h,085h,051h,011h,055h,088h,081h	; a1c5  ...........Q.U..
	defb 081h,000h,009h,081h,08ah,0b8h,085h,055h,088h,088h,081h,081h,000h,009h,018h,088h	; a1d5  .......U........
	defb 0b8h,088h,088h,088h,088h,018h,010h,000h,009h,018h,018h,0b8h,088h,088h,088h,088h	; a1e5  ................
	defb 018h,010h,000h,008h,001h,081h,088h,088h,088h,088h,081h,081h,001h,007h,018h,018h	; a1f5  ................
	defb 088h,088h,088h,018h,010h,001h,007h,008h,018h,088h,088h,088h,018h,010h,001h,006h	; a205  ................
	defb 001h,081h,011h,011h,011h,081h,002h,005h,018h,088h,088h,088h,010h	; a215  .............

; ----------------------------------------------------------------------
; DATOS cosas_17: objetos y efectos, dibujo 0x17: 25 filas; de cada una,
;   hueco, bytes y puntos
;   0xa222..0xa31f  (253 bytes)
DATA_cosas_17:
	defb 000h,019h,002h,005h,018h,088h,088h,088h,010h,001h,006h,001h,088h,088h,088h,088h	; a222  ................
	defb 081h,001h,007h,001h,088h,088h,088h,088h,088h,010h,001h,007h,01bh,08bh,08ah,088h	; a232  ................
	defb 088h,018h,010h,000h,008h,001h,0b8h,0aah,0b8h,088h,088h,081h,081h,000h,009h,01bh	; a242  ................
	defb 08ah,06ah,088h,088h,088h,088h,018h,010h,000h,009h,01bh,086h,0a8h,088h,088h,088h	; a252  .j..............
	defb 088h,088h,010h,000h,009h,018h,086h,0a8h,085h,055h,088h,088h,088h,081h,000h,009h	; a262  .........U......
	defb 018h,0bah,085h,018h,018h,015h,088h,081h,081h,000h,009h,018h,0bbh,085h,081h,088h	; a272  ................
	defb 015h,088h,081h,081h,000h,009h,018h,088h,058h,015h,051h,081h,058h,081h,081h,000h	; a282  ........X.Q.X...
	defb 009h,018h,0a8h,051h,085h,065h,011h,058h,081h,081h,000h,009h,018h,0a8h,058h,056h	; a292  ...Q.e.X......XV
	defb 026h,051h,058h,081h,081h,000h,009h,018h,088h,051h,085h,065h,011h,058h,081h,081h	; a2a2  &QX......Q.e.X..
	defb 000h,009h,018h,0b8h,058h,015h,051h,081h,058h,081h,081h,000h,009h,018h,08ah,085h	; a2b2  ....X.Q.X.......
	defb 081h,088h,015h,088h,081h,081h,000h,009h,018h,088h,085h,051h,011h,055h,088h,081h	; a2c2  ...........Q.U..
	defb 081h,000h,009h,081h,08ah,0b8h,085h,055h,088h,088h,081h,081h,000h,009h,018h,088h	; a2d2  .......U........
	defb 0b8h,088h,088h,088h,088h,018h,010h,000h,009h,018h,018h,0b8h,088h,088h,088h,088h	; a2e2  ................
	defb 018h,010h,000h,008h,001h,081h,088h,088h,088h,088h,081h,081h,001h,007h,018h,018h	; a2f2  ................
	defb 088h,088h,088h,018h,010h,001h,007h,008h,018h,088h,088h,088h,018h,010h,001h,006h	; a302  ................
	defb 001h,081h,011h,011h,011h,081h,002h,005h,018h,088h,088h,088h,010h	; a312  .............

; ----------------------------------------------------------------------
; DATOS cosas_18: objetos y efectos, dibujo 0x18: 24 filas; de cada una,
;   hueco, bytes y puntos
;   0xa31f..0xa40b  (236 bytes)
DATA_cosas_18:
	defb 000h,018h,001h,007h,001h,061h,011h,011h,011h,066h,010h,001h,007h,016h,062h,066h	; a31f  .....a...f....bf
	defb 066h,066h,066h,010h,000h,008h,001h,066h,022h,022h,022h,062h,066h,061h,000h,008h	; a32f  fff....f"""bfa..
	defb 001h,062h,022h,022h,062h,066h,066h,061h,000h,009h,016h,062h,062h,026h,066h,066h	; a33f  .b""bffa...bb&ff
	defb 026h,066h,010h,000h,009h,016h,022h,062h,026h,066h,066h,066h,066h,010h,000h,009h	; a34f  &f...."b&ffff...
	defb 016h,022h,062h,068h,088h,066h,066h,062h,010h,000h,009h,016h,022h,028h,086h,066h	; a35f  ."bh.ffb...."(.f
	defb 018h,066h,062h,010h,000h,009h,012h,022h,068h,061h,026h,018h,066h,062h,010h,000h	; a36f  .fb...."ha&.fb..
	defb 009h,012h,022h,086h,062h,026h,021h,086h,066h,010h,000h,009h,012h,022h,086h,026h	; a37f  ..".b&!.f....".&
	defb 026h,016h,086h,026h,010h,000h,009h,012h,026h,086h,026h,016h,021h,086h,066h,010h	; a38f  &..&....&.&.!.f.
	defb 000h,009h,016h,022h,081h,062h,016h,016h,086h,026h,010h,000h,009h,016h,022h,081h	; a39f  ...".b...&....".
	defb 062h,062h,061h,086h,066h,010h,000h,009h,016h,022h,068h,012h,016h,018h,066h,062h	; a3af  bba.f...."h...fb
	defb 010h,000h,009h,016h,062h,068h,016h,016h,018h,062h,062h,010h,000h,008h,001h,062h	; a3bf  ....bh...bb....b
	defb 026h,068h,088h,066h,066h,021h,000h,008h,001h,066h,022h,066h,066h,066h,026h,021h	; a3cf  &h.ff!...f"fff&!
	defb 001h,007h,016h,022h,066h,066h,066h,026h,010h,001h,007h,001h,062h,062h,066h,062h	; a3df  ..."fff&....bbfb
	defb 066h,010h,001h,006h,001h,066h,062h,066h,066h,061h,002h,005h,016h,066h,066h,066h	; a3ef  f....fbffa...fff
	defb 010h,002h,004h,001h,016h,066h,011h,003h,003h,011h,061h,010h	; a3ff  .....f....a.

; ----------------------------------------------------------------------
; DATOS cosas_19: objetos y efectos, dibujo 0x19: 28 filas; de cada una,
;   hueco, bytes y puntos
;   0xa40b..0xa529  (286 bytes)
DATA_cosas_19:
	defb 000h,01ch,002h,005h,018h,088h,088h,088h,010h,001h,006h,001h,086h,066h,066h,066h	; a40b  .............fff
	defb 081h,001h,007h,008h,062h,022h,026h,066h,068h,010h,001h,007h,01bh,062h,022h,022h	; a41b  ....b"&fh....b""
	defb 062h,018h,010h,000h,008h,001h,0b6h,022h,022h,062h,066h,061h,081h,000h,009h,01bh	; a42b  b......""bfa....
	defb 062h,062h,026h,066h,066h,026h,018h,010h,000h,009h,01bh,022h,062h,026h,056h,066h	; a43b  bb&ff&....."b&Vf
	defb 066h,068h,010h,000h,009h,01bh,022h,062h,026h,056h,066h,066h,068h,010h,000h,009h	; a44b  fh...."b&Vffh...
	defb 018h,022h,022h,065h,055h,066h,066h,068h,081h,000h,009h,086h,026h,025h,016h,016h	; a45b  .""eUffh....&%..
	defb 015h,066h,061h,081h,000h,009h,018h,022h,065h,065h,055h,015h,066h,061h,081h,000h	; a46b  .fa...."eeU.fa..
	defb 009h,018h,022h,056h,051h,061h,051h,056h,061h,081h,000h,009h,018h,022h,051h,016h	; a47b  .."VQaQVa...."Q.
	defb 015h,011h,056h,021h,081h,000h,009h,082h,062h,056h,016h,055h,011h,056h,061h,081h	; a48b  ..V!....bV.U.Va.
	defb 000h,009h,018h,022h,056h,015h,011h,001h,056h,061h,081h,000h,009h,086h,022h,051h	; a49b  ..."V...Va...."Q
	defb 065h,011h,001h,056h,021h,081h,000h,009h,086h,022h,056h,015h,011h,051h,056h,061h	; a4ab  e..V!...."V..QVa
	defb 081h,000h,009h,086h,022h,065h,061h,055h,015h,066h,061h,081h,000h,009h,018h,062h	; a4bb  ...."eaU.fa....b
	defb 065h,051h,011h,055h,062h,021h,081h,000h,009h,081h,062h,026h,065h,055h,066h,066h	; a4cb  eQ.Ub!....b&eUff
	defb 061h,081h,000h,009h,018h,066h,022h,066h,056h,066h,026h,018h,010h,000h,009h,018h	; a4db  a....f"fVf&.....
	defb 066h,022h,066h,056h,066h,026h,018h,010h,000h,009h,018h,016h,062h,062h,066h,062h	; a4eb  f"fVf&......bbfb
	defb 066h,018h,010h,000h,008h,001h,081h,066h,062h,066h,066h,061h,081h,001h,007h,018h	; a4fb  f......fbffa....
	defb 016h,066h,066h,066h,018h,010h,001h,007h,008h,016h,066h,066h,066h,018h,010h,001h	; a50b  .fff......fff...
	defb 006h,001h,081h,011h,011h,011h,081h,002h,005h,018h,088h,088h,088h,010h	; a51b  ..............

; ----------------------------------------------------------------------
; DATOS cosas_1A: objetos y efectos, dibujo 0x1A: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa529..0xa570  (71 bytes)
DATA_cosas_1A:
	defb 000h,00bh,001h,004h,001h,071h,017h,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a529  .....q..........
	defb 006h,001h,071h,011h,011h,011h,071h,001h,005h,011h,077h,0a7h,010h,010h,001h,004h	; a539  ..q...q...w.....
	defb 006h,076h,076h,0a1h,001h,005h,017h,067h,076h,06ah,010h,001h,005h,017h,0a6h,07ah	; a549  .vv....gvj.....z
	defb 077h,010h,001h,004h,001h,07ah,07ah,071h,001h,004h,001h,07ah,0a7h,010h,002h,003h	; a559  w....zzq...z....
	defb 017h,0a7h,010h,002h,002h,001h,071h	; a569

; ----------------------------------------------------------------------
; DATOS cosas_1B: objetos y efectos, dibujo 0x1B: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa570..0xa5b7  (71 bytes)
DATA_cosas_1B:
	defb 000h,00bh,001h,004h,001h,051h,015h,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a570  .....Q..........
	defb 006h,001h,051h,011h,011h,011h,051h,001h,005h,011h,055h,065h,010h,010h,001h,004h	; a580  ..Q...Q...Ue....
	defb 006h,056h,056h,0a1h,001h,005h,015h,065h,056h,06ah,010h,001h,005h,015h,0a6h,05ah	; a590  .VV....eVj.....Z
	defb 05ah,010h,001h,004h,001h,05ah,0a5h,0a1h,001h,004h,001h,05ah,05ah,010h,002h,003h	; a5a0  Z....Z.....ZZ...
	defb 015h,05ah,010h,002h,002h,001h,0a1h	; a5b0

; ----------------------------------------------------------------------
; DATOS cosas_1C: objetos y efectos, dibujo 0x1C: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa5b7..0xa5fe  (71 bytes)
DATA_cosas_1C:
	defb 000h,00bh,001h,004h,001h,051h,015h,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a5b7  .....Q..........
	defb 006h,001h,051h,011h,011h,011h,051h,001h,005h,011h,055h,065h,010h,010h,001h,004h	; a5c7  ..Q...Q...Ue....
	defb 006h,056h,056h,0a1h,001h,005h,015h,065h,056h,06ah,010h,001h,005h,015h,0a6h,05ah	; a5d7  .VV....eVj.....Z
	defb 05ah,010h,001h,004h,001h,05ah,0a5h,0a1h,001h,004h,001h,05ah,05ah,010h,002h,003h	; a5e7  Z....Z.....ZZ...
	defb 015h,05ah,010h,002h,002h,001h,0a1h	; a5f7

; ----------------------------------------------------------------------
; DATOS cosas_1D: objetos y efectos, dibujo 0x1D: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa5fe..0xa645  (71 bytes)
DATA_cosas_1D:
	defb 000h,00bh,001h,004h,001h,0e1h,01eh,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a5fe  ................
	defb 006h,001h,0e1h,011h,011h,011h,0e1h,001h,005h,011h,0eeh,06eh,010h,010h,001h,004h	; a60e  ...........n....
	defb 006h,0e6h,0e6h,061h,001h,005h,01eh,06eh,0e6h,066h,010h,001h,005h,01eh,066h,0eeh	; a61e  ...a...n.f....f.
	defb 0eeh,010h,001h,004h,001h,0e6h,0e6h,0e1h,001h,004h,001h,0e6h,06eh,010h,002h,003h	; a62e  ............n...
	defb 01eh,06eh,010h,002h,002h,001h,0e1h	; a63e

; ----------------------------------------------------------------------
; DATOS cosas_1E: objetos y efectos, dibujo 0x1E: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa645..0xa68c  (71 bytes)
DATA_cosas_1E:
	defb 000h,00bh,001h,004h,001h,0e1h,01eh,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a645  ................
	defb 006h,001h,0e1h,011h,011h,011h,0e1h,001h,005h,011h,0eeh,06eh,010h,010h,001h,004h	; a655  ...........n....
	defb 006h,0e6h,0e6h,061h,001h,005h,01eh,06eh,0e6h,066h,010h,001h,005h,01eh,066h,0eeh	; a665  ...a...n.f....f.
	defb 0eeh,010h,001h,004h,001h,0e6h,0e6h,0e1h,001h,004h,001h,0e6h,06eh,010h,002h,003h	; a675  ............n...
	defb 01eh,06eh,010h,002h,002h,001h,0e1h	; a685

; ----------------------------------------------------------------------
; DATOS cosas_1F: objetos y efectos, dibujo 0x1F: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa68c..0xa6d3  (71 bytes)
DATA_cosas_1F:
	defb 000h,00bh,001h,004h,001h,0e1h,01eh,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a68c  ................
	defb 006h,001h,0e1h,011h,011h,011h,0e1h,001h,005h,011h,0eeh,06eh,010h,010h,001h,004h	; a69c  ...........n....
	defb 006h,0e6h,0e6h,061h,001h,005h,01eh,06eh,0e6h,066h,010h,001h,005h,01eh,066h,0eeh	; a6ac  ...a...n.f....f.
	defb 0eeh,010h,001h,004h,001h,0e6h,0e6h,0e1h,001h,004h,001h,0e6h,06eh,010h,002h,003h	; a6bc  ............n...
	defb 01eh,06eh,010h,002h,002h,001h,0e1h	; a6cc

; ----------------------------------------------------------------------
; DATOS cosas_20: objetos y efectos, dibujo 0x20: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa6d3..0xa71a  (71 bytes)
DATA_cosas_20:
	defb 000h,00bh,001h,004h,001h,0a1h,01ah,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a6d3  ................
	defb 006h,001h,0a1h,011h,011h,011h,0a1h,001h,005h,011h,0aah,06ah,010h,010h,001h,004h	; a6e3  ...........j....
	defb 006h,0a6h,0a6h,061h,001h,005h,01ah,06ah,0a6h,066h,010h,001h,005h,01ah,066h,0aah	; a6f3  ...a...j.f....f.
	defb 0aah,010h,001h,004h,001h,0a6h,0a6h,0a1h,001h,004h,001h,0a6h,06ah,010h,002h,003h	; a703  ............j...
	defb 01ah,06ah,010h,002h,002h,001h,0a1h	; a713

; ----------------------------------------------------------------------
; DATOS cosas_21: objetos y efectos, dibujo 0x21: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa71a..0xa761  (71 bytes)
DATA_cosas_21:
	defb 000h,00bh,001h,004h,001h,0a1h,01ah,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a71a  ................
	defb 006h,001h,0a1h,011h,011h,011h,0a1h,001h,005h,011h,0aah,06ah,010h,010h,001h,004h	; a72a  ...........j....
	defb 006h,0a6h,0a6h,061h,001h,005h,01ah,06ah,0a6h,066h,010h,001h,005h,01ah,066h,0aah	; a73a  ...a...j.f....f.
	defb 0aah,010h,001h,004h,001h,0a6h,0a6h,0a1h,001h,004h,001h,0a6h,06ah,010h,002h,003h	; a74a  ............j...
	defb 01ah,06ah,010h,002h,002h,001h,0a1h	; a75a

; ----------------------------------------------------------------------
; DATOS cosas_22: objetos y efectos, dibujo 0x22: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa761..0xa7a8  (71 bytes)
DATA_cosas_22:
	defb 000h,00bh,001h,004h,001h,0a1h,01ah,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a761  ................
	defb 006h,001h,0a1h,011h,011h,011h,0a1h,001h,005h,011h,0aah,06ah,010h,010h,001h,004h	; a771  ...........j....
	defb 006h,0a6h,0a6h,061h,001h,005h,01ah,06ah,0a6h,066h,010h,001h,005h,01ah,066h,0aah	; a781  ...a...j.f....f.
	defb 0aah,010h,001h,004h,001h,0a6h,0a6h,0a1h,001h,004h,001h,0a6h,06ah,010h,002h,003h	; a791  ............j...
	defb 01ah,06ah,010h,002h,002h,001h,0a1h	; a7a1

; ----------------------------------------------------------------------
; DATOS cosas_23: objetos y efectos, dibujo 0x23: 11 filas; de cada una,
;   hueco, bytes y puntos
;   0xa7a8..0xa7ef  (71 bytes)
DATA_cosas_23:
	defb 000h,00bh,001h,004h,001h,081h,018h,010h,001h,005h,010h,010h,001h,000h,010h,000h	; a7a8  ................
	defb 006h,001h,081h,011h,011h,011h,081h,001h,005h,011h,088h,068h,010h,010h,001h,004h	; a7b8  ...........h....
	defb 006h,086h,086h,061h,001h,005h,018h,068h,086h,066h,010h,001h,005h,018h,066h,088h	; a7c8  ...a...h.f....f.
	defb 088h,010h,001h,004h,001h,086h,086h,081h,001h,004h,001h,086h,068h,010h,002h,003h	; a7d8  ............h...
	defb 018h,068h,010h,002h,002h,001h,081h	; a7e8

; ----------------------------------------------------------------------
; DATOS cosas_24: objetos y efectos, dibujo 0x24: 4 filas; de cada una, hueco,
;   bytes y puntos
;   0xa7ef..0xa81e  (47 bytes)
DATA_cosas_24:
	defb 000h,004h,000h,00bh,001h,0aah,06ah,0a6h,0a6h,0aah,0aah,0aah,0aah,088h,010h,001h	; a7ef  ......j.........
	defb 009h,01ah,06ah,0aah,0aah,0aah,0aah,0aah,0a8h,081h,001h,009h,00ah,06ah,0aah,0aah	; a7ff  ..j..........j..
	defb 0aah,0aah,0aah,088h,010h,001h,008h,001h,088h,088h,088h,088h,088h,088h,081h	; a80f  ...............

; ----------------------------------------------------------------------
; DATOS cosas_25: objetos y efectos, dibujo 0x25: 4 filas; de cada una, hueco,
;   bytes y puntos
;   0xa81e..0xa84d  (47 bytes)
DATA_cosas_25:
	defb 000h,004h,000h,00bh,001h,0aah,06ah,0a6h,0a6h,0aah,0aah,0aah,0aah,088h,010h,001h	; a81e  ......j.........
	defb 009h,01ah,06ah,0aah,0aah,0aah,0aah,0aah,0a8h,081h,001h,009h,00ah,06ah,0aah,0aah	; a82e  ..j..........j..
	defb 0aah,0aah,0aah,088h,010h,001h,008h,001h,088h,088h,088h,088h,088h,088h,081h	; a83e  ...............

; ----------------------------------------------------------------------
; DATOS cosas_26: objetos y efectos, dibujo 0x26: 4 filas; de cada una, hueco,
;   bytes y puntos
;   0xa84d..0xa877  (42 bytes)
DATA_cosas_26:
	defb 000h,004h,000h,009h,001h,022h,062h,026h,022h,022h,022h,022h,021h,001h,008h,012h	; a84d  ....."b&""""!...
	defb 062h,022h,022h,022h,022h,022h,021h,001h,008h,002h,062h,022h,022h,022h,022h,022h	; a85d  b"""""!...b"""""
	defb 010h,001h,007h,001h,022h,022h,022h,022h,022h,021h	; a86d  ...."""""!

; ----------------------------------------------------------------------
; DATOS cosas_27: objetos y efectos, dibujo 0x27: 15 filas; de cada una,
;   hueco, bytes y puntos
;   0xa877..0xa8e2  (107 bytes)
DATA_cosas_27:
	defb 000h,00fh,000h,006h,001h,08ah,0a8h,0a8h,088h,081h,000h,006h,001h,08ah,08ah,08ah	; a877  ................
	defb 088h,081h,000h,006h,001h,086h,0a8h,088h,088h,081h,000h,006h,01ah,08ah,08ah,088h	; a887  ................
	defb 088h,081h,000h,006h,0a1h,088h,0a8h,088h,088h,018h,000h,006h,018h,018h,088h,0a8h	; a897  ................
	defb 081h,081h,000h,006h,001h,018h,0a8h,088h,088h,011h,001h,004h,001h,088h,088h,081h	; a8a7  ................
	defb 001h,004h,001h,088h,088h,010h,002h,003h,018h,088h,010h,001h,004h,001h,018h,081h	; a8b7  ................
	defb 010h,001h,004h,001h,08ah,088h,081h,001h,004h,00ah,06ah,088h,081h,001h,005h,018h	; a8c7  ..........j.....
	defb 0a6h,0a8h,088h,010h,001h,005h,018h,088h,088h,088h,010h	; a8d7  ...........

; ----------------------------------------------------------------------
; DATOS cosas_28: objetos y efectos, dibujo 0x28: 15 filas; de cada una,
;   hueco, bytes y puntos
;   0xa8e2..0xa94d  (107 bytes)
DATA_cosas_28:
	defb 000h,00fh,000h,006h,001h,08ah,0a8h,0a8h,088h,081h,000h,006h,001h,08ah,08ah,08ah	; a8e2  ................
	defb 088h,081h,000h,006h,001h,086h,0a8h,088h,088h,081h,000h,006h,01ah,08ah,08ah,088h	; a8f2  ................
	defb 088h,081h,000h,006h,0a1h,088h,0a8h,088h,088h,018h,000h,006h,018h,018h,088h,0a8h	; a902  ................
	defb 081h,081h,000h,006h,001h,018h,0a8h,088h,088h,011h,001h,004h,001h,088h,088h,081h	; a912  ................
	defb 001h,004h,001h,088h,088h,010h,002h,003h,018h,088h,010h,001h,004h,001h,018h,081h	; a922  ................
	defb 010h,001h,004h,001h,08ah,088h,081h,001h,004h,00ah,06ah,088h,081h,001h,005h,018h	; a932  ..........j.....
	defb 0a6h,0a8h,088h,010h,001h,005h,018h,088h,088h,088h,010h	; a942  ...........

; ----------------------------------------------------------------------
; DATOS cosas_29: objetos y efectos, dibujo 0x29: 15 filas; de cada una,
;   hueco, bytes y puntos
;   0xa94d..0xa9b8  (107 bytes)
DATA_cosas_29:
	defb 000h,00fh,000h,006h,001h,08ah,0a8h,0a8h,088h,081h,000h,006h,001h,08ah,08ah,08ah	; a94d  ................
	defb 088h,081h,000h,006h,001h,086h,0a8h,088h,088h,081h,000h,006h,01ah,08ah,08ah,088h	; a95d  ................
	defb 088h,081h,000h,006h,0a1h,088h,0a8h,088h,088h,018h,000h,006h,018h,018h,088h,0a8h	; a96d  ................
	defb 081h,081h,000h,006h,001h,018h,0a8h,088h,088h,011h,001h,004h,001h,088h,088h,081h	; a97d  ................
	defb 001h,004h,001h,088h,088h,010h,002h,003h,018h,088h,010h,001h,004h,001h,018h,081h	; a98d  ................
	defb 010h,001h,004h,001h,08ah,088h,081h,001h,004h,00ah,06ah,088h,081h,001h,005h,018h	; a99d  ..........j.....
	defb 0a6h,0a8h,088h,010h,001h,005h,018h,088h,088h,088h,010h	; a9ad  ...........

; ----------------------------------------------------------------------
; DATOS cosas_2A: objetos y efectos, dibujo 0x2A: 15 filas; de cada una,
;   hueco, bytes y puntos
;   0xa9b8..0xaa23  (107 bytes)
DATA_cosas_2A:
	defb 000h,00fh,000h,006h,001h,022h,022h,026h,022h,021h,000h,006h,001h,062h,062h,062h	; a9b8  .....""&"!...bbb
	defb 062h,021h,000h,006h,001h,062h,062h,066h,062h,061h,000h,006h,012h,062h,062h,026h	; a9c8  b!...bbfba...bb&
	defb 022h,061h,000h,006h,021h,026h,026h,062h,066h,016h,000h,006h,012h,012h,062h,026h	; a9d8  "a..!&&bf.....b&
	defb 021h,061h,000h,006h,001h,016h,026h,062h,026h,011h,001h,004h,002h,062h,062h,061h	; a9e8  !a....&b&....bba
	defb 001h,004h,001h,062h,026h,010h,002h,003h,016h,066h,010h,001h,004h,001h,012h,062h	; a9f8  ...b&....f.....b
	defb 010h,001h,004h,001h,022h,062h,061h,001h,004h,002h,062h,062h,061h,001h,005h,016h	; aa08  ...."ba...bba...
	defb 026h,022h,026h,010h,001h,005h,016h,066h,066h,066h,010h	; aa18  &"&....fff.

; ----------------------------------------------------------------------
; DATOS cosas_2B: objetos y efectos, dibujo 0x2B: 15 filas; de cada una,
;   hueco, bytes y puntos
;   0xaa23..0xaa8e  (107 bytes)
DATA_cosas_2B:
	defb 000h,00fh,000h,006h,001h,022h,022h,026h,022h,021h,000h,006h,001h,062h,062h,062h	; aa23  .....""&"!...bbb
	defb 062h,021h,000h,006h,001h,062h,062h,066h,062h,061h,000h,006h,012h,062h,062h,026h	; aa33  b!...bbfba...bb&
	defb 022h,061h,000h,006h,021h,026h,026h,062h,066h,016h,000h,006h,012h,012h,062h,026h	; aa43  "a..!&&bf.....b&
	defb 021h,061h,000h,006h,001h,016h,026h,062h,026h,011h,001h,004h,002h,062h,062h,061h	; aa53  !a....&b&....bba
	defb 001h,004h,001h,062h,026h,010h,002h,003h,016h,066h,010h,001h,004h,001h,012h,062h	; aa63  ...b&....f.....b
	defb 010h,001h,004h,001h,022h,062h,061h,001h,004h,002h,062h,062h,061h,001h,005h,016h	; aa73  ...."ba...bba...
	defb 026h,022h,026h,010h,001h,005h,016h,066h,066h,066h,010h	; aa83  &"&....fff.

; ----------------------------------------------------------------------
; DATOS cosas_2C: objetos y efectos, dibujo 0x2C: 9 filas; de cada una, hueco,
;   bytes y puntos
;   0xaa8e..0xaadf  (81 bytes)
DATA_cosas_2C:
	defb 000h,009h,003h,003h,001h,086h,011h,003h,003h,016h,088h,021h,001h,006h,001h,011h	; aa8e  ...........!....
	defb 081h,028h,022h,010h,001h,006h,006h,082h,088h,011h,082h,081h,001h,006h,018h,088h	; aa9e  .(".............
	defb 088h,088h,021h,061h,001h,008h,016h,082h,088h,088h,0a8h,010h,001h,011h,001h,008h	; aaae  ..!a............
	defb 001h,086h,068h,068h,088h,0a1h,016h,0a1h,001h,00ah,001h,088h,081h,068h,0a8h,081h	; aabe  ..hh.........h..
	defb 0a6h,081h,001h,011h,001h,00bh,001h,086h,066h,018h,0a8h,068h,016h,081h,016h,0a8h	; aace  ........f..h....
	defb 010h	; aade

; ----------------------------------------------------------------------
; DATOS cosas_2D: objetos y efectos, dibujo 0x2D: 9 filas; de cada una, hueco,
;   bytes y puntos
;   0xaadf..0xab30  (81 bytes)
DATA_cosas_2D:
	defb 000h,009h,003h,003h,001h,086h,011h,003h,003h,016h,088h,021h,001h,006h,001h,011h	; aadf  ...........!....
	defb 081h,028h,022h,010h,001h,006h,006h,082h,088h,011h,082h,081h,001h,006h,018h,088h	; aaef  .(".............
	defb 088h,088h,021h,061h,001h,008h,016h,082h,088h,088h,0a8h,010h,001h,011h,001h,008h	; aaff  ..!a............
	defb 001h,086h,068h,068h,088h,0a1h,016h,0a1h,001h,00ah,001h,088h,081h,068h,0a8h,081h	; ab0f  ..hh.........h..
	defb 0a6h,081h,001h,011h,001h,00bh,001h,086h,066h,018h,0a8h,068h,016h,081h,016h,0a8h	; ab1f  ........f..h....
	defb 010h	; ab2f

; ----------------------------------------------------------------------
; DATOS cosas_2E: objetos y efectos, dibujo 0x2E: 9 filas; de cada una, hueco,
;   bytes y puntos
;   0xab30..0xab81  (81 bytes)
DATA_cosas_2E:
	defb 000h,009h,003h,003h,001h,086h,011h,003h,003h,016h,088h,021h,001h,006h,001h,011h	; ab30  ...........!....
	defb 081h,028h,022h,010h,001h,006h,006h,082h,088h,011h,082h,081h,001h,006h,018h,088h	; ab40  .(".............
	defb 088h,088h,021h,061h,001h,008h,016h,082h,088h,088h,0a8h,010h,001h,011h,001h,008h	; ab50  ..!a............
	defb 001h,086h,068h,068h,088h,0a1h,016h,0a1h,001h,00ah,001h,088h,081h,068h,0a8h,081h	; ab60  ..hh.........h..
	defb 0a6h,081h,001h,011h,001h,00bh,001h,086h,066h,018h,0a8h,068h,016h,081h,016h,0a8h	; ab70  ........f..h....
	defb 010h	; ab80

; ----------------------------------------------------------------------
; DATOS cosas_2F: objetos y efectos, dibujo 0x2F: 9 filas; de cada una, hueco,
;   bytes y puntos
;   0xab81..0xabd2  (81 bytes)
DATA_cosas_2F:
	defb 000h,009h,003h,003h,001h,086h,011h,003h,003h,016h,088h,021h,001h,006h,001h,011h	; ab81  ...........!....
	defb 081h,028h,022h,010h,001h,006h,006h,082h,088h,011h,082h,081h,001h,006h,018h,088h	; ab91  .(".............
	defb 088h,088h,021h,061h,001h,008h,016h,082h,088h,088h,0a8h,010h,001h,011h,001h,008h	; aba1  ..!a............
	defb 001h,086h,068h,068h,088h,0a1h,016h,0a1h,001h,00ah,001h,088h,081h,068h,0a8h,081h	; abb1  ..hh.........h..
	defb 0a6h,081h,001h,011h,001h,00bh,001h,086h,066h,018h,0a8h,068h,016h,081h,016h,0a8h	; abc1  ........f..h....
	defb 010h	; abd1

; ----------------------------------------------------------------------
; DATOS cosas_30: objetos y efectos, dibujo 0x30: 9 filas; de cada una, hueco,
;   bytes y puntos
;   0xabd2..0xac23  (81 bytes)
DATA_cosas_30:
	defb 000h,009h,003h,003h,001h,086h,011h,003h,003h,016h,088h,021h,001h,006h,001h,011h	; abd2  ...........!....
	defb 081h,028h,022h,010h,001h,006h,006h,082h,088h,011h,082h,081h,001h,006h,018h,088h	; abe2  .(".............
	defb 088h,088h,021h,061h,001h,008h,016h,082h,088h,088h,0a8h,010h,001h,011h,001h,008h	; abf2  ..!a............
	defb 001h,086h,068h,068h,088h,0a1h,016h,0a1h,001h,00ah,001h,088h,081h,068h,0a8h,081h	; ac02  ..hh.........h..
	defb 0a6h,081h,001h,011h,001h,00bh,001h,086h,066h,018h,0a8h,068h,016h,081h,016h,0a8h	; ac12  ........f..h....
	defb 010h	; ac22

; ----------------------------------------------------------------------
; DATOS cosas_31: objetos y efectos, dibujo 0x31: 21 filas; de cada una,
;   hueco, bytes y puntos
;   0xac23..0xac8f  (108 bytes)
DATA_cosas_31:
	defb 000h,015h,002h,002h,001h,081h,002h,003h,018h,088h,010h,002h,003h,018h,088h,010h	; ac23  ................
	defb 002h,003h,018h,088h,010h,002h,003h,018h,088h,010h,001h,004h,001h,018h,088h,010h	; ac33  ................
	defb 001h,004h,008h,018h,088h,010h,001h,004h,001h,088h,088h,010h,002h,003h,012h,021h	; ac43  ...............!
	defb 081h,002h,003h,012h,012h,010h,002h,003h,012h,012h,010h,002h,003h,016h,012h,010h	; ac53  ................
	defb 002h,003h,016h,012h,010h,002h,003h,016h,016h,010h,002h,003h,016h,016h,010h,002h	; ac63  ................
	defb 003h,016h,016h,010h,002h,003h,016h,012h,010h,002h,003h,012h,012h,010h,002h,003h	; ac73  ................
	defb 012h,012h,010h,002h,003h,001h,022h,010h,003h,002h,012h,010h	; ac83  ......".....

; ----------------------------------------------------------------------
; DATOS cosas_32: objetos y efectos, dibujo 0x32: 6 filas; de cada una, hueco,
;   bytes y puntos
;   0xac8f..0xacdb  (76 bytes)
DATA_cosas_32:
	defb 000h,006h,001h,008h,018h,088h,088h,088h,088h,088h,081h,010h,000h,00ah,011h,086h	; ac8f  ................
	defb 08bh,0bbh,0bbh,0bbh,0bbh,0bbh,011h,010h,000h,00ah,085h,055h,068h,088h,088h,088h	; ac9f  ...........Uh...
	defb 088h,088h,055h,081h,000h,00ch,011h,086h,086h,088h,088h,088h,088h,088h,081h,011h	; acaf  ..U.............
	defb 011h,011h,001h,00bh,018h,066h,068h,0bbh,088h,088h,088h,088h,088h,088h,081h,001h	; acbf  .....fh.........
	defb 00bh,001h,011h,011h,088h,088h,088h,088h,088h,088h,088h,011h	; accf  ............

; ----------------------------------------------------------------------
; DATOS cosas_33: objetos y efectos, dibujo 0x33: 6 filas; de cada una, hueco,
;   bytes y puntos
;   0xacdb..0xad27  (76 bytes)
DATA_cosas_33:
	defb 000h,006h,001h,008h,018h,088h,088h,088h,088h,088h,081h,010h,000h,00ah,011h,086h	; acdb  ................
	defb 08bh,0bbh,0bbh,0bbh,0bbh,0bbh,011h,010h,000h,00ah,085h,055h,068h,088h,088h,088h	; aceb  ...........Uh...
	defb 088h,088h,055h,081h,000h,00ch,011h,086h,086h,088h,088h,088h,088h,088h,081h,011h	; acfb  ..U.............
	defb 011h,011h,001h,00bh,018h,066h,068h,0bbh,088h,088h,088h,088h,088h,088h,081h,001h	; ad0b  .....fh.........
	defb 00bh,001h,011h,011h,088h,088h,088h,088h,088h,088h,088h,011h	; ad1b  ............

; ----------------------------------------------------------------------
; DATOS cosas_34: objetos y efectos, dibujo 0x34: 6 filas; de cada una, hueco,
;   bytes y puntos
;   0xad27..0xad73  (76 bytes)
DATA_cosas_34:
	defb 000h,006h,001h,008h,018h,088h,088h,088h,088h,088h,081h,010h,000h,00ah,011h,086h	; ad27  ................
	defb 08bh,0bbh,0bbh,0bbh,0bbh,0bbh,011h,010h,000h,00ah,085h,055h,068h,088h,088h,088h	; ad37  ...........Uh...
	defb 088h,088h,055h,081h,000h,00ch,011h,086h,086h,088h,088h,088h,088h,088h,081h,011h	; ad47  ..U.............
	defb 011h,011h,001h,00bh,018h,066h,068h,0bbh,088h,088h,088h,088h,088h,088h,081h,001h	; ad57  .....fh.........
	defb 00bh,001h,011h,011h,088h,088h,088h,088h,088h,088h,088h,011h	; ad67  ............

; ----------------------------------------------------------------------
; DATOS cosas_35: objetos y efectos, dibujo 0x35: 6 filas; de cada una, hueco,
;   bytes y puntos
;   0xad73..0xadbf  (76 bytes)
DATA_cosas_35:
	defb 000h,006h,001h,008h,018h,088h,088h,088h,088h,088h,081h,010h,000h,00ah,011h,086h	; ad73  ................
	defb 08bh,0bbh,0bbh,0bbh,0bbh,0bbh,011h,010h,000h,00ah,085h,055h,068h,088h,088h,088h	; ad83  ...........Uh...
	defb 088h,088h,055h,081h,000h,00ch,011h,086h,086h,088h,088h,088h,088h,088h,081h,011h	; ad93  ..U.............
	defb 011h,011h,001h,00bh,018h,066h,068h,0bbh,088h,088h,088h,088h,088h,088h,081h,001h	; ada3  .....fh.........
	defb 00bh,001h,011h,011h,088h,088h,088h,088h,088h,088h,088h,011h	; adb3  ............

; ----------------------------------------------------------------------
; DATOS cosas_36: objetos y efectos, dibujo 0x36: 6 filas; de cada una, hueco,
;   bytes y puntos
;   0xadbf..0xae0b  (76 bytes)
DATA_cosas_36:
	defb 000h,006h,001h,008h,018h,088h,088h,088h,088h,088h,081h,010h,000h,00ah,011h,086h	; adbf  ................
	defb 08bh,0bbh,0bbh,0bbh,0bbh,0bbh,011h,010h,000h,00ah,085h,055h,068h,088h,088h,088h	; adcf  ...........Uh...
	defb 088h,088h,055h,081h,000h,00ch,011h,086h,086h,088h,088h,088h,088h,088h,081h,011h	; addf  ..U.............
	defb 011h,011h,001h,00bh,018h,066h,068h,0bbh,088h,088h,088h,088h,088h,088h,081h,001h	; adef  .....fh.........
	defb 00bh,001h,011h,011h,088h,088h,088h,088h,088h,088h,088h,011h	; adff  ............

; ----------------------------------------------------------------------
; DATOS cosas_37: objetos y efectos, dibujo 0x37: 6 filas; de cada una, hueco,
;   bytes y puntos
;   0xae0b..0xae57  (76 bytes)
DATA_cosas_37:
	defb 000h,006h,001h,008h,018h,088h,088h,088h,088h,088h,081h,010h,000h,00ah,011h,086h	; ae0b  ................
	defb 08bh,0bbh,0bbh,0bbh,0bbh,0bbh,011h,010h,000h,00ah,085h,055h,068h,088h,088h,088h	; ae1b  ...........Uh...
	defb 088h,088h,055h,081h,000h,00ch,011h,086h,086h,088h,088h,088h,088h,088h,081h,011h	; ae2b  ..U.............
	defb 011h,011h,001h,00bh,018h,066h,068h,0bbh,088h,088h,088h,088h,088h,088h,081h,001h	; ae3b  .....fh.........
	defb 00bh,001h,011h,011h,088h,088h,088h,088h,088h,088h,088h,011h	; ae4b  ............

; ----------------------------------------------------------------------
; DATOS cosas_38: objetos y efectos, dibujo 0x38: 6 filas; de cada una, hueco,
;   bytes y puntos
;   0xae57..0xaea3  (76 bytes)
DATA_cosas_38:
	defb 000h,006h,001h,008h,018h,088h,088h,088h,088h,088h,081h,010h,000h,00ah,011h,086h	; ae57  ................
	defb 08bh,0bbh,0bbh,0bbh,0bbh,0bbh,011h,010h,000h,00ah,085h,055h,068h,088h,088h,088h	; ae67  ...........Uh...
	defb 088h,088h,055h,081h,000h,00ch,011h,086h,086h,088h,088h,088h,088h,088h,081h,011h	; ae77  ..U.............
	defb 011h,011h,001h,00bh,018h,066h,068h,0bbh,088h,088h,088h,088h,088h,088h,081h,001h	; ae87  .....fh.........
	defb 00bh,001h,011h,011h,088h,088h,088h,088h,088h,088h,088h,011h	; ae97  ............

; ----------------------------------------------------------------------
; DATOS cosas_39: objetos y efectos, dibujo 0x39: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xaea3..0xaeee  (75 bytes)
DATA_cosas_39:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; aea3  ................
	defb 010h,003h,002h,027h,010h,003h,002h,027h,010h,002h,003h,001h,076h,071h,002h,003h	; aeb3  ...'...'....vq..
	defb 001h,027h,071h,002h,004h,017h,067h,077h,010h,001h,005h,001h,076h,077h,077h,071h	; aec3  .'q...gw....vwwq
	defb 001h,005h,001h,076h,077h,077h,071h,001h,005h,001h,072h,077h,077h,071h,001h,005h	; aed3  ...vwwq...rwwq..
	defb 001h,072h,077h,072h,071h,002h,004h,017h,022h,027h,010h	; aee3  .rwrq..."'.

; ----------------------------------------------------------------------
; DATOS cosas_3A: objetos y efectos, dibujo 0x3A: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xaeee..0xaf39  (75 bytes)
DATA_cosas_3A:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; aeee  ................
	defb 010h,003h,002h,027h,010h,003h,002h,027h,010h,002h,003h,001h,076h,071h,002h,003h	; aefe  ...'...'....vq..
	defb 001h,027h,071h,002h,004h,017h,067h,077h,010h,001h,005h,001h,076h,077h,077h,071h	; af0e  .'q...gw....vwwq
	defb 001h,005h,001h,076h,077h,077h,071h,001h,005h,001h,072h,077h,077h,071h,001h,005h	; af1e  ...vwwq...rwwq..
	defb 001h,072h,077h,072h,071h,002h,004h,017h,022h,027h,010h	; af2e  .rwrq..."'.

; ----------------------------------------------------------------------
; DATOS cosas_3B: objetos y efectos, dibujo 0x3B: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xaf39..0xaf84  (75 bytes)
DATA_cosas_3B:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; af39  ................
	defb 010h,003h,002h,027h,010h,003h,002h,027h,010h,002h,003h,001h,076h,071h,002h,003h	; af49  ...'...'....vq..
	defb 001h,027h,071h,002h,004h,017h,067h,077h,010h,001h,005h,001h,076h,077h,077h,071h	; af59  .'q...gw....vwwq
	defb 001h,005h,001h,076h,077h,077h,071h,001h,005h,001h,072h,077h,077h,071h,001h,005h	; af69  ...vwwq...rwwq..
	defb 001h,072h,077h,072h,071h,002h,004h,017h,022h,027h,010h	; af79  .rwrq..."'.

; ----------------------------------------------------------------------
; DATOS cosas_3C: objetos y efectos, dibujo 0x3C: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xaf84..0xafcf  (75 bytes)
DATA_cosas_3C:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; af84  ................
	defb 010h,003h,002h,027h,010h,003h,002h,027h,010h,002h,003h,001h,076h,071h,002h,003h	; af94  ...'...'....vq..
	defb 001h,027h,071h,002h,004h,017h,067h,077h,010h,001h,005h,001h,076h,077h,077h,071h	; afa4  .'q...gw....vwwq
	defb 001h,005h,001h,076h,077h,077h,071h,001h,005h,001h,072h,077h,077h,071h,001h,005h	; afb4  ...vwwq...rwwq..
	defb 001h,072h,077h,072h,071h,002h,004h,017h,022h,027h,010h	; afc4  .rwrq..."'.

; ----------------------------------------------------------------------
; DATOS cosas_3D: objetos y efectos, dibujo 0x3D: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xafcf..0xb01a  (75 bytes)
DATA_cosas_3D:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; afcf  ................
	defb 010h,003h,002h,027h,010h,003h,002h,027h,010h,002h,003h,001h,076h,071h,002h,003h	; afdf  ...'...'....vq..
	defb 001h,027h,071h,002h,004h,017h,067h,077h,010h,001h,005h,001h,076h,077h,077h,071h	; afef  .'q...gw....vwwq
	defb 001h,005h,001h,076h,077h,077h,071h,001h,005h,001h,072h,077h,077h,071h,001h,005h	; afff  ...vwwq...rwwq..
	defb 001h,072h,077h,072h,071h,002h,004h,017h,022h,027h,010h	; b00f  .rwrq..."'.

; ----------------------------------------------------------------------
; DATOS cosas_3E: objetos y efectos, dibujo 0x3E: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb01a..0xb065  (75 bytes)
DATA_cosas_3E:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b01a  ................
	defb 010h,003h,002h,0a8h,010h,003h,002h,0a8h,010h,002h,003h,001h,086h,081h,002h,003h	; b02a  ................
	defb 001h,0a8h,081h,002h,004h,018h,068h,088h,010h,001h,005h,001h,086h,088h,088h,081h	; b03a  ......h.........
	defb 001h,005h,001h,086h,088h,088h,081h,001h,005h,001h,08ah,088h,088h,081h,001h,005h	; b04a  ................
	defb 001h,08ah,088h,08ah,081h,002h,004h,018h,0a2h,028h,010h	; b05a  .........(.

; ----------------------------------------------------------------------
; DATOS cosas_3F: objetos y efectos, dibujo 0x3F: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb065..0xb0b0  (75 bytes)
DATA_cosas_3F:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b065  ................
	defb 010h,003h,002h,0a8h,010h,003h,002h,0a8h,010h,002h,003h,001h,086h,081h,002h,003h	; b075  ................
	defb 001h,0a8h,081h,002h,004h,018h,068h,088h,010h,001h,005h,001h,086h,088h,088h,081h	; b085  ......h.........
	defb 001h,005h,001h,086h,088h,088h,081h,001h,005h,001h,08ah,088h,088h,081h,001h,005h	; b095  ................
	defb 001h,08ah,088h,08ah,081h,002h,004h,018h,0a2h,028h,010h	; b0a5  .........(.

; ----------------------------------------------------------------------
; DATOS cosas_40: objetos y efectos, dibujo 0x40: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb0b0..0xb0fb  (75 bytes)
DATA_cosas_40:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b0b0  ................
	defb 010h,003h,002h,0a8h,010h,003h,002h,0a8h,010h,002h,003h,001h,086h,081h,002h,003h	; b0c0  ................
	defb 001h,0a8h,081h,002h,004h,018h,068h,088h,010h,001h,005h,001h,086h,088h,088h,081h	; b0d0  ......h.........
	defb 001h,005h,001h,086h,088h,088h,081h,001h,005h,001h,08ah,088h,088h,081h,001h,005h	; b0e0  ................
	defb 001h,08ah,088h,08ah,081h,002h,004h,018h,0a2h,028h,010h	; b0f0  .........(.

; ----------------------------------------------------------------------
; DATOS cosas_41: objetos y efectos, dibujo 0x41: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb0fb..0xb146  (75 bytes)
DATA_cosas_41:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b0fb  ................
	defb 010h,003h,002h,0a5h,010h,003h,002h,0a5h,010h,002h,003h,001h,056h,051h,002h,003h	; b10b  ............VQ..
	defb 001h,0a5h,051h,002h,004h,015h,065h,055h,010h,001h,005h,001h,056h,055h,055h,051h	; b11b  ..Q...eU....VUUQ
	defb 001h,005h,001h,056h,055h,055h,051h,001h,005h,001h,05ah,055h,055h,051h,001h,005h	; b12b  ...VUUQ...ZUUQ..
	defb 001h,05ah,055h,05ah,051h,002h,004h,015h,0a6h,065h,010h	; b13b  .ZUZQ....e.

; ----------------------------------------------------------------------
; DATOS cosas_42: objetos y efectos, dibujo 0x42: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb146..0xb191  (75 bytes)
DATA_cosas_42:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b146  ................
	defb 010h,003h,002h,0a5h,010h,003h,002h,0a5h,010h,002h,003h,001h,056h,051h,002h,003h	; b156  ............VQ..
	defb 001h,0a5h,051h,002h,004h,015h,065h,055h,010h,001h,005h,001h,056h,055h,055h,051h	; b166  ..Q...eU....VUUQ
	defb 001h,005h,001h,056h,055h,055h,051h,001h,005h,001h,05ah,055h,055h,051h,001h,005h	; b176  ...VUUQ...ZUUQ..
	defb 001h,05ah,055h,05ah,051h,002h,004h,015h,0a6h,065h,010h	; b186  .ZUZQ....e.

; ----------------------------------------------------------------------
; DATOS cosas_43: objetos y efectos, dibujo 0x43: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb191..0xb1dc  (75 bytes)
DATA_cosas_43:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b191  ................
	defb 010h,003h,002h,0a5h,010h,003h,002h,0a5h,010h,002h,003h,001h,056h,051h,002h,003h	; b1a1  ............VQ..
	defb 001h,0a5h,051h,002h,004h,015h,065h,055h,010h,001h,005h,001h,056h,055h,055h,051h	; b1b1  ..Q...eU....VUUQ
	defb 001h,005h,001h,056h,055h,055h,051h,001h,005h,001h,05ah,055h,055h,051h,001h,005h	; b1c1  ...VUUQ...ZUUQ..
	defb 001h,05ah,055h,05ah,051h,002h,004h,015h,0a6h,065h,010h	; b1d1  .ZUZQ....e.

; ----------------------------------------------------------------------
; DATOS cosas_44: objetos y efectos, dibujo 0x44: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb1dc..0xb227  (75 bytes)
DATA_cosas_44:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b1dc  ................
	defb 010h,003h,002h,02eh,010h,003h,002h,02eh,010h,002h,003h,001h,0e6h,0e1h,002h,003h	; b1ec  ................
	defb 001h,02eh,0e1h,002h,004h,01eh,06eh,0eeh,010h,001h,005h,001h,0e6h,0eeh,0eeh,0e1h	; b1fc  ......n.........
	defb 001h,005h,001h,0e6h,0eeh,0eeh,0e1h,001h,005h,001h,0e2h,0eeh,0eeh,0e1h,001h,005h	; b20c  ................
	defb 001h,0e2h,0eeh,0e2h,0e1h,002h,004h,01eh,022h,02eh,010h	; b21c  ........"..

; ----------------------------------------------------------------------
; DATOS cosas_45: objetos y efectos, dibujo 0x45: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb227..0xb272  (75 bytes)
DATA_cosas_45:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b227  ................
	defb 010h,003h,002h,02eh,010h,003h,002h,02eh,010h,002h,003h,001h,0e6h,0e1h,002h,003h	; b237  ................
	defb 001h,02eh,0e1h,002h,004h,01eh,06eh,0eeh,010h,001h,005h,001h,0e6h,0eeh,0eeh,0e1h	; b247  ......n.........
	defb 001h,005h,001h,0e6h,0eeh,0eeh,0e1h,001h,005h,001h,0e2h,0eeh,0eeh,0e1h,001h,005h	; b257  ................
	defb 001h,0e2h,0eeh,0e2h,0e1h,002h,004h,01eh,022h,02eh,010h	; b267  ........"..

; ----------------------------------------------------------------------
; DATOS cosas_46: objetos y efectos, dibujo 0x46: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb272..0xb2bd  (75 bytes)
DATA_cosas_46:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b272  ................
	defb 010h,003h,002h,02eh,010h,003h,002h,02eh,010h,002h,003h,001h,0e6h,0e1h,002h,003h	; b282  ................
	defb 001h,02eh,0e1h,002h,004h,01eh,06eh,0eeh,010h,001h,005h,001h,0e6h,0eeh,0eeh,0e1h	; b292  ......n.........
	defb 001h,005h,001h,0e6h,0eeh,0eeh,0e1h,001h,005h,001h,0e2h,0eeh,0eeh,0e1h,001h,005h	; b2a2  ................
	defb 001h,0e2h,0eeh,0e2h,0e1h,002h,004h,01eh,022h,02eh,010h	; b2b2  ........"..

; ----------------------------------------------------------------------
; DATOS cosas_47: objetos y efectos, dibujo 0x47: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb2bd..0xb308  (75 bytes)
DATA_cosas_47:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b2bd  ................
	defb 010h,003h,002h,02eh,010h,003h,002h,02eh,010h,002h,003h,001h,0e6h,0e1h,002h,003h	; b2cd  ................
	defb 001h,02eh,0e1h,002h,004h,01eh,06eh,0eeh,010h,001h,005h,001h,0e6h,0eeh,0eeh,0e1h	; b2dd  ......n.........
	defb 001h,005h,001h,0e6h,0eeh,0eeh,0e1h,001h,005h,001h,0e2h,0eeh,0eeh,0e1h,001h,005h	; b2ed  ................
	defb 001h,0e2h,0eeh,0e2h,0e1h,002h,004h,01eh,022h,02eh,010h	; b2fd  ........"..

; ----------------------------------------------------------------------
; DATOS cosas_48: objetos y efectos, dibujo 0x48: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb308..0xb353  (75 bytes)
DATA_cosas_48:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b308  ................
	defb 010h,003h,002h,02ah,010h,003h,002h,02ah,010h,002h,003h,001h,0a6h,0a1h,002h,003h	; b318  ...*...*........
	defb 001h,02ah,0a1h,002h,004h,01ah,06ah,0aah,010h,001h,005h,001h,0a6h,0aah,0aah,0a1h	; b328  .*....j.........
	defb 001h,005h,001h,0a6h,0aah,0aah,0a1h,001h,005h,001h,0a2h,0aah,0aah,0a1h,001h,005h	; b338  ................
	defb 001h,0a2h,0aah,0a2h,0a1h,002h,004h,01ah,022h,02ah,010h	; b348  ........"*.

; ----------------------------------------------------------------------
; DATOS cosas_49: objetos y efectos, dibujo 0x49: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb353..0xb39e  (75 bytes)
DATA_cosas_49:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b353  ................
	defb 010h,003h,002h,02ah,010h,003h,002h,02ah,010h,002h,003h,001h,0a6h,0a1h,002h,003h	; b363  ...*...*........
	defb 001h,02ah,0a1h,002h,004h,01ah,06ah,0aah,010h,001h,005h,001h,0a6h,0aah,0aah,0a1h	; b373  .*....j.........
	defb 001h,005h,001h,0a6h,0aah,0aah,0a1h,001h,005h,001h,0a2h,0aah,0aah,0a1h,001h,005h	; b383  ................
	defb 001h,0a2h,0aah,0a2h,0a1h,002h,004h,01ah,022h,02ah,010h	; b393  ........"*.

; ----------------------------------------------------------------------
; DATOS cosas_4A: objetos y efectos, dibujo 0x4A: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb39e..0xb3e9  (75 bytes)
DATA_cosas_4A:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b39e  ................
	defb 010h,003h,002h,02ah,010h,003h,002h,02ah,010h,002h,003h,001h,0a6h,0a1h,002h,003h	; b3ae  ...*...*........
	defb 001h,02ah,0a1h,002h,004h,01ah,06ah,0aah,010h,001h,005h,001h,0a6h,0aah,0aah,0a1h	; b3be  .*....j.........
	defb 001h,005h,001h,0a6h,0aah,0aah,0a1h,001h,005h,001h,0a2h,0aah,0aah,0a1h,001h,005h	; b3ce  ................
	defb 001h,0a2h,0aah,0a2h,0a1h,002h,004h,01ah,022h,02ah,010h	; b3de  ........"*.

; ----------------------------------------------------------------------
; DATOS cosas_4B: objetos y efectos, dibujo 0x4B: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xb3e9..0xb434  (75 bytes)
DATA_cosas_4B:
	defb 000h,00eh,003h,001h,011h,003h,002h,085h,010h,003h,002h,015h,010h,003h,002h,012h	; b3e9  ................
	defb 010h,003h,002h,02ah,010h,003h,002h,02ah,010h,002h,003h,001h,0a6h,0a1h,002h,003h	; b3f9  ...*...*........
	defb 001h,02ah,0a1h,002h,004h,01ah,06ah,0aah,010h,001h,005h,001h,0a6h,0aah,0aah,0a1h	; b409  .*....j.........
	defb 001h,005h,001h,0a6h,0aah,0aah,0a1h,001h,005h,001h,0a2h,0aah,0aah,0a1h,001h,005h	; b419  ................
	defb 001h,0a2h,0aah,0a2h,0a1h,002h,004h,01ah,022h,02ah,010h	; b429  ........"*.

; ----------------------------------------------------------------------
; DATOS cosas_4C: objetos y efectos, dibujo 0x4C: 4 filas; de cada una, hueco,
;   bytes y puntos
;   0xb434..0xb44c  (24 bytes)
DATA_cosas_4C:
	defb 000h,004h,002h,003h,001h,0abh,061h,002h,004h,01ah,088h,08ah,010h,002h,004h,018h	; b434  ......a.........
	defb 06ah,0a8h,010h,002h,003h,001h,088h,081h	; b444  j.......

; ----------------------------------------------------------------------
; DATOS cosas_4D: objetos y efectos, dibujo 0x4D: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb44c..0xb47c  (48 bytes)
DATA_cosas_4D:
	defb 000h,008h,002h,003h,001h,061h,061h,002h,004h,010h,010h,010h,010h,001h,005h,001h	; b44c  .....aa.........
	defb 061h,001h,001h,061h,002h,004h,010h,016h,010h,010h,002h,003h,001h,0a6h,0a1h,002h	; b45c  a..a............
	defb 004h,01ah,086h,08ah,010h,002h,004h,018h,0aah,0a8h,010h,002h,003h,001h,088h,081h	; b46c  ................

; ----------------------------------------------------------------------
; DATOS cosas_4E: objetos y efectos, dibujo 0x4E: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb47c..0xb4ac  (48 bytes)
DATA_cosas_4E:
	defb 000h,008h,002h,003h,001h,061h,061h,002h,004h,010h,010h,010h,010h,001h,005h,001h	; b47c  .....aa.........
	defb 061h,001h,001h,061h,002h,004h,010h,016h,010h,010h,002h,003h,001h,0a6h,0a1h,002h	; b48c  a..a............
	defb 004h,01ah,086h,08ah,010h,002h,004h,018h,0aah,0a8h,010h,002h,003h,001h,088h,081h	; b49c  ................

; ----------------------------------------------------------------------
; DATOS cosas_4F: objetos y efectos, dibujo 0x4F: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb4ac..0xb4dc  (48 bytes)
DATA_cosas_4F:
	defb 000h,008h,002h,003h,001h,061h,061h,002h,004h,010h,010h,010h,010h,001h,005h,001h	; b4ac  .....aa.........
	defb 061h,001h,001h,061h,002h,004h,010h,016h,010h,010h,002h,003h,001h,0a6h,0a1h,002h	; b4bc  a..a............
	defb 004h,01ah,086h,08ah,010h,002h,004h,018h,0aah,0a8h,010h,002h,003h,001h,088h,081h	; b4cc  ................

; ----------------------------------------------------------------------
; DATOS cosas_50: objetos y efectos, dibujo 0x50: 1 filas; de cada una, hueco,
;   bytes y puntos
;   0xb4dc..0xb4eb  (15 bytes)
DATA_cosas_50:
	defb 000h,001h,000h,00bh,028h,0a8h,028h,022h,022h,022h,022h,028h,028h,0a8h,021h	; b4dc  ....(.(""""((.!

; ----------------------------------------------------------------------
; DATOS cosas_51: objetos y efectos, dibujo 0x51: 1 filas; de cada una, hueco,
;   bytes y puntos
;   0xb4eb..0xb4fa  (15 bytes)
DATA_cosas_51:
	defb 000h,001h,000h,00bh,028h,0a8h,028h,022h,022h,022h,022h,028h,028h,0a8h,021h	; b4eb  ....(.(""""((.!

; ----------------------------------------------------------------------
; DATOS cosas_52: objetos y efectos, dibujo 0x52: 22 filas; de cada una,
;   hueco, bytes y puntos
;   0xb4fa..0xb5ef  (245 bytes)
DATA_cosas_52:
	defb 000h,016h,001h,009h,001h,088h,0a6h,06ah,0a8h,088h,088h,088h,081h,001h,009h,011h	; b4fa  .......j........
	defb 011h,011h,011h,011h,011h,011h,011h,010h,000h,009h,001h,088h,0aah,06ah,0aah,088h	; b50a  .............j..
	defb 088h,088h,081h,001h,009h,011h,011h,011h,011h,011h,011h,011h,011h,010h,001h,009h	; b51a  ................
	defb 001h,088h,0a6h,06ah,0a8h,088h,088h,088h,081h,001h,009h,001h,011h,011h,011h,011h	; b52a  ...j............
	defb 011h,011h,011h,010h,001h,009h,001h,088h,0a6h,06ah,0a8h,088h,088h,088h,081h,001h	; b53a  .........j......
	defb 009h,001h,011h,011h,011h,011h,011h,011h,011h,010h,001h,009h,001h,088h,0a6h,06ah	; b54a  ...............j
	defb 0a8h,088h,088h,088h,081h,001h,009h,001h,011h,011h,011h,011h,011h,011h,011h,010h	; b55a  ................
	defb 001h,009h,018h,08ah,0a6h,0aah,088h,088h,088h,088h,010h,001h,009h,001h,011h,011h	; b56a  ................
	defb 011h,011h,011h,011h,011h,010h,001h,009h,001h,088h,0a6h,06ah,0a8h,088h,088h,088h	; b57a  ...........j....
	defb 081h,001h,009h,001h,011h,011h,011h,011h,011h,011h,011h,010h,001h,009h,001h,088h	; b58a  ................
	defb 0a6h,06ah,0a8h,088h,088h,088h,081h,001h,009h,001h,011h,011h,011h,011h,011h,011h	; b59a  .j..............
	defb 011h,010h,001h,009h,001h,088h,0a6h,06ah,0a8h,088h,088h,088h,081h,001h,009h,001h	; b5aa  .......j........
	defb 011h,011h,011h,011h,011h,011h,011h,011h,001h,00ah,001h,088h,08ah,066h,0aah,088h	; b5ba  .............f..
	defb 088h,088h,088h,010h,001h,009h,001h,011h,011h,011h,011h,011h,011h,011h,011h,001h	; b5ca  ................
	defb 009h,001h,088h,0a6h,06ah,0a8h,088h,088h,088h,081h,001h,009h,001h,011h,011h,011h	; b5da  ....j...........
	defb 011h,011h,011h,011h,010h	; b5ea

; ----------------------------------------------------------------------
; DATOS cosas_53: objetos y efectos, dibujo 0x53: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb5ef..0xb64a  (91 bytes)
DATA_cosas_53:
	defb 000h,008h,003h,006h,016h,066h,010h,000h,001h,061h,003h,007h,016h,055h,010h,000h	; b5ef  .....f...a...U..
	defb 015h,056h,010h,003h,007h,016h,055h,011h,011h,015h,056h,010h,003h,006h,016h,055h	; b5ff  .V....U...V....U
	defb 088h,088h,055h,051h,001h,00bh,001h,011h,015h,055h,068h,086h,055h,061h,011h,011h	; b60f  ..UQ.....Uh.Ua..
	defb 010h,000h,00ch,011h,011h,02eh,0e1h,056h,062h,065h,065h,02eh,0e2h,015h,051h,000h	; b61f  .......Vbee...Q.
	defb 00ch,058h,052h,0e3h,068h,065h,056h,065h,056h,022h,0eeh,02bh,081h,000h,00ch,058h	; b62f  .XR.heVeV".+...X
	defb 0b2h,03eh,026h,065h,056h,065h,056h,02eh,0e3h,02bh,085h	; b63f  .>&eVeV..+.

; ----------------------------------------------------------------------
; DATOS cosas_54: objetos y efectos, dibujo 0x54: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb64a..0xb6a4  (90 bytes)
DATA_cosas_54:
	defb 000h,008h,001h,007h,001h,065h,051h,000h,001h,055h,061h,001h,007h,001h,065h,051h	; b64a  .....eQ..Ua...eQ
	defb 011h,011h,055h,061h,001h,007h,001h,065h,058h,028h,025h,055h,061h,001h,007h,011h	; b65a  ..Ua...eX(%Ua...
	defb 055h,056h,055h,065h,056h,010h,000h,009h,011h,021h,015h,066h,026h,056h,051h,011h	; b66a  UVUeV....!.f&VQ.
	defb 011h,000h,00bh,012h,056h,086h,055h,066h,055h,066h,086h,021h,011h,011h,000h,00ch	; b67a  ....V.UfUf.!....
	defb 05bh,056h,066h,055h,066h,055h,066h,066h,08bh,0b2h,0bbh,010h,000h,00ch,05bh,056h	; b68a  [VfUfUff......[V
	defb 066h,055h,066h,055h,066h,066h,088h,05bh,05bh,081h	; b69a  fUfUff.[[.

; ----------------------------------------------------------------------
; DATOS cosas_55: objetos y efectos, dibujo 0x55: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb6a4..0xb6ff  (91 bytes)
DATA_cosas_55:
	defb 000h,008h,003h,006h,016h,066h,010h,000h,001h,061h,003h,007h,016h,055h,010h,000h	; b6a4  .....f...a...U..
	defb 015h,056h,010h,003h,007h,016h,055h,011h,011h,015h,056h,010h,003h,006h,016h,055h	; b6b4  .V....U...V....U
	defb 085h,058h,055h,051h,001h,00bh,001h,011h,015h,055h,065h,056h,055h,061h,011h,011h	; b6c4  .XUQ.....UeVUa..
	defb 010h,000h,00ch,011h,011h,021h,011h,056h,062h,065h,065h,023h,012h,015h,051h,000h	; b6d4  .....!.Vbee#..Q.
	defb 00ch,058h,052h,013h,068h,065h,056h,065h,056h,022h,031h,02bh,081h,000h,00ch,058h	; b6e4  .XR.heVeV"1+...X
	defb 0b2h,031h,026h,065h,056h,065h,056h,023h,023h,02bh,085h	; b6f4  .1&eVeV##+.

; ----------------------------------------------------------------------
; DATOS cosas_56: objetos y efectos, dibujo 0x56: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb6ff..0xb756  (87 bytes)
DATA_cosas_56:
	defb 000h,008h,003h,006h,016h,061h,000h,000h,016h,061h,002h,007h,001h,065h,051h,000h	; b6ff  .....a...a...eQ.
	defb 001h,055h,061h,002h,007h,001h,065h,051h,011h,011h,055h,061h,002h,007h,001h,065h	; b70f  .Ua...eQ..Ua...e
	defb 058h,018h,085h,055h,061h,003h,007h,015h,055h,018h,086h,055h,061h,010h,001h,00bh	; b71f  X..Ua...U..Ua...
	defb 011h,011h,085h,066h,028h,056h,055h,088h,0a1h,011h,011h,000h,00ch,011h,0b5h,06ah	; b72f  ...f(VU........j
	defb 081h,055h,061h,065h,066h,018h,0bbh,02bh,0b1h,000h,00ch,015h,0b5h,086h,082h,055h	; b73f  .Uaef..+.......U
	defb 066h,065h,066h,068h,0b8h,055h,0b8h	; b74f

; ----------------------------------------------------------------------
; DATOS cosas_57: objetos y efectos, dibujo 0x57: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb756..0xb7b3  (93 bytes)
DATA_cosas_57:
	defb 000h,008h,002h,007h,001h,065h,051h,000h,001h,055h,061h,002h,007h,001h,065h,051h	; b756  .....eQ..Ua...eQ
	defb 011h,011h,055h,061h,002h,007h,001h,065h,055h,055h,055h,055h,061h,003h,007h,015h	; b766  ..Ua...eUUUUa...
	defb 055h,055h,056h,055h,061h,011h,001h,00bh,011h,011h,055h,066h,055h,056h,055h,055h	; b776  UUVUa.....UfUVUU
	defb 051h,011h,011h,000h,00ch,011h,0b5h,055h,051h,055h,065h,065h,066h,015h,055h,02bh	; b786  Q......UQUeef.U+
	defb 0b1h,000h,00ch,015h,0b5h,066h,052h,055h,066h,065h,066h,065h,055h,055h,0b8h,000h	; b796  .....fRUfefeUU..
	defb 00ch,015h,0b5h,086h,082h,055h,066h,065h,066h,068h,0b8h,055h,0b8h	; b7a6  .....Ufefh.U.

; ----------------------------------------------------------------------
; DATOS cosas_58: objetos y efectos, dibujo 0x58: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb7b3..0xb80c  (89 bytes)
DATA_cosas_58:
	defb 000h,008h,001h,007h,001h,066h,061h,000h,000h,016h,010h,001h,007h,006h,021h,021h	; b7b3  .....fa.......!!
	defb 000h,001h,022h,061h,001h,007h,001h,062h,021h,011h,011h,022h,061h,001h,007h,001h	; b7c3  .."a...b!.."a...
	defb 062h,02eh,022h,0e2h,022h,061h,000h,008h,011h,011h,022h,026h,0eeh,062h,026h,010h	; b7d3  b."."a...."&.b&.
	defb 000h,00bh,012h,021h,012h,061h,066h,026h,021h,011h,011h,011h,011h,000h,00ch,05bh	; b7e3  ...!.af&!......[
	defb 056h,0e1h,022h,0e6h,0e2h,061h,056h,02eh,0e2h,0bbh,011h,000h,00ch,05bh,056h,011h	; b7f3  V."..aV......[V.
	defb 022h,06eh,062h,061h,061h,06eh,05bh,05bh,081h	; b803  "nbaan[[.

; ----------------------------------------------------------------------
; DATOS cosas_59: objetos y efectos, dibujo 0x59: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb80c..0xb867  (91 bytes)
DATA_cosas_59:
	defb 000h,008h,002h,007h,001h,066h,010h,000h,001h,066h,010h,002h,007h,016h,055h,010h	; b80c  .....f...f....U.
	defb 000h,015h,055h,061h,002h,007h,016h,055h,011h,011h,015h,055h,061h,002h,007h,016h	; b81c  ..Ua...U...Ua...
	defb 055h,057h,027h,075h,055h,061h,000h,009h,011h,011h,011h,055h,056h,077h,065h,056h	; b82c  UW'uUa.....UVweV
	defb 011h,000h,00ch,012h,022h,017h,075h,062h,076h,056h,057h,077h,011h,011h,011h,000h	; b83c  ....".ubvVWw....
	defb 00ch,05bh,056h,066h,087h,055h,066h,056h,067h,077h,02bh,02bh,0b1h,000h,00ch,05bh	; b84c  .[Vf.UfVgw++...[
	defb 056h,067h,075h,055h,066h,056h,066h,077h,072h,055h,0b8h	; b85c  VguUfVfwrU.

; ----------------------------------------------------------------------
; DATOS cosas_5A: objetos y efectos, dibujo 0x5A: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xb867..0xb8c2  (91 bytes)
DATA_cosas_5A:
	defb 000h,008h,003h,007h,001h,066h,010h,000h,001h,066h,010h,003h,007h,016h,055h,051h	; b867  .....f...f....UQ
	defb 000h,001h,055h,061h,003h,007h,016h,055h,011h,011h,011h,055h,061h,003h,007h,016h	; b877  ..Ua...U...Ua...
	defb 055h,055h,012h,015h,055h,061h,003h,009h,011h,065h,056h,021h,065h,055h,011h,011h	; b887  UU..Ua...eV!eU..
	defb 011h,000h,00ch,011h,011h,011h,055h,055h,065h,032h,066h,055h,051h,022h,021h,000h	; b897  ......UUe2fUQ"!.
	defb 00ch,01bh,0b2h,0b2h,055h,056h,055h,066h,055h,058h,066h,065h,0b5h,000h,00ch,085h	; b8a7  ....UVUfUXfe....
	defb 085h,025h,056h,066h,055h,066h,055h,055h,056h,065h,0b5h	; b8b7  .%VfUfUUVe.

; ----------------------------------------------------------------------
; DATOS cosas_5B: objetos y efectos, dibujo 0x5B: 4 filas; de cada una, hueco,
;   bytes y puntos
;   0xb8c2..0xb90e  (76 bytes)
DATA_cosas_5B:
	defb 000h,004h,001h,010h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; b8c2  ................
	defb 011h,021h,012h,010h,000h,011h,001h,022h,022h,022h,022h,022h,022h,022h,022h,022h	; b8d2  .!....."""""""""
	defb 022h,022h,022h,022h,026h,062h,0e1h,000h,011h,001h,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; b8e2  """"&b..........
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,026h,062h,0e1h,001h,010h,011h,011h,011h,011h	; b8f2  .......&b.......
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,021h,012h,010h	; b902  .........!..

; ----------------------------------------------------------------------
; DATOS cosas_5C: objetos y efectos, dibujo 0x5C: 3 filas; de cada una, hueco,
;   bytes y puntos
;   0xb90e..0xb947  (57 bytes)
DATA_cosas_5C:
	defb 000h,003h,001h,010h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; b90e  ................
	defb 011h,011h,061h,010h,000h,011h,001h,022h,022h,022h,022h,022h,022h,022h,022h,022h	; b91e  ..a...."""""""""
	defb 022h,022h,022h,022h,022h,026h,061h,001h,010h,011h,011h,011h,011h,011h,011h,011h	; b92e  """""&a.........
	defb 011h,011h,011h,011h,011h,011h,011h,061h,010h	; b93e  .......a.

; ----------------------------------------------------------------------
; DATOS cosas_5D: objetos y efectos, dibujo 0x5D: 3 filas; de cada una, hueco,
;   bytes y puntos
;   0xb947..0xb970  (41 bytes)
DATA_cosas_5D:
	defb 000h,003h,000h,00bh,077h,071h,011h,011h,011h,011h,011h,011h,011h,012h,010h,000h	; b947  ....wq..........
	defb 00bh,018h,088h,088h,088h,088h,088h,088h,088h,088h,086h,061h,000h,00bh,077h,071h	; b957  ...........a..wq
	defb 011h,011h,011h,011h,011h,011h,011h,012h,010h	; b967  .........

; ----------------------------------------------------------------------
; DATOS cosas_5E: objetos y efectos, dibujo 0x5E: 3 filas; de cada una, hueco,
;   bytes y puntos
;   0xb970..0xb999  (41 bytes)
DATA_cosas_5E:
	defb 000h,003h,000h,00bh,077h,071h,011h,011h,011h,011h,011h,011h,011h,012h,010h,000h	; b970  ....wq..........
	defb 00bh,018h,088h,088h,088h,088h,088h,088h,088h,088h,086h,061h,000h,00bh,077h,071h	; b980  ...........a..wq
	defb 011h,011h,011h,011h,011h,011h,011h,012h,010h	; b990  .........

; ----------------------------------------------------------------------
; DATOS cosas_5F: objetos y efectos, dibujo 0x5F: 3 filas; de cada una, hueco,
;   bytes y puntos
;   0xb999..0xb9c2  (41 bytes)
DATA_cosas_5F:
	defb 000h,003h,000h,00bh,0bbh,0b1h,011h,011h,011h,011h,011h,011h,011h,012h,010h,000h	; b999  ................
	defb 00bh,018h,08bh,088h,088h,088h,088h,088h,088h,088h,086h,061h,000h,00bh,0bbh,0b1h	; b9a9  ...........a....
	defb 011h,011h,011h,011h,011h,011h,011h,012h,010h	; b9b9  .........

; ----------------------------------------------------------------------
; DATOS cosas_60: objetos y efectos, dibujo 0x60: 3 filas; de cada una, hueco,
;   bytes y puntos
;   0xb9c2..0xb9eb  (41 bytes)
DATA_cosas_60:
	defb 000h,003h,000h,00bh,0bbh,0b1h,011h,011h,011h,011h,011h,011h,011h,012h,010h,000h	; b9c2  ................
	defb 00bh,018h,08bh,088h,088h,088h,088h,088h,088h,088h,086h,061h,000h,00bh,0bbh,0b1h	; b9d2  ...........a....
	defb 011h,011h,011h,011h,011h,011h,011h,012h,010h	; b9e2  .........

; ----------------------------------------------------------------------
; DATOS cosas_61: objetos y efectos, dibujo 0x61: 3 filas; de cada una, hueco,
;   bytes y puntos
;   0xb9eb..0xba14  (41 bytes)
DATA_cosas_61:
	defb 000h,003h,000h,00bh,0bbh,0b1h,011h,011h,011h,011h,011h,011h,011h,012h,010h,000h	; b9eb  ................
	defb 00bh,018h,08bh,088h,088h,088h,088h,088h,088h,088h,086h,061h,000h,00bh,0bbh,0b1h	; b9fb  ...........a....
	defb 011h,011h,011h,011h,011h,011h,011h,012h,010h	; ba0b  .........

; ----------------------------------------------------------------------
; DATOS cosas_62: objetos y efectos, dibujo 0x62: 5 filas; de cada una, hueco,
;   bytes y puntos
;   0xba14..0xba2c  (24 bytes)
DATA_cosas_62:
	defb 000h,005h,000h,002h,011h,010h,000h,002h,016h,011h,000h,003h,068h,061h,010h,000h	; ba14  ............ha..
	defb 003h,016h,081h,010h,000h,002h,081h,061h	; ba24  .......a

; ----------------------------------------------------------------------
; DATOS cosas_63: objetos y efectos, dibujo 0x63: 5 filas; de cada una, hueco,
;   bytes y puntos
;   0xba2c..0xba45  (25 bytes)
DATA_cosas_63:
	defb 000h,005h,000h,002h,011h,011h,000h,003h,016h,086h,010h,000h,003h,068h,061h,010h	; ba2c  .............ha.
	defb 000h,003h,016h,018h,010h,000h,002h,011h,011h	; ba3c  .........

; ----------------------------------------------------------------------
; DATOS cosas_64: objetos y efectos, dibujo 0x64: 5 filas; de cada una, hueco,
;   bytes y puntos
;   0xba45..0xba5e  (25 bytes)
DATA_cosas_64:
	defb 000h,005h,000h,002h,061h,081h,000h,003h,086h,011h,010h,000h,003h,068h,061h,010h	; ba45  ....a........ha.
	defb 000h,003h,016h,011h,010h,000h,002h,011h,011h	; ba55  .........

; ----------------------------------------------------------------------
; DATOS cosas_65: objetos y efectos, dibujo 0x65: 5 filas; de cada una, hueco,
;   bytes y puntos
;   0xba5e..0xba75  (23 bytes)
DATA_cosas_65:
	defb 000h,005h,000h,002h,011h,011h,000h,002h,016h,011h,000h,003h,068h,061h,010h,000h	; ba5e  ............ha..
	defb 002h,086h,011h,000h,002h,011h,010h	; ba6e

; ----------------------------------------------------------------------
; DATOS cosas_66: objetos y efectos, dibujo 0x66: 21 filas; de cada una,
;   hueco, bytes y puntos
;   0xba75..0xbaec  (119 bytes)
DATA_cosas_66:
	defb 000h,015h,005h,003h,001h,013h,010h,005h,004h,001h,066h,010h,010h,005h,004h,001h	; ba75  ..........f.....
	defb 016h,011h,061h,005h,004h,001h,026h,011h,061h,005h,004h,011h,026h,013h,061h,004h	; ba85  ..a...&.a...&.a.
	defb 005h,001h,061h,026h,033h,061h,004h,005h,001h,011h,026h,033h,061h,005h,004h,011h	; ba95  ..a&3a....&3a...
	defb 026h,023h,061h,005h,004h,001h,016h,012h,031h,005h,004h,001h,026h,011h,011h,005h	; baa5  &#a.....1...&...
	defb 004h,001h,026h,010h,010h,005h,003h,001h,026h,010h,005h,003h,001h,026h,010h,005h	; bab5  ..&.....&....&..
	defb 003h,001h,026h,010h,005h,003h,001h,026h,010h,005h,003h,001h,026h,010h,005h,003h	; bac5  ..&....&....&...
	defb 001h,026h,010h,005h,003h,001h,026h,010h,005h,003h,012h,066h,010h,005h,003h,013h	; bad5  .&....&....f....
	defb 022h,010h,005h,003h,012h,022h,010h	; bae5

; ----------------------------------------------------------------------
; DATOS cosas_67: objetos y efectos, dibujo 0x67: 18 filas; de cada una,
;   hueco, bytes y puntos
;   0xbaec..0xbb51  (101 bytes)
DATA_cosas_67:
	defb 003h,012h,008h,002h,001h,010h,006h,004h,011h,000h,011h,011h,006h,004h,011h,011h	; baec  ................
	defb 013h,061h,006h,004h,013h,036h,021h,010h,006h,003h,013h,062h,061h,006h,004h,016h	; bafc  .a...6!....ba...
	defb 036h,026h,011h,006h,005h,013h,022h,032h,036h,010h,006h,005h,016h,013h,023h,016h	; bb0c  6&...."26.....#.
	defb 010h,005h,005h,001h,021h,012h,031h,061h,005h,005h,012h,021h,003h,016h,010h,004h	; bb1c  ....!.1a...!....
	defb 005h,001h,022h,010h,001h,011h,004h,005h,001h,021h,000h,001h,010h,004h,002h,012h	; bb2c  .."......!......
	defb 021h,003h,003h,001h,062h,010h,003h,003h,011h,026h,010h,003h,002h,012h,021h,003h	; bb3c  !...b....&....!.
	defb 002h,001h,010h,00ch,000h	; bb4c

; ----------------------------------------------------------------------
; DATOS cosas_68: objetos y efectos, dibujo 0x68: 16 filas; de cada una,
;   hueco, bytes y puntos
;   0xbb51..0xbbb3  (98 bytes)
DATA_cosas_68:
	defb 005h,010h,008h,001h,011h,002h,008h,001h,010h,000h,000h,000h,001h,061h,010h,002h	; bb51  .............a..
	defb 009h,012h,021h,011h,011h,011h,011h,011h,011h,011h,002h,009h,013h,026h,022h,022h	; bb61  ..!..........&""
	defb 022h,012h,022h,021h,061h,002h,009h,012h,026h,066h,066h,066h,066h,066h,066h,063h	; bb71  "."!a...&ffffffc
	defb 002h,009h,001h,011h,011h,011h,011h,011h,033h,031h,011h,007h,003h,001h,033h,031h	; bb81  ........31....31
	defb 007h,004h,013h,022h,023h,010h,006h,005h,001h,013h,033h,036h,010h,007h,004h,011h	; bb91  ..."#.....36....
	defb 066h,066h,010h,007h,003h,001h,011h,011h,00ch,000h,00ch,000h,00ch,000h,00ch,000h	; bba1  ff..............
	defb 00ch,000h	; bbb1

; ----------------------------------------------------------------------
; DATOS cosas_69: objetos y efectos, dibujo 0x69: 19 filas; de cada una,
;   hueco, bytes y puntos
;   0xbbb3..0xbc1a  (103 bytes)
DATA_cosas_69:
	defb 002h,013h,004h,001h,011h,003h,003h,001h,022h,010h,003h,003h,001h,012h,061h,004h	; bbb3  ........".....a.
	defb 002h,016h,021h,004h,002h,001h,021h,004h,003h,001h,022h,010h,005h,002h,012h,021h	; bbc3  ..!...!..."....!
	defb 005h,003h,001h,022h,010h,006h,004h,012h,010h,001h,010h,006h,004h,012h,011h,016h	; bbd3  ..."............
	defb 011h,006h,004h,001h,023h,063h,011h,006h,004h,001h,013h,063h,010h,006h,004h,016h	; bbe3  ....#c.....c....
	defb 032h,036h,010h,005h,005h,001h,032h,033h,062h,011h,005h,006h,001h,063h,023h,012h	; bbf3  26....23b....c#.
	defb 011h,010h,006h,005h,016h,032h,061h,021h,010h,006h,004h,011h,033h,010h,011h,006h	; bc03  .....2a!....3...
	defb 003h,001h,011h,010h,007h,001h,011h	; bc13

; ----------------------------------------------------------------------
; DATOS cosas_6A: objetos y efectos, dibujo 0x6A: 21 filas; de cada una,
;   hueco, bytes y puntos
;   0xbc1a..0xbc95  (123 bytes)
DATA_cosas_6A:
	defb 000h,015h,005h,003h,001h,012h,010h,005h,003h,001h,012h,010h,005h,003h,001h,062h	; bc1a  ...............b
	defb 010h,005h,003h,001h,062h,010h,005h,003h,001h,062h,010h,005h,003h,001h,062h,010h	; bc2a  ....b....b....b.
	defb 005h,003h,001h,062h,010h,005h,003h,001h,062h,010h,005h,003h,001h,062h,010h,005h	; bc3a  ...b....b....b..
	defb 003h,001h,062h,010h,004h,004h,001h,001h,062h,010h,004h,004h,016h,011h,062h,010h	; bc4a  ..b.....b.....b.
	defb 003h,005h,001h,063h,021h,013h,010h,003h,005h,001h,063h,022h,062h,010h,003h,005h	; bc5a  ...c!.....c"b...
	defb 001h,063h,023h,062h,011h,003h,005h,001h,013h,023h,062h,011h,003h,005h,001h,013h	; bc6a  .c#b.....#b.....
	defb 021h,062h,010h,003h,005h,001h,011h,011h,062h,010h,004h,004h,011h,011h,013h,010h	; bc7a  !b......b.......
	defb 004h,004h,001h,001h,066h,010h,005h,003h,001h,013h,010h	; bc8a  ....f......

; ----------------------------------------------------------------------
; DATOS cosas_6B: objetos y efectos, dibujo 0x6B: 19 filas; de cada una,
;   hueco, bytes y puntos
;   0xbc95..0xbcfb  (102 bytes)
DATA_cosas_6B:
	defb 002h,013h,008h,001h,011h,007h,003h,001h,012h,010h,007h,003h,001h,062h,010h,007h	; bc95  .............b..
	defb 002h,002h,061h,007h,002h,012h,021h,004h,005h,011h,000h,001h,022h,010h,003h,005h	; bca5  ..a...!....."...
	defb 001h,066h,010h,012h,021h,003h,005h,016h,013h,010h,012h,010h,003h,005h,061h,032h	; bcb5  .f..!.........a2
	defb 061h,022h,010h,002h,005h,001h,013h,022h,016h,011h,002h,005h,001h,032h,036h,023h	; bcc5  a".....".....26#
	defb 010h,003h,004h,016h,022h,036h,010h,003h,004h,001h,063h,063h,010h,003h,004h,011h	; bcd5  ...."6....cc....
	defb 026h,033h,011h,003h,004h,063h,011h,011h,011h,003h,004h,011h,010h,001h,010h,003h	; bce5  &3...c..........
	defb 001h,011h,00ch,000h,00ch,000h	; bcf5

; ----------------------------------------------------------------------
; DATOS cosas_6C: objetos y efectos, dibujo 0x6C: 14 filas; de cada una,
;   hueco, bytes y puntos
;   0xbcfb..0xbd46  (75 bytes)
DATA_cosas_6C:
	defb 007h,00eh,000h,009h,011h,011h,033h,031h,011h,011h,011h,011h,011h,000h,009h,013h	; bcfb  ......31........
	defb 066h,066h,066h,066h,066h,066h,066h,011h,000h,009h,016h,012h,022h,021h,022h,022h	; bd0b  fffffff....."!""
	defb 022h,026h,021h,000h,009h,011h,011h,011h,011h,011h,011h,011h,011h,021h,001h,008h	; bd1b  "&!..........!..
	defb 001h,016h,010h,000h,000h,000h,001h,010h,002h,001h,011h,00ch,000h,00ch,000h,00ch	; bd2b  ................
	defb 000h,00ch,000h,00ch,000h,00ch,000h,00ch,000h,00ch,000h	; bd3b  ...........

; ----------------------------------------------------------------------
; DATOS cosas_6D: objetos y efectos, dibujo 0x6D: 19 filas; de cada una,
;   hueco, bytes y puntos
;   0xbd46..0xbdad  (103 bytes)
DATA_cosas_6D:
	defb 002h,013h,005h,002h,001h,010h,005h,002h,016h,061h,003h,005h,001h,010h,013h,036h	; bd46  .........a.....6
	defb 010h,003h,005h,011h,021h,062h,031h,010h,003h,005h,011h,012h,013h,023h,011h,003h	; bd56  ....!b1......#..
	defb 005h,001h,012h,063h,023h,011h,004h,004h,013h,026h,036h,010h,004h,003h,016h,032h	; bd66  ...c#....&6....2
	defb 011h,003h,004h,001h,063h,063h,021h,003h,005h,001h,061h,011h,012h,010h,004h,004h	; bd76  ....cc!...a.....
	defb 011h,000h,012h,010h,006h,002h,012h,021h,006h,003h,001h,022h,010h,007h,002h,012h	; bd86  .......!..."....
	defb 021h,007h,002h,001h,021h,007h,003h,001h,026h,010h,007h,003h,001h,062h,011h,008h	; bd96  !...!...&....b..
	defb 002h,012h,021h,008h,002h,001h,010h	; bda6

; ----------------------------------------------------------------------
; DATOS cosas_6E: objetos y efectos, dibujo 0x6E: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbdad..0xbde5  (56 bytes)
DATA_cosas_6E:
	defb 000h,008h,002h,004h,010h,000h,000h,010h,001h,005h,001h,0e1h,001h,001h,0b1h,001h	; bdad  ................
	defb 005h,001h,001h,01bh,01ah,011h,000h,006h,011h,01bh,010h,016h,0aah,01bh,000h,006h	; bdbd  ................
	defb 01eh,011h,001h,01ah,066h,011h,000h,006h,010h,010h,000h,011h,0aeh,0a1h,003h,003h	; bdcd  ....f...........
	defb 01bh,01ah,011h,003h,003h,001h,001h,0b1h	; bddd  ........

; ----------------------------------------------------------------------
; DATOS cosas_6F: objetos y efectos, dibujo 0x6F: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbde5..0xbe1b  (54 bytes)
DATA_cosas_6F:
	defb 000h,008h,005h,001h,010h,002h,004h,010h,001h,001h,0b1h,001h,005h,001h,0b1h,01bh	; bde5  ................
	defb 01bh,011h,000h,006h,011h,000h,010h,011h,0a8h,0b1h,000h,006h,018h,011h,001h,01ah	; bdf5  ................
	defb 066h,011h,000h,006h,011h,01bh,010h,016h,0aah,01bh,001h,005h,001h,000h,01bh,01bh	; be05  f...............
	defb 011h,003h,003h,001h,001h,0b1h	; be15

; ----------------------------------------------------------------------
; DATOS cosas_70: objetos y efectos, dibujo 0x70: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbe1b..0xbe53  (56 bytes)
DATA_cosas_70:
	defb 000h,008h,002h,002h,010h,001h,001h,005h,001h,0a1h,01ah,010h,010h,000h,006h,010h	; be1b  ................
	defb 011h,01eh,0b1h,081h,0b1h,000h,006h,0e1h,0a1h,011h,018h,0aah,081h,000h,006h,01eh	; be2b  ................
	defb 011h,0a1h,01ah,0aah,081h,000h,006h,001h,000h,011h,001h,0a8h,01bh,002h,004h,01eh	; be3b  ................
	defb 01bh,01bh,011h,002h,003h,001h,001h,001h	; be4b  ........

; ----------------------------------------------------------------------
; DATOS cosas_71: objetos y efectos, dibujo 0x71: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbe53..0xbe83  (48 bytes)
DATA_cosas_71:
	defb 000h,008h,004h,001h,010h,003h,002h,001h,0e1h,002h,003h,010h,010h,011h,000h,006h	; be53  ................
	defb 001h,001h,0b1h,01eh,01eh,010h,000h,006h,01bh,011h,011h,0b1h,0eah,081h,000h,006h	; be63  ................
	defb 010h,01bh,010h,010h,018h,011h,001h,005h,001h,000h,000h,001h,0e1h,005h,001h,010h	; be73  ................

; ----------------------------------------------------------------------
; DATOS cosas_72: objetos y efectos, dibujo 0x72: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbe83..0xbebb  (56 bytes)
DATA_cosas_72:
	defb 000h,008h,002h,004h,010h,000h,000h,010h,001h,005h,001h,0e1h,001h,001h,0b1h,001h	; be83  ................
	defb 005h,001h,001h,01bh,01ah,011h,000h,006h,011h,01bh,010h,016h,0aah,01bh,000h,006h	; be93  ................
	defb 01eh,011h,001h,01ah,066h,011h,000h,006h,010h,010h,000h,011h,0aeh,0a1h,003h,003h	; bea3  ....f...........
	defb 01bh,01ah,011h,003h,003h,001h,001h,0b1h	; beb3  ........

; ----------------------------------------------------------------------
; DATOS cosas_73: objetos y efectos, dibujo 0x73: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbebb..0xbef1  (54 bytes)
DATA_cosas_73:
	defb 000h,008h,005h,001h,010h,002h,004h,010h,001h,001h,0b1h,001h,005h,001h,0b1h,01bh	; bebb  ................
	defb 01bh,011h,000h,006h,011h,000h,010h,011h,0a8h,0b1h,000h,006h,018h,011h,001h,01ah	; becb  ................
	defb 066h,011h,000h,006h,011h,01bh,010h,016h,0aah,01bh,001h,005h,001h,000h,01bh,01bh	; bedb  f...............
	defb 011h,003h,003h,001h,001h,0b1h	; beeb

; ----------------------------------------------------------------------
; DATOS cosas_74: objetos y efectos, dibujo 0x74: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbef1..0xbf29  (56 bytes)
DATA_cosas_74:
	defb 000h,008h,002h,002h,010h,001h,001h,005h,001h,0a1h,01ah,010h,010h,000h,006h,010h	; bef1  ................
	defb 011h,01eh,0b1h,081h,0b1h,000h,006h,0e1h,0a1h,011h,018h,0aah,081h,000h,006h,01eh	; bf01  ................
	defb 011h,0a1h,01ah,0aah,081h,000h,006h,001h,000h,011h,001h,0a8h,01bh,002h,004h,01eh	; bf11  ................
	defb 01bh,01bh,011h,002h,003h,001h,001h,001h	; bf21  ........

; ----------------------------------------------------------------------
; DATOS cosas_75: objetos y efectos, dibujo 0x75: 8 filas; de cada una, hueco,
;   bytes y puntos
;   0xbf29..0xbf59  (48 bytes)
DATA_cosas_75:
	defb 000h,008h,004h,001h,010h,003h,002h,001h,0e1h,002h,003h,010h,010h,011h,000h,006h	; bf29  ................
	defb 001h,001h,0b1h,01eh,01eh,010h,000h,006h,01bh,011h,011h,0b1h,0eah,081h,000h,006h	; bf39  ................
	defb 010h,01bh,010h,010h,018h,011h,001h,005h,001h,000h,000h,001h,0e1h,005h,001h,010h	; bf49  ................

; ----------------------------------------------------------------------
; DATOS cosas_76: objetos y efectos, dibujo 0x76: 15 filas; de cada una,
;   hueco, bytes y puntos
;   0xbf59..0xbf9c  (67 bytes)
DATA_cosas_76:
	defb 001h,00fh,002h,001h,001h,002h,002h,01ah,010h,002h,001h,001h,005h,001h,010h,003h	; bf59  ................
	defb 003h,001h,001h,0a1h,001h,005h,010h,000h,016h,010h,010h,000h,005h,001h,0a1h,011h	; bf69  ................
	defb 0a1h,010h,001h,005h,011h,061h,010h,000h,010h,002h,004h,010h,001h,001h,0a1h,003h	; bf79  .....a..........
	defb 003h,016h,010h,010h,002h,002h,010h,001h,001h,002h,001h,0a1h,002h,001h,010h,006h	; bf89  ................
	defb 000h,006h,000h	; bf99

; ----------------------------------------------------------------------
; DATOS cosas_77: objetos y efectos, dibujo 0x77: 16 filas; de cada una,
;   hueco, bytes y puntos
;   0xbf9c..0xbff3  (87 bytes)
DATA_cosas_77:
	defb 000h,010h,000h,005h,001h,000h,000h,000h,001h,000h,006h,01ah,010h,000h,000h,01ah	; bf9c  ................
	defb 010h,000h,005h,001h,000h,000h,000h,001h,006h,000h,006h,000h,002h,001h,010h,001h	; bfac  ................
	defb 003h,001h,061h,001h,001h,004h,001h,01ah,016h,010h,002h,004h,001h,001h,000h,010h	; bfbc  ..a.............
	defb 002h,004h,001h,000h,001h,0a1h,002h,004h,016h,010h,000h,010h,001h,002h,010h,001h	; bfcc  ................
	defb 000h,002h,001h,0a1h,001h,005h,010h,001h,000h,000h,010h,002h,004h,01ah,010h,001h	; bfdc  ................
	defb 0a1h,002h,004h,001h,000h,000h,010h	; bfec

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 0xFF
;   0xbff3..0xc000  (13 bytes)
DATA_libre:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff3  .............
