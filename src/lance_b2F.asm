; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x2F
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS musica_7_ritmo_2: Musica 7, el ritmo, en el formato del FM-PAC (sigue)
;   0xa000..0xa115  (277 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x2F: el final de la musica, el teclado y el mando, las ordenes del VDP, las paletas, la cuenta del final y los records =====
; ----------------------------------------------------------------------
DATA_musica_7_ritmo_2:
	defb 028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h	; a000  (.0.(.0.(.0.0.(.
	defb 030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,028h,009h	; a010  0.(.0.(.0.(.0.(.
	defb 028h,009h,028h,009h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h	; a020  (.(.0.(.0.0.(.0.
	defb 028h,012h,028h,009h,028h,009h,028h,009h,028h,009h,030h,012h,028h,012h,030h,009h	; a030  (.(.(.(.(.0.(.0.
	defb 030h,009h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h	; a040  0.(.0.(.0.(.0.(.
	defb 030h,009h,030h,009h,028h,012h,030h,012h,028h,012h,028h,009h,028h,009h,028h,009h	; a050  0.0.(.0.(.(.(.(.
	defb 028h,009h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h,028h,012h	; a060  (.0.(.0.0.(.0.(.
	defb 030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h	; a070  0.(.0.(.0.0.(.0.
	defb 028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h	; a080  (.0.(.0.(.0.0.(.
	defb 030h,012h,028h,012h,028h,009h,028h,009h,028h,009h,028h,009h,030h,012h,028h,012h	; a090  0.(.(.(.(.(.0.(.
	defb 030h,009h,030h,009h,028h,012h,030h,012h,028h,012h,028h,009h,028h,009h,028h,009h	; a0a0  0.0.(.0.(.(.(.(.
	defb 028h,009h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h,028h,012h	; a0b0  (.0.(.0.0.(.0.(.
	defb 030h,012h,028h,012h,030h,012h,028h,012h,030h,009h,030h,009h,028h,012h,030h,012h	; a0c0  0.(.0.(.0.0.(.0.
	defb 028h,012h,028h,009h,028h,009h,028h,009h,028h,009h,030h,012h,028h,012h,030h,009h	; a0d0  (.(.(.(.(.0.(.0.
	defb 030h,009h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h	; a0e0  0.(.0.(.0.(.0.(.
	defb 030h,009h,030h,009h,028h,012h,030h,012h,028h,012h,030h,012h,028h,012h,030h,012h	; a0f0  0.0.(.0.(.0.(.0.
	defb 028h,012h,030h,009h,030h,009h,028h,012h,030h,012h,028h,012h,028h,009h,028h,009h	; a100  (.0.0.(.0.(.(.(.
	defb 028h,009h,028h,009h,0ffh	; a110

; ----------------------------------------------------------------------
; DATOS musica_7_voz_3: Musica 7, voz 3, en el formato del FM-PAC
;   0xa115..0xa3fc  (743 bytes)
DATA_musica_7_voz_3:
	defb 07bh,067h,000h,090h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a115  {g..8.1...1.8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a125  ..1.8.1...1.8.1.
	defb 03bh,009h,031h,009h,000h,090h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h	; a135  ..1...8.1...1.8.
	defb 031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h	; a145  1...1.8.1...1.8.
	defb 031h,009h,03bh,009h,031h,009h,000h,048h,038h,009h,031h,009h,03bh,009h,031h,009h	; a155  1...1..H8.1...1.
	defb 038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h	; a165  8.1...1.8.1...1.
	defb 038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h	; a175  8.1...1.8.1...1.
	defb 038h,009h,031h,009h,03bh,009h,031h,009h,000h,090h,038h,009h,031h,009h,03bh,009h	; a185  8.1...1...8.1...
	defb 031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h	; a195  1.8.1...1.8.1...
	defb 031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,000h,090h,038h,009h,031h,009h	; a1a5  1.8.1...1...8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a1b5  ..1.8.1...1.8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,000h,048h,038h,009h	; a1c5  ..1.8.1...1..H8.
	defb 031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h	; a1d5  1...1.8.1...1.8.
	defb 031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h	; a1e5  1...1.8.1...1.8.
	defb 031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,077h,064h	; a1f5  1...1.8.1...1.wd
	defb 034h,024h,034h,009h,036h,009h,038h,009h,039h,009h,03bh,024h,034h,024h,033h,024h	; a205  4$4.6.8.9..$4$3$
	defb 034h,012h,033h,024h,031h,012h,02fh,024h,034h,024h,034h,009h,036h,009h,038h,009h	; a215  4.3$1./$4$4.6.8.
	defb 039h,009h,03bh,024h,034h,024h,03bh,024h,03dh,012h,03bh,024h,039h,012h,038h,012h	; a225  9..$4$.$=..$9.8.
	defb 039h,012h,03bh,012h,034h,012h,000h,012h,034h,012h,033h,012h,034h,012h,000h,012h	; a235  9...4...4.3.4...
	defb 034h,012h,03bh,012h,034h,012h,000h,012h,034h,012h,039h,012h,038h,012h,036h,012h	; a245  4...4...4.9.8.6.
	defb 034h,012h,034h,024h,034h,009h,036h,009h,038h,009h,039h,009h,03bh,024h,034h,024h	; a255  4.4$4.6.8.9..$4$
	defb 033h,024h,034h,012h,033h,024h,031h,012h,02fh,024h,034h,024h,034h,009h,036h,009h	; a265  3$4.3$1./$4$4.6.
	defb 038h,009h,039h,009h,03bh,024h,034h,024h,03bh,024h,03dh,012h,03bh,024h,039h,012h	; a275  8.9..$4$.$=..$9.
	defb 038h,012h,039h,012h,03bh,012h,034h,012h,000h,012h,034h,012h,033h,012h,034h,012h	; a285  8.9...4...4.3.4.
	defb 000h,012h,034h,012h,03bh,012h,034h,012h,000h,012h,034h,012h,039h,012h,038h,012h	; a295  ..4...4...4.9.8.
	defb 036h,012h,034h,012h,03bh,024h,039h,009h,038h,009h,036h,009h,034h,009h,034h,024h	; a2a5  6.4..$9.8.6.4.4$
	defb 034h,009h,036h,009h,038h,009h,039h,009h,07bh,067h,038h,009h,031h,009h,03bh,009h	; a2b5  4.6.8.9.{g8.1...
	defb 031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h	; a2c5  1.8.1...1.8.1...
	defb 031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,077h,064h,03bh,024h,039h,009h	; a2d5  1.8.1...1.wd.$9.
	defb 038h,009h,036h,009h,034h,009h,034h,024h,034h,009h,036h,009h,038h,009h,039h,009h	; a2e5  8.6.4.4$4.6.8.9.
	defb 07bh,067h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h	; a2f5  {g8.1...1.8.1...
	defb 031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h	; a305  1.8.1...1.8.1...
	defb 031h,009h,077h,064h,038h,01bh,034h,009h,038h,024h,07bh,067h,038h,009h,031h,009h	; a315  1.wd8.4.8${g8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a325  ..1.8.1...1.8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a335  ..1.8.1...1.8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,077h,064h,03bh,024h	; a345  ..1.8.1...1.wd.$
	defb 039h,009h,038h,009h,036h,009h,034h,009h,034h,024h,034h,009h,036h,009h,038h,009h	; a355  9.8.6.4.4$4.6.8.
	defb 039h,009h,07bh,067h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a365  9.{g8.1...1.8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a375  ..1.8.1...1.8.1.
	defb 03bh,009h,031h,009h,077h,064h,03bh,024h,039h,009h,038h,009h,036h,009h,034h,009h	; a385  ..1.wd.$9.8.6.4.
	defb 034h,024h,034h,009h,036h,009h,038h,009h,039h,009h,07bh,067h,038h,009h,031h,009h	; a395  4$4.6.8.9.{g8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h	; a3a5  ..1.8.1...1.8.1.
	defb 03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,077h,064h,038h,01bh	; a3b5  ..1.8.1...1.wd8.
	defb 034h,009h,038h,024h,07bh,067h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h	; a3c5  4.8${g8.1...1.8.
	defb 031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h	; a3d5  1...1.8.1...1.8.
	defb 031h,009h,03bh,009h,031h,009h,038h,009h,031h,009h,03bh,009h,031h,009h,038h,009h	; a3e5  1...1.8.1...1.8.
	defb 031h,009h,03bh,009h,031h,009h,0ffh	; a3f5

; ----------------------------------------------------------------------
; DATOS musica_7_voz_4: Musica 7, voz 4, en el formato del FM-PAC
;   0xa3fc..0xa6e3  (743 bytes)
DATA_musica_7_voz_4:
	defb 07bh,067h,000h,090h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a3fc  {g..4.1.6.1.4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a40c  6.1.4.1.6.1.4.1.
	defb 036h,009h,031h,009h,000h,090h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h	; a41c  6.1...4.1.6.1.4.
	defb 031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h	; a42c  1.6.1.4.1.6.1.4.
	defb 031h,009h,036h,009h,031h,009h,000h,048h,034h,009h,031h,009h,036h,009h,031h,009h	; a43c  1.6.1..H4.1.6.1.
	defb 034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h	; a44c  4.1.6.1.4.1.6.1.
	defb 034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h	; a45c  4.1.6.1.4.1.6.1.
	defb 034h,009h,031h,009h,036h,009h,031h,009h,000h,090h,034h,009h,031h,009h,036h,009h	; a46c  4.1.6.1...4.1.6.
	defb 031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h	; a47c  1.4.1.6.1.4.1.6.
	defb 031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,000h,090h,034h,009h,031h,009h	; a48c  1.4.1.6.1...4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a49c  6.1.4.1.6.1.4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,000h,048h,034h,009h	; a4ac  6.1.4.1.6.1..H4.
	defb 031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h	; a4bc  1.6.1.4.1.6.1.4.
	defb 031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h	; a4cc  1.6.1.4.1.6.1.4.
	defb 031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,077h,064h	; a4dc  1.6.1.4.1.6.1.wd
	defb 040h,024h,040h,009h,042h,009h,044h,009h,045h,009h,047h,024h,040h,024h,03fh,024h	; a4ec  @$@.B.D.E.G$@$?$
	defb 040h,012h,03fh,024h,03dh,012h,03bh,024h,040h,024h,040h,009h,042h,009h,044h,009h	; a4fc  @.?$=..$@$@.B.D.
	defb 045h,009h,047h,024h,040h,024h,047h,024h,049h,012h,047h,024h,045h,012h,044h,012h	; a50c  E.G$@$G$I.G$E.D.
	defb 045h,012h,047h,012h,040h,012h,000h,012h,040h,012h,03fh,012h,040h,012h,000h,012h	; a51c  E.G.@...@.?.@...
	defb 040h,012h,047h,012h,040h,012h,000h,012h,040h,012h,045h,012h,044h,012h,042h,012h	; a52c  @.G.@...@.E.D.B.
	defb 040h,012h,040h,024h,040h,009h,042h,009h,044h,009h,045h,009h,047h,024h,040h,024h	; a53c  @.@$@.B.D.E.G$@$
	defb 03fh,024h,040h,012h,03fh,024h,03dh,012h,03bh,024h,040h,024h,040h,009h,042h,009h	; a54c  ?$@.?$=..$@$@.B.
	defb 044h,009h,045h,009h,047h,024h,040h,024h,047h,024h,049h,012h,047h,024h,045h,012h	; a55c  D.E.G$@$G$I.G$E.
	defb 044h,012h,045h,012h,047h,012h,040h,012h,000h,012h,040h,012h,03fh,012h,040h,012h	; a56c  D.E.G.@...@.?.@.
	defb 000h,012h,040h,012h,047h,012h,040h,012h,000h,012h,040h,012h,045h,012h,044h,012h	; a57c  ..@.G.@...@.E.D.
	defb 042h,012h,040h,012h,034h,024h,033h,009h,031h,009h,02fh,009h,02fh,009h,02fh,024h	; a58c  B.@.4$3.1./././$
	defb 02fh,009h,031h,009h,033h,009h,034h,009h,07bh,067h,034h,009h,031h,009h,036h,009h	; a59c  /.1.3.4.{g4.1.6.
	defb 031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h	; a5ac  1.4.1.6.1.4.1.6.
	defb 031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,077h,064h,034h,024h,033h,009h	; a5bc  1.4.1.6.1.wd4$3.
	defb 031h,009h,02fh,009h,02fh,009h,02fh,024h,02fh,009h,031h,009h,033h,009h,034h,009h	; a5cc  1./././$/.1.3.4.
	defb 07bh,067h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h	; a5dc  {g4.1.6.1.4.1.6.
	defb 031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h	; a5ec  1.4.1.6.1.4.1.6.
	defb 031h,009h,077h,064h,033h,01bh,02fh,009h,033h,024h,07bh,067h,034h,009h,031h,009h	; a5fc  1.wd3./.3${g4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a60c  6.1.4.1.6.1.4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a61c  6.1.4.1.6.1.4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,077h,064h,034h,024h	; a62c  6.1.4.1.6.1.wd4$
	defb 033h,009h,031h,009h,02fh,009h,02fh,009h,02fh,024h,02fh,009h,031h,009h,033h,009h	; a63c  3.1./././$/.1.3.
	defb 034h,009h,07bh,067h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a64c  4.{g4.1.6.1.4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a65c  6.1.4.1.6.1.4.1.
	defb 036h,009h,031h,009h,077h,064h,034h,024h,033h,009h,031h,009h,02fh,009h,02fh,009h	; a66c  6.1.wd4$3.1././.
	defb 02fh,024h,02fh,009h,031h,009h,033h,009h,034h,009h,07bh,067h,034h,009h,031h,009h	; a67c  /$/.1.3.4.{g4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h,031h,009h	; a68c  6.1.4.1.6.1.4.1.
	defb 036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,077h,064h,033h,01bh	; a69c  6.1.4.1.6.1.wd3.
	defb 02fh,009h,033h,024h,07bh,067h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h	; a6ac  /.3${g4.1.6.1.4.
	defb 031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h	; a6bc  1.6.1.4.1.6.1.4.
	defb 031h,009h,036h,009h,031h,009h,034h,009h,031h,009h,036h,009h,031h,009h,034h,009h	; a6cc  1.6.1.4.1.6.1.4.
	defb 031h,009h,036h,009h,031h,009h,0ffh	; a6dc

; ----------------------------------------------------------------------
; DATOS musica_7_voz_1: Musica 7, voz 1, en el formato del FM-PAC
;   0xa6e3..0xa926  (579 bytes)
DATA_musica_7_voz_1:
	defb 07ch,065h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a6e3  |eL.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a6f3  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a703  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,04ch,012h,04eh,012h,047h,012h,045h,012h,044h,012h	; a713  G.L.K.L.N.G.E.D.
	defb 042h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a723  B.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a733  @.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a743  @.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a753  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a763  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,04ch,012h,04eh,012h,047h,012h,045h,012h,044h,012h	; a773  G.L.K.L.N.G.E.D.
	defb 042h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a783  B.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a793  @.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a7a3  @.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a7b3  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a7c3  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,04ch,012h,04eh,012h,047h,012h,045h,012h,044h,012h	; a7d3  G.L.K.L.N.G.E.D.
	defb 042h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a7e3  B.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a7f3  @.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a803  @.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a813  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a823  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,04ch,012h,04eh,012h,047h,012h,045h,012h,044h,012h	; a833  G.L.K.L.N.G.E.D.
	defb 042h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a843  B.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a853  @.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a863  @.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a873  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a883  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,04ch,012h,04eh,012h,047h,012h,045h,012h,044h,012h	; a893  G.L.K.L.N.G.E.D.
	defb 042h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a8a3  B.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a8b3  @.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a8c3  @.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a8d3  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,044h,012h,040h,012h,044h,012h	; a8e3  G.L.K.I.G.D.@.D.
	defb 047h,012h,04ch,012h,04bh,012h,04ch,012h,04eh,012h,047h,012h,045h,012h,044h,012h	; a8f3  G.L.K.L.N.G.E.D.
	defb 042h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a903  B.L.K.I.G.E.D.B.
	defb 040h,012h,04ch,012h,04bh,012h,049h,012h,047h,012h,045h,012h,044h,012h,042h,012h	; a913  @.L.K.I.G.E.D.B.
	defb 040h,012h,0ffh	; a923

; ----------------------------------------------------------------------
; DATOS musica_7_voz_5: Musica 7, voz 5, en el formato del FM-PAC
;   0xa926..0xa989  (99 bytes)
DATA_musica_7_voz_5:
	defb 07ah,065h,03bh,090h,03bh,090h,03bh,090h,038h,048h,03bh,048h,039h,090h,039h,048h	; a926  ze......8H.H9.9H
	defb 03bh,048h,03bh,090h,03bh,090h,03bh,090h,038h,048h,03bh,048h,039h,090h,039h,048h	; a936  .H......8H.H9.9H
	defb 03bh,048h,03bh,090h,03bh,090h,03bh,090h,038h,048h,03bh,048h,039h,090h,039h,048h	; a946  .H......8H.H9.9H
	defb 03bh,048h,03bh,090h,03bh,090h,03bh,090h,038h,048h,03bh,048h,039h,090h,039h,048h	; a956  .H......8H.H9.9H
	defb 03bh,048h,03bh,090h,03bh,090h,03bh,090h,038h,048h,03bh,048h,039h,090h,039h,048h	; a966  .H......8H.H9.9H
	defb 03bh,048h,03bh,090h,03bh,090h,03bh,090h,038h,048h,03bh,048h,039h,090h,039h,048h	; a976  .H......8H.H9.9H
	defb 03bh,048h,0ffh	; a986

; ----------------------------------------------------------------------
; DATOS musica_7_voz_2: Musica 7, voz 2, en el formato del FM-PAC
;   0xa989..0xa9d4  (75 bytes)
DATA_musica_7_voz_2:
	defb 07ah,065h,034h,090h,033h,090h,031h,090h,02fh,090h,02dh,090h,02dh,090h,034h,090h	; a989  ze4.3.1./.-.-.4.
	defb 033h,090h,031h,090h,02fh,090h,02dh,090h,02dh,090h,034h,090h,033h,090h,031h,090h	; a999  3.1./.-.-.4.3.1.
	defb 02fh,090h,02dh,090h,02dh,090h,034h,090h,033h,090h,031h,090h,02fh,090h,02dh,090h	; a9a9  /.-.-.4.3.1./.-.
	defb 02dh,090h,034h,090h,033h,090h,031h,090h,02fh,090h,02dh,090h,02dh,090h,034h,090h	; a9b9  -.4.3.1./.-.-.4.
	defb 033h,090h,031h,090h,02fh,090h,02dh,090h,02dh,090h,0ffh	; a9c9  3.1./.-.-..

; ======================================================================
; CODIGO 0xa9d4..0xaa28  (84 bytes)
; ======================================================================


letra:		; La tecla que se aprieta, ya con mayusculas; 0, ninguna. Con A = 0 solo mira ocho filas
	push hl			;a9d4   ; guarda los registros que va a usar
	push de			;a9d5
	push bc			;a9d6
	ld de,00001h		;a9d7   ; el bit 0, fila 0
	ld bc,00b08h		;a9da   ; B, 11 filas; C, 8 bits
	or a			;a9dd
	jr nz,L_A9E2		;a9de   ; con A = 0, sin el teclado numerico
	ld b,009h		;a9e0   ; 9 veces
L_A9E2:
	push bc			;a9e2   ; fila por fila
	push de			;a9e3
	ld a,d			;a9e4
	call fila_teclado		;a9e5   ; Lee la fila A del teclado
	and e			;a9e8   ; un cero es una tecla apretada
	jr z,L_A9FA		;a9e9   ; a: de fila y bit a letra
	pop de			;a9eb
	rlc e		;a9ec   ; el bit siguiente
	pop bc			;a9ee
	dec c			;a9ef
	jr nz,L_A9E2		;a9f0   ; a: fila por fila
	inc d			;a9f2   ; la fila siguiente
	ld c,008h		;a9f3
	djnz L_A9E2		;a9f5   ; a: fila por fila
	xor a			;a9f7   ; ninguna
	jr L_AA24		;a9f8
L_A9FA:
	pop de			;a9fa   ; de fila y bit a letra
	pop bc			;a9fb
	sla d		;a9fc   ; fila x 8
	sla d		;a9fe
	sla d		;aa00
	ld a,008h		;aa02
	sub c			;aa04   ; mas el bit
	add a,d			;aa05
	ld e,a			;aa06
	ld d,000h		;aa07
	ld hl,0aa28h		;aa09   ; Las letras de cada fila del teclado
	add hl,de			;aa0c
	ld a,(hl)			;aa0d   ; el dato de esa tabla
	cp 061h		;aa0e
	jr c,L_AA24		;aa10   ; no es una letra
	cp 07bh		;aa12   ; SHIFT
	jr nc,L_AA24		;aa14
	push af			;aa16
	ld a,006h		;aa17   ; la fila de SHIFT
	call fila_teclado		;aa19   ; Lee la fila A del teclado
	and 001h		;aa1c
	pop de			;aa1e
	ld a,d			;aa1f
	jr nz,L_AA24		;aa20   ; suelta: en minuscula
	sub 020h		;aa22   ; a mayuscula
L_AA24:
	pop bc			;aa24   ; y los deja como estaban
	pop de			;aa25
	pop hl			;aa26
	ret			;aa27

; ----------------------------------------------------------------------
; DATOS letras_teclado: Las letras de cada fila del teclado: ocho por fila,
;   once filas
;   0xaa28..0xaa80  (88 bytes)
DATA_letras_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; aa28  01234567
	defb 038h,039h,02dh,05eh,05ch,040h,05bh,03bh	; aa30  89-^\@[.
	defb 03ah,05dh,02ch,02eh,02fh,000h,061h,062h	; aa38  :],./.ab
	defb 063h,064h,065h,066h,067h,068h,069h,06ah	; aa40  cdefghij
	defb 06bh,06ch,06dh,06eh,06fh,070h,071h,072h	; aa48  klmnopqr
	defb 073h,074h,075h,076h,077h,078h,079h,07ah	; aa50  stuvwxyz
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aa58  ........
	defb 000h,000h,01bh,009h,000h,008h,018h,00dh	; aa60  ........
	defb 020h,00ch,012h,07fh,01dh,01eh,01fh,01ch	; aa68   .......
	defb 000h,000h,000h,030h,031h,032h,033h,034h	; aa70  ...01234
	defb 035h,036h,037h,038h,039h,02dh,02ch,02eh	; aa78  56789-,.

; ======================================================================
; CODIGO 0xaa80..0xaaf5  (117 bytes)
; ======================================================================


fila_teclado:		; Lee la fila A del teclado
	cp 00bh		;aa80
	ret nc			;aa82   ; solo hay once filas
	push af			;aa83
	ld c,0aah		;aa84   ; el puerto 0xAA elige la fila
	in a,(c)		;aa86
	and 0f0h		;aa88   ; sin tocar los otros cuatro bits
	ld b,a			;aa8a
	pop af			;aa8b
	or b			;aa8c
	out (c),a		;aa8d
	dec c			;aa8f   ; y el 0xA9 la lee
	in a,(c)		;aa90
	ret			;aa92
direccion:		; 0, nada; 1 a 8, hacia donde, desde arriba y como el reloj
	ld a,008h		;aa93   ; los cursores
	call fila_teclado		;aa95   ; Lee la fila A del teclado
	rrca			;aa98
	rrca			;aa99
	rrca			;aa9a
	rrca			;aa9b   ; 4 bits a la derecha
	and 00fh		;aa9c
	xor 00fh		;aa9e   ; los apretados, a uno
	call de_bits		;aaa0
	or a			;aaa3
	ret nz			;aaa4   ; hay cursores
	ld a,009h		;aaa5   ; la fila 9
	call fila_teclado		;aaa7   ; el teclado numerico: 8 y 2, 4 y 6, y las esquinas
	rrca			;aaaa
	rrca			;aaab
	rrca			;aaac
	rrca			;aaad   ; 4 bits a la derecha
	and 00fh		;aaae
	xor 00fh		;aab0   ; los apretados, a uno
	ld hl,0aaf5h		;aab2   ; De la fila 9 del teclado
	ld e,a			;aab5
	ld d,000h		;aab6
	add hl,de			;aab8
	ld a,(hl)			;aab9   ; el dato de esa tabla
	push af			;aaba
	ld a,00ah		;aabb   ; la fila 10
	call fila_teclado		;aabd   ; Lee la fila A del teclado
	rrca			;aac0
	and 00fh		;aac1
	xor 00fh		;aac3   ; lo mismo con la otra fila
	ld hl,0ab05h		;aac5   ; De la fila 10
	ld e,a			;aac8
	ld d,000h		;aac9
	add hl,de			;aacb
	ld e,(hl)			;aacc
	pop af			;aacd
	or e			;aace   ; las dos filas, juntas
	call de_bits		;aacf
	or a			;aad2
	ret nz			;aad3   ; hay teclado numerico
	call mando_1		;aad4   ; el mando 1, y si no, el 2
	call de_mando		;aad7
	or a			;aada
	ret nz			;aadb   ; hay mando 1
	call mando_2		;aadc
de_mando:
	and 00fh		;aadf
	xor 00fh		;aae1   ; el mando tambien va al reves
	ld hl,0ab15h		;aae3   ; De los cuatro bits del mando a direccion
	ld e,a			;aae6
	ld d,000h		;aae7
	add hl,de			;aae9
	ld a,(hl)			;aaea   ; el dato de esa tabla
	ret			;aaeb
de_bits:
	ld e,a			;aaec
	ld d,000h		;aaed
	ld hl,0ab24h		;aaef   ; De los cuatro bits de las teclas a direccion
	add hl,de			;aaf2
	ld a,(hl)			;aaf3   ; el dato de esa tabla
	ret			;aaf4

; ----------------------------------------------------------------------
; DATOS numericas_1: De la fila 9 del teclado (0 a 4 del numerico) a bits
;   0xaaf5..0xab05  (16 bytes)
DATA_numericas_1:
	defb 000h,005h,004h,000h,00ch,000h,000h,000h,001h,000h,005h,000h,000h,000h,000h,000h	; aaf5  ................

; ----------------------------------------------------------------------
; DATOS numericas_2: De la fila 10 (5 a 9 del numerico) a bits
;   0xab05..0xab15  (16 bytes)
DATA_numericas_2:
	defb 000h,008h,003h,000h,002h,00ah,000h,000h,00ah,000h,000h,000h,000h,000h,000h,000h	; ab05  ................

; ----------------------------------------------------------------------
; DATOS mando_a_direccion: De los cuatro bits del mando a direccion
;   0xab15..0xab24  (15 bytes)
DATA_mando_a_direccion:
	defb 000h,001h,005h,000h,007h,008h,006h,000h,003h,002h,004h,000h,000h,000h,000h	; ab15  ...............

; ----------------------------------------------------------------------
; DATOS bits_a_direccion: De los cuatro bits de las teclas a direccion
;   0xab24..0xab34  (16 bytes)
DATA_bits_a_direccion:
	defb 000h,007h,001h,008h,005h,006h,000h,000h,003h,000h,002h,000h,004h,000h,000h,000h	; ab24  ................

; ======================================================================
; CODIGO 0xab34..0xac6b  (311 bytes)
; ======================================================================


disparo:		; 0 si se aprieta el espacio o el boton 1 de un mando
	ld a,008h		;ab34   ; la fila 8
	call fila_teclado		;ab36   ; Lee la fila A del teclado
	and 001h		;ab39
	ld a,0ffh		;ab3b
	ret z			;ab3d   ; el espacio
	call mando_1		;ab3e
	and 010h		;ab41
	ld a,0ffh		;ab43
	ret z			;ab45   ; boton 1 del mando 1
	call mando_2		;ab46
	and 010h		;ab49
	ld a,0ffh		;ab4b
	ret z			;ab4d   ; boton 1 del mando 2
	xor a			;ab4e
	ret			;ab4f
boton_menu:		; 0 si se aprieta RETURN o el boton 2 de un mando
	ld a,007h		;ab50   ; la fila 7
	call fila_teclado		;ab52   ; Lee la fila A del teclado
	and 080h		;ab55
	ld a,0ffh		;ab57
	ret z			;ab59   ; RETURN
	call mando_1		;ab5a
	and 020h		;ab5d
	ld a,0ffh		;ab5f
	ret z			;ab61   ; boton 2 del mando 1
	call mando_2		;ab62
	and 020h		;ab65
	ld a,0ffh		;ab67
	ret z			;ab69   ; boton 2 del mando 2
	xor a			;ab6a
	ret			;ab6b
mando_1:
	ld a,00fh		;ab6c   ; el registro 15 del PSG elige el mando
	di			;ab6e
	out (0a0h),a		;ab6f
	in a,(0a2h)		;ab71
	and 0dfh		;ab73   ; bit 6 a cero: el mando 1
	or 04ch		;ab75
	out (0a1h),a		;ab77
	ld a,00eh		;ab79   ; y el 14 lo lee
	out (0a0h),a		;ab7b
	in a,(0a2h)		;ab7d
	ei			;ab7f
	ret			;ab80
mando_2:
	ld a,00fh		;ab81
	di			;ab83
	out (0a0h),a		;ab84
	in a,(0a2h)		;ab86
	and 0afh		;ab88   ; bits 4 y 6: el mando 2
	or 003h		;ab8a
	out (0a1h),a		;ab8c
	ld a,00eh		;ab8e
	out (0a0h),a		;ab90
	in a,(0a2h)		;ab92
	ei			;ab94
	ret			;ab95
agua:		; Diez colores de la paleta, corridos un puesto cada vez: el agua de la cascada
	ld de,0d1c4h		;ab96   ; por que paso va el agua de la cascada
	ld a,(de)			;ab99   ; de 0 a 9
	inc a			;ab9a
	cp 00ah		;ab9b
	jr c,L_ABA0		;ab9d
	xor a			;ab9f
L_ABA0:
	ld (de),a			;aba0
	add a,006h		;aba1   ; el primer color que gira, el 6
	ld hl,(0af25h)		;aba3   ; la paleta de la cascada, desde su color 6
	ld bc,0000ch		;aba6
	add hl,bc			;aba9
	ld b,00ah		;abaa   ; 10 veces
L_ABAC:
	push bc			;abac
	push af			;abad
	ex af,af'			;abae
	ld d,(hl)			;abaf   ; rojo y azul
	ld a,d			;abb0
	and 007h		;abb1
	ld e,a			;abb3
	ld a,d			;abb4
	rrca			;abb5
	rrca			;abb6
	rrca			;abb7
	rrca			;abb8   ; 4 bits a la derecha
	and 007h		;abb9   ; el rojo
	ld c,a			;abbb
	inc hl			;abbc
	ld d,(hl)			;abbd   ; el verde
	inc hl			;abbe
	push hl			;abbf
	ld l,d			;abc0
	ex af,af'			;abc1
	call un_color_ya		;abc2   ; Pone un color de la paleta en el VDP
	pop hl			;abc5
	pop af			;abc6
	inc a			;abc7
	cp 010h		;abc8   ; del 6 al 15, y vuelta
	jr c,L_ABCE		;abca
	ld a,006h		;abcc
L_ABCE:
	pop bc			;abce
	djnz L_ABAC		;abcf   ; otra vuelta
	ret			;abd1
pagina_dibujo:
	ld (0faf6h),a		;abd2   ; la pagina en la que se pinta
	ret			;abd5
pagina_vista:
	push af			;abd6
	call 0c00fh		;abd7   ; que acabe la orden que haya
	pop af			;abda
	and 003h		;abdb   ; dos bits: cuatro paginas
	ld (0faf5h),a		;abdd   ; la pagina que se ve
	rrca			;abe0
	rrca			;abe1
	rrca			;abe2   ; 3 bits a la derecha
	or 01fh		;abe3   ; R#2 = pagina x 32 + 31
	ld e,a			;abe5
	ld d,002h		;abe6   ; R#2
	di			;abe8   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),e		;abe9
	ld a,080h		;abeb   ; el bit 7 dice que es un registro
	add a,d			;abed   ; D es el numero
	out (c),a		;abee   ; escrito el registro del VDP
	ei			;abf0
	ret			;abf1
un_color_ya:		; Pone un color de la paleta en el VDP
	ld d,c			;abf2
	ld h,a			;abf3   ; el color
	push de			;abf4
	call 0c00fh		;abf5   ; Espera a que el VDP acabe
	ld a,(0d210h)		;abf8   ; el puerto del VDP, el de leer
	inc a			;abfb   ; el puerto de los registros
	ld c,a			;abfc
	ld e,h			;abfd
	ld d,010h		;abfe   ; R#16
	di			;ac00   ; que la interrupcion no se cuele entre las dos escrituras
	out (c),e		;ac01
	ld a,080h		;ac03   ; el bit 7 dice que es un registro
	add a,d			;ac05   ; D es el numero
	out (c),a		;ac06   ; escrito el registro del VDP
	inc c			;ac08   ; y el puerto de la paleta
	pop de			;ac09
	ld a,d			;ac0a
	rrca			;ac0b
	rrca			;ac0c
	rrca			;ac0d
	rrca			;ac0e   ; 4 bits a la derecha
	or e			;ac0f   ; rojo por arriba y azul por abajo
	out (c),a		;ac10
	out (c),l		;ac12   ; y el verde
	ei			;ac14
	ret			;ac15
borra_pagina:		; Borra la pagina que se pinta: HMMV
	ld hl,0ac75h		;ac16   ; 256 x 212
	call 0c00fh		;ac19   ; Espera a que el VDP acabe
	ld a,(0d210h)		;ac1c   ; el puerto del VDP, el de leer
	inc a			;ac1f   ; el puerto de los registros
	ld c,a			;ac20
	di			;ac21
	ld a,024h		;ac22   ; desde R#36, de uno en uno
	or 000h		;ac24
	ld e,a			;ac26
	ld d,011h		;ac27   ; R#17
	out (c),e		;ac29
	ld a,080h		;ac2b   ; el bit 7 dice que es un registro
	add a,d			;ac2d   ; D es el numero
	out (c),a		;ac2e   ; escrito el registro del VDP
	inc c			;ac30
	inc c			;ac31
	ld b,003h		;ac32   ; 3 bytes
	otir		;ac34   ; el sitio, menos la pagina
	ld a,(0faf6h)		;ac36   ; la pagina en la que se pinta
	out (c),a		;ac39
	ld b,006h		;ac3b   ; 6 bytes
	otir		;ac3d   ; el tamaño, el color y la direccion
	ld a,0c0h		;ac3f   ; HMMV: rellena a toda velocidad
	out (c),a		;ac41
	ei			;ac43
	ret			;ac44
borra_todo:		; Borra las cuatro paginas: HMMV de 1.023 lineas
	ld hl,0ac6bh		;ac45   ; Desde
rellena:		; HMMV con los once bytes de HL
	call 0c00fh		;ac48   ; Espera a que el VDP acabe
	ld a,(0d210h)		;ac4b   ; el puerto del VDP, el de leer
	inc a			;ac4e   ; el puerto de los registros
	ld c,a			;ac4f
	di			;ac50
	ld a,024h		;ac51   ; desde R#36, de uno en uno
	or 000h		;ac53
	ld e,a			;ac55
	ld d,011h		;ac56   ; R#17
	out (c),e		;ac58
	ld a,080h		;ac5a   ; el bit 7 dice que es un registro
	add a,d			;ac5c   ; D es el numero
	out (c),a		;ac5d   ; escrito el registro del VDP
	inc c			;ac5f
	inc c			;ac60
	ld b,00ah		;ac61   ; 10 bytes
	otir		;ac63   ; los diez registros
	ld a,0c0h		;ac65   ; HMMV
	out (c),a		;ac67
	ei			;ac69
	ret			;ac6a

; ----------------------------------------------------------------------
; DATOS orden_borra_todo: Desde (0, 0), 256 x 1.023
;   0xac6b..0xac75  (10 bytes)
DATA_orden_borra_todo:
	defb 000h,000h,000h,000h,000h,001h,0ffh,003h,000h,000h	; ac6b  ..........

; ----------------------------------------------------------------------
; DATOS orden_borra_pagina: 256 x 212
;   0xac75..0xac7e  (9 bytes)
DATA_orden_borra_pagina:
	defb 000h,000h,000h,000h,001h,0d4h,000h,000h,000h	; ac75  .........

; ======================================================================
; CODIGO 0xac7e..0xad67  (233 bytes)
; ======================================================================


copia_ventana:		; YMMM o HMMM: el fondo limpio de la pagina 2
	call 0c00fh		;ac7e   ; Espera a que el VDP acabe
	di			;ac81
	ld a,022h		;ac82   ; desde R#34
	or 000h		;ac84
	ld e,a			;ac86
	ld d,011h		;ac87   ; R#17
	out (c),e		;ac89
	ld a,080h		;ac8b   ; el bit 7 dice que es un registro
	add a,d			;ac8d   ; D es el numero
	out (c),a		;ac8e   ; escrito el registro del VDP
	inc c			;ac90
	inc c			;ac91
	ld b,006h		;ac92   ; 6 bytes
	otir		;ac94   ; seis registros: linea de origen, destino y pagina
	dec c			;ac96
	dec c			;ac97
	ld d,02ah		;ac98   ; R#42
	ld e,(hl)			;ac9a
	out (c),e		;ac9b
	ld a,080h		;ac9d   ; el bit 7 dice que es un registro
	add a,d			;ac9f   ; D es el numero
	out (c),a		;aca0   ; escrito el registro del VDP
	inc hl			;aca2
	inc d			;aca3   ; el registro siguiente
	ld e,(hl)			;aca4
	out (c),e		;aca5
	ld a,080h		;aca7   ; el bit 7 dice que es un registro
	add a,d			;aca9   ; D es el numero
	out (c),a		;acaa   ; escrito el registro del VDP
	inc hl			;acac
	inc d			;acad   ; el registro siguiente
	inc d			;acae   ; el registro siguiente
	ld e,(hl)			;acaf
	out (c),e		;acb0
	ld a,080h		;acb2   ; el bit 7 dice que es un registro
	add a,d			;acb4   ; D es el numero
	out (c),a		;acb5   ; escrito el registro del VDP
	inc hl			;acb7
	inc d			;acb8   ; el registro siguiente
	ld e,0e0h		;acb9   ; YMMM: copia hacia arriba o abajo hasta el borde
	out (c),e		;acbb
	ld a,080h		;acbd   ; el bit 7 dice que es un registro
	add a,d			;acbf   ; D es el numero
	out (c),a		;acc0   ; escrito el registro del VDP
	ei			;acc2
	ret			;acc3
corre_pantalla:		; HMMM con los trece bytes de HL
	call 0c00fh		;acc4   ; Espera a que el VDP acabe
	di			;acc7
	ld a,020h		;acc8   ; desde R#32
	or 000h		;acca
	ld e,a			;accc
	ld d,011h		;accd   ; R#17
	out (c),e		;accf
	ld a,080h		;acd1   ; el bit 7 dice que es un registro
	add a,d			;acd3   ; D es el numero
	out (c),a		;acd4   ; escrito el registro del VDP
	inc c			;acd6
	inc c			;acd7
	ld b,00ch		;acd8   ; 12 bytes
	otir		;acda   ; doce registros
	dec c			;acdc
	dec c			;acdd
	ld d,02dh		;acde   ; R#45
	ld e,(hl)			;ace0
	out (c),e		;ace1
	ld a,080h		;ace3   ; el bit 7 dice que es un registro
	add a,d			;ace5   ; D es el numero
	out (c),a		;ace6   ; escrito el registro del VDP
	inc d			;ace8   ; el registro siguiente
	ld e,0d0h		;ace9   ; HMMM: copia a bytes
	out (c),e		;aceb
	ld a,080h		;aced   ; el bit 7 dice que es un registro
	add a,d			;acef   ; D es el numero
	out (c),a		;acf0   ; escrito el registro del VDP
	ei			;acf2
	ret			;acf3
rectangulo:		; LMMV
	call 0c00fh		;acf4   ; Espera a que el VDP acabe
	di			;acf7
	ld a,024h		;acf8   ; desde R#36
	or 000h		;acfa
	ld e,a			;acfc
	ld d,011h		;acfd   ; R#17
	out (c),e		;acff
	ld a,080h		;ad01   ; el bit 7 dice que es un registro
	add a,d			;ad03   ; D es el numero
	out (c),a		;ad04   ; escrito el registro del VDP
	inc c			;ad06
	inc c			;ad07
	ld b,00ah		;ad08   ; 10 bytes
	otir		;ad0a
	ld a,(hl)			;ad0c
	and 00fh		;ad0d   ; la operacion logica viene en los datos
	or 080h		;ad0f   ; LMMV: rellena punto a punto
	out (c),a		;ad11
	ei			;ad13
	ret			;ad14
copia_pagina:		; LMMM con TIMP: lo de color 0 no se copia
	call 0c00fh		;ad15   ; Espera a que el VDP acabe
	di			;ad18
	ld a,020h		;ad19   ; desde R#32
	or 000h		;ad1b
	ld e,a			;ad1d
	ld d,011h		;ad1e   ; R#17
	out (c),e		;ad20
	ld a,080h		;ad22   ; el bit 7 dice que es un registro
	add a,d			;ad24   ; D es el numero
	out (c),a		;ad25   ; escrito el registro del VDP
	inc c			;ad27
	inc c			;ad28
	ld b,00ch		;ad29   ; 12 bytes
	otir		;ad2b   ; doce registros
	dec c			;ad2d
	dec c			;ad2e
	ld d,02dh		;ad2f   ; R#45
	ld e,000h		;ad31   ; el valor: 0x00
	out (c),e		;ad33
	ld a,080h		;ad35   ; el bit 7 dice que es un registro
	add a,d			;ad37   ; D es el numero
	out (c),a		;ad38   ; escrito el registro del VDP
	inc d			;ad3a   ; el registro siguiente
	ld e,098h		;ad3b   ; LMMM con TIMP
	out (c),e		;ad3d
	ld a,080h		;ad3f   ; el bit 7 dice que es un registro
	add a,d			;ad41   ; D es el numero
	out (c),a		;ad42   ; escrito el registro del VDP
	ei			;ad44
	ret			;ad45
linea:		; LINE
	call 0c00fh		;ad46   ; Espera a que el VDP acabe
	di			;ad49
	ld a,024h		;ad4a   ; desde R#36
	or 000h		;ad4c
	ld e,a			;ad4e
	ld d,011h		;ad4f   ; R#17
	out (c),e		;ad51
	ld a,080h		;ad53   ; el bit 7 dice que es un registro
	add a,d			;ad55   ; D es el numero
	out (c),a		;ad56   ; escrito el registro del VDP
	inc c			;ad58
	inc c			;ad59
	ld b,00ah		;ad5a   ; 10 bytes
	otir		;ad5c
	ld a,(hl)			;ad5e
	and 00fh		;ad5f
	or 070h		;ad61   ; LINE
	out (c),a		;ad63
	ei			;ad65
	ret			;ad66

; ----------------------------------------------------------------------
; DATOS espera_barrido: Espera al bit 7 del estado; no la llama nadie
;   0xad67..0xad97  (48 bytes)
DATA_espera_barrido:
	defb 0d5h,016h,00fh,021h,000h,002h,03ah,010h,0d2h,03ch,04fh,05ch,0f3h,0edh,059h,03eh	; ad67  ...!..:..<O\..Y>
	defb 080h,082h,0edh,079h,03ah,011h,0d2h,03ch,04fh,0edh,040h,05dh,03ah,010h,0d2h,03ch	; ad77  ...y:..<O.@]:..<
	defb 04fh,0edh,059h,03eh,080h,082h,0edh,079h,0fbh,078h,0e6h,080h,028h,0ddh,0d1h,0c9h	; ad87  O.Y>...y.x..(...

; ----------------------------------------------------------------------
; DATOS paleta_negra: Dieciseis negros
;   0xad97..0xadb7  (32 bytes)
DATA_paleta_negra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ada7  ................

; ======================================================================
; CODIGO 0xadb7..0xaedb  (292 bytes)
; ======================================================================


paleta_de_golpe:		; Carga la paleta A y la pone
	call carga_paleta		;adb7   ; Copia la paleta A a 0xD212
	ld a,001h		;adba
	call pon_paleta		;adbc   ; A = 0, negra
	ret			;adbf
un_color:		; Cambia el color A de la paleta cargada
	add a,a			;adc0   ; dos bytes por color
	ld hl,0d212h		;adc1   ; la paleta a la que se va
	ld b,000h		;adc4
	ld c,a			;adc6
	add hl,bc			;adc7
	ld (hl),e			;adc8   ; rojo y azul
	inc hl			;adc9
	ld (hl),d			;adca   ; y el verde
	ret			;adcb
carga_paleta:		; Copia la paleta A a 0xD212
	add a,a			;adcc
	ld c,a			;adcd
	ld b,000h		;adce
	ld hl,0af0dh		;add0   ; Donde estan las catorce paletas
	add hl,bc			;add3
	push hl			;add4
	pop ix		;add5   ; su ficha
	ld l,(ix+000h)		;add7   ; donde esta la paleta
	ld h,(ix+001h)		;adda
	ld de,0d212h		;addd   ; la paleta a la que se va
	ld bc,00020h		;ade0   ; 32 bytes
	ldir		;ade3
	ret			;ade5
pon_paleta:		; A = 0, negra; otro, la cargada
	ld hl,0d212h		;ade6   ; la paleta a la que se va
	or a			;ade9
	jr nz,L_ADEF		;adea   ; la cargada
	ld hl,0ad97h		;adec   ; Dieciseis negros
L_ADEF:
	ld e,000h		;adef
	ld c,010h		;adf1   ; los 16 colores
	call manda_paleta		;adf3   ; C colores al VDP desde HL
	ret			;adf6
funde_paleta:		; A = 0, a negro; otro, desde el negro a la cargada. Primero un color, luego el otro
	or a			;adf7
	jr z,L_AE09		;adf8   ; a negro?
	ld hl,0ad97h		;adfa   ; Dieciseis negros
	ld de,0d232h		;adfd   ; la paleta de ahora
	ld bc,00020h		;ae00   ; 32 bytes
	ldir		;ae03   ; empieza en negro
	ld c,000h		;ae05
	jr L_AE16		;ae07   ; a: ocho pasos de rojo, azul y verde
L_AE09:
	ld hl,0d212h		;ae09   ; la paleta a la que se va
	ld de,0d232h		;ae0c   ; la paleta de ahora
	ld bc,00020h		;ae0f   ; 32 bytes
	ldir		;ae12   ; empieza en la de ahora
	ld c,007h		;ae14   ; y baja desde 7
L_AE16:
	ld b,a			;ae16   ; ocho pasos de rojo, azul y verde
L_AE17:
	push bc			;ae17
	ld b,010h		;ae18   ; 16 veces
	ld ix,0d212h		;ae1a   ; la paleta a la que se va
	ld iy,0d232h		;ae1e   ; la paleta de ahora
L_AE22:
	ld l,c			;ae22   ; el azul
	ld a,(ix+000h)		;ae23   ; la que se quiere
	inc ix		;ae26
	inc ix		;ae28
	and 007h		;ae2a   ; el azul que se quiere
	cp l			;ae2c   ; pero no mas del tope de este paso
	jr nc,L_AE30		;ae2d
	ld l,a			;ae2f
L_AE30:
	ld a,(iy+000h)		;ae30   ; la de ahora
	and 0f0h		;ae33
	or l			;ae35   ; y el rojo, como estaba
	ld (iy+000h),a		;ae36   ; la de ahora
	inc iy		;ae39
	inc iy		;ae3b
	djnz L_AE22		;ae3d   ; a: el azul
	call fp_paso		;ae3f   ; Espera un cuadro y la manda al VDP
	pop bc			;ae42
	push bc			;ae43
	ld b,010h		;ae44   ; 16 veces
	ld ix,0d212h		;ae46   ; la paleta a la que se va
	ld iy,0d232h		;ae4a   ; la paleta de ahora
	sla c		;ae4e   ; el tope, en los bits altos
	sla c		;ae50
	sla c		;ae52
	sla c		;ae54
L_AE56:
	ld l,c			;ae56   ; el rojo
	ld a,(ix+000h)		;ae57   ; la que se quiere
	inc ix		;ae5a
	inc ix		;ae5c
	and 070h		;ae5e   ; el rojo que se quiere
	cp l			;ae60
	jr nc,L_AE64		;ae61
	ld l,a			;ae63
L_AE64:
	ld a,(iy+000h)		;ae64   ; la de ahora
	and 00fh		;ae67
	or l			;ae69   ; y el azul, como estaba
	ld (iy+000h),a		;ae6a   ; la de ahora
	inc iy		;ae6d
	inc iy		;ae6f
	djnz L_AE56		;ae71   ; a: el rojo
	call fp_paso		;ae73   ; Espera un cuadro y la manda al VDP
	pop bc			;ae76
	push bc			;ae77
	ld b,010h		;ae78   ; 16 veces
	ld ix,0d213h		;ae7a   ; su segundo byte
	ld iy,0d233h		;ae7e   ; su segundo byte
L_AE82:
	ld l,c			;ae82   ; el verde
	ld a,(ix+000h)		;ae83   ; la que se quiere
	inc ix		;ae86
	inc ix		;ae88
	and 007h		;ae8a   ; el verde que se quiere
	cp l			;ae8c
	jr nc,L_AE90		;ae8d
	ld l,a			;ae8f
L_AE90:
	ld (iy+000h),l		;ae90   ; la de ahora
	inc iy		;ae93
	inc iy		;ae95
	djnz L_AE82		;ae97   ; a: el verde
	call fp_paso		;ae99   ; Espera un cuadro y la manda al VDP
	pop bc			;ae9c
	inc b			;ae9d   ; aclarando u oscureciendo?
	dec b			;ae9e
	jr nz,L_AEA8		;ae9f   ; a: un paso mas
	dec c			;aea1   ; un paso menos
	ld a,c			;aea2
	inc a			;aea3
	jp nz,L_AE17		;aea4   ; otra vuelta
	ret			;aea7
L_AEA8:
	inc c			;aea8   ; un paso mas
	ld a,c			;aea9
	cp 008h		;aeaa
	jp nz,L_AE17		;aeac   ; otra vuelta
	ret			;aeaf
fp_paso:		; Espera un cuadro y la manda al VDP
	call espera_cuadro		;aeb0   ; Espera a la interrupcion
	ld hl,0d232h		;aeb3   ; la paleta de ahora
	ld e,000h		;aeb6
	ld c,010h		;aeb8   ; los 16 colores
	call manda_paleta		;aeba   ; C colores al VDP desde HL
	ret			;aebd
manda_paleta:		; C colores al VDP desde HL
	di			;aebe   ; que la interrupcion no se cuele entre las dos escrituras
	ld a,c			;aebf
	ld c,099h		;aec0
	out (c),e		;aec2   ; desde el color 0
	ld e,090h		;aec4   ; R#16
	out (c),e		;aec6
	ld c,09ah		;aec8
	add a,a			;aeca   ; dos bytes por color
	ld b,a			;aecb
	otir		;aecc
	ei			;aece
	ret			;aecf
espera_cuadro:		; Espera a la interrupcion
	xor a			;aed0   ; a cero
	ld (0d252h),a		;aed1   ; 1: ha pasado un cuadro
L_AED4:
	ld a,(0d252h)		;aed4   ; 1: ha pasado un cuadro
	or a			;aed7
	jr z,L_AED4		;aed8   ; otra vuelta
	ret			;aeda

; ----------------------------------------------------------------------
; DATOS enciende_pantalla: R#1 con el bit 6; no la llama nadie
;   0xaedb..0xaef4  (25 bytes)
DATA_enciende_pantalla:
	defb 021h,0e0h,0f3h,07eh,0f6h,040h,077h,05fh,016h,001h,03ah,010h,0d2h,03ch,04fh,0f3h	; aedb  !..~.@w_..:..<O.
	defb 0edh,059h,03eh,080h,082h,0edh,079h,0fbh,0c9h	; aeeb  .Y>...y..

; ----------------------------------------------------------------------
; DATOS apaga_pantalla: R#1 sin el bit 6; no la llama nadie
;   0xaef4..0xaf0d  (25 bytes)
DATA_apaga_pantalla:
	defb 021h,0e0h,0f3h,07eh,0e6h,0bfh,077h,05fh,016h,001h,03ah,010h,0d2h,03ch,04fh,0f3h	; aef4  !..~..w_..:..<O.
	defb 0edh,059h,03eh,080h,082h,0edh,079h,0fbh,0c9h	; af04  .Y>...y..

; ----------------------------------------------------------------------
; DATOS tabla_paletas: Donde estan las catorce paletas
;   0xaf0d..0xaf29  (28 bytes)
DATA_tabla_paletas:
	defw 0af29h,0af49h,0af69h,0af89h,0afa9h,0afc9h,0afe9h	; af0d
	defw 0b009h,0b029h,0b049h,0b069h,0b089h,0b0c9h,0b0a9h	; af1b

; ----------------------------------------------------------------------
; DATOS paletas: Quince paletas de 16 colores: rojo y azul en un byte, verde
;   en el otro
;   0xaf29..0xb109  (480 bytes)
DATA_paletas:
	defw 00000h,00111h,00222h,00333h,00555h,00241h,00666h,00300h,00362h,00030h,00660h,00070h,00675h,00463h,00777h,00005h	; af29
	defw 00000h,00111h,00222h,00333h,00130h,00130h,00666h,00300h,00362h,00451h,00241h,00070h,00675h,00463h,00777h,00664h	; af49
	defw 00000h,00040h,00060h,00111h,00222h,00333h,00220h,00564h,00331h,00533h,00655h,00251h,00770h,00657h,00462h,00777h	; af69
	defw 00000h,00447h,00010h,00120h,00130h,00251h,00624h,00416h,00323h,00462h,00361h,00563h,00674h,00775h,00472h,00777h	; af89
	defw 00000h,00010h,00471h,00120h,00130h,00251h,00002h,00113h,00314h,00462h,00425h,00563h,00563h,00775h,00443h,00777h	; afa9
	defw 00000h,00113h,00001h,00120h,00130h,00251h,00141h,00231h,00352h,00462h,00225h,00563h,00563h,00557h,00334h,00777h	; afc9
	defw 00000h,00112h,00010h,00020h,00030h,00040h,00141h,00231h,00352h,00462h,00223h,00563h,00563h,00446h,00334h,00777h	; afe9
	defw 00000h,00447h,00110h,00120h,00130h,00251h,00211h,00321h,00431h,00462h,00227h,00563h,00563h,00775h,00542h,00777h	; b009
	defw 00000h,00231h,00331h,00004h,00225h,00442h,00326h,00002h,00020h,00130h,00251h,00353h,00464h,00564h,00675h,00777h	; b029
	defw 00000h,00020h,00211h,00400h,00533h,00634h,00222h,00333h,00444h,00130h,00251h,00353h,00464h,00564h,00555h,00777h	; b049
	defw 00000h,00111h,00222h,00212h,00323h,00333h,00320h,00020h,00141h,00130h,00251h,00353h,00464h,00444h,00555h,00777h	; b069
	defw 00000h,00231h,00342h,00222h,00333h,00444h,00330h,00333h,00534h,00645h,00747h,00111h,00020h,00453h,00007h,00777h	; b089
	defw 00000h,00002h,00004h,00002h,00003h,00004h,00002h,00003h,00005h,00006h,00006h,00001h,00001h,00005h,00447h,00007h	; b0a9
	defw 00000h,00111h,00222h,00333h,00444h,00000h,00547h,00547h,00001h,00002h,00002h,00223h,00335h,00556h,00667h,00777h	; b0c9
	defw 00000h,00111h,00222h,00333h,00444h,00130h,00555h,00777h,00251h,00700h,00660h,00451h,00564h,00462h,00447h,00005h	; b0e9

; ======================================================================
; CODIGO 0xb109..0xb4e9  (992 bytes)
; ======================================================================


final:		; La cuenta de puntos, el letrero que toque, los records y el nombre
	xor a			;b109   ; a negro
	call funde_paleta		;b10a   ; A = 0, a negro
	call 0c015h		;b10d   ; Orden 4
	call borra_pagina		;b110   ; Borra la pagina que se pinta
	ld a,009h		;b113
	ld de,00400h		;b115   ; en la columna 4, linea 0
	call 0c009h		;b118   ; la puerta de las ruinas, de fondo
	ld a,001h		;b11b   ; los totales, resaltados
	ld (0d6dbh),a		;b11d   ; 1: total resaltado
	ld a,00eh		;b120   ; blanco
	ld (0d6b2h),a		;b122   ; el color del texto
	ld hl,0b8c6h		;b125   ; «Puntos de experiencia»
	call 0c003h		;b128   ; Escribe el texto cuyo numero hay en
	ld c,008h		;b12b
	ld hl,00000h		;b12d   ; ocho filas
	ld (0d6c8h),hl		;b130   ; los puntos, de 32 bits
	ld (0d6cah),hl		;b133   ; su parte alta
	ld (0d6cch),hl		;b136   ; los del grupo vivo
	ld (0d6ceh),hl		;b139   ; su parte alta
L_B13C:
	push bc			;b13c   ; cada heroe: experiencia y objetos
	ld a,008h		;b13d
	sub c			;b13f
	add a,a			;b140   ; dos bytes por entrada
	ld e,a			;b141
	ld d,000h		;b142
	ld hl,0b93ah		;b144   ; Donde esta el numero de texto de cada heroe
	add hl,de			;b147
	ld e,(hl)			;b148
	inc hl			;b149
	ld d,(hl)			;b14a   ; una palabra, a DE
	ex de,hl			;b14b   ; la palabra que habia en la tabla
	call 0c01eh		;b14c   ; su nombre, sin mover la linea
	ld a,018h		;b14f
	ld (0d6b0h),a		;b151   ; la columna del texto
	pop bc			;b154
	push bc			;b155
	ld a,008h		;b156   ; el puesto en la lista es el numero de heroe
	sub c			;b158
	push af			;b159
	call puntos_de		;b15a   ; Lo que vale el heroe A
	pop af			;b15d
	ld hl,0d36ch		;b15e   ; como esta cada heroe: 0, bien; 0x80, muerto; 0xFF, perdido
	ld e,a			;b161
	ld d,000h		;b162
	add hl,de			;b164
	push hl			;b165
	ld hl,(0d6d0h)		;b166   ; la experiencia del heroe
	ld de,(0d6d2h)		;b169   ; lo que valen sus objetos
	add hl,de			;b16d   ; experiencia y objetos
	ex de,hl			;b16e
	pop hl			;b16f
	ld a,(hl)			;b170
	or a			;b171
	jr nz,L_B179		;b172   ; vivo: 2.000 mas
	ld hl,007d0h		;b174
	add hl,de			;b177
	ex de,hl			;b178
L_B179:
	ld hl,(0d6c8h)		;b179   ; los puntos, de 32 bits
	add hl,de			;b17c
	ld (0d6c8h),hl		;b17d   ; los puntos, de 32 bits
	ld hl,(0d6cah)		;b180   ; su parte alta
	ld de,00000h		;b183
	adc hl,de		;b186   ; 32 bits
	ld (0d6cah),hl		;b188   ; su parte alta
	ex de,hl			;b18b
	or a			;b18c
	jr nz,L_B1AF		;b18d
	ld hl,(0d6d0h)		;b18f   ; la experiencia del heroe
	ld de,(0d6d2h)		;b192   ; lo que valen sus objetos
	add hl,de			;b196
	ld de,007d0h		;b197
	add hl,de			;b19a
	ex de,hl			;b19b
	ld hl,(0d6cch)		;b19c   ; los del grupo vivo
	add hl,de			;b19f
	ld (0d6cch),hl		;b1a0   ; los del grupo vivo
	ld hl,(0d6ceh)		;b1a3   ; su parte alta
	ld bc,00000h		;b1a6
	adc hl,bc		;b1a9   ; 32 bits
	ld (0d6ceh),hl		;b1ab   ; su parte alta
	ex de,hl			;b1ae
L_B1AF:
	ld a,017h		;b1af
	ld (0d6b0h),a		;b1b1   ; la columna del texto
	call fi_un_numero		;b1b4   ; Escribe HL
	call baja_linea		;b1b7   ; Nueve lineas mas abajo
	ld a,009h		;b1ba
	ld (0d6b0h),a		;b1bc   ; la columna del texto
	pop bc			;b1bf
	dec c			;b1c0
	jp nz,L_B13C		;b1c1   ; a: cada heroe: experiencia y objetos
	call baja_linea		;b1c4   ; las tres sumas
	ld hl,0b8c7h		;b1c7   ; «Total»
	call 0c01eh		;b1ca   ; Escribe el texto cuyo numero hay en
	ld a,017h		;b1cd
	ld (0d6b0h),a		;b1cf   ; la columna del texto
	ld hl,0d6cch		;b1d2   ; los del grupo vivo
	call cuatro_bytes		;b1d5   ; Copia el total a 0xD6BC
	call cifras		;b1d8   ; `Total Points`
	call baja_linea		;b1db   ; Nueve lineas mas abajo
	ld a,009h		;b1de
	ld (0d6b0h),a		;b1e0   ; la columna del texto
	ld hl,0b8c8h		;b1e3   ; «Puntos del juego»
	call 0c01eh		;b1e6   ; Escribe el texto cuyo numero hay en
	ld a,017h		;b1e9
	ld (0d6b0h),a		;b1eb   ; la columna del texto
	ld hl,0d6c8h		;b1ee   ; los puntos, de 32 bits
	call cuatro_bytes		;b1f1   ; Copia el total a 0xD6BC
	call cifras		;b1f4   ; `Game Points`
	call baja_linea		;b1f7   ; Nueve lineas mas abajo
	call baja_linea		;b1fa   ; Nueve lineas mas abajo
	ld a,009h		;b1fd
	ld (0d6b0h),a		;b1ff   ; la columna del texto
	ld hl,(0d28bh)		;b202   ; los Discos de Mishakal los lleva alguien?
	ld de,00240h		;b205   ; objeto 0x52: la sala
	add hl,de			;b208
	ld a,(hl)			;b209
	or a			;b20a
	jr nz,L_B255		;b20b   ; si: la musica del final bueno
	ld hl,0b8cah		;b20d   ; «¡Enhorabuena! / Has recuperado los / Discos de Mishakal»
	call 0c01eh		;b210   ; Escribe el texto cuyo numero hay en
	ld hl,0d204h		;b213   ; la musica que toca
	inc (hl)			;b216   ; uno mas
	ld a,(hl)			;b217   ; la musica siguiente a la de la guarida
	call 0c01bh		;b218   ; La musica de la fase A
	ld a,(0d28fh)		;b21b   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;b21e   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;b220   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,00dh		;b223   ; la paleta 13
	call carga_paleta		;b225   ; Copia la paleta A a 0xD212
	call fi_aparece		;b228
	ld ix,04010h		;b22b   ; b00:4010: Espera el disparo o ESC
	call fi_llama0		;b22f   ; Llama a la rutina IX del banco 0
	xor a			;b232   ; negro
	ld (0d6b2h),a		;b233   ; el color del texto
	call funde_paleta		;b236   ; A = 0, a negro
	ld a,03ch		;b239
	call fi_espera		;b23b
	ld a,(0d28fh)		;b23e   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;b241   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;b243   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld ix,04016h		;b246   ; b00:4016: Abre el pergamino en la pagina que se ve
	call fi_llama0		;b24a   ; Llama a la rutina IX del banco 0
	ld hl,0b8ceh		;b24d   ; «CONGRATULATIONS!», en grande
	call 0c003h		;b250   ; Escribe el texto cuyo numero hay en
	jr L_B279		;b253   ; a: entra en la tabla
L_B255:
	ld hl,0b8c9h		;b255   ; no: si Khisanth ha muerto, el letrero de los discos olvidados; si no, el de perder
	ld a,(0d586h)		;b258   ; 1: Khisanth ha muerto
	or a			;b25b   ; Khisanth vive?
	jr z,L_B261		;b25c   ; Khisanth vive: si
	ld hl,0b8cbh		;b25e   ; «Khisanth ha muerto. Pero / te has dejado su tesoro, / los Discos de Mi»
L_B261:
	call 0c01eh		;b261   ; Escribe el texto cuyo numero hay en
	ld a,(0d28fh)		;b264   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;b267   ; que la interrupcion cambie de pagina
	ld (0d28fh),a		;b269   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,00dh		;b26c   ; la paleta 13
	call carga_paleta		;b26e   ; Copia la paleta A a 0xD212
	call fi_aparece		;b271
	ld a,03ch		;b274   ; un segundo
	call fi_espera		;b276
L_B279:
	ld ix,04010h		;b279   ; entra en la tabla?
	call fi_llama0		;b27d   ; Llama a la rutina IX del banco 0
	ld ix,0d6ddh		;b280   ; la tabla de records
	ld l,(ix+018h)		;b284   ; los puntos del ultimo de la tabla
	ld h,(ix+019h)		;b287
	ld de,(0d6c8h)		;b28a   ; los puntos, de 32 bits
	or a			;b28e
	sbc hl,de		;b28f   ; menos que los puntos del quinto?
	ld l,(ix+01ah)		;b291   ; su parte alta
	ld h,(ix+01bh)		;b294
	ld de,(0d6cah)		;b297   ; su parte alta
	sbc hl,de		;b29b   ; con 32 bits
	jr c,fi_entra		;b29d   ; Entra en la tabla, en el sitio del ultimo
	ld a,(0d28fh)		;b29f   ; 0: cambiar de pagina; 1: la pagina que se pinta
	xor 002h		;b2a2   ; la otra pagina
	ld (0d28fh),a		;b2a4   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld hl,0b8cch		;b2a7   ; «FIN.»
	call 0c01eh		;b2aa   ; Escribe el texto cuyo numero hay en
	xor a			;b2ad   ; a cero
	ld (0d6dbh),a		;b2ae   ; 1: total resaltado
L_B2B1:
	jr L_B2B1		;b2b1   ; se acabo: hay que apagar el ordenador
baja_linea:		; Nueve lineas mas abajo
	ld hl,0d6afh		;b2b3   ; la linea del texto
	ld a,(hl)			;b2b6
	add a,009h		;b2b7   ; nueve lineas
	ld (hl),a			;b2b9
	ret			;b2ba
cuatro_bytes:		; Copia el total a 0xD6BC
	ld de,0d6bch		;b2bb   ; el numero a pintar, de 32 bits
	ld bc,00004h		;b2be   ; 4 bytes
	ldir		;b2c1   ; cuatro bytes
	ret			;b2c3
fi_entra:		; Entra en la tabla, en el sitio del ultimo
	push ix		;b2c4
	xor a			;b2c6
	call funde_paleta		;b2c7   ; A = 0, a negro
	ld a,03ch		;b2ca
	call fi_espera		;b2cc
	pop ix		;b2cf
	ld a,(0d28fh)		;b2d1   ; 0: cambiar de pagina; 1: la pagina que se pinta
	or 001h		;b2d4   ; cambia de pagina
	ld (0d28fh),a		;b2d6   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(0d28fh)		;b2d9   ; 0: cambiar de pagina; 1: la pagina que se pinta
	xor 002h		;b2dc   ; la otra pagina
	ld (0d28fh),a		;b2de   ; 0: cambiar de pagina; 1: la pagina que se pinta
	ld a,(0faf6h)		;b2e1   ; la pagina en la que se pinta
	xor 003h		;b2e4   ; 1 por 2, y al reves
	ld (0faf6h),a		;b2e6   ; la pagina en la que se pinta
	ld l,(ix+01ch)		;b2e9   ; que nombre es el suyo
	ld h,(ix+01dh)		;b2ec
	ld de,0d6fbh		;b2ef   ; sus nombres
	add hl,de			;b2f2   ; su hueco en los nombres
	ld (hl),000h		;b2f3
	inc hl			;b2f5
	ld b,011h		;b2f6   ; 17 veces
	ld a,020h		;b2f8   ; dieciocho espacios
L_B2FA:
	ld (hl),a			;b2fa
	inc hl			;b2fb
	djnz L_B2FA		;b2fc   ; otra vuelta
	ld hl,(0d6c8h)		;b2fe   ; los puntos, de 32 bits
	ld (ix+018h),l		;b301   ; los puntos del ultimo de la tabla
	ld (ix+019h),h		;b304
	ld hl,(0d6cah)		;b307   ; su parte alta
	ld (ix+01ah),l		;b30a   ; su parte alta
	ld (ix+01bh),h		;b30d
	call borra_pagina		;b310   ; Borra la pagina que se pinta
	call records		;b313   ; Ordena la tabla y la pinta
	ld hl,0b8cdh		;b316   ; «ESCRIBE TU NOMBRE ARRIBA»
	call 0c003h		;b319   ; Escribe el texto cuyo numero hay en
	ld a,003h		;b31c
	ld (0d6b0h),a		;b31e   ; la columna del texto
	ld a,(0d6d4h)		;b321   ; la linea del nombre nuevo
	ld (0d6afh),a		;b324   ; la linea del texto
	ld bc,00012h		;b327   ; 018 letras como mucho
	call pide_nombre		;b32a   ; Lee letras del teclado, C como mucho, con marcha atras
	ld hl,(0d6d5h)		;b32d   ; donde va el nombre nuevo
	ld de,(0d26fh)		;b330   ; el nombre, de 18 letras como mucho
	ld (hl),020h		;b334
L_B336:
	ld a,(de)			;b336
	cp 00dh		;b337   ; hasta el RETURN
	jr z,L_B340		;b339   ; a: y a la RAM de pila
	ld (hl),a			;b33b
	inc hl			;b33c
	inc de			;b33d
	jr L_B336		;b33e   ; otra vuelta
L_B340:
	xor a			;b340   ; y a la RAM de pila
	call 0c036h		;b341   ; A = 0: guardar
	ld a,009h		;b344   ; el del fondo del pergamino
	ld (0d6b2h),a		;b346   ; el color del texto
	ld hl,0b8cdh		;b349   ; «ESCRIBE TU NOMBRE ARRIBA»
	call 0c003h		;b34c   ; Escribe el texto cuyo numero hay en
	xor a			;b34f   ; negro
	ld (0d6b2h),a		;b350   ; el color del texto
	ld a,004h		;b353
	ld (0d6b0h),a		;b355   ; la columna del texto
	ld a,056h		;b358
	ld (0d6afh),a		;b35a   ; la linea del texto
	ld hl,0b8cch		;b35d   ; «FIN.»
	call 0c01eh		;b360   ; Escribe el texto cuyo numero hay en
	jp L_B2B1		;b363   ; a: se acabo: hay que apagar el ordenador
puntos_de:		; Lo que vale el heroe A: sus objetos, en 0xD6D2, y su experiencia, en 0xD6D0
	ex af,af'			;b366
	xor a			;b367   ; el baculo de Magius
	ld (0d58bh),a		;b368   ; que objeto se mira
	ld l,a			;b36b
	ld h,a			;b36c
	ld (0d6d2h),hl		;b36d   ; lo que valen sus objetos
	ld ix,(0d28bh)		;b370   ; los objetos: siete bytes cada uno
	ld de,0b8cfh		;b374   ; Los puntos que vale cada objeto, por orden de ficha
L_B377:
	ld a,(0d58bh)		;b377   ; los objetos, uno a uno
	ld c,a			;b37a
	cp 053h		;b37b   ; los objetos se acaban aqui?
	jr z,L_B3B9		;b37d   ; los objetos se acaban aqui: si
	ld a,(ix+002h)		;b37f   ; la sala
	or a			;b382
	jr nz,L_B3AD		;b383
	ex af,af'			;b385
	ld b,a			;b386
	ex af,af'			;b387
	ld a,b			;b388
	cp (ix+003h)		;b389   ; la casilla o el dueño
	jr nz,L_B3AD		;b38c   ; los Discos valen 10.000
	ld a,c			;b38e
	cp 052h		;b38f
	jr nz,L_B398		;b391   ; a: el objeto 0x13 vale 5.000
	ld hl,02710h		;b393   ; 10.000
	jr L_B3A5		;b396
L_B398:
	cp 013h		;b398   ; el objeto 0x13 vale 5.000
	jr nz,L_B3A1		;b39a   ; a: y los demas, segun la tabla de B8CF
	ld hl,01388h		;b39c   ; 5.000
	jr L_B3A5		;b39f
L_B3A1:
	ld a,(de)			;b3a1   ; y los demas, segun la tabla de B8CF
	ld l,a			;b3a2   ; menos de 256
	ld h,000h		;b3a3
L_B3A5:
	ld bc,(0d6d2h)		;b3a5   ; lo que valen sus objetos
	add hl,bc			;b3a9
	ld (0d6d2h),hl		;b3aa   ; lo que valen sus objetos
L_B3AD:
	ld hl,0d58bh		;b3ad   ; que objeto se mira
	inc (hl)			;b3b0   ; uno mas
	ld bc,00007h		;b3b1   ; siete bytes por objeto
	add ix,bc		;b3b4
	inc de			;b3b6
	jr L_B377		;b3b7   ; a: los objetos, uno a uno
L_B3B9:
	xor a			;b3b9
	ld l,a			;b3ba
	ld h,a			;b3bb
	ld d,a			;b3bc
	ld (0d6d0h),hl		;b3bd   ; la experiencia del heroe
	ld ix,(0d283h)		;b3c0   ; los 102 monstruos: vida, casilla, estado y cuenta
	ex af,af'			;b3c4
	ld e,a			;b3c5
L_B3C6:
	ld a,d			;b3c6   ; cada monstruo que mato el, segun su clase
	cp 065h		;b3c7   ; los de paso van aparte
	jr z,L_B3F8		;b3c9   ; a: mas la experiencia de los de paso
	ld a,(ix+002h)		;b3cb   ; el estado
	and 007h		;b3ce   ; el estado
	cp 005h		;b3d0   ; muerto?
	jr nz,L_B3F0		;b3d2
	ld a,e			;b3d4
	cp (ix+001h)		;b3d5   ; la casilla
	jr nz,L_B3F0		;b3d8   ; lo mato este heroe?
	ld a,d			;b3da
	call 0c024h		;b3db   ; De que clase es el monstruo A de los 102
	add a,a			;b3de   ; dos bytes por clase
	ld c,a			;b3df
	ld b,000h		;b3e0
	ld hl,0b922h		;b3e2   ; La que da cada clase de monstruo, de la 0 a la 11
	add hl,bc			;b3e5
	ld c,(hl)			;b3e6
	inc hl			;b3e7
	ld b,(hl)			;b3e8   ; una palabra, a BC
	ld hl,(0d6d0h)		;b3e9   ; la experiencia del heroe
	add hl,bc			;b3ec
	ld (0d6d0h),hl		;b3ed   ; la experiencia del heroe
L_B3F0:
	inc d			;b3f0
	ld bc,00004h		;b3f1   ; cuatro bytes por monstruo
	add ix,bc		;b3f4
	jr L_B3C6		;b3f6   ; a: cada monstruo que mato el, segun su clase
L_B3F8:
	sla e		;b3f8   ; mas la experiencia de los de paso
	ld d,000h		;b3fa
	ld hl,(0d4d2h)		;b3fc   ; la experiencia de cada heroe
	add hl,de			;b3ff
	ld e,(hl)			;b400
	inc hl			;b401
	ld d,(hl)			;b402   ; una palabra, a DE
	ld hl,(0d6d0h)		;b403   ; la experiencia del heroe
	add hl,de			;b406   ; suma lo que haya alli
	ld (0d6d0h),hl		;b407   ; la experiencia del heroe
	ret			;b40a
cifras:		; Escribe un numero de 32 bits con seis cifras, sin ceros delante
	push af			;b40b   ; guarda los registros que va a usar
	push hl			;b40c
	push bc			;b40d
	push de			;b40e
	push iy		;b40f
	push ix		;b411
	ld iy,0d6c0h		;b413   ; sus seis cifras
	ld hl,0d6bch		;b417   ; el numero a pintar, de 32 bits
	ld c,(hl)			;b41a
	inc hl			;b41b
	ld b,(hl)			;b41c   ; una palabra, a BC
	inc hl			;b41d
	ld e,(hl)			;b41e
	inc hl			;b41f
	ld d,(hl)			;b420   ; una palabra, a DE
	ld h,b			;b421   ; los 32 bits, en DE y HL
	ld l,c			;b422
	ld ix,0b4e9h		;b423   ; las potencias de diez
	ld b,002h		;b427
L_B429:
	push bc			;b429
	xor a			;b42a
L_B42B:
	inc a			;b42b   ; las dos primeras, con restas de 32 bits
	ld c,(ix+002h)		;b42c
	ld b,(ix+003h)		;b42f
	or a			;b432
	sbc hl,bc		;b433   ; resta la potencia, de 32 bits
	push hl			;b435
	ex de,hl			;b436
	ld e,(ix+000h)		;b437   ; la potencia de diez
	ld d,(ix+001h)		;b43a
	sbc hl,de		;b43d
	ex de,hl			;b43f
	pop hl			;b440
	bit 7,d		;b441   ; se ha pasado?
	jr z,L_B42B		;b443   ; a: las dos primeras, con restas de 32 bits
	ld c,(ix+002h)		;b445
	ld b,(ix+003h)		;b448
	add hl,bc			;b44b   ; le devuelve la ultima
	push hl			;b44c
	ld l,(ix+000h)		;b44d   ; la potencia de diez
	ld h,(ix+001h)		;b450
	adc hl,de		;b453
	ld bc,00004h		;b455
	add ix,bc		;b458
	ex de,hl			;b45a
	pop hl			;b45b
	add a,02fh		;b45c   ; la cifra, ya en letra
	ld (iy+000h),a		;b45e   ; la cifra
	inc iy		;b461
	pop bc			;b463
	djnz L_B429		;b464   ; otra vuelta
	dec ix		;b466
	dec ix		;b468
L_B46A:
	xor a			;b46a
	inc ix		;b46b
	inc ix		;b46d
L_B46F:
	inc a			;b46f
	push de			;b470
	ld e,(ix+000h)		;b471   ; la potencia de diez
	ld d,(ix+001h)		;b474
	or a			;b477
	sbc hl,de		;b478   ; y las otras cuatro, de 16 bits
	pop de			;b47a
	bit 7,h		;b47b
	jr z,L_B46F		;b47d   ; otra vuelta
	push de			;b47f
	ld e,(ix+000h)		;b480   ; la potencia de diez
	ld d,(ix+001h)		;b483
	add hl,de			;b486
	pop de			;b487
	add a,02fh		;b488   ; la cifra
	ld (iy+000h),a		;b48a   ; la cifra
	inc iy		;b48d
	ld a,(ix+003h)		;b48f   ; la ultima es 0
	or (ix+002h)		;b492
	jr nz,L_B46A		;b495   ; otra vuelta
	ld a,(0d6b2h)		;b497   ; el color del texto
	push af			;b49a
	ld a,(0d6dbh)		;b49b   ; 1: total resaltado
	or a			;b49e
	jr z,L_B4A3		;b49f
	ld a,00eh		;b4a1   ; blanco
L_B4A3:
	ld (0d6b2h),a		;b4a3   ; el color del texto
	xor a			;b4a6   ; a cero
	ld (0d6dah),a		;b4a7   ; 1: ya ha salido una cifra
	ld hl,0d6c0h		;b4aa   ; sus seis cifras
	ld b,006h		;b4ad   ; 6 veces
L_B4AF:
	push bc			;b4af
	push hl			;b4b0
	ld e,(hl)			;b4b1
	ld a,b			;b4b2
	cp 001h		;b4b3   ; la ultima cifra sale siempre
	jr z,L_B4CC		;b4b5
	ld a,e			;b4b7
	cp 030h		;b4b8   ; un cero delante?
	jr nz,L_B4C7		;b4ba
	ld a,(0d6dah)		;b4bc   ; 1: ya ha salido una cifra
	cp 001h		;b4bf
	jr z,L_B4CC		;b4c1
	ld e,020h		;b4c3   ; un espacio en su sitio
	jr L_B4CC		;b4c5
L_B4C7:
	ld a,001h		;b4c7
	ld (0d6dah),a		;b4c9   ; 1: ya ha salido una cifra
L_B4CC:
	ld a,e			;b4cc
	call 0c021h		;b4cd   ; y la letra
	ld a,(0d6b0h)		;b4d0   ; la columna del texto
	inc a			;b4d3
	ld (0d6b0h),a		;b4d4   ; la columna del texto
	pop hl			;b4d7
	pop bc			;b4d8
	inc hl			;b4d9
	djnz L_B4AF		;b4da   ; otra vuelta
	pop af			;b4dc
	ld (0d6b2h),a		;b4dd   ; el color del texto
	pop ix		;b4e0   ; y los deja como estaban
	pop iy		;b4e2
	pop de			;b4e4
	pop bc			;b4e5
	pop hl			;b4e6
	pop af			;b4e7
	ret			;b4e8

; ----------------------------------------------------------------------
; DATOS potencias: 100.000 y 10.000 en 32 bits, y 1.000, 100, 10 y 1 en 16
;   0xb4e9..0xb4fb  (18 bytes)
DATA_potencias:
	defw 00001h,086a0h,00000h,02710h,003e8h,00064h,0000ah,00001h,00000h	; b4e9

; ======================================================================
; CODIGO 0xb4fb..0xb641  (326 bytes)
; ======================================================================


fi_espera:
	ld ix,04013h		;b4fb   ; b00:4013: Espera A cuadros
	call fi_llama0		;b4ff   ; Llama a la rutina IX del banco 0
	ret			;b502
fi_aparece:
	ld a,001h		;b503
	call funde_paleta		;b505   ; A = 0, a negro
	call borra_pagina		;b508   ; Borra la pagina que se pinta
	ld a,01eh		;b50b
	call fi_espera		;b50d   ; medio segundo
	ret			;b510
fi_llama0:		; Llama a la rutina IX del banco 0
	push ix		;b511
	exx			;b513
	pop hl			;b514
	ld de,0001fh		;b515   ; paginas 0 y 0x1F
	exx			;b518
	jp 0c000h		;b519   ; Llama a HL con la pagina D en 0x4000 y la E en 0x8000, y deja las de antes
fi_un_numero:		; Escribe HL
	ld (0d6bch),hl		;b51c   ; el numero a pintar, de 32 bits
	ld hl,00000h		;b51f
	ld (0d6beh),hl		;b522   ; sin parte alta
	jp cifras		;b525   ; Escribe un numero de 32 bits con seis cifras, sin ceros delante
records:		; Ordena la tabla y la pinta
	ld ix,0d6ddh		;b528   ; la tabla de records
	xor a			;b52c   ; a cero
	ld (0d6dch),a		;b52d   ; 1: ha cambiado algo de sitio
	ld b,004h		;b530
L_B532:
	push bc			;b532   ; cuatro parejas de vecinos: cambia las que esten al reves
	ld l,(ix+000h)		;b533   ; los puntos
	ld h,(ix+001h)		;b536
	ld e,(ix+002h)		;b539   ; su parte alta
	ld d,(ix+003h)		;b53c
	ld c,(ix+006h)		;b53f   ; los del siguiente
	ld b,(ix+007h)		;b542
	or a			;b545
	sbc hl,bc		;b546   ; menos que el siguiente?
	ex de,hl			;b548
	ld e,(ix+008h)		;b549   ; su parte alta
	ld d,(ix+009h)		;b54c
	sbc hl,de		;b54f   ; con 32 bits
	jr nc,L_B59A		;b551   ; a: seis bytes por record
	ld l,(ix+000h)		;b553   ; los puntos
	ld h,(ix+001h)		;b556   ; los cambia de sitio: puntos...
	ld (ix+000h),c		;b559   ; los puntos
	ld (ix+001h),b		;b55c
	ld (ix+006h),l		;b55f   ; los del siguiente
	ld (ix+007h),h		;b562
	ld c,(ix+008h)		;b565   ; su parte alta
	ld b,(ix+009h)		;b568
	ld l,(ix+002h)		;b56b   ; su parte alta
	ld h,(ix+003h)		;b56e
	ld (ix+002h),c		;b571   ; su parte alta
	ld (ix+003h),b		;b574
	ld (ix+008h),l		;b577   ; su parte alta
	ld (ix+009h),h		;b57a
	ld c,(ix+00ah)		;b57d   ; su nombre
	ld b,(ix+00bh)		;b580   ; ...y nombre
	ld l,(ix+004h)		;b583   ; que nombre
	ld h,(ix+005h)		;b586
	ld (ix+004h),c		;b589   ; que nombre
	ld (ix+005h),b		;b58c
	ld (ix+00ah),l		;b58f   ; su nombre
	ld (ix+00bh),h		;b592
	ld a,001h		;b595
	ld (0d6dch),a		;b597   ; 1: ha cambiado algo de sitio
L_B59A:
	ld bc,00006h		;b59a   ; seis bytes por record
	add ix,bc		;b59d
	pop bc			;b59f
	djnz L_B532		;b5a0   ; a: cuatro parejas de vecinos: cambia las que esten al reves
	ld a,(0d6dch)		;b5a2   ; 1: ha cambiado algo de sitio
	cp 001h		;b5a5   ; si ha cambiado algo, otra pasada
	jp z,records		;b5a7   ; Ordena la tabla y la pinta
	ld ix,04016h		;b5aa   ; b00:4016: Abre el pergamino en la pagina que se ve
	call fi_llama0		;b5ae   ; Llama a la rutina IX del banco 0
	ld a,007h		;b5b1   ; verde
	ld (0d6b2h),a		;b5b3   ; el color del texto
	ld hl,0b952h		;b5b6   ; «RÉCORDS»
	call 0c003h		;b5b9   ; Escribe el texto cuyo numero hay en
	xor a			;b5bc   ; negro
	ld (0d6b2h),a		;b5bd   ; el color del texto
	ld a,003h		;b5c0
	ld (0d6b0h),a		;b5c2   ; la columna del texto
	ld a,022h		;b5c5
	ld (0d6afh),a		;b5c7   ; la linea del texto
	ld ix,0d6ddh		;b5ca   ; la tabla de records
	ld b,005h		;b5ce   ; 5 veces
L_B5D0:
	push bc			;b5d0   ; los cinco: nombre y puntos
	ld e,(ix+004h)		;b5d1   ; que nombre
	ld d,(ix+005h)		;b5d4
	push ix		;b5d7
	ld hl,0d6fbh		;b5d9   ; sus nombres
	add hl,de			;b5dc
	push hl			;b5dd
	exx			;b5de
	pop hl			;b5df
	ld de,00012h		;b5e0   ; dieciocho letras por nombre
	add hl,de			;b5e3
	ld a,(hl)			;b5e4
	ld (hl),000h		;b5e5   ; le pone un cero para poder escribirlo
	push hl			;b5e7
	push af			;b5e8
	exx			;b5e9
	ld a,(hl)			;b5ea
	or a			;b5eb   ; nombre en blanco: es el que se va a escribir
	jr nz,L_B606		;b5ec
	ld (0d6d5h),hl		;b5ee   ; donde va el nombre nuevo
	ld a,(0d6afh)		;b5f1   ; la linea del texto
	ld (0d6d4h),a		;b5f4   ; la linea del nombre nuevo
	ld a,020h		;b5f7   ; un espacio
	push hl			;b5f9
	call 0c021h		;b5fa   ; Escribe la letra A
	pop hl			;b5fd
	ld a,(0d6b0h)		;b5fe   ; la columna del texto
	inc a			;b601
	ld (0d6b0h),a		;b602   ; la columna del texto
	inc hl			;b605
L_B606:
	call 0c030h		;b606   ; Letra a letra
	pop af			;b609
	pop hl			;b60a
	ld (hl),a			;b60b   ; y le devuelve su letra
	pop hl			;b60c
	push hl			;b60d
	ld de,0d6bch		;b60e   ; el numero a pintar, de 32 bits
	ld bc,00004h		;b611   ; 4 bytes
	ldir		;b614
	call cifras		;b616   ; Escribe un numero de 32 bits con seis cifras, sin ceros delante
	ld hl,0d6afh		;b619   ; la linea del texto
	ld a,(hl)			;b61c
	add a,009h		;b61d   ; nueve lineas mas abajo
	ld (hl),a			;b61f
	ld a,003h		;b620
	ld (0d6b0h),a		;b622   ; la columna del texto
	pop ix		;b625
	pop bc			;b627
	ld de,00006h		;b628   ; seis bytes por record
	add ix,de		;b62b
	djnz L_B5D0		;b62d   ; a: los cinco: nombre y puntos
	ret			;b62f
records_principio:		; La tabla al empezar la partida: espera una tecla
	xor a			;b630
	call paleta_de_golpe		;b631   ; Carga la paleta A y la pone
	call records		;b634   ; Ordena la tabla y la pinta
	ld ix,04010h		;b637   ; b00:4010: Espera el disparo o ESC
	call fi_llama0		;b63b   ; Llama a la rutina IX del banco 0
	jp rp_sigue		;b63e   ; Quita el letrero y ya no vuelve a salir

; ----------------------------------------------------------------------
; DATOS pregunta_manual: La pregunta del manual, saltada por el `jp B720` de
;   B63E: «What is the ... of ...?». Ese salto ocupa los tres primeros bytes
;   de lo que seria un `ld ix,4025`; aqui sigue el cuarto
;   0xb641..0xb720  (223 bytes)
DATA_pregunta_manual:
	defb 040h,0cdh,011h,0b5h,03eh,007h,0ddh,021h,022h,040h,0cdh,011h,0b5h,03ch,0e6h,007h	; b641  @...>..!"@...<..
	defb 032h,0d7h,0d6h,03eh,008h,0ddh,021h,022h,040h,0cdh,011h,0b5h,0e6h,007h,032h,0d8h	; b651  2..>..!"@.....2.
	defb 0d6h,021h,0d3h,0b9h,0cdh,003h,0c0h,03ah,002h,0d2h,0e6h,002h,020h,04fh,021h,0e1h	; b661  .!.....:.... O!.
	defb 0b9h,03ah,0d7h,0d6h,087h,05fh,016h,000h,019h,05eh,023h,056h,0ebh,0cdh,01eh,0c0h	; b671  .:..._...^#V....
	defb 021h,0e0h,0b9h,03ah,0d7h,0d6h,0feh,006h,030h,003h,021h,0dfh,0b9h,0cdh,01eh,0c0h	; b681  !..:....0.!.....
	defb 021h,0f1h,0b9h,03ah,0d7h,0d6h,0feh,006h,038h,00ch,011h,010h,000h,019h,03ah,0d7h	; b691  !..:....8.....:.
	defb 0d6h,0feh,006h,028h,001h,019h,03ah,0d8h,0d6h,087h,05fh,016h,000h,019h,05eh,023h	; b6a1  ...(..:..._...^#
	defb 056h,0ebh,0cdh,01eh,0c0h,021h,0d4h,0b9h,0cdh,01eh,0c0h,018h,041h,03eh,005h,032h	; b6b1  V....!......A>.2
	defb 0b0h,0d6h,03eh,019h,032h,0afh,0d6h,021h,0f1h,0b9h,03ah,0d7h,0d6h,0feh,006h,038h	; b6c1  ..>.2..!..:....8
	defb 00ch,011h,010h,000h,019h,03ah,0d7h,0d6h,0feh,006h,028h,001h,019h,03ah,0d8h,0d6h	; b6d1  .....:....(..:..
	defb 087h,05fh,016h,000h,019h,05eh,023h,056h,0ebh,0cdh,01eh,0c0h,021h,0e1h,0b9h,03ah	; b6e1  ._...^#V....!..:
	defb 0d7h,0d6h,087h,05fh,016h,000h,019h,05eh,023h,056h,0ebh,0cdh,01eh,0c0h,0cdh,082h	; b6f1  ..._...^#V......
	defb 0b7h,0b7h,028h,01bh,021h,0d6h,0b9h,0cdh,003h,0c0h,0cdh,082h,0b7h,0b7h,028h,00fh	; b701  ..(.!.........(.
	defb 0ddh,021h,025h,040h,0cdh,011h,0b5h,021h,0d7h,0b9h,0cdh,003h,0c0h,018h,0feh	; b711  .!%@...!.......

; ======================================================================
; CODIGO 0xb720..0xb782  (98 bytes)
; ======================================================================


rp_sigue:		; Quita el letrero y ya no vuelve a salir
	ld ix,04019h		;b720   ; b00:4019: Quita el pergamino y vuelve a pintar
	call fi_llama0		;b724   ; Llama a la rutina IX del banco 0
	ld a,001h		;b727
	ld (0d6d9h),a		;b729   ; 1: ya se ha pasado la tabla del principio
	ret			;b72c
pide_nombre:		; Lee letras del teclado, C como mucho, con marcha atras
	ld de,(0d26fh)		;b72d   ; bufer de 16 bytes: ordenes del VDP y musica
L_B731:
	ld a,0ffh		;b731   ; espera a que se suelte
	call letra		;b733   ; La tecla que se aprieta, ya con mayusculas
	or a			;b736
	jr nz,L_B731		;b737   ; a: espera a que se suelte
L_B739:
	ld a,0ffh		;b739   ; y a que se apriete otra
	call letra		;b73b   ; La tecla que se aprieta, ya con mayusculas
	or a			;b73e
	jr z,L_B739		;b73f   ; a: y a que se apriete otra
	cp 00dh		;b741
	jr z,L_B77D		;b743
	cp 008h		;b745
	jr z,L_B767		;b747
	ex af,af'			;b749
	ld a,c			;b74a
	cp b			;b74b
	jr z,L_B731		;b74c   ; a: espera a que se suelte
	ex af,af'			;b74e
	cp 021h		;b74f
	jr c,L_B731		;b751   ; a: espera a que se suelte
	cp 07bh		;b753
	jr nc,L_B731		;b755   ; a: espera a que se suelte
	ld (de),a			;b757
	inc de			;b758
	push de			;b759
	push bc			;b75a
	call 0c021h		;b75b   ; Escribe la letra A
	pop bc			;b75e
	pop de			;b75f
	inc b			;b760
	ld hl,0d6b0h		;b761   ; la columna del texto
	inc (hl)			;b764   ; uno mas
	jr L_B731		;b765   ; a: espera a que se suelte
L_B767:
	ld a,b			;b767
	or a			;b768
	jr z,L_B731		;b769   ; a: espera a que se suelte
	ld hl,0d6b0h		;b76b   ; la columna del texto
	dec (hl)			;b76e   ; uno menos
	push bc			;b76f
	push de			;b770
	call 0c027h		;b771   ; Borra el hueco de una letra
	pop de			;b774
	pop bc			;b775
	dec b			;b776
	dec de			;b777
	ld a,00dh		;b778
	ld (de),a			;b77a
	jr L_B731		;b77b   ; a: espera a que se suelte
L_B77D:
	ld (de),a			;b77d
	ld c,b			;b77e
	ld b,000h		;b77f
	ret			;b781

; ----------------------------------------------------------------------
; DATOS respuesta_manual: La respuesta y el menu de los autores: «9» o «ex»
;   valen siempre; «ex» abre el selector de sala: a los lados cambia, SHIFT
;   mas deprisa, el espacio va, M hace inmortal y S quita el sonido. No lo
;   llama nadie, por el mismo salto
;   0xb782..0xb8a2  (288 bytes)
DATA_respuesta_manual:
	defb 021h,0d5h,0b9h,0cdh,003h,0c0h,03eh,00fh,032h,0b0h,0d6h,03eh,061h,032h,0afh,0d6h	; b782  !.....>.2..>a2..
	defb 0cdh,027h,0c0h,03eh,00eh,032h,0b0h,0d6h,03eh,020h,0cdh,027h,0c0h,001h,002h,000h	; b792  .'.>.2..> .'....
	defb 0cdh,02dh,0b7h,079h,0b7h,028h,0f6h,0feh,002h,028h,006h,02ah,06fh,0d2h,023h,036h	; b7a2  .-.y.(...(.*o.#6
	defb 058h,021h,053h,0b9h,03ah,0d8h,0d6h,087h,087h,087h,087h,05fh,03ah,0d7h,0d6h,087h	; b7b2  X!S.:......_:...
	defb 083h,05fh,016h,000h,019h,0edh,05bh,06fh,0d2h,01ah,0beh,028h,00ah,0feh,039h,028h	; b7c2  ._....[o...(..9(
	defb 006h,0feh,065h,028h,012h,018h,00dh,023h,013h,01ah,0beh,03eh,000h,0c8h,01ah,0feh	; b7d2  ..e(...#...>....
	defb 039h,03eh,000h,0c8h,03eh,0ffh,0c9h,023h,013h,01ah,0feh,078h,020h,0f6h,0cdh,0f6h	; b7e2  9>..>..#...x ...
	defb 0b7h,03eh,000h,0c9h,0ddh,021h,025h,040h,0cdh,011h,0b5h,021h,0a2h,0b8h,0cdh,02dh	; b7f2  .>...!%@...!...-
	defb 0c0h,021h,001h,000h,0e5h,0afh,0cdh,093h,0aah,0e1h,05dh,054h,0feh,003h,020h,003h	; b802  .!........]T.. .
	defb 023h,018h,005h,0feh,007h,020h,03bh,02bh,0e5h,03eh,009h,032h,0b2h,0d6h,021h,028h	; b812  #.... .+.>.2..!(
	defb 00ah,022h,0afh,0d6h,0ebh,0ddh,021h,028h,040h,0cdh,011h,0b5h,0afh,032h,0b2h,0d6h	; b822  ."....!(@....2..
	defb 021h,028h,00ah,022h,0afh,0d6h,0e1h,0ddh,021h,028h,040h,0cdh,011h,0b5h,03eh,006h	; b832  !(."....!(@...>.
	defb 0cdh,080h,0aah,0e6h,001h,03eh,00fh,020h,002h,03eh,003h,0ddh,021h,013h,040h,0cdh	; b842  .....>. .>..!.@.
	defb 011h,0b5h,0afh,0cdh,034h,0abh,0feh,0ffh,020h,006h,07dh,032h,054h,0d2h,018h,03fh	; b852  ....4... .}2T..?
	defb 03eh,004h,0cdh,080h,0aah,0e6h,004h,020h,012h,0e5h,021h,0abh,0b8h,0cdh,02dh,0c0h	; b862  >...... ..!...-.
	defb 021h,002h,0d2h,07eh,0f6h,001h,077h,0e1h,0c3h,006h,0b8h,03eh,005h,0cdh,080h,0aah	; b872  !..~..w....>....
	defb 0e6h,001h,0c2h,006h,0b8h,0e5h,021h,0bah,0b8h,0cdh,02dh,0c0h,0cdh,015h,0c0h,021h	; b882  ......!...-....!
	defb 002h,0d2h,07eh,0e6h,0fbh,077h,0e1h,03eh,001h,032h,003h,0d2h,0c3h,006h,0b8h,0c9h	; b892  ..~..w.>.2......

; ----------------------------------------------------------------------
; DATOS texto_cor: «(Cor# 1»: columna 5, linea 0x28
;   0xb8a2..0xb8ab  (9 bytes)
DATA_texto_cor:
	defb 005h,028h,043h,06fh,072h,023h,020h,031h,000h	; b8a2  .(Cor# 1.

; ----------------------------------------------------------------------
; DATOS texto_inmortal: «Immortalized»
;   0xb8ab..0xb8ba  (15 bytes)
DATA_texto_inmortal:
	defb 005h,050h,049h,06dh,06dh,06fh,072h,074h,061h,06ch,069h,07ah,065h,064h,000h	; b8ab  .PImmortalized.

; ----------------------------------------------------------------------
; DATOS texto_callado: «Sound off»
;   0xb8ba..0xb8c6  (12 bytes)
DATA_texto_callado:
	defb 005h,060h,053h,06fh,075h,06eh,064h,020h,06fh,066h,066h,000h	; b8ba  .`Sound off.

; ----------------------------------------------------------------------
; DATOS textos_final: Los nueve textos del final, por su numero
;   0xb8c6..0xb8cf  (9 bytes)
DATA_textos_final:
	defb 065h,066h,067h,068h,069h,06ah,06bh,06ch,06dh	; b8c6  efghijklm

; ----------------------------------------------------------------------
; DATOS valor_objetos: Los puntos que vale cada objeto, por orden de ficha
;   0xb8cf..0xb922  (83 bytes)
DATA_valor_objetos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,032h,000h,000h,000h,000h,000h,000h,000h	; b8cf  ........2.......
	defb 000h,000h,000h,032h,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah	; b8df  ...2............
	defb 00ah,00ah,00ah,00ah,032h,01eh,01eh,028h,028h,028h,01eh,01eh,014h,014h,014h,014h	; b8ef  ....2..(((......
	defb 014h,032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8ff  .2..............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,00ah,00ah	; b90f  ................
	defb 000h,000h,00ah	; b91f

; ----------------------------------------------------------------------
; DATOS experiencia: La que da cada clase de monstruo, de la 0 a la 11
;   0xb922..0xb93a  (24 bytes)
DATA_experiencia:
	defw 00000h,00052h,000afh,0020dh,0023fh,00078h,0001ch,0000eh,0003ch,0013bh,00258h,007d0h	; b922

; ----------------------------------------------------------------------
; DATOS tabla_nombres: Donde esta el numero de texto de cada heroe
;   0xb93a..0xb94a  (16 bytes)
DATA_tabla_nombres:
	defw 0b94ah,0b94bh,0b94ch,0b94dh,0b94eh,0b94fh,0b950h,0b951h	; b93a

; ----------------------------------------------------------------------
; DATOS nombres_cortos: Los ocho nombres cortos
;   0xb94a..0xb952  (8 bytes)
DATA_nombres_cortos:
	defb 07ch,07dh,07eh,07fh,080h,081h,082h,083h	; b94a  |}~.....

; ----------------------------------------------------------------------
; DATOS texto_records: «HIGH SCORES»
;   0xb952..0xb953  (1 bytes)
DATA_texto_records:
	defb 0a9h	; b952

; ----------------------------------------------------------------------
; DATOS respuestas: Las 64 respuestas del manual, de dos cifras; «X», una sola
;   cifra. Ocho heroes por ocho preguntas
;   0xb953..0xb9d3  (128 bytes)
DATA_respuestas:
	defb 031h,036h,031h,032h,031h,033h,031h,036h,031h,032h,031h,035h,031h,058h,031h,030h	; b953  1612131612151X10
	defb 031h,038h,031h,032h,031h,030h,031h,031h,031h,037h,031h,035h,031h,058h,031h,058h	; b963  1812101117151X1X
	defb 031h,030h,031h,037h,031h,034h,031h,036h,031h,030h,031h,030h,032h,058h,031h,058h	; b973  1017141610102X1X
	defb 031h,037h,031h,034h,031h,031h,031h,032h,031h,036h,031h,032h,032h,058h,031h,058h	; b983  1714111216122X1X
	defb 031h,032h,031h,032h,031h,036h,031h,034h,031h,032h,031h,037h,032h,058h,032h,058h	; b993  1212161412172X2X
	defb 031h,038h,031h,033h,031h,034h,031h,036h,031h,033h,031h,033h,033h,058h,031h,058h	; b9a3  1813141613133X1X
	defb 031h,033h,039h,058h,031h,032h,031h,036h,031h,034h,031h,031h,035h,058h,032h,058h	; b9b3  139X121614115X2X
	defb 031h,036h,037h,058h,031h,032h,031h,030h,031h,038h,031h,033h,035h,058h,031h,058h	; b9c3  167X121018135X1X

; ----------------------------------------------------------------------
; DATOS textos_pregunta: Los numeros de texto de la pregunta: las siete
;   caracteristicas, los conjuros y los heroes
;   0xb9d3..0xba3a  (103 bytes)
DATA_textos_pregunta:
	defb 06eh,06fh,070h,071h,072h,073h,074h,075h,076h,077h,078h,079h,07ah,07bh	; b9d3  nopqrstuvwxyz{
	defw 0b9d8h,0b9d9h,0b9dah,0b9dbh,0b9dch,0b9ddh,0b9deh,0b9deh,0ba36h,0ba34h,0ba35h,0ba33h,0ba32h,0ba38h,0ba37h,0ba39h	; b9e1
	defw 0ba29h,0ba2ah,0ba2bh,0ba2ch,0ba2dh,0ba2eh,0ba2fh,0ba30h,0ba31h,0ba21h,0ba22h,0ba23h,0ba24h,0ba25h,0ba26h,0ba27h	; ba01
	defw 04d4ch,04f4eh,05150h,05352h,05655h,05857h,05a59h,05c5bh,00d5dh,0110fh,01513h,01917h	; ba21
	defb 01bh	; ba39

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 1.478 bytes a cero
;   0xba3a..0xc000  (1478 bytes)
DATA_libre:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bada  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bafa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bd9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdfa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; be9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; befa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf2a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf3a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf4a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf5a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf6a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf7a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf9a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfaa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfda  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bfea  ................
	defb 000h,000h,000h,000h,000h,000h	; bffa
