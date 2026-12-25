; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x2D
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS cuadro_00_2: Dibujo rectangular 0x00: 240 x 74 puntos (sigue)
;   0xa000..0xa2b0  (688 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x2D: dibujos rectangulares =====
; ----------------------------------------------------------------------
DATA_cuadro_00_2:
	defb 031h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,013h,013h,032h,022h	; a000  1.............2"
	defb 031h,036h,032h,011h,011h,011h,062h,012h,031h,011h,011h,011h,011h,011h,011h,011h	; a010  162...b.1.......
	defb 011h,011h,011h,011h,013h,021h,022h,032h,021h,026h,032h,011h,011h,011h,062h,012h	; a020  .....!"2!&2...b.
	defb 031h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,013h,013h,032h,022h	; a030  1.............2"
	defb 031h,036h,032h,011h,011h,011h,062h,012h,031h,011h,011h,011h,011h,011h,011h,011h	; a040  162...b.1.......
	defb 011h,011h,011h,011h,013h,032h,032h,022h,031h,032h,022h,032h,022h,012h,026h,023h	; a050  .....22"12"2".&#
	defb 032h,023h,011h,023h,012h,022h,013h,031h,022h,012h,021h,021h,033h,032h,012h,032h	; a060  2#.#.".1".!!32.2
	defb 021h,036h,033h,011h,011h,011h,061h,012h,011h,011h,011h,011h,011h,011h,011h,011h	; a070  !63...a.........
	defb 011h,011h,011h,011h,013h,022h,033h,022h,033h,016h,033h,011h,011h,011h,061h,012h	; a080  ....."3"3.3...a.
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,013h,012h,011h,022h	; a090  ..............."
	defb 012h,026h,033h,011h,011h,011h,061h,012h,011h,011h,011h,011h,011h,011h,011h,011h	; a0a0  .&3...a.........
	defb 011h,011h,011h,011h,013h,022h,033h,022h,033h,016h,033h,011h,011h,011h,061h,012h	; a0b0  ....."3"3.3...a.
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,013h,021h,033h,033h	; a0c0  .............!33
	defb 022h,031h,032h,012h,021h,022h,021h,011h,011h,011h,011h,011h,012h,022h,023h,022h	; a0d0  "12.!"!......"#"
	defb 021h,012h,022h,022h,012h,022h,023h,023h,012h,016h,032h,011h,011h,011h,062h,011h	; a0e0  !.""."##..2...b.
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,013h,013h,031h,021h	; a0f0  ..............1!
	defb 012h,026h,032h,011h,011h,011h,062h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; a100  .&2...b.........
	defb 011h,011h,011h,011h,013h,012h,012h,021h,012h,026h,032h,011h,011h,011h,062h,011h	; a110  .......!.&2...b.
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,013h,023h,013h,023h	; a120  .............#.#
	defb 032h,026h,032h,011h,011h,011h,062h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; a130  2&2...b.........
	defb 011h,011h,011h,011h,013h,011h,011h,021h,021h,033h,033h,033h,033h,033h,033h,033h	; a140  .......!!3333333
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,023h	; a150  333333333333333#
	defb 012h,016h,013h,066h,066h,066h,062h,011h,023h,033h,033h,033h,033h,033h,033h,033h	; a160  ...fffb.#3333333
	defb 033h,033h,033h,033h,033h,013h,012h,032h,021h,026h,013h,066h,066h,066h,062h,011h	; a170  33333..2!&.fffb.
	defb 023h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,013h,022h,022h	; a180  #333333333333.""
	defb 022h,026h,013h,066h,066h,066h,062h,011h,023h,033h,033h,033h,033h,033h,033h,033h	; a190  "&.fffb.#3333333
	defb 033h,033h,033h,033h,033h,012h,033h,012h,012h,036h,013h,066h,066h,066h,062h,011h	; a1a0  33333.3..6.fffb.
	defb 023h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,012h,013h,012h	; a1b0  #333333333333...
	defb 022h,022h,012h,032h,012h,022h,023h,032h,033h,031h,021h,021h,012h,011h,011h,012h	; a1c0  "".2."#231!!....
	defb 011h,022h,023h,033h,023h,031h,021h,021h,032h,012h,012h,013h,033h,023h,032h,022h	; a1d0  ."#3#1!!2...3#2"
	defb 013h,032h,012h,031h,012h,021h,023h,032h,012h,031h,013h,033h,011h,013h,013h,023h	; a1e0  .2.1.!#2.1.3...#
	defb 013h,022h,012h,013h,033h,023h,032h,022h,013h,032h,012h,031h,012h,021h,023h,032h	; a1f0  ."..3#2".2.1.!#2
	defb 012h,031h,013h,033h,011h,013h,023h,013h,032h,012h,012h,013h,033h,023h,032h,022h	; a200  .1.3..#.2...3#2"
	defb 013h,032h,012h,031h,012h,021h,023h,032h,012h,031h,013h,033h,011h,012h,013h,022h	; a210  .2.1.!#2.1.3..."
	defb 013h,022h,012h,013h,033h,023h,032h,022h,013h,032h,012h,031h,012h,021h,023h,032h	; a220  ."..3#2".2.1.!#2
	defb 012h,031h,013h,033h,011h,012h,021h,023h,031h,022h,022h,031h,021h,021h,012h,011h	; a230  .1.3..!#1""1!!..
	defb 031h,012h,021h,021h,021h,022h,013h,031h,022h,012h,021h,021h,033h,021h,021h,022h	; a240  1.!!!".1".!!3!!"
	defb 032h,032h,012h,021h,013h,011h,012h,012h,023h,033h,032h,033h,021h,022h,033h,033h	; a250  22.!....#323!"33
	defb 032h,033h,021h,031h,023h,031h,031h,022h,032h,032h,012h,021h,013h,011h,012h,012h	; a260  23!1#11"22.!....
	defb 023h,033h,032h,033h,021h,022h,033h,033h,032h,033h,021h,031h,023h,013h,020h,011h	; a270  #323!"3323!1#. .
	defb 032h,032h,012h,021h,013h,011h,012h,012h,023h,033h,032h,033h,021h,022h,033h,033h	; a280  22.!....#323!"33
	defb 032h,033h,021h,031h,023h,031h,012h,031h,013h,022h,012h,021h,013h,011h,012h,012h	; a290  23!1#1.1.".!....
	defb 023h,033h,032h,033h,021h,022h,033h,033h,032h,033h,021h,031h,023h,033h,033h,023h	; a2a0  #323!"3323!1#33#

; ----------------------------------------------------------------------
; DATOS cuadro_01: Dibujo rectangular 0x01: 24 x 32 puntos
;   0xa2b0..0xa430  (384 bytes)
DATA_cuadro_01:
	defb 032h,03ch,0dch,0ceh,0ceh,0eeh,0ceh,0eeh,0eeh,08dh,020h,003h	; a2b0  2<........ .
	defb 023h,0d8h,0dch,0cch,0ceh,0ceh,0ech,0eeh,0dch,0cdh,020h,003h	; a2bc  #......... .
	defb 02dh,033h,0dch,0ech,0dch,0ech,0eeh,0eeh,0ddh,0cdh,010h,003h	; a2c8  -3..........
	defb 038h,0dch,0deh,0ceh,0cdh,0ech,0cdh,0ech,0c8h,0c8h,030h,003h	; a2d4  8.........0.
	defb 0d3h,08ch,0eeh,0ceh,0cch,08ch,0d8h,0deh,0cdh,088h,020h,003h	; a2e0  .......... .
	defb 018h,0dch,0eeh,0ceh,0d3h,08ch,0d3h,02dh,0ceh,0c8h,030h,003h	; a2ec  .......-..0.
	defb 018h,08eh,0ceh,0ceh,0d2h,028h,08ch,0e8h,0ceh,0eeh,0c3h,033h	; a2f8  .....(.....3
	defb 0d8h,0deh,0deh,0ech,033h,0ech,0c8h,08dh,0ceh,0ech,0edh,0d3h	; a304  ....3.......
	defb 083h,08dh,03ch,0dch,0eeh,0eeh,08dh,0d2h,08ch,0ech,0ech,033h	; a310  ..<........3
	defb 032h,03dh,03dh,0cdh,0eeh,0edh,021h,032h,03ch,0cdh,0cdh,0c3h	; a31c  2==...!2<...
	defb 012h,02dh,03dh,0dch,0eeh,0e8h,023h,0d3h,02ch,0dch,0ddh,0c3h	; a328  .-=...#.,...
	defb 012h,03dh,082h,0d3h,02dh,0eeh,0cch,0c8h,03dh,03dh,08dh,0e3h	; a334  .=..-...==..
	defb 038h,038h,032h,012h,0d8h,0eeh,0eeh,0ech,022h,08dh,082h,0d3h	; a340  882....."...
	defb 038h,0d8h,032h,01ch,0eeh,0eeh,0eeh,0ech,082h,0dch,0d8h,023h	; a34c  8.2........#
	defb 038h,0d3h,02dh,0ceh,0eeh,0ceh,0eeh,0eeh,0c8h,0dch,0d3h,023h	; a358  8.-........#
	defb 032h,088h,01dh,0eeh,0eeh,0ceh,0eeh,0ech,022h,03dh,03dh,033h	; a364  2......."==3
	defb 0d2h,02dh,082h,0ceh,0eeh,0ceh,0ceh,0eeh,031h,02eh,02dh,023h	; a370  .-......1.-#
	defb 02dh,022h,0d1h,02ch,0edh,03dh,0eeh,0eeh,032h,08dh,0ddh,033h	; a37c  -".,.=..2..3
	defb 022h,023h,0d3h,01dh,0cdh,0ceh,0eeh,0eeh,082h,0d8h,03ch,083h	; a388  "#........<.
	defb 0d2h,032h,0d3h,01dh,0ceh,0c8h,08ch,0ech,021h,08dh,0ceh,0c3h	; a394  .2......!...
	defb 032h,032h,03dh,031h,0dch,088h,0c8h,0e3h,021h,0d2h,03ch,083h	; a3a0  22=1....!.<.
	defb 032h,0d2h,03dh,012h,08dh,0cdh,0dch,0e3h,021h,02ch,0deh,0c3h	; a3ac  2.=.....!,..
	defb 0d3h,0d2h,038h,023h,02dh,0ceh,0eeh,0e3h,021h,018h,082h,0c3h	; a3b8  ..8#-...!...
	defb 0d3h,032h,03ch,0d3h,013h,0dch,0eeh,0d3h,021h,081h,023h,0c3h	; a3c4  .2<.....!.#.
	defb 0d3h,0d2h,03dh,082h,011h,022h,0d2h,02dh,032h,088h,03dh,0d3h	; a3d0  ..=..".-2.=.
	defb 032h,0d3h,038h,03dh,011h,083h,02ch,0c3h,0d3h,083h,0ddh,033h	; a3dc  2.8=..,....3
	defb 02dh,0ddh,03dh,03dh,013h,0c3h,023h,0eeh,032h,02dh,0dch,013h	; a3e8  -.==..#.2-..
	defb 03ch,0d1h,02ch,0cdh,032h,038h,0cdh,0e3h,0d3h,023h,0ceh,0c3h	; a3f4  <.,.28...#..
	defb 0ceh,0c3h,03dh,08dh,03dh,022h,0cdh,03dh,0ceh,0eeh,0ech,0d3h	; a400  ..=.=".=....
	defb 02ch,0ech,03dh,0d2h,0eeh,0edh,023h,0dch,0eeh,0eeh,0eeh,0d3h	; a40c  ,.=...#.....
	defb 0ceh,0edh,03ch,023h,0eeh,0edh,0d3h,0cdh,0eeh,0eeh,0edh,083h	; a418  ..<#........
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; a424  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_02: Dibujo rectangular 0x02: 24 x 32 puntos
;   0xa430..0xa5b0  (384 bytes)
DATA_cuadro_02:
	defb 0edh,022h,031h,011h,032h,032h,010h,011h,02dh,0d3h,0eeh,0d3h	; a430  ."1.22..-...
	defb 0eeh,022h,022h,011h,023h,021h,000h,001h,023h,021h,0eeh,0c3h	; a43c  ."".#!..#!..
	defb 0eeh,032h,012h,021h,023h,021h,010h,001h,022h,03ch,0eeh,0d3h	; a448  .2.!#!.."<..
	defb 0ceh,0e1h,021h,011h,03dh,031h,020h,001h,011h,01dh,0ech,0d3h	; a454  ..!.=1 .....
	defb 0deh,0c2h,011h,011h,023h,031h,001h,003h,03dh,0edh,0cch,0d3h	; a460  ....#1..=...
	defb 03dh,0c2h,011h,021h,032h,022h,0dch,0ddh,0d3h,02dh,0ceh,0c3h	; a46c  =..!2"...-..
	defb 03dh,022h,012h,011h,011h,022h,0d3h,02dh,0ceh,0edh,0ceh,0c3h	; a478  ="...".-....
	defb 03dh,022h,010h,010h,012h,031h,012h,02dh,0deh,03dh,0edh,0c3h	; a484  ="...1.-.=..
	defb 0ech,031h,001h,033h,03ch,0cch,0d2h,01ch,02eh,0cdh,0ech,0c3h	; a490  .1.3<.......
	defb 0ceh,022h,011h,0dch,03dh,0d2h,011h,011h,03dh,0ddh,0deh,0c3h	; a49c  ."..=...=...
	defb 0cdh,011h,021h,001h,021h,000h,001h,003h,0ddh,02dh,0ceh,0c3h	; a4a8  ..!.!....-..
	defb 0eeh,021h,002h,032h,0d2h,0d3h,03dh,021h,022h,0d3h,0cdh,0c3h	; a4b4  .!.2..=!"...
	defb 0d2h,012h,03dh,0c3h,0eeh,0cdh,0ceh,0c1h,011h,0d2h,0cch,0d3h	; a4c0  ..=.........
	defb 0c2h,012h,0d3h,0d2h,0eeh,0cdh,0deh,0e1h,021h,012h,0ddh,0c3h	; a4cc  ........!...
	defb 0e2h,011h,0dch,032h,0eeh,0ech,0eeh,0c1h,022h,022h,02ch,0c3h	; a4d8  ...2...."",.
	defb 0e3h,021h,012h,023h,0ech,0ceh,0ech,0d2h,001h,021h,03dh,0c3h	; a4e4  .!.#.....!=.
	defb 0deh,0d1h,012h,0d2h,0ech,0ech,0edh,0c3h,011h,021h,011h,023h	; a4f0  .........!.#
	defb 0cch,021h,013h,021h,0edh,02ch,0ech,0edh,000h,021h,012h,033h	; a4fc  .!.!.,...!.3
	defb 0d1h,010h,003h,030h,011h,012h,0deh,0cdh,020h,0d2h,011h,023h	; a508  ...0.... ..#
	defb 0d2h,010h,002h,010h,000h,021h,0ceh,0cdh,020h,033h,032h,0d3h	; a514  .....!.. 32.
	defb 022h,010h,000h,000h,000h,000h,0dch,0c3h,000h,0d2h,0d2h,023h	; a520  "..........#
	defb 03dh,010h,000h,000h,03ch,0d2h,01ch,0c3h,000h,012h,0d2h,013h	; a52c  =...<.......
	defb 0cch,012h,000h,001h,02dh,0d2h,01dh,0c2h,001h,012h,022h,013h	; a538  ....-.....".
	defb 0cdh,021h,000h,001h,03ch,0d2h,012h,021h,010h,0ddh,012h,013h	; a544  .!..<..!....
	defb 0c2h,033h,000h,02dh,0ceh,0edh,012h,012h,010h,022h,011h,013h	; a550  .3.-....."..
	defb 0dch,0d2h,000h,01dh,0cch,0edh,021h,012h,010h,022h,011h,023h	; a55c  ......!..".#
	defb 0cdh,021h,000h,012h,02dh,0d2h,010h,012h,010h,001h,011h,023h	; a568  .!..-......#
	defb 0cdh,010h,000h,000h,011h,011h,031h,022h,011h,012h,012h,023h	; a574  ......1"...#
	defb 0cch,020h,000h,000h,000h,001h,0d3h,012h,011h,032h,023h,0e3h	; a580  . .......2#.
	defb 0e3h,010h,000h,000h,000h,013h,0d3h,023h,011h,01dh,023h,0c3h	; a58c  .......#..#.
	defb 021h,000h,000h,021h,031h,013h,021h,02dh,021h,001h,022h,0d3h	; a598  !..!1.!-!.".
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; a5a4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_03: Dibujo rectangular 0x03: 24 x 32 puntos
;   0xa5b0..0xa730  (384 bytes)
DATA_cuadro_03:
	defb 0eeh,0ddh,0ceh,0d3h,022h,0d8h,0deh,0ddh,03dh,0cdh,0c3h,0d3h	; a5b0  ...."...=...
	defb 0eeh,0d2h,0cdh,032h,032h,0d8h,0ceh,0ddh,083h,0ddh,02dh,0c3h	; a5bc  ...22.....-.
	defb 0eeh,0d2h,0c2h,022h,083h,0c8h,0ceh,0edh,082h,032h,03dh,0c3h	; a5c8  ...".....2=.
	defb 0eeh,0d2h,0d2h,032h,08dh,0c8h,0ceh,0edh,082h,0c3h,0ddh,0e3h	; a5d4  ...2........
	defb 0eeh,0d3h,0d3h,028h,0d3h,0c8h,0ceh,0e8h,02dh,02dh,0cdh,0e3h	; a5e0  ...(....--..
	defb 0eeh,032h,033h,028h,0ddh,0c8h,0dch,0e3h,023h,02dh,0cch,0e3h	; a5ec  .23(....#-..
	defb 0edh,032h,023h,038h,032h,0d8h,0d8h,0c3h,023h,0d2h,02dh,0e3h	; a5f8  .2#82...#.-.
	defb 0eeh,0d2h,032h,023h,0dch,0dch,0ceh,0d8h,032h,032h,03dh,0c3h	; a604  ..2#....22=.
	defb 0eeh,0ddh,032h,08ch,0d3h,0dch,0ceh,0edh,023h,033h,0ddh,0e3h	; a610  ..2.....#3..
	defb 0ech,0cdh,032h,08ch,0ddh,0ceh,0ceh,0ech,023h,03dh,0ddh,0e3h	; a61c  ..2.....#=..
	defb 0ech,0cdh,032h,02dh,022h,02dh,0ddh,02ch,0d2h,0dch,0deh,0e3h	; a628  ..2-"-.,....
	defb 0cch,0cdh,031h,012h,08dh,0cdh,083h,032h,033h,03dh,0dch,0e3h	; a634  ..1....23=..
	defb 0cch,0d3h,012h,020h,003h,0d2h,021h,022h,012h,0ddh,0dch,0e3h	; a640  ... ..!"....
	defb 0dch,031h,003h,022h,08dh,082h,02dh,028h,021h,0d3h,0cch,0c3h	; a64c  .1."..-(!...
	defb 0cdh,021h,003h,0cch,038h,0c8h,08ch,0cch,081h,012h,0dch,0c3h	; a658  .!..8.......
	defb 0ddh,020h,012h,0cdh,083h,0cch,0dch,0ceh,031h,013h,023h,0c3h	; a664  . ......1.#.
	defb 0d3h,020h,012h,0ddh,03ch,0dch,0dch,0ech,030h,002h,02dh,0c3h	; a670  . ..<...0.-.
	defb 0d2h,002h,002h,0d8h,0d3h,0edh,0cdh,0ddh,020h,000h,022h,0d3h	; a67c  ........ .".
	defb 020h,000h,003h,08dh,02ch,03dh,0cdh,088h,020h,000h,01dh,0c3h	; a688   ...,=.. ...
	defb 000h,002h,003h,08dh,032h,0dch,0e8h,0d8h,010h,000h,00dh,0c3h	; a694  ....2.......
	defb 000h,001h,002h,02dh,0cch,0eeh,0e8h,0d8h,010h,000h,00dh,0c3h	; a6a0  ...-........
	defb 000h,001h,002h,03dh,033h,03dh,0cdh,088h,010h,002h,003h,0c3h	; a6ac  ...=3=......
	defb 000h,000h,000h,023h,083h,0ddh,0dch,0d8h,010h,008h,003h,0c3h	; a6b8  ...#........
	defb 000h,000h,000h,022h,088h,08dh,0cdh,082h,000h,003h,001h,0d3h	; a6c4  ..."........
	defb 000h,000h,001h,023h,08eh,0ceh,0d8h,032h,000h,000h,00dh,0d3h	; a6d0  ...#...2....
	defb 000h,000h,002h,012h,0ddh,0ceh,0d3h,022h,000h,000h,012h,0c3h	; a6dc  ......."....
	defb 000h,000h,002h,012h,032h,08dh,032h,0d2h,010h,002h,023h,0c3h	; a6e8  ....2.2...#.
	defb 000h,022h,002h,011h,011h,022h,023h,0d3h,020h,012h,0ddh,0c3h	; a6f4  ."..."#. ...
	defb 021h,022h,012h,021h,011h,02dh,0dch,0c3h,011h,012h,0cdh,0c3h	; a700  !".!.-......
	defb 022h,022h,011h,021h,022h,0ddh,0ceh,032h,0d2h,022h,0ddh,0c3h	; a70c  "".!"..2."..
	defb 022h,022h,012h,032h,02dh,0cdh,0ceh,03dh,0d3h,02dh,0ddh,0d3h	; a718  "".2-..=.-..
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; a724  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_04: Dibujo rectangular 0x04: 24 x 32 puntos
;   0xa730..0xa8b0  (384 bytes)
DATA_cuadro_04:
	defb 022h,022h,022h,032h,022h,022h,022h,022h,032h,010h,000h,003h	; a730  """2""""2...
	defb 032h,032h,012h,022h,022h,022h,022h,012h,032h,020h,000h,003h	; a73c  22."""".2 ..
	defb 023h,022h,012h,021h,022h,022h,021h,012h,022h,021h,000h,003h	; a748  #".!""!."!..
	defb 023h,022h,021h,023h,021h,022h,020h,003h,022h,022h,000h,003h	; a754  #"!#!" .""..
	defb 032h,011h,010h,011h,023h,021h,011h,002h,032h,011h,000h,003h	; a760  2...#!..2...
	defb 032h,012h,010h,002h,022h,011h,001h,011h,022h,011h,000h,003h	; a76c  2..."..."...
	defb 021h,012h,010h,012h,022h,022h,021h,022h,011h,011h,010h,003h	; a778  !...""!"....
	defb 011h,011h,010h,011h,022h,011h,012h,011h,001h,012h,010h,003h	; a784  ....".......
	defb 011h,011h,011h,011h,011h,022h,021h,011h,011h,012h,010h,003h	; a790  ....."!.....
	defb 011h,011h,001h,012h,03dh,011h,023h,0d2h,010h,012h,032h,003h	; a79c  ....=.#...2.
	defb 011h,010h,011h,022h,021h,023h,021h,021h,011h,012h,033h,023h	; a7a8  ..."!#!!..3#
	defb 011h,010h,012h,012h,022h,028h,083h,022h,011h,012h,023h,023h	; a7b4  ...."(."..##
	defb 011h,011h,001h,028h,082h,0deh,0c8h,088h,021h,011h,023h,013h	; a7c0  ...(....!.#.
	defb 011h,011h,001h,023h,0d2h,0deh,0cch,0d2h,011h,011h,023h,023h	; a7cc  ...#......##
	defb 011h,013h,011h,012h,0d3h,0deh,0cch,032h,011h,011h,023h,023h	; a7d8  .......2..##
	defb 011h,012h,011h,012h,0ddh,022h,03dh,0d1h,011h,011h,012h,023h	; a7e4  ....."=....#
	defb 001h,011h,031h,012h,03dh,0d3h,0dch,0d1h,021h,011h,011h,023h	; a7f0  ..1.=...!..#
	defb 001h,021h,021h,022h,03dh,0cch,0ech,0d2h,012h,010h,011h,023h	; a7fc  .!!"=......#
	defb 021h,021h,031h,021h,023h,0ddh,0ddh,0d1h,021h,011h,011h,013h	; a808  !!1!#...!...
	defb 012h,032h,012h,021h,022h,033h,03dh,031h,021h,011h,012h,013h	; a814  .2.!"3=1!...
	defb 011h,032h,021h,012h,012h,0ddh,0ddh,031h,031h,011h,011h,013h	; a820  .2!....11...
	defb 021h,021h,021h,011h,023h,0ceh,0cdh,031h,021h,021h,001h,013h	; a82c  !!!.#..1!!..
	defb 011h,011h,012h,011h,012h,033h,0d2h,011h,011h,031h,001h,023h	; a838  .....3...1.#
	defb 000h,012h,011h,011h,011h,022h,021h,011h,021h,020h,011h,023h	; a844  ....."!.! .#
	defb 001h,010h,001h,011h,011h,011h,011h,011h,010h,001h,011h,023h	; a850  ...........#
	defb 001h,011h,011h,011h,012h,022h,021h,010h,001h,011h,011h,013h	; a85c  ....."!.....
	defb 001h,011h,011h,012h,022h,022h,021h,010h,000h,012h,011h,013h	; a868  ....""!.....
	defb 001h,011h,000h,011h,022h,022h,021h,011h,011h,011h,011h,013h	; a874  ....""!.....
	defb 000h,001h,011h,022h,012h,022h,021h,011h,023h,011h,011h,013h	; a880  ..."."!.#...
	defb 001h,001h,011h,012h,031h,012h,020h,010h,023h,012h,011h,013h	; a88c  ....1. .#...
	defb 011h,011h,011h,012h,032h,022h,011h,011h,031h,011h,031h,013h	; a898  ....2"..1.1.
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; a8a4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_05: Dibujo rectangular 0x05: 24 x 32 puntos
;   0xa8b0..0xaa30  (384 bytes)
DATA_cuadro_05:
	defb 021h,022h,03dh,083h,0ddh,0ceh,0cdh,0ceh,0cdh,032h,033h,033h	; a8b0  !"=......233
	defb 012h,023h,0d8h,083h,033h,0ceh,0c8h,0ceh,0cdh,03dh,033h,033h	; a8bc  .#..3....=33
	defb 021h,0ddh,038h,0d2h,03dh,03eh,0edh,08ch,0ech,0d3h,0d3h,0d3h	; a8c8  !.8.=>......
	defb 022h,022h,028h,088h,08dh,0d2h,0e8h,0deh,0edh,03ch,0d3h,0c3h	; a8d4  ""(......<..
	defb 032h,023h,0d2h,038h,0d2h,0d3h,0c2h,01ch,0ech,0deh,0cdh,0d3h	; a8e0  2#.8........
	defb 021h,023h,021h,082h,03dh,0ceh,0ech,03eh,0ech,0ceh,0cch,0d3h	; a8ec  !#!.=..>....
	defb 021h,022h,022h,018h,0d3h,0deh,0eeh,0cch,0ech,0ddh,0c3h,0d3h	; a8f8  !"".........
	defb 021h,012h,022h,018h,028h,0ddh,0edh,0cdh,08dh,0d3h,0d3h,0d3h	; a904  !.".(.......
	defb 022h,018h,013h,023h,08dh,088h,0c3h,0deh,0ech,0ddh,0ddh,0c3h	; a910  "..#........
	defb 022h,013h,08dh,038h,02ch,0ech,083h,0dch,0dch,0d3h,0ddh,0d3h	; a91c  "..8,.......
	defb 0d2h,08dh,082h,08ch,0d2h,0eeh,0eeh,0edh,0ech,03dh,0ddh,033h	; a928  .........=.3
	defb 032h,033h,021h,0c3h,012h,01ch,0ech,02ch,0dch,0d3h,033h,0d3h	; a934  23!....,..3.
	defb 021h,031h,023h,0ceh,03eh,0d3h,0e3h,028h,03dh,0d3h,023h,023h	; a940  !1#.>..(=.##
	defb 021h,022h,021h,0ceh,0ech,0d3h,0c3h,08dh,08dh,0edh,033h,023h	; a94c  !"!.......3#
	defb 0d2h,022h,012h,03ch,0eeh,0c3h,0eeh,0e3h,0d8h,0deh,0ddh,033h	; a958  .".<.......3
	defb 021h,082h,012h,01dh,0eeh,0cdh,0eeh,0e2h,0dch,033h,03dh,033h	; a964  !........3=3
	defb 023h,081h,012h,03ch,0eeh,0ddh,0eeh,0e8h,02dh,0c8h,03dh,033h	; a970  #..<....-.=3
	defb 032h,082h,012h,02ch,0e8h,021h,0ceh,0d2h,03ch,0ddh,033h,0d3h	; a97c  2..,.!..<.3.
	defb 0d2h,082h,022h,032h,0deh,082h,0deh,0d8h,03dh,082h,0ddh,0d3h	; a988  .."2....=...
	defb 032h,083h,083h,028h,0edh,083h,0ech,082h,0c2h,032h,033h,0d3h	; a994  2..(.....23.
	defb 033h,083h,082h,028h,0d3h,0eeh,0ceh,0d1h,0edh,0d3h,0d3h,0d3h	; a9a0  3..(........
	defb 03dh,088h,0d8h,08ch,023h,0ddh,02ch,0d3h,0ech,0ddh,0ddh,0d3h	; a9ac  =...#.,.....
	defb 0d2h,083h,02ch,0d8h,03eh,0d8h,0e2h,0c8h,0ceh,0edh,0ddh,0d3h	; a9b8  ..,.>.......
	defb 032h,0c1h,083h,0cdh,03dh,0ceh,0d3h,0dch,0deh,0edh,0ddh,0d3h	; a9c4  2...=.......
	defb 0d3h,0c2h,012h,03eh,0ddh,08eh,0cdh,088h,0deh,0edh,0ddh,0d3h	; a9d0  ...>........
	defb 03dh,021h,022h,02dh,0ceh,0ceh,0eeh,0ddh,0eeh,0ech,0ddh,0d3h	; a9dc  =!"-........
	defb 03dh,011h,021h,08dh,0ceh,0deh,0eeh,0c2h,0dch,0ech,0ddh,0d3h	; a9e8  =.!.........
	defb 02dh,001h,021h,028h,0d2h,08dh,0cch,03dh,03eh,0ech,0ddh,0d3h	; a9f4  -.!(...=>...
	defb 023h,011h,031h,022h,023h,088h,0d8h,01dh,03ch,0eeh,0edh,0d3h	; aa00  #.1"#...<...
	defb 01dh,010h,021h,0d2h,011h,021h,010h,01ch,0dch,0edh,0edh,0c3h	; aa0c  ..!..!......
	defb 01dh,010h,001h,03dh,010h,011h,011h,011h,0cdh,0deh,0ddh,0c3h	; aa18  ...=........
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; aa24  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_06: Dibujo rectangular 0x06: 24 x 32 puntos
;   0xaa30..0xabb0  (384 bytes)
DATA_cuadro_06:
	defb 012h,013h,012h,032h,011h,012h,0dch,0ech,032h,011h,011h,003h	; aa30  ...2....2...
	defb 001h,012h,022h,021h,021h,03dh,0ceh,0cch,0d1h,012h,011h,003h	; aa3c  .."!!=......
	defb 011h,022h,013h,032h,03ch,0d3h,032h,03dh,031h,011h,011h,003h	; aa48  .".2<.2=1...
	defb 021h,022h,0d3h,03dh,0c3h,0d3h,022h,021h,012h,011h,000h,003h	; aa54  !".=.."!....
	defb 012h,0d3h,0cdh,02dh,0cdh,023h,023h,0d1h,021h,021h,000h,003h	; aa60  ...-.##.!!..
	defb 02dh,0cch,0d2h,03dh,03ch,033h,033h,0d2h,0d2h,011h,001h,003h	; aa6c  -..=<33.....
	defb 0deh,0ddh,022h,03dh,03dh,021h,022h,033h,0d2h,011h,000h,003h	; aa78  .."==!"3....
	defb 0cdh,0d2h,03dh,0d3h,022h,012h,022h,02dh,0d3h,022h,010h,003h	; aa84  ..=."."-."..
	defb 0d3h,021h,033h,031h,022h,012h,032h,023h,023h,012h,010h,003h	; aa90  .!31".2##...
	defb 0d2h,021h,022h,0edh,012h,028h,0c8h,022h,023h,022h,010h,003h	; aa9c  .!"..(."#"..
	defb 022h,012h,013h,0d2h,012h,08eh,0eeh,0c3h,022h,021h,010h,003h	; aaa8  "......."!..
	defb 021h,011h,02ch,0e2h,013h,0ceh,0eeh,0edh,032h,021h,010h,003h	; aab4  !.,.....2!..
	defb 032h,011h,02eh,0e3h,012h,0eeh,0eeh,0eeh,0d3h,083h,010h,003h	; aac0  2...........
	defb 021h,011h,02eh,0edh,038h,0eeh,0eeh,0eeh,0e8h,082h,010h,003h	; aacc  !...8.......
	defb 012h,011h,02eh,0ech,08eh,0ech,0ddh,0eeh,0cdh,082h,010h,003h	; aad8  ............
	defb 012h,011h,02eh,0ceh,0eeh,0eeh,0c3h,0dch,0c8h,088h,020h,003h	; aae4  .......... .
	defb 032h,011h,02ch,0eeh,0eeh,0ceh,032h,01ch,0d8h,088h,010h,003h	; aaf0  2.,...2.....
	defb 013h,021h,023h,0eeh,0eeh,0ech,0c3h,08ch,0d8h,088h,010h,003h	; aafc  .!#.........
	defb 012h,032h,02ch,0ceh,0eeh,0eeh,0ech,0ech,032h,082h,000h,003h	; ab08  .2,.....2...
	defb 032h,022h,03ch,0deh,0eeh,0eeh,0eeh,0e8h,02dh,021h,000h,003h	; ab14  2"<.....-!..
	defb 032h,02dh,03dh,0deh,0eeh,0eeh,0eeh,0ech,0d8h,030h,000h,003h	; ab20  2-=......0..
	defb 0d3h,023h,0d2h,03ch,0eeh,0ech,0eeh,0ech,0d8h,020h,000h,003h	; ab2c  .#.<..... ..
	defb 02dh,022h,0d2h,02dh,0eeh,0ceh,0edh,0edh,082h,000h,000h,003h	; ab38  -".-........
	defb 023h,011h,032h,03ch,0eeh,0eeh,0e8h,088h,082h,000h,000h,003h	; ab44  #.2<........
	defb 0e2h,021h,022h,028h,0ceh,0eeh,0deh,0d8h,020h,000h,000h,003h	; ab50  .!"(.... ...
	defb 021h,022h,032h,028h,08eh,0eeh,0ech,082h,010h,000h,000h,003h	; ab5c  !"2(........
	defb 021h,022h,012h,028h,08dh,0eeh,0dch,08dh,010h,000h,000h,003h	; ab68  !".(........
	defb 03dh,022h,013h,0d8h,088h,0deh,0e8h,0d2h,011h,000h,000h,003h	; ab74  ="..........
	defb 0d2h,022h,01dh,0d8h,082h,0deh,0c8h,0dch,011h,000h,000h,003h	; ab80  ."..........
	defb 031h,022h,012h,02dh,082h,028h,083h,0ddh,0c1h,011h,000h,003h	; ab8c  1".-.(......
	defb 02ch,032h,022h,023h,032h,023h,032h,0ddh,0ddh,011h,010h,003h	; ab98  ,2"#2#2.....
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; aba4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_07: Dibujo rectangular 0x07: 24 x 32 puntos
;   0xabb0..0xad30  (384 bytes)
DATA_cuadro_07:
	defb 0eeh,0eeh,0edh,088h,0edh,083h,038h,032h,08eh,0eeh,0eeh,0e3h	; abb0  ......82....
	defb 0eeh,0eeh,0d8h,038h,0d2h,08eh,083h,021h,08eh,0eeh,0eeh,0e3h	; abbc  ...8...!....
	defb 0eeh,0eeh,088h,038h,0d3h,0d8h,023h,012h,01dh,0eeh,0eeh,0e3h	; abc8  ...8..#.....
	defb 0eeh,0eeh,0d8h,0e3h,028h,083h,083h,012h,018h,0deh,0eeh,0e3h	; abd4  ....(.......
	defb 0eeh,0eeh,088h,08dh,0eeh,0eeh,08dh,031h,023h,0deh,0eeh,0e3h	; abe0  .......1#...
	defb 0eeh,0edh,086h,086h,088h,088h,0e8h,0d2h,013h,0deh,0eeh,0e3h	; abec  ............
	defb 0eeh,0e8h,0dch,06eh,06dh,0e6h,0eeh,033h,028h,0eeh,0eeh,0e3h	; abf8  ...nm..3(...
	defb 0eeh,0e3h,06ch,08ch,0deh,0edh,083h,083h,018h,0deh,0eeh,0e3h	; ac04  ..l.........
	defb 0eeh,0e8h,0d8h,0ceh,0eeh,0eeh,0e8h,018h,01dh,0deh,0eeh,0e3h	; ac10  ............
	defb 0eeh,0e8h,0d3h,0dch,0cch,0cch,088h,031h,028h,0deh,0eeh,0e3h	; ac1c  .......1(...
	defb 0eeh,0e8h,0d3h,031h,033h,021h,03dh,033h,012h,08eh,0eeh,0e3h	; ac28  ...13!=3....
	defb 0eeh,0e2h,08dh,032h,08dh,083h,088h,0d3h,013h,018h,0eeh,0e3h	; ac34  ...2........
	defb 0eeh,0e2h,08ch,0edh,08eh,0eeh,0eeh,0d1h,081h,018h,0eeh,0e3h	; ac40  ............
	defb 0eeh,0d3h,0dch,0cdh,08eh,0ech,0eeh,0d1h,011h,01dh,0eeh,0e3h	; ac4c  ............
	defb 0eeh,0d2h,038h,0cdh,03ch,0deh,0edh,083h,013h,038h,0eeh,0e3h	; ac58  ..8.<....8..
	defb 0e8h,033h,018h,0c8h,01ch,0deh,0e8h,012h,031h,013h,0eeh,0e3h	; ac64  .3......1...
	defb 0e8h,088h,018h,0cch,013h,0ceh,0edh,013h,031h,00dh,0deh,0e3h	; ac70  ........1...
	defb 0d8h,0d2h,018h,0ech,0eeh,0eeh,0edh,012h,031h,013h,0deh,0e3h	; ac7c  ........1...
	defb 0d3h,0d1h,013h,0ech,088h,0eeh,08dh,012h,031h,011h,03eh,0e3h	; ac88  ........1.>.
	defb 0deh,081h,011h,0edh,0eeh,0deh,08dh,011h,032h,001h,03dh,0e3h	; ac94  ........2.=.
	defb 01dh,081h,021h,0deh,033h,0deh,0d8h,011h,011h,001h,03dh,0e3h	; aca0  ..!.3.....=.
	defb 02eh,081h,081h,02dh,0ddh,0deh,0d8h,011h,001h,000h,03dh,0e3h	; acac  ...-......=.
	defb 031h,083h,011h,08dh,0deh,0edh,081h,031h,011h,001h,013h,013h	; acb8  1......1....
	defb 011h,01eh,011h,018h,0ddh,0ddh,011h,032h,012h,013h,013h,033h	; acc4  .......2...3
	defb 013h,012h,013h,010h,000h,000h,033h,0d3h,011h,001h,000h,003h	; acd0  ......3.....
	defb 038h,01dh,023h,010h,011h,013h,03dh,0cdh,010h,000h,033h,003h	; acdc  8.#...=...3.
	defb 011h,031h,013h,013h,083h,033h,0ceh,0c8h,033h,031h,030h,003h	; ace8  .1...3..310.
	defb 023h,080h,010h,018h,08dh,0ceh,0eeh,0d8h,033h,031h,030h,003h	; acf4  #.......310.
	defb 011h,010h,010h,0dch,08dh,0ceh,0deh,083h,033h,0d3h,011h,003h	; ad00  ........3...
	defb 013h,011h,031h,0ddh,088h,0dch,08ch,083h,038h,031h,031h,003h	; ad0c  ..1.....811.
	defb 083h,002h,031h,08dh,082h,08dh,088h,033h,0d3h,083h,033h,033h	; ad18  ..1....3..33
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; ad24  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_08: Dibujo rectangular 0x08: 24 x 32 puntos
;   0xad30..0xaeb0  (384 bytes)
DATA_cuadro_08:
	defb 011h,01dh,021h,016h,068h,0eeh,03ch,0eeh,0eeh,032h,0c2h,013h	; ad30  ..!.h.<..2..
	defb 012h,01dh,0c1h,016h,088h,0eeh,082h,0eeh,0cdh,021h,0ceh,013h	; ad3c  .........!..
	defb 010h,013h,0c8h,086h,086h,0eeh,0c2h,0e8h,0e3h,031h,0c2h,013h	; ad48  .........1..
	defb 010h,002h,0c3h,016h,088h,0eeh,0e8h,0ech,022h,011h,031h,003h	; ad54  ........".1.
	defb 0e2h,012h,031h,068h,06ch,06eh,0eeh,0e2h,032h,012h,011h,013h	; ad60  ..1hln..2...
	defb 0c1h,010h,081h,068h,068h,0eeh,0eeh,0e8h,082h,08ch,088h,013h	; ad6c  ...hh.......
	defb 0cch,081h,012h,028h,088h,0eeh,0eeh,0e3h,022h,08ch,0c8h,013h	; ad78  ...(...."...
	defb 0eeh,0ceh,0c1h,086h,088h,0eeh,0eeh,0e3h,08ch,082h,08ch,083h	; ad84  ............
	defb 0ech,0eeh,0c1h,068h,063h,088h,088h,028h,028h,038h,028h,023h	; ad90  ...hc..((8(#
	defb 0ceh,0eeh,0e2h,018h,08eh,0ceh,0ech,0cch,038h,028h,013h,023h	; ad9c  ........8(.#
	defb 0eeh,0ech,0c3h,082h,0cch,0e3h,028h,0cch,0c2h,088h,023h,023h	; ada8  ......(...##
	defb 0ceh,0cch,0c2h,018h,0cch,031h,028h,0cch,088h,08ch,038h,023h	; adb4  .....1(...8#
	defb 0ech,0c8h,0c1h,011h,033h,012h,022h,08ch,088h,08ch,081h,023h	; adc0  ....3."....#
	defb 0ech,0c8h,021h,021h,028h,088h,028h,0ceh,0ech,0c8h,081h,023h	; adcc  ..!!(.(....#
	defb 0ech,0c3h,021h,023h,08eh,083h,08ch,0eeh,0ceh,083h,032h,083h	; add8  ..!#......2.
	defb 0ech,0c8h,021h,023h,0cch,0ech,0cch,0cch,0ech,083h,023h,023h	; ade4  ..!#......##
	defb 0ech,0e2h,012h,018h,0dch,0ceh,0cch,0eeh,0ech,082h,038h,023h	; adf0  ..........8#
	defb 0ech,082h,032h,013h,0cch,0c8h,03ch,0dch,0cch,032h,038h,033h	; adfc  ..2...<..283
	defb 0c8h,081h,021h,021h,0c2h,012h,0c2h,08dh,0cch,082h,088h,023h	; ae08  ..!!.......#
	defb 088h,028h,012h,011h,013h,02ch,0d8h,088h,0c8h,0c1h,088h,023h	; ae14  .(...,.....#
	defb 0e8h,018h,031h,021h,082h,038h,0cch,08ch,0c8h,031h,083h,023h	; ae20  ..1!.8...1.#
	defb 0cch,013h,012h,028h,021h,012h,08ch,0dch,083h,081h,023h,023h	; ae2c  ...(!.....##
	defb 0cch,028h,032h,018h,021h,011h,028h,0c8h,0c3h,028h,081h,023h	; ae38  .(2.!.(..(.#
	defb 08ch,028h,022h,022h,023h,083h,012h,03ch,082h,038h,010h,013h	; ae44  .(""#..<.8..
	defb 088h,033h,022h,022h,012h,008h,032h,013h,082h,023h,021h,013h	; ae50  .3""..2..#!.
	defb 083h,03ch,028h,081h,022h,038h,028h,018h,088h,082h,031h,023h	; ae5c  .<(."8(...1#
	defb 0c3h,032h,013h,021h,011h,028h,082h,08ch,0c8h,082h,082h,013h	; ae68  .2.!.(......
	defb 083h,081h,032h,021h,011h,018h,038h,023h,088h,088h,021h,013h	; ae74  ..2!..8#..!.
	defb 081h,011h,031h,011h,011h,038h,0c8h,022h,083h,038h,021h,003h	; ae80  ..1..8.".8!.
	defb 081h,011h,081h,012h,032h,082h,028h,018h,038h,082h,011h,023h	; ae8c  ....2.(.8..#
	defb 011h,033h,013h,012h,028h,031h,013h,0c3h,088h,021h,010h,033h	; ae98  .3..(1...!.3
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; aea4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_09: Dibujo rectangular 0x09: 24 x 32 puntos
;   0xaeb0..0xb030  (384 bytes)
DATA_cuadro_09:
	defb 032h,036h,036h,06eh,06eh,0eeh,06eh,0eeh,0eeh,023h,020h,003h	; aeb0  266nn.n..# .
	defb 023h,032h,036h,066h,06eh,06eh,0e6h,0eeh,036h,063h,020h,003h	; aebc  #26fnn..6c .
	defb 023h,033h,066h,0e6h,036h,0e6h,0eeh,0eeh,033h,063h,010h,003h	; aec8  #3f.6...3c..
	defb 032h,036h,03eh,06eh,063h,0e6h,063h,0e6h,062h,062h,030h,003h	; aed4  26>nc.c.bb0.
	defb 032h,026h,0eeh,06eh,066h,026h,032h,03eh,063h,022h,020h,003h	; aee0  2&.nf&2>c" .
	defb 012h,036h,0eeh,06eh,033h,026h,063h,023h,06eh,062h,030h,003h	; aeec  .6.n3&c#nb0.
	defb 012h,02eh,06eh,06eh,032h,022h,026h,0e2h,06eh,0eeh,063h,033h	; aef8  ..nn2"&.n.c3
	defb 032h,03eh,03eh,0e6h,033h,0e6h,062h,023h,06eh,0e6h,0e3h,033h	; af04  2>>.3.b#n..3
	defb 023h,023h,036h,036h,0eeh,0eeh,023h,032h,066h,0e6h,0e6h,033h	; af10  ##66..#2f..3
	defb 032h,033h,033h,063h,0eeh,0e3h,021h,032h,036h,063h,063h,063h	; af1c  233c..!26ccc
	defb 012h,022h,033h,036h,0eeh,0e2h,032h,033h,026h,036h,033h,063h	; af28  ."36..23&63c
	defb 012h,033h,022h,032h,023h,0eeh,066h,066h,023h,033h,023h,0e3h	; af34  .3"2#.ff#3#.
	defb 032h,032h,032h,012h,032h,0eeh,0eeh,0e6h,022h,023h,023h,023h	; af40  222.2..."###
	defb 032h,032h,032h,016h,0eeh,0eeh,0eeh,0eeh,062h,036h,032h,033h	; af4c  222.....b623
	defb 032h,033h,023h,06eh,0eeh,06eh,0eeh,0eeh,062h,036h,033h,023h	; af58  23#n.n..b63#
	defb 032h,022h,013h,0eeh,0eeh,06eh,0eeh,0e6h,022h,033h,033h,033h	; af64  2"...n.."333
	defb 032h,022h,032h,06eh,0eeh,06eh,06eh,0eeh,031h,02eh,023h,023h	; af70  2"2n.nn.1.##
	defb 023h,022h,031h,026h,0eeh,033h,0eeh,0eeh,032h,023h,033h,033h	; af7c  #"1&.3..2#33
	defb 022h,022h,033h,013h,063h,06eh,0eeh,0eeh,022h,032h,036h,023h	; af88  ""3.cn.."26#
	defb 032h,032h,033h,013h,06eh,062h,026h,0e6h,021h,023h,06eh,063h	; af94  223.nb&.!#nc
	defb 032h,033h,023h,031h,036h,022h,062h,0e3h,021h,032h,036h,023h	; afa0  23#16"b.!26#
	defb 032h,033h,023h,021h,023h,063h,036h,0e3h,021h,026h,03eh,063h	; afac  23#!#c6.!&>c
	defb 063h,032h,032h,023h,023h,06eh,0eeh,0e3h,021h,012h,022h,063h	; afb8  c22##n..!."c
	defb 033h,032h,036h,033h,012h,036h,0eeh,033h,021h,021h,023h,063h	; afc4  3263.6.3!!#c
	defb 033h,033h,023h,032h,011h,022h,032h,02eh,032h,022h,033h,033h	; afd0  33#2."2.2"33
	defb 032h,033h,032h,033h,011h,023h,026h,066h,033h,032h,033h,033h	; afdc  2323.#&f3233
	defb 023h,033h,033h,023h,013h,063h,023h,0eeh,032h,023h,036h,013h	; afe8  #33#.c#.2#6.
	defb 036h,031h,026h,036h,032h,032h,063h,0e3h,033h,023h,06eh,063h	; aff4  61&622c.3#nc
	defb 06eh,063h,033h,023h,033h,022h,063h,033h,06eh,0eeh,0eeh,063h	; b000  nc3#3"c3n..c
	defb 026h,0e6h,033h,032h,0eeh,0e3h,062h,036h,0eeh,0eeh,0eeh,033h	; b00c  &.32..b6...3
	defb 06eh,0eeh,036h,023h,0eeh,0e3h,033h,063h,0eeh,0eeh,0e3h,023h	; b018  n.6#..3c...#
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b024  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_0A: Dibujo rectangular 0x0A: 24 x 32 puntos
;   0xb030..0xb1b0  (384 bytes)
DATA_cuadro_0A:
	defb 0e3h,022h,031h,011h,032h,032h,010h,011h,023h,063h,0eeh,033h	; b030  ."1.22..#c.3
	defb 0eeh,022h,022h,011h,023h,021h,000h,001h,023h,021h,0eeh,063h	; b03c  ."".#!..#!.c
	defb 0eeh,032h,012h,021h,023h,021h,010h,001h,022h,036h,0eeh,033h	; b048  .2.!#!.."6.3
	defb 06eh,0e1h,021h,011h,033h,011h,020h,001h,011h,013h,0eeh,063h	; b054  n.!.3. ....c
	defb 03eh,062h,011h,011h,023h,031h,001h,003h,033h,0e3h,06eh,063h	; b060  >b..#1..3.nc
	defb 036h,062h,011h,021h,032h,022h,036h,033h,033h,023h,06eh,063h	; b06c  6b.!2"633#nc
	defb 033h,022h,012h,011h,011h,022h,033h,023h,06eh,0e3h,06eh,063h	; b078  3"..."3#n.nc
	defb 033h,022h,010h,010h,012h,031h,012h,023h,03eh,033h,0e3h,063h	; b084  3"...1.#>3.c
	defb 0e6h,031h,001h,033h,036h,066h,032h,016h,02eh,063h,0e6h,063h	; b090  .1.36f2..c.c
	defb 06eh,022h,011h,036h,033h,032h,011h,012h,013h,033h,03eh,063h	; b09c  n".632...3>c
	defb 063h,011h,021h,001h,021h,000h,001h,003h,033h,023h,06eh,063h	; b0a8  c.!.!...3#nc
	defb 0eeh,021h,002h,032h,033h,023h,033h,021h,022h,023h,063h,063h	; b0b4  .!.23#3!"#cc
	defb 032h,011h,023h,063h,0eeh,063h,06eh,061h,011h,032h,063h,063h	; b0c0  2.#c.cna.2cc
	defb 062h,012h,033h,032h,0eeh,063h,03eh,0e1h,021h,012h,033h,063h	; b0cc  b.32.c>.!.3c
	defb 0e2h,011h,036h,032h,0eeh,0e6h,0eeh,061h,022h,022h,026h,063h	; b0d8  ..62...a""&c
	defb 0e3h,021h,012h,023h,0e6h,06eh,0e6h,032h,001h,021h,033h,063h	; b0e4  .!.#.n.2.!3c
	defb 03eh,031h,012h,032h,0e6h,0e6h,0e3h,063h,011h,021h,011h,023h	; b0f0  >1.2...c.!.#
	defb 066h,021h,013h,021h,0e3h,026h,0e6h,0e3h,000h,021h,012h,033h	; b0fc  f!.!.&...!.3
	defb 031h,010h,003h,030h,011h,012h,03eh,063h,020h,032h,011h,023h	; b108  1..0..>c 2.#
	defb 032h,010h,002h,010h,000h,021h,06eh,063h,020h,033h,032h,033h	; b114  2....!nc 323
	defb 022h,010h,000h,000h,000h,000h,036h,063h,000h,032h,032h,023h	; b120  ".....6c.22#
	defb 033h,010h,000h,000h,036h,032h,016h,063h,000h,012h,032h,013h	; b12c  3...62.c..2.
	defb 066h,012h,000h,001h,023h,032h,013h,062h,001h,012h,022h,013h	; b138  f...#2.b..".
	defb 063h,021h,000h,001h,036h,032h,012h,021h,010h,033h,012h,013h	; b144  c!..62.!.3..
	defb 062h,033h,000h,023h,06eh,0e3h,012h,012h,010h,022h,011h,013h	; b150  b3.#n...."..
	defb 036h,032h,000h,013h,066h,0e3h,021h,012h,010h,022h,011h,023h	; b15c  62..f.!..".#
	defb 063h,021h,000h,012h,023h,032h,010h,012h,010h,001h,011h,023h	; b168  c!..#2.....#
	defb 063h,010h,000h,000h,011h,011h,031h,022h,011h,012h,012h,023h	; b174  c.....1"...#
	defb 066h,020h,000h,000h,000h,001h,033h,012h,011h,032h,023h,0e3h	; b180  f ....3..2#.
	defb 0e3h,010h,000h,000h,000h,013h,033h,023h,011h,013h,023h,063h	; b18c  ......3#..#c
	defb 021h,000h,000h,021h,031h,013h,021h,023h,021h,001h,022h,033h	; b198  !..!1.!#!."3
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b1a4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_0B: Dibujo rectangular 0x0B: 24 x 32 puntos
;   0xb1b0..0xb330  (384 bytes)
DATA_cuadro_0B:
	defb 0eeh,033h,06eh,032h,023h,023h,03eh,033h,033h,063h,063h,033h	; b1b0  .3n2##>33cc3
	defb 0eeh,032h,063h,032h,033h,023h,06eh,033h,033h,033h,023h,063h	; b1bc  .2c23#n333#c
	defb 0eeh,032h,062h,022h,033h,063h,06eh,0e3h,032h,032h,033h,063h	; b1c8  .2b"3cn.223c
	defb 0eeh,032h,032h,032h,033h,063h,06eh,0e3h,022h,063h,033h,0e3h	; b1d4  .2223cn."c3.
	defb 0eeh,033h,033h,032h,033h,063h,06eh,0e3h,023h,023h,063h,0e3h	; b1e0  .3323cn.##c.
	defb 0eeh,032h,033h,032h,033h,062h,036h,0e3h,023h,023h,066h,0e3h	; b1ec  .2323b6.##f.
	defb 0e3h,032h,023h,032h,032h,032h,032h,063h,023h,032h,023h,0e3h	; b1f8  .2#2222c#2#.
	defb 0eeh,032h,032h,023h,036h,036h,06eh,033h,022h,032h,033h,063h	; b204  .22#66n3"23c
	defb 0eeh,033h,032h,026h,033h,066h,06eh,0e3h,023h,033h,033h,0e3h	; b210  .32&3fn.#33.
	defb 0eeh,063h,032h,026h,033h,06eh,06eh,0e6h,023h,033h,033h,0e3h	; b21c  .c2&3nn.#33.
	defb 0eeh,063h,032h,023h,022h,023h,033h,026h,032h,036h,03eh,0e3h	; b228  .c2#"#3&26>.
	defb 066h,063h,011h,012h,023h,063h,023h,032h,033h,033h,036h,0e3h	; b234  fc..#c#2336.
	defb 066h,033h,012h,020h,003h,032h,021h,022h,012h,033h,036h,0e3h	; b240  f3. .2!".36.
	defb 036h,031h,003h,022h,032h,032h,023h,023h,021h,036h,066h,063h	; b24c  61."22##!6fc
	defb 063h,021h,003h,066h,033h,063h,036h,066h,031h,012h,036h,063h	; b258  c!.f3c6f1.6c
	defb 033h,020h,012h,063h,033h,066h,036h,06eh,031h,013h,023h,063h	; b264  3 .c3f6n1.#c
	defb 033h,020h,012h,033h,036h,036h,036h,0e6h,030h,002h,023h,063h	; b270  3 .3666.0.#c
	defb 032h,002h,002h,033h,033h,0e3h,063h,033h,020h,000h,022h,033h	; b27c  2..33.c3 ."3
	defb 020h,000h,003h,023h,022h,063h,063h,066h,020h,000h,013h,063h	; b288   ..#"ccf ..c
	defb 000h,002h,003h,023h,032h,036h,0e6h,036h,010h,000h,003h,063h	; b294  ...#26.6...c
	defb 000h,001h,002h,023h,066h,0eeh,0e6h,036h,010h,000h,003h,063h	; b2a0  ...#f..6...c
	defb 000h,001h,002h,033h,033h,033h,063h,066h,010h,002h,003h,063h	; b2ac  ...333cf...c
	defb 000h,000h,000h,023h,023h,033h,036h,036h,010h,006h,003h,063h	; b2b8  ...##366...c
	defb 000h,000h,000h,022h,022h,023h,063h,062h,000h,003h,001h,033h	; b2c4  ...""#cb...3
	defb 000h,000h,001h,023h,02eh,06eh,036h,032h,000h,000h,003h,033h	; b2d0  ...#.n62...3
	defb 000h,000h,002h,012h,033h,06eh,033h,022h,000h,000h,012h,063h	; b2dc  ....3n3"...c
	defb 000h,000h,002h,012h,032h,033h,032h,032h,010h,002h,023h,063h	; b2e8  ....2322..#c
	defb 000h,022h,002h,011h,011h,022h,023h,033h,020h,012h,033h,063h	; b2f4  ."..."#3 .3c
	defb 021h,022h,012h,021h,011h,023h,036h,063h,011h,012h,063h,063h	; b300  !".!.#6c..cc
	defb 022h,022h,011h,021h,022h,033h,06eh,032h,032h,022h,033h,063h	; b30c  "".!"3n22"3c
	defb 022h,022h,012h,032h,023h,063h,06eh,033h,033h,023h,033h,033h	; b318  "".2#cn33#33
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b324  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_0C: Dibujo rectangular 0x0C: 24 x 32 puntos
;   0xb330..0xb4b0  (384 bytes)
DATA_cuadro_0C:
	defb 022h,022h,022h,032h,022h,022h,022h,022h,032h,010h,000h,003h	; b330  """2""""2...
	defb 032h,032h,012h,022h,022h,022h,022h,012h,032h,020h,000h,003h	; b33c  22."""".2 ..
	defb 023h,022h,012h,021h,022h,022h,021h,012h,022h,021h,000h,003h	; b348  #".!""!."!..
	defb 023h,022h,021h,023h,021h,022h,020h,003h,022h,022h,000h,003h	; b354  #"!#!" .""..
	defb 032h,011h,010h,011h,023h,021h,011h,002h,032h,011h,000h,003h	; b360  2...#!..2...
	defb 032h,012h,010h,002h,022h,011h,001h,011h,022h,011h,000h,003h	; b36c  2..."..."...
	defb 021h,012h,010h,012h,022h,022h,021h,022h,011h,011h,010h,003h	; b378  !...""!"....
	defb 011h,011h,010h,011h,022h,011h,012h,011h,001h,012h,010h,003h	; b384  ....".......
	defb 011h,011h,011h,011h,011h,022h,021h,011h,011h,012h,010h,003h	; b390  ....."!.....
	defb 011h,011h,001h,012h,033h,011h,012h,032h,010h,012h,032h,003h	; b39c  ....3..2..2.
	defb 011h,010h,011h,022h,021h,023h,021h,021h,011h,012h,033h,023h	; b3a8  ..."!#!!..3#
	defb 011h,010h,012h,012h,022h,026h,032h,022h,011h,012h,023h,023h	; b3b4  ...."&2"..##
	defb 011h,011h,001h,023h,032h,03eh,063h,033h,021h,011h,023h,013h	; b3c0  ...#2>c3!.#.
	defb 011h,011h,001h,012h,032h,03eh,066h,032h,011h,011h,023h,023h	; b3cc  ....2>f2..##
	defb 011h,013h,011h,012h,03eh,03eh,066h,032h,011h,011h,023h,023h	; b3d8  ....>>f2..##
	defb 011h,012h,011h,012h,033h,022h,033h,031h,011h,011h,012h,023h	; b3e4  ....3"31...#
	defb 001h,011h,031h,012h,033h,033h,036h,031h,021h,011h,011h,023h	; b3f0  ..1.3361!..#
	defb 001h,021h,021h,022h,033h,066h,0e6h,032h,012h,010h,011h,023h	; b3fc  .!!"3f.2...#
	defb 021h,021h,031h,021h,023h,033h,033h,031h,021h,011h,011h,013h	; b408  !!1!#331!...
	defb 012h,032h,012h,021h,022h,033h,033h,031h,021h,011h,012h,013h	; b414  .2.!"331!...
	defb 011h,032h,021h,012h,012h,033h,033h,031h,031h,011h,011h,013h	; b420  .2!..3311...
	defb 021h,021h,021h,011h,023h,06eh,0e6h,031h,021h,021h,001h,013h	; b42c  !!!.#n.1!!..
	defb 011h,011h,012h,011h,012h,033h,032h,011h,011h,031h,001h,023h	; b438  .....32..1.#
	defb 000h,012h,011h,011h,011h,022h,021h,011h,021h,020h,011h,023h	; b444  ....."!.! .#
	defb 001h,010h,001h,011h,011h,011h,011h,011h,010h,001h,011h,023h	; b450  ...........#
	defb 001h,011h,011h,011h,012h,022h,021h,010h,001h,011h,011h,013h	; b45c  ....."!.....
	defb 001h,011h,011h,012h,022h,022h,021h,010h,000h,012h,011h,013h	; b468  ....""!.....
	defb 001h,011h,000h,011h,022h,022h,021h,011h,011h,011h,011h,013h	; b474  ....""!.....
	defb 000h,001h,011h,022h,012h,022h,021h,011h,023h,011h,011h,013h	; b480  ..."."!.#...
	defb 001h,001h,011h,012h,031h,012h,020h,010h,023h,012h,011h,013h	; b48c  ....1. .#...
	defb 011h,011h,011h,012h,032h,022h,011h,011h,031h,011h,031h,013h	; b498  ....2"..1.1.
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b4a4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_0D: Dibujo rectangular 0x0D: 24 x 32 puntos
;   0xb4b0..0xb630  (384 bytes)
DATA_cuadro_0D:
	defb 021h,022h,033h,032h,033h,06eh,063h,06eh,063h,032h,033h,033h	; b4b0  !"323ncnc233
	defb 012h,023h,032h,023h,033h,06eh,062h,06eh,063h,033h,033h,033h	; b4bc  .#2#3nbnc333
	defb 021h,032h,032h,032h,033h,0eeh,0e3h,026h,0e6h,033h,033h,033h	; b4c8  !2223..&.333
	defb 022h,022h,022h,022h,023h,032h,0e2h,03eh,0e3h,036h,033h,063h	; b4d4  """"#2.>.63c
	defb 032h,022h,032h,032h,032h,033h,062h,016h,0e6h,03eh,063h,033h	; b4e0  2"2223b..>c3
	defb 021h,023h,021h,022h,033h,06eh,0e6h,03eh,0e6h,06eh,066h,033h	; b4ec  !#!"3n.>.nf3
	defb 021h,022h,022h,012h,033h,0eeh,0eeh,066h,0e6h,033h,063h,033h	; b4f8  !"".3..f.3c3
	defb 021h,012h,022h,012h,022h,033h,0e3h,063h,023h,033h,033h,033h	; b504  !."."3.c#333
	defb 022h,012h,013h,023h,023h,022h,026h,03eh,0e6h,033h,033h,063h	; b510  "..##"&>.33c
	defb 022h,013h,023h,032h,026h,0e6h,032h,036h,036h,033h,033h,033h	; b51c  ".#2&.266333
	defb 062h,022h,032h,026h,032h,0eeh,0eeh,0e3h,0e6h,033h,033h,033h	; b528  b"2&2....333
	defb 032h,033h,021h,063h,012h,016h,0e6h,026h,036h,033h,033h,033h	; b534  23!c...&6333
	defb 021h,031h,023h,06eh,033h,0e3h,0e3h,023h,023h,033h,023h,023h	; b540  !1#n3..##3##
	defb 021h,022h,021h,06eh,0eeh,063h,063h,023h,023h,02eh,033h,023h	; b54c  !"!n.cc##.3#
	defb 062h,022h,012h,036h,0eeh,063h,0eeh,0eeh,032h,03eh,033h,033h	; b558  b".6.c..2>33
	defb 021h,022h,012h,013h,0eeh,063h,0eeh,0e2h,036h,033h,033h,033h	; b564  !"...c..6333
	defb 023h,021h,012h,036h,0eeh,033h,0eeh,0e2h,033h,062h,033h,033h	; b570  #!.6.3..3b33
	defb 023h,022h,012h,026h,0e6h,021h,06eh,032h,036h,033h,033h,033h	; b57c  #".&.!n26333
	defb 023h,022h,022h,032h,03eh,022h,03eh,032h,033h,062h,033h,033h	; b588  #""2>">23b33
	defb 032h,023h,023h,022h,0e3h,023h,0e6h,022h,062h,032h,033h,033h	; b594  2##".#."b233
	defb 033h,023h,022h,032h,033h,0eeh,06eh,031h,0e3h,023h,033h,033h	; b5a0  3#"23.n1.#33
	defb 023h,022h,032h,026h,023h,033h,026h,033h,0e6h,033h,033h,033h	; b5ac  #"2&#3&3.333
	defb 023h,023h,026h,032h,03eh,032h,0e2h,062h,06eh,0e3h,033h,033h	; b5b8  ##&2>2.bn.33
	defb 032h,061h,023h,036h,033h,06eh,033h,036h,03eh,0e3h,033h,033h	; b5c4  2a#63n36>.33
	defb 033h,062h,012h,03eh,033h,02eh,063h,022h,03eh,0e3h,033h,033h	; b5d0  3b.>3.c">.33
	defb 023h,021h,022h,023h,06eh,06eh,0eeh,033h,0eeh,0e6h,033h,033h	; b5dc  #!"#nn.3..33
	defb 023h,011h,021h,023h,06eh,03eh,0eeh,062h,036h,0e6h,033h,033h	; b5e8  #.!#n>.b6.33
	defb 023h,001h,021h,022h,032h,023h,066h,031h,03eh,0e6h,033h,033h	; b5f4  #.!"2#f1>.33
	defb 023h,011h,031h,022h,023h,022h,032h,012h,036h,0eeh,0e3h,033h	; b600  #.1"#"2.6..3
	defb 013h,010h,021h,032h,011h,021h,010h,016h,036h,0e3h,0e3h,063h	; b60c  ..!2.!..6..c
	defb 013h,010h,001h,033h,010h,011h,011h,011h,063h,03eh,033h,063h	; b618  ...3....c>3c
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b624  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_0E: Dibujo rectangular 0x0E: 24 x 32 puntos
;   0xb630..0xb7b0  (384 bytes)
DATA_cuadro_0E:
	defb 012h,013h,012h,032h,011h,012h,036h,0e6h,032h,011h,011h,003h	; b630  ...2..6.2...
	defb 001h,012h,022h,021h,021h,033h,06eh,066h,031h,012h,011h,003h	; b63c  .."!!3nf1...
	defb 011h,022h,013h,032h,036h,033h,032h,033h,031h,011h,011h,003h	; b648  .".263231...
	defb 021h,022h,033h,033h,063h,033h,022h,021h,012h,011h,000h,003h	; b654  !"33c3"!....
	defb 012h,033h,063h,023h,063h,023h,032h,031h,021h,021h,000h,003h	; b660  .3c#c#21!!..
	defb 023h,066h,032h,033h,036h,033h,033h,032h,032h,011h,001h,003h	; b66c  #f2363322...
	defb 03eh,033h,022h,033h,033h,021h,022h,036h,032h,011h,000h,003h	; b678  >3"33!"62...
	defb 063h,032h,033h,032h,022h,012h,022h,023h,033h,022h,010h,003h	; b684  c232"."#3"..
	defb 033h,021h,033h,031h,022h,012h,032h,023h,023h,012h,010h,003h	; b690  3!31".2##...
	defb 032h,021h,022h,0e3h,012h,022h,062h,022h,023h,022h,010h,003h	; b69c  2!".."b"#"..
	defb 022h,012h,013h,032h,011h,02eh,0eeh,063h,022h,021h,010h,003h	; b6a8  "..2...c"!..
	defb 021h,011h,026h,0e2h,013h,06eh,0eeh,0e6h,032h,021h,010h,003h	; b6b4  !.&..n..2!..
	defb 032h,011h,02eh,0e3h,012h,0eeh,0eeh,0eeh,033h,023h,010h,003h	; b6c0  2.......3#..
	defb 021h,011h,02eh,06eh,032h,0eeh,0eeh,0eeh,0e2h,022h,010h,003h	; b6cc  !..n2...."..
	defb 012h,011h,02eh,0e6h,02eh,0e6h,033h,0eeh,063h,022h,010h,003h	; b6d8  ......3.c"..
	defb 012h,011h,02eh,06eh,0eeh,0eeh,063h,036h,062h,022h,020h,003h	; b6e4  ...n..c6b" .
	defb 032h,011h,026h,0eeh,0eeh,06eh,032h,016h,032h,022h,010h,003h	; b6f0  2.&..n2.2"..
	defb 013h,021h,023h,0eeh,0eeh,0e6h,063h,026h,032h,022h,010h,003h	; b6fc  .!#...c&2"..
	defb 012h,032h,026h,06eh,0eeh,0eeh,0e6h,0e6h,032h,022h,000h,003h	; b708  .2&n....2"..
	defb 032h,022h,036h,03eh,0eeh,0eeh,0eeh,0e6h,023h,021h,000h,003h	; b714  2"6>....#!..
	defb 032h,023h,033h,03eh,0eeh,0eeh,0eeh,0e6h,032h,030h,000h,003h	; b720  2#3>....20..
	defb 023h,023h,032h,036h,0eeh,0e6h,0eeh,0e6h,032h,020h,000h,003h	; b72c  ##26....2 ..
	defb 023h,022h,032h,023h,0eeh,06eh,0e3h,0e3h,022h,000h,000h,003h	; b738  #"2#.n.."...
	defb 023h,011h,032h,036h,0eeh,0eeh,0e2h,022h,022h,000h,000h,003h	; b744  #.26...""...
	defb 0e2h,021h,022h,022h,06eh,0eeh,03eh,032h,020h,000h,000h,003h	; b750  .!""n.>2 ...
	defb 021h,022h,032h,022h,02eh,0eeh,0e6h,022h,010h,000h,000h,003h	; b75c  !"2"..."....
	defb 021h,022h,012h,022h,023h,0eeh,036h,023h,010h,000h,000h,003h	; b768  !"."#.6#....
	defb 032h,022h,013h,032h,022h,03eh,0e2h,032h,011h,000h,000h,003h	; b774  2".2">.2....
	defb 032h,022h,013h,032h,022h,03eh,062h,036h,011h,000h,000h,003h	; b780  2".2">b6....
	defb 031h,022h,012h,023h,022h,022h,023h,033h,061h,011h,000h,003h	; b78c  1".#""#3a...
	defb 026h,032h,022h,023h,032h,023h,032h,033h,033h,011h,010h,003h	; b798  &2"#2#233...
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b7a4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_0F: Dibujo rectangular 0x0F: 24 x 32 puntos
;   0xb7b0..0xb930  (384 bytes)
DATA_cuadro_0F:
	defb 0eeh,0eeh,0e3h,022h,0e3h,023h,032h,032h,0eeh,0eeh,0eeh,0e3h	; b7b0  ...".#22....
	defb 0eeh,0eeh,032h,032h,03eh,02eh,023h,021h,02eh,0eeh,0eeh,0e3h	; b7bc  ..22>.#!....
	defb 0eeh,0eeh,022h,032h,03eh,032h,023h,012h,013h,0eeh,0eeh,0e3h	; b7c8  .."2>2#.....
	defb 0eeh,0eeh,032h,0e3h,022h,023h,023h,012h,012h,03eh,0eeh,0e3h	; b7d4  ..2."##..>..
	defb 0eeh,0eeh,022h,023h,0eeh,0eeh,023h,031h,023h,03eh,0eeh,0e3h	; b7e0  .."#..#1#>..
	defb 0eeh,0e3h,026h,026h,022h,022h,0e2h,032h,013h,03eh,0eeh,0e3h	; b7ec  ..&&"".2.>..
	defb 0eeh,0e2h,036h,06eh,063h,0e6h,0eeh,032h,032h,0eeh,0eeh,0e3h	; b7f8  ..6nc..22...
	defb 0eeh,0eeh,036h,026h,03eh,0e3h,023h,023h,012h,03eh,0eeh,0e3h	; b804  ..6&>.##.>..
	defb 0eeh,0e2h,032h,06eh,0eeh,0eeh,0e2h,012h,013h,03eh,0eeh,0e3h	; b810  ..2n.....>..
	defb 0eeh,0eeh,023h,036h,066h,066h,022h,031h,022h,03eh,0eeh,0e3h	; b81c  ..#6ff"1">..
	defb 0eeh,0e2h,033h,031h,033h,021h,013h,033h,012h,02eh,0eeh,0e3h	; b828  ..313!.3....
	defb 0eeh,0e3h,023h,023h,023h,023h,022h,033h,013h,012h,0eeh,0e3h	; b834  ..####"3....
	defb 0eeh,0e2h,026h,0e3h,02eh,0eeh,0eeh,031h,021h,012h,0eeh,0e3h	; b840  ..&....1!...
	defb 0eeh,032h,036h,063h,02eh,0e6h,0eeh,031h,011h,013h,0eeh,0e3h	; b84c  .26c...1....
	defb 0eeh,032h,032h,063h,036h,03eh,0e3h,023h,013h,032h,0eeh,0e3h	; b858  .22c6>.#.2..
	defb 0e2h,033h,012h,062h,016h,03eh,0e2h,012h,031h,013h,0eeh,0e3h	; b864  .3.b.>..1...
	defb 0e2h,022h,012h,066h,013h,06eh,0e3h,013h,031h,003h,03eh,0e3h	; b870  .".f.n..1.>.
	defb 032h,032h,012h,0e6h,0eeh,0eeh,0e3h,012h,031h,013h,03eh,0e3h	; b87c  22......1.>.
	defb 0e3h,031h,013h,0e6h,022h,0eeh,023h,012h,031h,011h,03eh,0e3h	; b888  .1..".#.1.>.
	defb 03eh,021h,011h,0e3h,0eeh,03eh,023h,011h,032h,001h,033h,0e3h	; b894  >!...>#.2.3.
	defb 013h,021h,021h,03eh,033h,03eh,032h,011h,011h,001h,033h,0e3h	; b8a0  .!!>3>2...3.
	defb 02eh,021h,021h,023h,033h,03eh,032h,011h,001h,000h,033h,0e3h	; b8ac  .!!#3>2...3.
	defb 031h,023h,011h,023h,03eh,0e3h,021h,031h,011h,001h,013h,013h	; b8b8  1#.#>.!1....
	defb 011h,01eh,011h,012h,033h,033h,011h,032h,012h,013h,013h,033h	; b8c4  ....33.2...3
	defb 013h,012h,013h,010h,000h,000h,033h,033h,011h,001h,000h,003h	; b8d0  ......33....
	defb 032h,013h,023h,010h,011h,013h,036h,063h,010h,000h,033h,003h	; b8dc  2.#...6c..3.
	defb 011h,031h,013h,013h,023h,033h,06eh,062h,033h,031h,030h,003h	; b8e8  .1..#3nb310.
	defb 023h,020h,010h,012h,023h,06eh,0eeh,032h,033h,031h,030h,003h	; b8f4  # ..#n.2310.
	defb 011h,010h,010h,036h,023h,06eh,03eh,023h,033h,033h,011h,003h	; b900  ...6#n>#33..
	defb 013h,011h,031h,033h,022h,036h,026h,023h,032h,031h,031h,003h	; b90c  ..13"6&#211.
	defb 023h,002h,031h,023h,021h,023h,022h,033h,033h,023h,033h,033h	; b918  #.1#!#"33#33
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; b924  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_10: Dibujo rectangular 0x10: 24 x 32 puntos
;   0xb930..0xbab0  (384 bytes)
DATA_cuadro_10:
	defb 011h,013h,021h,016h,062h,0eeh,036h,0eeh,0eeh,032h,062h,013h	; b930  ..!.b.6..2b.
	defb 012h,013h,061h,016h,022h,0eeh,02eh,0eeh,063h,021h,06eh,013h	; b93c  ..a."...c!n.
	defb 010h,013h,062h,026h,026h,0eeh,062h,0e2h,0e3h,031h,062h,013h	; b948  ..b&&.b..1b.
	defb 010h,002h,063h,016h,022h,0eeh,0e2h,0e6h,022h,011h,031h,003h	; b954  ..c."...".1.
	defb 0e2h,012h,031h,062h,066h,0eeh,0eeh,0e2h,032h,012h,011h,013h	; b960  ..1bf...2...
	defb 061h,010h,021h,062h,062h,0eeh,0eeh,0e2h,022h,026h,022h,013h	; b96c  a.!bb..."&".
	defb 066h,021h,012h,022h,022h,0eeh,0eeh,0e3h,022h,026h,062h,013h	; b978  f!.""..."&b.
	defb 0eeh,06eh,061h,026h,022h,0eeh,0eeh,0e3h,026h,062h,026h,023h	; b984  .na&"...&b&#
	defb 0e6h,0eeh,061h,062h,063h,022h,022h,022h,022h,023h,022h,023h	; b990  ..abc""""#"#
	defb 06eh,0eeh,0e2h,012h,02eh,06eh,0e6h,066h,032h,022h,013h,023h	; b99c  n....n.f2".#
	defb 0eeh,0e6h,063h,022h,066h,0e3h,012h,066h,062h,022h,023h,023h	; b9a8  ..c"f..fb"##
	defb 06eh,066h,062h,012h,066h,031h,022h,066h,022h,026h,031h,023h	; b9b4  nfb.f1"f"&1#
	defb 0e6h,062h,061h,011h,033h,012h,022h,026h,022h,026h,021h,023h	; b9c0  .ba.3."&"&!#
	defb 0e6h,066h,021h,021h,022h,022h,026h,06eh,0e6h,062h,021h,023h	; b9cc  .f!!""&n.b!#
	defb 0e6h,063h,021h,023h,02eh,023h,026h,0eeh,06eh,023h,032h,023h	; b9d8  .c!#.#&.n#2#
	defb 0e6h,062h,011h,023h,066h,0e6h,066h,066h,0e6h,023h,023h,023h	; b9e4  .b.#f.ff.###
	defb 0e6h,0e2h,012h,012h,036h,06eh,066h,0eeh,0e6h,022h,032h,023h	; b9f0  ....6nf.."2#
	defb 0e6h,022h,032h,013h,066h,062h,036h,036h,066h,032h,032h,033h	; b9fc  ."2.fb66f223
	defb 062h,021h,021h,021h,062h,012h,036h,023h,066h,022h,022h,023h	; ba08  b!!!b.6#f""#
	defb 022h,022h,012h,011h,013h,026h,032h,022h,062h,061h,022h,023h	; ba14  ""...&2"ba"#
	defb 0e2h,012h,031h,021h,022h,032h,066h,026h,062h,031h,023h,023h	; ba20  ..1!"2f&b1##
	defb 066h,013h,012h,022h,021h,012h,026h,036h,023h,021h,023h,023h	; ba2c  f.."!.&6#!##
	defb 066h,022h,032h,021h,021h,011h,022h,062h,063h,022h,022h,013h	; ba38  f"2!!."bc"".
	defb 026h,022h,022h,022h,023h,023h,012h,036h,022h,032h,010h,013h	; ba44  &"""##.6"2..
	defb 022h,033h,022h,022h,012h,002h,032h,012h,032h,023h,021h,013h	; ba50  "3""..2.2#!.
	defb 023h,036h,022h,021h,022h,032h,021h,012h,022h,022h,031h,023h	; ba5c  #6"!"2!.""1#
	defb 063h,032h,013h,021h,011h,022h,022h,026h,062h,022h,022h,013h	; ba68  c2.!.""&b"".
	defb 023h,021h,032h,021h,011h,012h,032h,023h,022h,022h,021h,013h	; ba74  #!2!..2#""!.
	defb 021h,011h,031h,011h,011h,032h,026h,022h,023h,023h,021h,003h	; ba80  !.1..2&"##!.
	defb 021h,011h,021h,012h,032h,022h,022h,012h,032h,021h,011h,023h	; ba8c  !.!.2"".2!.#
	defb 011h,033h,013h,012h,022h,031h,013h,063h,022h,021h,010h,033h	; ba98  .3.."1.c"!.3
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; baa4  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_11: Dibujo rectangular 0x11: 24 x 32 puntos
;   0xbab0..0xbc30  (384 bytes)
DATA_cuadro_11:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; bab0  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; babc  ............
	defb 000h,000h,000h,000h,000h,063h,011h,000h,000h,000h,000h,003h	; bac8  .....c......
	defb 000h,000h,000h,000h,033h,022h,022h,011h,000h,000h,000h,003h	; bad4  ....3"".....
	defb 000h,000h,000h,023h,022h,012h,012h,022h,010h,000h,000h,003h	; bae0  ...#".."....
	defb 000h,000h,000h,032h,022h,022h,022h,022h,021h,000h,000h,003h	; baec  ...2""""!...
	defb 000h,000h,000h,012h,021h,022h,021h,022h,011h,000h,000h,003h	; baf8  ....!"!"....
	defb 000h,000h,003h,032h,012h,022h,022h,012h,011h,000h,000h,003h	; bb04  ...2."".....
	defb 000h,000h,063h,022h,022h,022h,022h,022h,022h,010h,000h,003h	; bb10  ..c""""""...
	defb 000h,000h,032h,023h,012h,022h,023h,012h,022h,011h,000h,003h	; bb1c  ..2#."#."...
	defb 000h,000h,032h,012h,022h,022h,022h,022h,012h,011h,000h,003h	; bb28  ..2.""""....
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bb34  ..2""""""...
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bb40  ..2""""""...
	defb 000h,000h,032h,011h,032h,013h,021h,011h,032h,011h,000h,003h	; bb4c  ..2.2.!.2...
	defb 000h,000h,032h,013h,013h,013h,021h,031h,032h,011h,000h,003h	; bb58  ..2...!12...
	defb 000h,000h,032h,013h,013h,013h,021h,031h,032h,011h,000h,003h	; bb64  ..2...!12...
	defb 000h,000h,032h,011h,032h,013h,021h,011h,032h,011h,000h,003h	; bb70  ..2.2.!.2...
	defb 000h,000h,032h,011h,032h,013h,021h,032h,022h,011h,000h,003h	; bb7c  ..2.2.!2"...
	defb 000h,000h,032h,013h,013h,013h,021h,032h,022h,011h,000h,003h	; bb88  ..2...!2"...
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bb94  ..2""""""...
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bba0  ..2""""""...
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bbac  ..2""""""...
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bbb8  ..2""""""...
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bbc4  ..2""""""...
	defb 000h,000h,031h,022h,022h,022h,022h,022h,021h,011h,000h,003h	; bbd0  ..1"""""!...
	defb 000h,000h,032h,012h,022h,022h,022h,022h,012h,011h,000h,003h	; bbdc  ..2.""""....
	defb 000h,000h,032h,022h,022h,022h,022h,022h,022h,011h,000h,003h	; bbe8  ..2""""""...
	defb 000h,000h,062h,022h,021h,022h,022h,022h,022h,011h,000h,003h	; bbf4  ..b"!""""...
	defb 000h,001h,011h,011h,011h,011h,011h,011h,011h,011h,010h,003h	; bc00  ............
	defb 000h,036h,022h,022h,022h,022h,022h,022h,022h,022h,022h,003h	; bc0c  .6""""""""".
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h	; bc18  ............
	defb 033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h,033h	; bc24  333333333333

; ----------------------------------------------------------------------
; DATOS cuadro_12: Dibujo rectangular 0x12: 12 x 14 puntos
;   0xbc30..0xbc84  (84 bytes)
DATA_cuadro_12:
	defb 011h,011h,011h,011h,011h,011h	; bc30
	defb 011h,011h,011h,011h,011h,011h	; bc36
	defb 011h,0eeh,011h,011h,0eeh,011h	; bc3c
	defb 011h,0e6h,061h,011h,0e6h,011h	; bc42
	defb 011h,0e6h,066h,011h,0e6h,011h	; bc48
	defb 011h,0e6h,066h,061h,0e6h,011h	; bc4e
	defb 011h,0e6h,066h,066h,0e6h,011h	; bc54
	defb 011h,0e6h,016h,066h,0e6h,011h	; bc5a
	defb 011h,0e6h,011h,066h,0e6h,011h	; bc60
	defb 011h,0e6h,011h,016h,066h,011h	; bc66
	defb 011h,0e6h,011h,011h,066h,011h	; bc6c
	defb 011h,0e6h,011h,011h,066h,011h	; bc72
	defb 011h,011h,011h,011h,011h,011h	; bc78
	defb 011h,011h,011h,011h,011h,011h	; bc7e

; ----------------------------------------------------------------------
; DATOS cuadro_13: Dibujo rectangular 0x13: 12 x 14 puntos
;   0xbc84..0xbcd8  (84 bytes)
DATA_cuadro_13:
	defb 011h,011h,011h,011h,011h,011h	; bc84
	defb 011h,011h,011h,011h,011h,011h	; bc8a
	defb 011h,0eeh,0eeh,0eeh,0eeh,011h	; bc90
	defb 011h,0e6h,066h,066h,066h,011h	; bc96
	defb 011h,0e6h,011h,011h,011h,011h	; bc9c
	defb 011h,0e6h,011h,011h,011h,011h	; bca2
	defb 011h,0e6h,0eeh,0eeh,0e1h,011h	; bca8
	defb 011h,0e6h,066h,066h,061h,011h	; bcae
	defb 011h,0e6h,011h,011h,011h,011h	; bcb4
	defb 011h,0e6h,011h,011h,011h,011h	; bcba
	defb 011h,0e6h,0eeh,0eeh,0eeh,011h	; bcc0
	defb 011h,0e6h,066h,066h,066h,011h	; bcc6
	defb 011h,011h,011h,011h,011h,011h	; bccc
	defb 011h,011h,011h,011h,011h,011h	; bcd2

; ----------------------------------------------------------------------
; DATOS cuadro_14: Dibujo rectangular 0x14: 12 x 14 puntos
;   0xbcd8..0xbd2c  (84 bytes)
DATA_cuadro_14:
	defb 011h,011h,011h,011h,011h,011h	; bcd8
	defb 011h,011h,011h,011h,011h,011h	; bcde
	defb 011h,011h,0eeh,0eeh,0e1h,011h	; bce4
	defb 011h,01eh,066h,066h,066h,011h	; bcea
	defb 011h,0e6h,061h,016h,066h,011h	; bcf0
	defb 011h,0e6h,061h,011h,011h,011h	; bcf6
	defb 011h,016h,06eh,0eeh,011h,011h	; bcfc
	defb 011h,011h,066h,066h,061h,011h	; bd02
	defb 011h,011h,011h,01eh,066h,011h	; bd08
	defb 011h,0eeh,0e1h,01eh,066h,011h	; bd0e
	defb 011h,0e6h,06eh,0e6h,061h,011h	; bd14
	defb 011h,016h,066h,066h,011h,011h	; bd1a
	defb 011h,011h,011h,011h,011h,011h	; bd20
	defb 011h,011h,011h,011h,011h,011h	; bd26

; ----------------------------------------------------------------------
; DATOS cuadro_15: Dibujo rectangular 0x15: 12 x 14 puntos
;   0xbd2c..0xbd80  (84 bytes)
DATA_cuadro_15:
	defb 011h,011h,011h,011h,011h,011h	; bd2c
	defb 011h,011h,011h,011h,011h,011h	; bd32
	defb 011h,0eeh,011h,011h,0eeh,011h	; bd38
	defb 011h,0e6h,011h,011h,0e6h,011h	; bd3e
	defb 011h,0e6h,011h,011h,0e6h,011h	; bd44
	defb 011h,0e6h,011h,011h,0e6h,011h	; bd4a
	defb 011h,0e6h,01eh,061h,0e6h,011h	; bd50
	defb 011h,0e6h,0e6h,066h,066h,011h	; bd56
	defb 011h,0e6h,066h,066h,066h,011h	; bd5c
	defb 011h,0e6h,061h,016h,066h,011h	; bd62
	defb 011h,0e6h,011h,011h,066h,011h	; bd68
	defb 011h,0e6h,011h,011h,066h,011h	; bd6e
	defb 011h,011h,011h,011h,011h,011h	; bd74
	defb 011h,011h,011h,011h,011h,011h	; bd7a

; ----------------------------------------------------------------------
; DATOS cuadro_16: Dibujo rectangular 0x16: 12 x 14 puntos
;   0xbd80..0xbdd4  (84 bytes)
DATA_cuadro_16:
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; bd80
	defb 0b1h,011h,011h,011h,011h,01bh	; bd86
	defb 0b1h,0eeh,011h,011h,0eeh,01bh	; bd8c
	defb 0b1h,0e6h,061h,011h,0e6h,01bh	; bd92
	defb 0b1h,0e6h,066h,011h,0e6h,01bh	; bd98
	defb 0b1h,0e6h,066h,061h,0e6h,01bh	; bd9e
	defb 0b1h,0e6h,066h,066h,0e6h,01bh	; bda4
	defb 0b1h,0e6h,016h,066h,0e6h,01bh	; bdaa
	defb 0b1h,0e6h,011h,066h,0e6h,01bh	; bdb0
	defb 0b1h,0e6h,011h,016h,066h,01bh	; bdb6
	defb 0b1h,0e6h,011h,011h,066h,01bh	; bdbc
	defb 0b1h,0e6h,011h,011h,066h,01bh	; bdc2
	defb 0b1h,011h,011h,011h,011h,01bh	; bdc8
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; bdce

; ----------------------------------------------------------------------
; DATOS cuadro_17: Dibujo rectangular 0x17: 12 x 14 puntos
;   0xbdd4..0xbe28  (84 bytes)
DATA_cuadro_17:
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; bdd4
	defb 0b1h,011h,011h,011h,011h,01bh	; bdda
	defb 0b1h,0eeh,0eeh,0eeh,0eeh,01bh	; bde0
	defb 0b1h,0e6h,066h,066h,066h,01bh	; bde6
	defb 0b1h,0e6h,011h,011h,011h,01bh	; bdec
	defb 0b1h,0e6h,011h,011h,011h,01bh	; bdf2
	defb 0b1h,0e6h,0eeh,0eeh,0e1h,01bh	; bdf8
	defb 0b1h,0e6h,066h,066h,061h,01bh	; bdfe
	defb 0b1h,0e6h,011h,011h,011h,01bh	; be04
	defb 0b1h,0e6h,011h,011h,011h,01bh	; be0a
	defb 0b1h,0e6h,0eeh,0eeh,0eeh,01bh	; be10
	defb 0b1h,0e6h,066h,066h,066h,01bh	; be16
	defb 0b1h,011h,011h,011h,011h,01bh	; be1c
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; be22

; ----------------------------------------------------------------------
; DATOS cuadro_18: Dibujo rectangular 0x18: 12 x 14 puntos
;   0xbe28..0xbe7c  (84 bytes)
DATA_cuadro_18:
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; be28
	defb 0b1h,011h,011h,011h,011h,01bh	; be2e
	defb 0b1h,011h,0eeh,0eeh,0e1h,01bh	; be34
	defb 0b1h,01eh,066h,066h,066h,01bh	; be3a
	defb 0b1h,0e6h,061h,016h,066h,01bh	; be40
	defb 0b1h,0e6h,061h,011h,011h,01bh	; be46
	defb 0b1h,016h,06eh,0eeh,011h,01bh	; be4c
	defb 0b1h,011h,066h,066h,061h,01bh	; be52
	defb 0b1h,011h,011h,01eh,066h,01bh	; be58
	defb 0b1h,0eeh,0e1h,01eh,066h,01bh	; be5e
	defb 0b1h,0e6h,06eh,0eeh,061h,01bh	; be64
	defb 0b1h,016h,066h,066h,011h,01bh	; be6a
	defb 0b1h,011h,011h,011h,011h,01bh	; be70
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; be76

; ----------------------------------------------------------------------
; DATOS cuadro_19: Dibujo rectangular 0x19: 12 x 14 puntos
;   0xbe7c..0xbed0  (84 bytes)
DATA_cuadro_19:
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; be7c
	defb 0b1h,011h,011h,011h,011h,01bh	; be82
	defb 0b1h,0eeh,011h,011h,0eeh,01bh	; be88
	defb 0b1h,0e6h,011h,011h,0e6h,01bh	; be8e
	defb 0b1h,0e6h,011h,011h,0e6h,01bh	; be94
	defb 0b1h,0e6h,011h,011h,0e6h,01bh	; be9a
	defb 0b1h,0e6h,01eh,061h,0e6h,01bh	; bea0
	defb 0b1h,0e6h,0e6h,066h,066h,01bh	; bea6
	defb 0b1h,0e6h,066h,066h,066h,01bh	; beac
	defb 0b1h,0e6h,061h,016h,066h,01bh	; beb2
	defb 0b1h,0e6h,011h,011h,066h,01bh	; beb8
	defb 0b1h,0e6h,011h,011h,066h,01bh	; bebe
	defb 0b1h,011h,011h,011h,011h,01bh	; bec4
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; beca

; ----------------------------------------------------------------------
; DATOS cuadro_1A: Dibujo rectangular 0x1A: 36 x 8 puntos
;   0xbed0..0xbf60  (144 bytes)
DATA_cuadro_1A:
	defb 02eh,0eeh,012h,01eh,0eeh,021h,0e2h,031h,0e2h,0eeh,0e1h,033h,032h,0e1h,023h,0eeh,0eeh,0e1h	; bed0  .....!.1...32.#...
	defb 0eeh,03eh,0e2h,0eeh,03eh,0e3h,0e2h,012h,0e1h,0e2h,02eh,023h,012h,0e2h,033h,0e3h,0e2h,0e1h	; bee2  .>..>......#..3...
	defb 0e2h,022h,0e2h,0e3h,022h,0e2h,0eeh,03eh,0e3h,0e2h,01eh,011h,03eh,0eeh,023h,032h,0e2h,013h	; bef4  .".."..>....>.#2..
	defb 0e2h,032h,012h,0e0h,022h,0e2h,0eeh,02eh,0e2h,0eeh,0eeh,022h,02eh,02eh,012h,021h,0e3h,021h	; bf06  .2.."......"...!.!
	defb 0e1h,021h,023h,0e2h,023h,0e3h,0eeh,0eeh,0e0h,0e1h,02eh,0e3h,02eh,01eh,023h,020h,0e1h,021h	; bf18  .!#.#.........# .!
	defb 0e2h,013h,0e1h,0e2h,033h,0e3h,0eeh,0eeh,0e1h,0e3h,022h,0e2h,0eeh,0eeh,0e2h,023h,0e2h,033h	; bf2a  ....3....."....#.3
	defb 0eeh,01eh,0e1h,0eeh,02eh,0e3h,0e2h,0e1h,0e3h,0e3h,03eh,0e2h,0e3h,033h,0e2h,032h,0e2h,033h	; bf3c  ..........>..3.2.3
	defb 03eh,0eeh,032h,03eh,0eeh,023h,0e1h,021h,0e1h,0eeh,0eeh,023h,0e1h,023h,0e1h,031h,0e1h,022h	; bf4e  >.2>.#.!...#.#.1."

; ----------------------------------------------------------------------
; DATOS cuadro_1B: Dibujo rectangular 0x1B: 36 x 8 puntos
;   0xbf60..0xbff0  (144 bytes)
DATA_cuadro_1B:
	defb 022h,022h,012h,012h,021h,021h,022h,031h,032h,022h,031h,033h,032h,011h,023h,032h,012h,031h	; bf60  ""..!!"12"132.#2.1
	defb 012h,032h,032h,031h,033h,013h,012h,012h,021h,022h,023h,023h,012h,012h,033h,023h,022h,031h	; bf72  .2213...!"##..3#"1
	defb 012h,022h,022h,023h,022h,022h,012h,031h,033h,012h,013h,011h,031h,031h,023h,032h,012h,013h	; bf84  .""#"".13...11#2..
	defb 012h,032h,012h,020h,022h,012h,022h,022h,032h,022h,012h,022h,022h,022h,012h,021h,013h,021h	; bf96  .2. ".""2".""".!.!
	defb 031h,021h,023h,022h,023h,023h,021h,020h,020h,021h,022h,033h,022h,012h,023h,020h,021h,021h	; bfa8  1!#"##!  !"3".# !!
	defb 012h,013h,011h,012h,033h,033h,021h,022h,021h,023h,022h,002h,013h,023h,022h,023h,032h,033h	; bfba  ....33!"!#"..#"#23
	defb 012h,011h,021h,031h,021h,023h,022h,011h,023h,033h,033h,022h,023h,033h,032h,032h,032h,033h	; bfcc  ..!1!#".#33"#32223
	defb 032h,032h,032h,032h,021h,023h,021h,021h,021h,023h,021h,023h,021h,023h,021h,031h,021h,022h	; bfde  2222!#!!!#!#!#!1!"

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 0xFF
;   0xbff0..0xc000  (16 bytes)
DATA_libre:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff0  ................
