; ==========================================================================
; Heroes of the Lance - Pony Canyon - MSX2 - MegaROM de 512 KB (ASCII 8 KB) con RAM de pila - banco 0x3D
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS texto_35_en_2: Texto 0x35, en ingles (sigue)
;   0x6000..0x600d  (13 bytes)

; ----------------------------------------------------------------------
; ===== BANCO 0x3D: siguen los textos en ingles, y los japoneses =====
; ----------------------------------------------------------------------
DATA_texto_35_en_2:
	defb 065h,063h,074h,020h,047h,06fh,06ch,064h,06dh,06fh,06fh,06eh,000h	; 6000  ect Goldmoon.

; ----------------------------------------------------------------------
; DATOS texto_36_en: Texto 0x36, en ingles
;   0x600d..0x6035  (40 bytes)
DATA_texto_36_en:
	defb 004h,038h,054h,068h,065h,020h,050h,06fh,074h,069h,06fh,06eh,020h,063h,075h,072h	; 600d  .8The Potion cur
	defb 065h,073h,020h,073h,06fh,06dh,065h,00dh,00dh,06fh,066h,020h,079h,06fh,075h,072h	; 601d  es some..of your
	defb 020h,077h,06fh,075h,06eh,064h,073h,000h	; 602d   wounds.

; ----------------------------------------------------------------------
; DATOS texto_37_en: Texto 0x37, en ingles
;   0x6035..0x604d  (24 bytes)
DATA_texto_37_en:
	defb 004h,041h,059h,06fh,075h,020h,066h,065h,065h,06ch,020h,073h,074h,072h,06fh,06eh	; 6035  .AYou feel stron
	defb 067h,065h,072h,020h,06eh,06fh,077h,000h	; 6045  ger now.

; ----------------------------------------------------------------------
; DATOS texto_38_en: Texto 0x38, en ingles
;   0x604d..0x6071  (36 bytes)
DATA_texto_38_en:
	defb 004h,038h,054h,068h,065h,020h,04dh,06fh,06eh,073h,074h,065h,072h,073h,020h,061h	; 604d  .8The Monsters a
	defb 070h,070h,065h,061h,072h,020h,074h,06fh,00dh,00dh,073h,06ch,06fh,077h,020h,064h	; 605d  ppear to..slow d
	defb 06fh,077h,06eh,000h	; 606d

; ----------------------------------------------------------------------
; DATOS texto_39_en: Texto 0x39, en ingles
;   0x6071..0x608b  (26 bytes)
DATA_texto_39_en:
	defb 004h,041h,059h,06fh,075h,020h,066h,065h,065h,06ch,020h,06dh,06fh,072h,065h,020h	; 6071  .AYou feel more
	defb 063h,06fh,06eh,066h,069h,064h,065h,06eh,074h,000h	; 6081  confident.

; ----------------------------------------------------------------------
; DATOS texto_3A_en: Texto 0x3A, en ingles
;   0x608b..0x60b7  (44 bytes)
DATA_texto_3A_en:
	defb 004h,038h,059h,06fh,075h,020h,066h,065h,065h,06ch,020h,06dh,06fh,072h,065h,020h	; 608b  .8You feel more
	defb 063h,06fh,06eh,066h,069h,064h,065h,06eh,074h,00dh,00dh,077h,065h,061h,072h,069h	; 609b  confident..weari
	defb 06eh,067h,020h,074h,068h,065h,020h,052h,069h,06eh,067h,000h	; 60ab  ng the Ring.

; ----------------------------------------------------------------------
; DATOS texto_3B_en: Texto 0x3B, en ingles
;   0x60b7..0x60ce  (23 bytes)
DATA_texto_3B_en:
	defb 00dh,00dh,063h,061h,06eh,06eh,06fh,074h,020h,075h,073h,065h,020h,074h,068h,069h	; 60b7  ..cannot use thi
	defb 073h,020h,069h,074h,065h,06dh,000h	; 60c7

; ----------------------------------------------------------------------
; DATOS texto_3C_en: Texto 0x3C, en ingles
;   0x60ce..0x60fd  (47 bytes)
DATA_texto_3C_en:
	defb 004h,038h,04ch,061h,069h,072h,020h,06fh,066h,020h,074h,068h,065h,020h,044h,072h	; 60ce  .8Lair of the Dr
	defb 061h,067h,06fh,06eh,02eh,02eh,02eh,00dh,00dh,053h,061h,076h,065h,020h,067h,061h	; 60de  agon.....Save ga
	defb 06dh,065h,020h,06eh,06fh,074h,020h,061h,06ch,06ch,06fh,077h,065h,064h,000h	; 60ee  me not allowed.

; ----------------------------------------------------------------------
; DATOS texto_3D_en: Texto 0x3D, en ingles
;   0x60fd..0x6124  (39 bytes)
DATA_texto_3D_en:
	defb 004h,038h,052h,061h,069h,073h,074h,06ch,069h,06eh,020h,070h,072h,065h,070h,061h	; 60fd  .8Raistlin prepa
	defb 072h,065h,073h,020h,074h,06fh,00dh,00dh,075h,073h,065h,020h,074h,068h,069h,073h	; 610d  res to..use this
	defb 020h,073h,070h,065h,06ch,06ch,000h	; 611d

; ----------------------------------------------------------------------
; DATOS texto_3E_en: Texto 0x3E, en ingles
;   0x6124..0x6130  (12 bytes)
DATA_texto_3E_en:
	defb 003h,010h,04dh,041h,049h,04eh,020h,04dh,045h,04eh,055h,000h	; 6124  ..MAIN MENU.

; ----------------------------------------------------------------------
; DATOS texto_3F_en: Texto 0x3F, en ingles
;   0x6130..0x613e  (14 bytes)
DATA_texto_3F_en:
	defb 003h,019h,048h,065h,072h,06fh,020h,073h,065h,06ch,065h,063h,074h,000h	; 6130  ..Hero select.

; ----------------------------------------------------------------------
; DATOS texto_40_en: Texto 0x40, en ingles
;   0x613e..0x6152  (20 bytes)
DATA_texto_40_en:
	defb 003h,022h,04dh,061h,067h,069h,063h,020h,075h,073h,065h,072h,020h,073h,070h,065h	; 613e  ."Magic user spe
	defb 06ch,06ch,073h,000h	; 614e

; ----------------------------------------------------------------------
; DATOS texto_41_en: Texto 0x41, en ingles
;   0x6152..0x616a  (24 bytes)
DATA_texto_41_en:
	defb 003h,02bh,043h,06ch,065h,072h,069h,063h,061h,06ch,020h,073h,074h,061h,066h,066h	; 6152  .+Clerical staff
	defb 020h,073h,070h,065h,06ch,06ch,073h,000h	; 6162   spells.

; ----------------------------------------------------------------------
; DATOS texto_42_en: Texto 0x42, en ingles
;   0x616a..0x6170  (6 bytes)
DATA_texto_42_en:
	defb 003h,034h,055h,073h,065h,000h	; 616a

; ----------------------------------------------------------------------
; DATOS texto_43_en: Texto 0x43, en ingles
;   0x6170..0x6177  (7 bytes)
DATA_texto_43_en:
	defb 003h,03dh,054h,061h,06bh,065h,000h	; 6170

; ----------------------------------------------------------------------
; DATOS texto_44_en: Texto 0x44, en ingles
;   0x6177..0x617e  (7 bytes)
DATA_texto_44_en:
	defb 003h,046h,047h,069h,076h,065h,000h	; 6177

; ----------------------------------------------------------------------
; DATOS texto_45_en: Texto 0x45, en ingles
;   0x617e..0x6185  (7 bytes)
DATA_texto_45_en:
	defb 003h,04fh,044h,072h,06fh,070h,000h	; 617e

; ----------------------------------------------------------------------
; DATOS texto_46_en: Texto 0x46, en ingles
;   0x6185..0x6191  (12 bytes)
DATA_texto_46_en:
	defb 003h,058h,053h,061h,076h,065h,020h,067h,061h,06dh,065h,000h	; 6185  .XSave game.

; ----------------------------------------------------------------------
; DATOS texto_47_en: Texto 0x47, en ingles
;   0x6191..0x61a0  (15 bytes)
DATA_texto_47_en:
	defb 003h,061h,052h,065h,073h,074h,06fh,072h,065h,020h,067h,061h,06dh,065h,000h	; 6191  .aRestore game.

; ----------------------------------------------------------------------
; DATOS texto_48_en: Texto 0x48, en ingles
;   0x61a0..0x61b0  (16 bytes)
DATA_texto_48_en:
	defb 003h,06ah,050h,06fh,069h,06eh,074h,073h,020h,073h,063h,06fh,072h,065h,064h,000h	; 61a0  .jPoints scored.

; ----------------------------------------------------------------------
; DATOS texto_49_en: Texto 0x49, en ingles
;   0x61b0..0x61b2  (2 bytes)
DATA_texto_49_en:
	defb 003h,073h	; 61b0

; ----------------------------------------------------------------------
; DATOS texto_4A_en: Texto 0x4A, en ingles
;   0x61b2..0x61bc  (10 bytes)
DATA_texto_4A_en:
	defb 045h,078h,069h,074h,020h,06dh,065h,06eh,075h,000h	; 61b2  Exit menu.

; ----------------------------------------------------------------------
; DATOS texto_4B_en: Texto 0x4B, en ingles
;   0x61bc..0x61d1  (21 bytes)
DATA_texto_4B_en:
	defb 003h,010h,04dh,041h,047h,049h,043h,020h,055h,053h,045h,052h,020h,053h,050h,045h	; 61bc  ..MAGIC USER SPE
	defb 04ch,04ch,053h,00dh,000h	; 61cc

; ----------------------------------------------------------------------
; DATOS texto_4C_en: Texto 0x4C, en ingles
;   0x61d1..0x61d7  (6 bytes)
DATA_texto_4C_en:
	defb 043h,068h,061h,072h,06dh,000h	; 61d1

; ----------------------------------------------------------------------
; DATOS texto_4D_en: Texto 0x4D, en ingles
;   0x61d7..0x61dd  (6 bytes)
DATA_texto_4D_en:
	defb 053h,06ch,065h,065h,070h,000h	; 61d7

; ----------------------------------------------------------------------
; DATOS texto_4E_en: Texto 0x4E, en ingles
;   0x61dd..0x61eb  (14 bytes)
DATA_texto_4E_en:
	defb 04dh,061h,067h,069h,063h,020h,06dh,069h,073h,073h,069h,06ch,065h,000h	; 61dd  Magic missile.

; ----------------------------------------------------------------------
; DATOS texto_4F_en: Texto 0x4F, en ingles
;   0x61eb..0x61ef  (4 bytes)
DATA_texto_4F_en:
	defb 057h,065h,062h,000h	; 61eb

; ----------------------------------------------------------------------
; DATOS texto_50_en: Texto 0x50, en ingles
;   0x61ef..0x61fc  (13 bytes)
DATA_texto_50_en:
	defb 044h,065h,074h,065h,063h,074h,020h,06dh,061h,067h,069h,063h,000h	; 61ef  Detect magic.

; ----------------------------------------------------------------------
; DATOS texto_51_en: Texto 0x51, en ingles
;   0x61fc..0x620d  (17 bytes)
DATA_texto_51_en:
	defb 044h,065h,074h,065h,063h,074h,020h,069h,06eh,076h,069h,073h,069h,062h,06ch,065h	; 61fc  Detect invisible
	defb 000h	; 620c

; ----------------------------------------------------------------------
; DATOS texto_52_en: Texto 0x52, en ingles
;   0x620d..0x621a  (13 bytes)
DATA_texto_52_en:
	defb 046h,069h,06eh,061h,06ch,020h,073h,074h,072h,069h,06bh,065h,000h	; 620d  Final strike.

; ----------------------------------------------------------------------
; DATOS texto_53_en: Texto 0x53, en ingles
;   0x621a..0x6228  (14 bytes)
DATA_texto_53_en:
	defb 042h,075h,072h,06eh,069h,06eh,067h,020h,068h,061h,06eh,064h,073h,000h	; 621a  Burning hands.

; ----------------------------------------------------------------------
; DATOS texto_54_en: Texto 0x54, en ingles
;   0x6228..0x6241  (25 bytes)
DATA_texto_54_en:
	defb 003h,010h,043h,04ch,045h,052h,049h,043h,041h,04ch,020h,053h,054h,041h,046h,046h	; 6228  ..CLERICAL STAFF
	defb 020h,053h,050h,045h,04ch,04ch,053h,00dh,000h	; 6238   SPELLS..

; ----------------------------------------------------------------------
; DATOS texto_55_en: Texto 0x55, en ingles
;   0x6241..0x6253  (18 bytes)
DATA_texto_55_en:
	defb 043h,075h,072h,065h,020h,06ch,069h,067h,068h,074h,020h,077h,06fh,075h,06eh,064h	; 6241  Cure light wound
	defb 073h,000h	; 6251

; ----------------------------------------------------------------------
; DATOS texto_56_en: Texto 0x56, en ingles
;   0x6253..0x6268  (21 bytes)
DATA_texto_56_en:
	defb 050h,072h,06fh,074h,065h,063h,074h,069h,06fh,06eh,020h,066h,072h,06fh,06dh,020h	; 6253  Protection from
	defb 065h,076h,069h,06ch,000h	; 6263

; ----------------------------------------------------------------------
; DATOS texto_57_en: Texto 0x57, en ingles
;   0x6268..0x6274  (12 bytes)
DATA_texto_57_en:
	defb 046h,069h,06eh,064h,020h,020h,074h,072h,061h,070h,073h,000h	; 6268  Find  traps.

; ----------------------------------------------------------------------
; DATOS texto_58_en: Texto 0x58, en ingles
;   0x6274..0x6280  (12 bytes)
DATA_texto_58_en:
	defb 048h,06fh,06ch,064h,020h,070h,065h,072h,073h,06fh,06eh,000h	; 6274  Hold person.

; ----------------------------------------------------------------------
; DATOS texto_59_en: Texto 0x59, en ingles
;   0x6280..0x6291  (17 bytes)
DATA_texto_59_en:
	defb 053h,070h,069h,072h,069h,074h,075h,061h,06ch,020h,068h,061h,06dh,06dh,065h,072h	; 6280  Spiritual hammer
	defb 000h	; 6290

; ----------------------------------------------------------------------
; DATOS texto_5A_en: Texto 0x5A, en ingles
;   0x6291..0x6298  (7 bytes)
DATA_texto_5A_en:
	defb 050h,072h,061h,079h,065h,072h,000h	; 6291

; ----------------------------------------------------------------------
; DATOS texto_5B_en: Texto 0x5B, en ingles
;   0x6298..0x62ad  (21 bytes)
DATA_texto_5B_en:
	defb 043h,075h,072h,065h,020h,063h,072h,069h,074h,069h,063h,061h,06ch,020h,077h,06fh	; 6298  Cure critical wo
	defb 075h,06eh,064h,073h,000h	; 62a8

; ----------------------------------------------------------------------
; DATOS texto_5C_en: Texto 0x5C, en ingles
;   0x62ad..0x62b8  (11 bytes)
DATA_texto_5C_en:
	defb 052h,061h,069h,073h,065h,020h,064h,065h,061h,064h,000h	; 62ad  Raise dead.

; ----------------------------------------------------------------------
; DATOS texto_5D_en: Texto 0x5D, en ingles
;   0x62b8..0x62ce  (22 bytes)
DATA_texto_5D_en:
	defb 044h,065h,066h,06ch,065h,063h,074h,020h,064h,072h,061h,067h,06fh,06eh,020h,062h	; 62b8  Deflect dragon b
	defb 072h,065h,061h,074h,068h,000h	; 62c8

; ----------------------------------------------------------------------
; DATOS texto_5E_en: Texto 0x5E, en ingles
;   0x62ce..0x62d5  (7 bytes)
DATA_texto_5E_en:
	defb 003h,010h,055h,053h,045h,00dh,000h	; 62ce

; ----------------------------------------------------------------------
; DATOS texto_5F_en: Texto 0x5F, en ingles
;   0x62d5..0x62dd  (8 bytes)
DATA_texto_5F_en:
	defb 003h,010h,044h,052h,04fh,050h,00dh,000h	; 62d5  ..DROP..

; ----------------------------------------------------------------------
; DATOS texto_60_en: Texto 0x60, en ingles
;   0x62dd..0x62e5  (8 bytes)
DATA_texto_60_en:
	defb 003h,010h,054h,041h,04bh,045h,00dh,000h	; 62dd  ..TAKE..

; ----------------------------------------------------------------------
; DATOS texto_61_en: Texto 0x61, en ingles
;   0x62e5..0x62ed  (8 bytes)
DATA_texto_61_en:
	defb 003h,010h,047h,049h,056h,045h,00dh,000h	; 62e5  ..GIVE..

; ----------------------------------------------------------------------
; DATOS texto_62_en: Texto 0x62, en ingles
;   0x62ed..0x62fe  (17 bytes)
DATA_texto_62_en:
	defb 003h,010h,020h,020h,020h,020h,020h,020h,020h,020h,053h,043h,04fh,052h,045h,00dh	; 62ed  ..        SCORE.
	defb 000h	; 62fd

; ----------------------------------------------------------------------
; DATOS texto_63_en: Texto 0x63, en ingles
;   0x62fe..0x6399  (155 bytes)
DATA_texto_63_en:
	defb 020h,020h,020h,020h,04dh,06fh,06eh,073h,074h,065h,072h,073h,020h,06bh,069h,06ch	; 62fe      Monsters kil
	defb 06ch,065h,064h,03ah,00dh,042h,061h,061h,07ah,020h,020h,020h,020h,020h,020h,020h	; 630e  led:.Baaz
	defb 020h,042h,06fh,07ah,061h,06bh,00dh,054h,072h,06fh,06ch,06ch,020h,020h,020h,020h	; 631e   Bozak.Troll
	defb 020h,020h,020h,057h,072h,061h,069h,074h,068h,00dh,053h,070h,065h,063h,074h,072h	; 632e     Wraith.Spectr
	defb 061h,06ch,020h,020h,020h,020h,041h,067h,068h,061h,072h,020h,04ch,072h,067h,00dh	; 633e  al    Aghar Lrg.
	defb 041h,067h,068h,061h,072h,020h,020h,020h,020h,020h,020h,020h,04dh,065h,06eh,00dh	; 634e  Aghar       Men.
	defb 053h,070h,069h,064h,065h,072h,020h,020h,020h,020h,020h,020h,048h,061h,074h,063h	; 635e  Spider      Hatc
	defb 068h,06ch,069h,06eh,067h,00dh,00dh,050h,061h,072h,074h,079h,020h,045h,078h,070h	; 636e  hling..Party Exp
	defb 065h,072h,069h,065h,06eh,063h,065h,00dh,050h,06fh,069h,06eh,074h,073h,020h,066h	; 637e  erience.Points f
	defb 06fh,072h,020h,043h,06fh,06dh,062h,061h,074h,03ah,000h	; 638e  or Combat:.

; ----------------------------------------------------------------------
; DATOS texto_64_en: Texto 0x64, en ingles
;   0x6399..0x6464  (203 bytes)
DATA_texto_64_en:
	defb 003h,019h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04dh	; 6399  ..             M
	defb 069h,06eh,020h,020h,020h,020h,04dh,061h,078h,00dh,053h,074h,072h,065h,06eh,067h	; 63a9  in    Max.Streng
	defb 074h,068h,020h,020h,020h,020h,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 63b9  th     {||||||||
	defb 07dh,00dh,049h,06eh,074h,065h,06ch,06ch,069h,067h,065h,06eh,063h,065h,020h,07bh	; 63c9  }.Intelligence {
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,00dh,057h,069h,073h,064h,06fh,06dh	; 63d9  ||||||||}.Wisdom
	defb 020h,020h,020h,020h,020h,020h,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 63e9         {||||||||
	defb 07dh,00dh,044h,065h,078h,074h,065h,072h,069h,074h,079h,020h,020h,020h,020h,07bh	; 63f9  }.Dexterity    {
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,00dh,043h,06fh,06eh,073h,074h,069h	; 6409  ||||||||}.Consti
	defb 074h,075h,074h,069h,06fh,06eh,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 6419  tution {||||||||
	defb 07dh,00dh,043h,068h,061h,072h,069h,073h,06dh,061h,020h,020h,020h,020h,020h,07bh	; 6429  }.Charisma     {
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,00dh,00dh,048h,069h,074h,020h,070h	; 6439  ||||||||}..Hit p
	defb 06fh,069h,06eh,074h,073h,020h,020h,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 6449  oints   {|||||||
	defb 07ch,07dh,00dh,00dh,055h,073h,069h,06eh,067h,03ah,000h	; 6459  |}..Using:.

; ----------------------------------------------------------------------
; DATOS texto_89_en: Texto 0x89, en ingles
;   0x6464..0x6469  (5 bytes)
DATA_texto_89_en:
	defb 014h,06ah,02fh,020h,000h	; 6464

; ----------------------------------------------------------------------
; DATOS texto_65_en: Texto 0x65, en ingles
;   0x6469..0x647f  (22 bytes)
DATA_texto_65_en:
	defb 009h,010h,045h,078h,070h,065h,072h,069h,065h,06eh,063h,065h,020h,050h,06fh,069h	; 6469  ..Experience Poi
	defb 06eh,074h,073h,00dh,00dh,000h	; 6479

; ----------------------------------------------------------------------
; DATOS texto_66_en: Texto 0x66, en ingles
;   0x647f..0x648c  (13 bytes)
DATA_texto_66_en:
	defb 054h,06fh,074h,061h,06ch,020h,050h,06fh,069h,06eh,074h,073h,000h	; 647f  Total Points.

; ----------------------------------------------------------------------
; DATOS texto_67_en: Texto 0x67, en ingles
;   0x648c..0x6498  (12 bytes)
DATA_texto_67_en:
	defb 047h,061h,06dh,065h,020h,050h,06fh,069h,06eh,074h,073h,000h	; 648c  Game Points.

; ----------------------------------------------------------------------
; DATOS texto_68_en: Texto 0x68, en ingles
;   0x6498..0x64cf  (55 bytes)
DATA_texto_68_en:
	defb 059h,06fh,075h,020h,066h,061h,069h,06ch,065h,064h,020h,069h,06eh,020h,079h,06fh	; 6498  You failed in yo
	defb 075h,072h,00dh,00dh,071h,075h,065h,073h,074h,020h,066h,06fh,072h,020h,074h,068h	; 64a8  ur..quest for th
	defb 065h,00dh,00dh,044h,069h,073h,06bh,073h,020h,06fh,066h,020h,04dh,069h,073h,068h	; 64b8  e..Disks of Mish
	defb 061h,06bh,061h,06ch,00dh,00dh,000h	; 64c8

; ----------------------------------------------------------------------
; DATOS texto_69_en: Texto 0x69, en ingles
;   0x64cf..0x650d  (62 bytes)
DATA_texto_69_en:
	defb 043h,06fh,06eh,067h,072h,061h,074h,075h,06ch,061h,074h,069h,06fh,06eh,073h,021h	; 64cf  Congratulations!
	defb 020h,059h,06fh,075h,00dh,00dh,068h,061h,076h,065h,020h,072h,065h,063h,06fh,076h	; 64df   You..have recov
	defb 065h,072h,065h,064h,020h,074h,068h,065h,00dh,00dh,044h,069h,073h,06bh,073h,020h	; 64ef  ered the..Disks
	defb 06fh,066h,020h,04dh,069h,073h,068h,061h,06bh,061h,06ch,00dh,00dh,000h	; 64ff  of Mishakal...

; ----------------------------------------------------------------------
; DATOS texto_6A_en: Texto 0x6A, en ingles
;   0x650d..0x6553  (70 bytes)
DATA_texto_6A_en:
	defb 04bh,068h,069h,073h,061h,06eh,074h,068h,020h,069h,073h,020h,064h,065h,061h,064h	; 650d  Khisanth is dead
	defb 02eh,020h,042h,075h,074h,00dh,00dh,079h,06fh,075h,020h,06ch,065h,066h,074h,020h	; 651d  . But..you left
	defb 068h,065h,072h,020h,074h,072h,065h,061h,073h,075h,072h,065h,00dh,00dh,074h,068h	; 652d  her treasure..th
	defb 065h,020h,044h,069h,073h,06bh,073h,020h,06fh,066h,020h,04dh,069h,073h,068h,061h	; 653d  e Disks of Misha
	defb 06bh,061h,06ch,00dh,00dh,000h	; 654d

; ----------------------------------------------------------------------
; DATOS texto_6B_en: Texto 0x6B, en ingles
;   0x6553..0x655c  (9 bytes)
DATA_texto_6B_en:
	defb 054h,048h,045h,020h,045h,04eh,044h,02eh,000h	; 6553  THE END..

; ----------------------------------------------------------------------
; DATOS texto_6C_en: Texto 0x6C, en ingles
;   0x655c..0x6574  (24 bytes)
DATA_texto_6C_en:
	defb 004h,056h,045h,04eh,054h,045h,052h,020h,059h,04fh,055h,052h,020h,04eh,041h,04dh	; 655c  .VENTER YOUR NAM
	defb 045h,020h,041h,042h,04fh,056h,045h,000h	; 656c  E ABOVE.

; ----------------------------------------------------------------------
; DATOS texto_6D_en: Texto 0x6D, en ingles
;   0x6574..0x65e4  (112 bytes)
DATA_texto_6D_en:
	defb 003h,02bh,020h,020h,020h,043h,04fh,04eh,047h,052h,041h,054h,055h,04ch,041h,054h	; 6574  .+   CONGRATULAT
	defb 049h,04fh,04eh,053h,021h,00dh,00dh,020h,020h,059h,04fh,055h,020h,048h,041h,056h	; 6584  IONS!..  YOU HAV
	defb 045h,020h,052h,045h,043h,04fh,056h,045h,052h,045h,044h,00dh,020h,054h,048h,045h	; 6594  E RECOVERED. THE
	defb 020h,044h,049h,053h,04bh,053h,020h,04fh,046h,020h,04dh,049h,053h,048h,041h,04bh	; 65a4   DISKS OF MISHAK
	defb 041h,04ch,00dh,041h,04eh,044h,020h,054h,048h,045h,020h,047h,04fh,044h,053h,020h	; 65b4  AL.AND THE GODS
	defb 052h,045h,053h,043h,055h,045h,020h,059h,04fh,055h,00dh,020h,020h,020h,046h,052h	; 65c4  RESCUE YOU.   FR
	defb 04fh,04dh,020h,058h,041h,04bh,020h,054h,053h,041h,052h,04fh,054h,048h,02eh,000h	; 65d4  OM XAK TSAROTH..

; ----------------------------------------------------------------------
; DATOS texto_6E_en: Texto 0x6E, en ingles
;   0x65e4..0x65f5  (17 bytes)
DATA_texto_6E_en:
	defb 005h,019h,057h,068h,061h,074h,020h,069h,073h,020h,074h,068h,065h,020h,00dh,00dh	; 65e4  ..What is the ..
	defb 000h	; 65f4

; ----------------------------------------------------------------------
; DATOS texto_6F_en: Texto 0x6F, en ingles
;   0x65f5..0x65f8  (3 bytes)
DATA_texto_6F_en:
	defb 020h,03fh,000h	; 65f5

; ----------------------------------------------------------------------
; DATOS texto_70_en: Texto 0x70, en ingles
;   0x65f8..0x6609  (17 bytes)
DATA_texto_70_en:
	defb 005h,061h,041h,06eh,073h,077h,065h,072h,020h,03ah,020h,020h,020h,020h,020h,020h	; 65f8  .aAnswer :
	defb 000h	; 6608

; ----------------------------------------------------------------------
; DATOS texto_71_en: Texto 0x71, en ingles
;   0x6609..0x6620  (23 bytes)
DATA_texto_71_en:
	defb 005h,06ah,049h,06eh,063h,06fh,072h,072h,065h,063h,074h,02ch,020h,074h,072h,079h	; 6609  .jIncorrect, try
	defb 020h,061h,067h,061h,069h,06eh,000h	; 6619

; ----------------------------------------------------------------------
; DATOS texto_72_en: Texto 0x72, en ingles
;   0x6620..0x6649  (41 bytes)
DATA_texto_72_en:
	defb 005h,038h,049h,06eh,063h,06fh,072h,072h,065h,063h,074h,020h,061h,06eh,073h,077h	; 6620  .8Incorrect answ
	defb 065h,072h,00dh,00dh,047h,061h,06dh,065h,020h,048h,061h,06ch,074h,065h,064h,02eh	; 6630  er..Game Halted.
	defb 02eh,02eh,072h,065h,062h,06fh,06fh,074h,000h	; 6640  ..reboot.

; ----------------------------------------------------------------------
; DATOS texto_73_en: Texto 0x73, en ingles
;   0x6649..0x6655  (12 bytes)
DATA_texto_73_en:
	defb 053h,074h,072h,065h,06eh,067h,074h,068h,020h,00dh,00dh,000h	; 6649  Strength ...

; ----------------------------------------------------------------------
; DATOS texto_74_en: Texto 0x74, en ingles
;   0x6655..0x6665  (16 bytes)
DATA_texto_74_en:
	defb 049h,06eh,074h,065h,06ch,06ch,069h,067h,065h,06eh,063h,065h,020h,00dh,00dh,000h	; 6655  Intelligence ...

; ----------------------------------------------------------------------
; DATOS texto_75_en: Texto 0x75, en ingles
;   0x6665..0x666f  (10 bytes)
DATA_texto_75_en:
	defb 057h,069h,073h,064h,06fh,06dh,020h,00dh,00dh,000h	; 6665  Wisdom ...

; ----------------------------------------------------------------------
; DATOS texto_76_en: Texto 0x76, en ingles
;   0x666f..0x667c  (13 bytes)
DATA_texto_76_en:
	defb 044h,065h,078h,074h,065h,072h,069h,074h,079h,020h,00dh,00dh,000h	; 666f  Dexterity ...

; ----------------------------------------------------------------------
; DATOS texto_77_en: Texto 0x77, en ingles
;   0x667c..0x668c  (16 bytes)
DATA_texto_77_en:
	defb 043h,06fh,06eh,073h,074h,069h,074h,075h,074h,069h,06fh,06eh,020h,00dh,00dh,000h	; 667c  Constitution ...

; ----------------------------------------------------------------------
; DATOS texto_78_en: Texto 0x78, en ingles
;   0x668c..0x6698  (12 bytes)
DATA_texto_78_en:
	defb 043h,068h,061h,072h,069h,073h,06dh,061h,020h,00dh,00dh,000h	; 668c  Charisma ...

; ----------------------------------------------------------------------
; DATOS texto_79_en: Texto 0x79, en ingles
;   0x6698..0x66aa  (18 bytes)
DATA_texto_79_en:
	defb 043h,06fh,073h,074h,020h,069h,06eh,020h,063h,068h,061h,072h,067h,065h,073h,00dh	; 6698  Cost in charges.
	defb 00dh,000h	; 66a8

; ----------------------------------------------------------------------
; DATOS texto_7A_en: Texto 0x7A, en ingles
;   0x66aa..0x66be  (20 bytes)
DATA_texto_7A_en:
	defb 066h,06fh,072h,020h,074h,068h,065h,020h,063h,068h,061h,072h,061h,063h,074h,065h	; 66aa  for the characte
	defb 072h,00dh,00dh,000h	; 66ba

; ----------------------------------------------------------------------
; DATOS texto_7B_en: Texto 0x7B, en ingles
;   0x66be..0x66d0  (18 bytes)
DATA_texto_7B_en:
	defb 066h,06fh,072h,020h,074h,068h,065h,020h,053h,070h,065h,06ch,06ch,03ah,020h,00dh	; 66be  for the Spell: .
	defb 00dh,000h	; 66ce

; ----------------------------------------------------------------------
; DATOS texto_7C_en: Texto 0x7C, en ingles
;   0x66d0..0x66d9  (9 bytes)
DATA_texto_7C_en:
	defb 047h,06fh,06ch,064h,06dh,06fh,06fh,06eh,000h	; 66d0  Goldmoon.

; ----------------------------------------------------------------------
; DATOS texto_7D_en: Texto 0x7D, en ingles
;   0x66d9..0x66df  (6 bytes)
DATA_texto_7D_en:
	defb 053h,074h,075h,072h,06dh,000h	; 66d9

; ----------------------------------------------------------------------
; DATOS texto_7E_en: Texto 0x7E, en ingles
;   0x66df..0x66e7  (8 bytes)
DATA_texto_7E_en:
	defb 043h,061h,072h,061h,06dh,06fh,06eh,000h	; 66df  Caramon.

; ----------------------------------------------------------------------
; DATOS texto_7F_en: Texto 0x7F, en ingles
;   0x66e7..0x66f0  (9 bytes)
DATA_texto_7F_en:
	defb 052h,061h,069h,073h,074h,06ch,069h,06eh,000h	; 66e7  Raistlin.

; ----------------------------------------------------------------------
; DATOS texto_80_en: Texto 0x80, en ingles
;   0x66f0..0x66f6  (6 bytes)
DATA_texto_80_en:
	defb 054h,061h,06eh,069h,073h,000h	; 66f0

; ----------------------------------------------------------------------
; DATOS texto_81_en: Texto 0x81, en ingles
;   0x66f6..0x6701  (11 bytes)
DATA_texto_81_en:
	defb 054h,061h,073h,073h,06ch,065h,068h,06fh,066h,066h,000h	; 66f6  Tasslehoff.

; ----------------------------------------------------------------------
; DATOS texto_82_en: Texto 0x82, en ingles
;   0x6701..0x670b  (10 bytes)
DATA_texto_82_en:
	defb 052h,069h,076h,065h,072h,077h,069h,06eh,064h,000h	; 6701  Riverwind.

; ----------------------------------------------------------------------
; DATOS texto_83_en: Texto 0x83, en ingles
;   0x670b..0x6711  (6 bytes)
DATA_texto_83_en:
	defb 046h,06ch,069h,06eh,074h,000h	; 670b

; ----------------------------------------------------------------------
; DATOS texto_84_en: Texto 0x84, en ingles
;   0x6711..0x6730  (31 bytes)
DATA_texto_84_en:
	defb 00eh,01ch,050h,072h,065h,070h,061h,072h,065h,020h,074h,06fh,020h,065h,06eh,074h	; 6711  ..Prepare to ent
	defb 065h,072h,00dh,058h,061h,06bh,020h,054h,073h,061h,072h,06fh,074h,068h,000h	; 6721  er.Xak Tsaroth.

; ----------------------------------------------------------------------
; DATOS texto_85_en: Texto 0x85, en ingles
;   0x6730..0x674b  (27 bytes)
DATA_texto_85_en:
	defb 003h,038h,059h,06fh,075h,020h,061h,072h,065h,020h,061h,074h,020h,074h,068h,065h	; 6730  .8You are at the
	defb 020h,077h,061h,074h,065h,072h,066h,061h,06ch,06ch,000h	; 6740   waterfall.

; ----------------------------------------------------------------------
; DATOS texto_86_en: Texto 0x86, en ingles
;   0x674b..0x677a  (47 bytes)
DATA_texto_86_en:
	defb 004h,038h,054h,068h,065h,020h,057h,061h,074h,065h,072h,066h,061h,06ch,06ch,020h	; 674b  .8The Waterfall
	defb 068h,061h,073h,020h,063h,075h,072h,065h,064h,00dh,00dh,073h,06fh,06dh,065h,020h	; 675b  has cured..some
	defb 06fh,066h,020h,079h,06fh,075h,072h,020h,077h,06fh,075h,06eh,064h,073h,000h	; 676b  of your wounds.

; ----------------------------------------------------------------------
; DATOS texto_87_en: Texto 0x87, en ingles
;   0x677a..0x67a7  (45 bytes)
DATA_texto_87_en:
	defb 005h,038h,059h,06fh,075h,020h,068h,065h,061h,072h,020h,074h,068h,065h,020h,073h	; 677a  .8You hear the s
	defb 06fh,075h,06eh,064h,020h,06fh,066h,00dh,00dh,064h,069h,073h,074h,061h,06eh,074h	; 678a  ound of..distant
	defb 020h,061h,06ch,061h,072h,06dh,020h,062h,065h,06ch,06ch,073h,000h	; 679a   alarm bells.

; ----------------------------------------------------------------------
; DATOS texto_88_en: Texto 0x88, en ingles
;   0x67a7..0x67c0  (25 bytes)
DATA_texto_88_en:
	defb 00dh,063h,068h,061h,072h,067h,065h,073h,020h,020h,020h,020h,020h,020h,07bh,07ch	; 67a7  .charges      {|
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,000h	; 67b7  |||||||}.

; ----------------------------------------------------------------------
; DATOS texto_A9_en: Texto 0xA9, en ingles
;   0x67c0..0x67ce  (14 bytes)
DATA_texto_A9_en:
	defb 009h,010h,048h,049h,047h,048h,020h,053h,043h,04fh,052h,045h,053h,000h	; 67c0  ..HIGH SCORES.

; ----------------------------------------------------------------------
; DATOS texto_vacio_1: Columna, linea y nada: un texto que no pide nadie
;   0x67ce..0x67d1  (3 bytes)
DATA_texto_vacio_1:
	defb 003h,022h,000h	; 67ce

; ----------------------------------------------------------------------
; DATOS texto_B1_en: Texto 0xB1, en ingles
;   0x67d1..0x67f5  (36 bytes)
DATA_texto_B1_en:
	defb 005h,038h,050h,072h,065h,073h,073h,020h,053h,050h,041h,043h,045h,020h,074h,06fh	; 67d1  .8Press SPACE to
	defb 020h,073h,061h,076h,065h,00dh,00dh,045h,053h,043h,020h,074h,06fh,020h,061h,062h	; 67e1   save..ESC to ab
	defb 06fh,072h,074h,000h	; 67f1

; ----------------------------------------------------------------------
; DATOS texto_B2_en: Texto 0xB2, en ingles
;   0x67f5..0x681c  (39 bytes)
DATA_texto_B2_en:
	defb 005h,038h,050h,072h,065h,073h,073h,020h,053h,050h,041h,043h,045h,020h,074h,06fh	; 67f5  .8Press SPACE to
	defb 020h,072h,065h,073h,074h,06fh,072h,065h,00dh,00dh,045h,053h,043h,020h,074h,06fh	; 6805   restore..ESC to
	defb 020h,061h,062h,06fh,072h,074h,000h	; 6815

; ----------------------------------------------------------------------
; DATOS texto_1C_ja: Texto 0x1C, en japones
;   0x681c..0x682d  (17 bytes)
DATA_texto_1C_ja:
	defb 003h,010h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0eah,020h,09ch,0fdh,0e3h,0deh,092h,0f9h	; 681c  ......... ......
	defb 000h	; 682c

; ----------------------------------------------------------------------
; DATOS texto_8A_ja: Texto 0x8A, en japones
;   0x682d..0x6836  (9 bytes)
DATA_texto_8A_ja:
	defb 0cfh,0b7h,0deh,0b3h,0bdh,0e9h,0e2h,094h,000h	; 682d  .........

; ----------------------------------------------------------------------
; DATOS texto_8B_ja: Texto 0x8B, en japones
;   0x6836..0x683b  (5 bytes)
DATA_texto_8B_ja:
	defb 0bfh,0b0h,0c4h,0deh,000h	; 6836

; ----------------------------------------------------------------------
; DATOS texto_8C_ja: Texto 0x8C, en japones
;   0x683b..0x6841  (6 bytes)
DATA_texto_8C_ja:
	defb 0c0h,0deh,0b6h,0deh,0b0h,000h	; 683b

; ----------------------------------------------------------------------
; DATOS texto_8D_ja: Texto 0x8D, en japones
;   0x6841..0x6847  (6 bytes)
DATA_texto_8D_ja:
	defb 0bdh,0d8h,0ddh,0b8h,0deh,000h	; 6841

; ----------------------------------------------------------------------
; DATOS texto_8E_ja: Texto 0x8E, en japones
;   0x6847..0x6852  (11 bytes)
DATA_texto_8E_ja:
	defb 0bch,0deh,0aeh,0b0h,0a5h,0bdh,0c3h,0a8h,0afh,0b8h,000h	; 6847  ...........

; ----------------------------------------------------------------------
; DATOS texto_8F_ja: Texto 0x8F, en japones
;   0x6852..0x6861  (15 bytes)
DATA_texto_8F_ja:
	defb 0c2h,0b0h,0cah,0ddh,0c3h,0deh,0afh,0c4h,0deh,0a5h,0bfh,0b0h,0c4h,0deh,000h	; 6852  ...............

; ----------------------------------------------------------------------
; DATOS texto_90_ja: Texto 0x90, en japones
;   0x6861..0x686b  (10 bytes)
DATA_texto_90_ja:
	defb 0cah,0ddh,0c4h,0deh,0a5h,0b1h,0afh,0b8h,0bdh,000h	; 6861  ..........

; ----------------------------------------------------------------------
; DATOS texto_91_ja: Texto 0x91, en japones
;   0x686b..0x6875  (10 bytes)
DATA_texto_91_ja:
	defb 0dah,0afh,0c4h,0deh,0a5h,0b7h,0cah,0deh,0b0h,000h	; 686b  ..........

; ----------------------------------------------------------------------
; DATOS texto_92_ja: Texto 0x92, en japones
;   0x6875..0x6880  (11 bytes)
DATA_texto_92_ja:
	defb 0b8h,0deh,0d8h,0b0h,0ddh,0a5h,0b7h,0cah,0deh,0b0h,000h	; 6875  ...........

; ----------------------------------------------------------------------
; DATOS texto_93_ja: Texto 0x93, en japones
;   0x6880..0x688d  (13 bytes)
DATA_texto_93_ja:
	defb 0e0h,0efh,096h,0deh,0eah,092h,08fh,0e0h,0ceh,0dfh,0b0h,0c1h,000h	; 6880  .............

; ----------------------------------------------------------------------
; DATOS texto_94_ja: Texto 0x94, en japones
;   0x688d..0x6895  (8 bytes)
DATA_texto_94_ja:
	defb 0cch,0deh,0dah,0bdh,0dah,0afh,0c4h,000h	; 688d  ........

; ----------------------------------------------------------------------
; DATOS texto_95_ja: Texto 0x95, en japones
;   0x6895..0x689b  (6 bytes)
DATA_texto_95_ja:
	defb 0bch,0b0h,0d9h,0c4h,0deh,000h	; 6895

; ----------------------------------------------------------------------
; DATOS texto_96_ja: Texto 0x96, en japones
;   0x689b..0x68a0  (5 bytes)
DATA_texto_96_ja:
	defb 0bch,0deh,0aah,0d1h,000h	; 689b

; ----------------------------------------------------------------------
; DATOS texto_97_ja: Texto 0x97, en japones
;   0x68a0..0x68ab  (11 bytes)
DATA_texto_97_ja:
	defb 0bah,0deh,0b0h,0d9h,0c4h,0deh,0a5h,0cah,0deh,0b0h,000h	; 68a0  ...........

; ----------------------------------------------------------------------
; DATOS texto_98_ja: Texto 0x98, en japones
;   0x68ab..0x68b5  (10 bytes)
DATA_texto_98_ja:
	defb 0bch,0d9h,0cah,0deh,0b0h,0a5h,0cah,0deh,0b0h,000h	; 68ab  ..........

; ----------------------------------------------------------------------
; DATOS texto_99_ja: Texto 0x99, en japones
;   0x68b5..0x68c0  (11 bytes)
DATA_texto_99_ja:
	defb 095h,093h,09ah,0deh,0fdh,0e9h,0e0h,092h,0eah,092h,000h	; 68b5  ...........

; ----------------------------------------------------------------------
; DATOS texto_9A_ja: Texto 0x9A, en japones
;   0x68c0..0x68c9  (9 bytes)
DATA_texto_9A_ja:
	defb 097h,0deh,0fdh,0e9h,0e0h,092h,0eah,092h,000h	; 68c0  .........

; ----------------------------------------------------------------------
; DATOS texto_9B_ja: Texto 0x9B, en japones
;   0x68c9..0x68cd  (4 bytes)
DATA_texto_9B_ja:
	defb 0bah,0b2h,0ddh,000h	; 68c9

; ----------------------------------------------------------------------
; DATOS texto_9C_ja: Texto 0x9C, en japones
;   0x68cd..0x68d9  (12 bytes)
DATA_texto_9C_ja:
	defb 0cah,0ddh,0c3h,0a8h,0ddh,0b8h,0deh,0a5h,0c5h,0b2h,0cch,000h	; 68cd  ............

; ----------------------------------------------------------------------
; DATOS texto_9D_ja: Texto 0x9D, en japones
;   0x68d9..0x68df  (6 bytes)
DATA_texto_9D_ja:
	defb 0bdh,0b8h,0dbh,0b0h,0d9h,000h	; 68d9

; ----------------------------------------------------------------------
; DATOS texto_9E_ja: Texto 0x9E, en japones
;   0x68df..0x68ec  (13 bytes)
DATA_texto_9E_ja:
	defb 0b8h,0deh,0d8h,0b0h,0ddh,0a5h,0ceh,0dfh,0b0h,0bch,0aeh,0ddh,000h	; 68df  .............

; ----------------------------------------------------------------------
; DATOS texto_9F_ja: Texto 0x9F, en japones
;   0x68ec..0x68f9  (13 bytes)
DATA_texto_9F_ja:
	defb 0cch,0deh,0d7h,0b3h,0ddh,0a5h,0ceh,0dfh,0b0h,0bch,0aeh,0ddh,000h	; 68ec  .............

; ----------------------------------------------------------------------
; DATOS texto_A0_ja: Texto 0xA0, en japones
;   0x68f9..0x6905  (12 bytes)
DATA_texto_A0_ja:
	defb 0dah,0afh,0c4h,0deh,0a5h,0ceh,0dfh,0b0h,0bch,0aeh,0ddh,000h	; 68f9  ............

; ----------------------------------------------------------------------
; DATOS texto_A1_ja: Texto 0xA1, en japones
;   0x6905..0x6911  (12 bytes)
DATA_texto_A1_ja:
	defb 0cch,0deh,0d9h,0b0h,0a5h,0ceh,0dfh,0b0h,0bch,0aeh,0ddh,000h	; 6905  ............

; ----------------------------------------------------------------------
; DATOS texto_A2_ja: Texto 0xA2, en japones
;   0x6911..0x691d  (12 bytes)
DATA_texto_A2_ja:
	defb 0b2h,0b4h,0dbh,0b0h,0a5h,0ceh,0dfh,0b0h,0bch,0aeh,0ddh,000h	; 6911  ............

; ----------------------------------------------------------------------
; DATOS texto_A3_ja: Texto 0xA3, en japones
;   0x691d..0x6922  (5 bytes)
DATA_texto_A3_ja:
	defb 0d8h,0ddh,0b8h,0deh,000h	; 691d

; ----------------------------------------------------------------------
; DATOS texto_A4_ja: Texto 0xA4, en japones
;   0x6922..0x692c  (10 bytes)
DATA_texto_A4_ja:
	defb 0bch,0deh,0aah,0d1h,0a5h,0d8h,0ddh,0b8h,0deh,000h	; 6922  ..........

; ----------------------------------------------------------------------
; DATOS texto_A5_ja: Texto 0xA5, en japones
;   0x692c..0x6931  (5 bytes)
DATA_texto_A5_ja:
	defb 0dch,0ddh,0c4h,0deh,000h	; 692c

; ----------------------------------------------------------------------
; DATOS texto_A6_ja: Texto 0xA6, en japones
;   0x6931..0x693d  (12 bytes)
DATA_texto_A6_ja:
	defb 0d0h,0bch,0ach,0b6h,0d9h,0e9h,094h,0fdh,0eah,0deh,0fdh,000h	; 6931  ............

; ----------------------------------------------------------------------
; DATOS texto_A7_ja: Texto 0xA7, en japones
;   0x693d..0x6949  (12 bytes)
DATA_texto_A7_ja:
	defb 091h,095h,09dh,0deh,092h,09ch,08eh,093h,0e9h,0e2h,094h,000h	; 693d  ............

; ----------------------------------------------------------------------
; DATOS texto_A8_ja: Texto 0xA8, en japones
;   0x6949..0x694c  (3 bytes)
DATA_texto_A8_ja:
	defb 0f4h,0f8h,000h	; 6949

; ----------------------------------------------------------------------
; DATOS texto_0A_ja: Texto 0x0A, en japones
;   0x694c..0x694f  (3 bytes)
DATA_texto_0A_ja:
	defb 0f5h,0f0h,000h	; 694c

; ----------------------------------------------------------------------
; DATOS texto_0B_ja: Texto 0x0B, en japones
;   0x694f..0x695c  (13 bytes)
DATA_texto_0B_ja:
	defb 0e4h,0ebh,0deh,0e4h,0deh,093h,098h,0deh,0eah,020h,0e5h,092h,000h	; 694f  ......... ...

; ----------------------------------------------------------------------
; DATOS texto_00_ja: Texto 0x00, en japones
;   0x695c..0x69e5  (137 bytes)
DATA_texto_00_ja:
	defb 00ch,012h,047h,04fh,04ch,044h,04dh,04fh,04fh,04eh,00dh,028h,0bah,0deh,0b0h,0d9h	; 695c  ..GOLDMOON.(....
	defb 0c4h,0deh,0d1h,0b0h,0ddh,029h,00dh,00dh,0b9h,0a5h,0bch,0adh,09fh,0deh,098h,020h	; 696c  .....).........
	defb 09fh,0deh,098h,0e1h,08eh,093h,0e9h,00dh,0f1h,09dh,0f2h,0a1h,00dh,0e6h,0fdh,099h	; 697c  ................
	defb 0deh,0fdh,0e9h,020h,09fh,093h,0f8h,08eh,0e3h,0deh,0a4h,00dh,0d8h,0b3h,0deh,0a7h	; 698c  ... ............
	defb 0b0h,0b3h,0a8h,0ddh,0c4h,0deh,0e4h,020h,09ah,0fdh,0f4h,098h,00dh,09ch,0e3h,092h	; 699c  ....... ........
	defb 0f9h,0a1h,00dh,091h,095h,09dh,0deh,092h,09ch,08eh,093h,0e9h,0e2h,094h,086h,00dh	; 69ac  ................
	defb 0f3h,08fh,0e3h,092h,0f9h,096h,0deh,0a4h,020h,09fh,0e9h,020h,0e4h,098h,09ch,08dh	; 69bc  ........ .. ....
	defb 0e5h,00dh,0e1h,096h,0f7h,0eah,0a4h,020h,0efh,0e0h,0deh,020h,0eah,08fh,099h,0fdh	; 69cc  ....... ... ....
	defb 09bh,0fah,0e3h,00dh,092h,0e5h,092h,0a1h,000h	; 69dc  .........

; ----------------------------------------------------------------------
; DATOS texto_01_ja: Texto 0x01, en japones
;   0x69e5..0x6a91  (172 bytes)
DATA_texto_01_ja:
	defb 00dh,012h,053h,054h,055h,052h,04dh,020h,042h,052h,049h,047h,048h,054h,042h,04ch	; 69e5  ..STURM BRIGHTBL
	defb 041h,044h,045h,00dh,028h,0bdh,0c0h,0b0h,0d1h,0a5h,0cch,0deh,0d7h,0b2h,0c4h,0cch	; 69f5  ADE.(...........
	defb 0deh,0dah,0b2h,0c4h,0deh,029h,00dh,00dh,0e6h,0fdh,099h,0deh,0fdh,0e9h,020h,09eh	; 6a05  .....)........ .
	defb 0fdh,09ch,0a1h,00dh,0bfh,0d7h,0d1h,0c6h,0b1h,0e9h,097h,09ch,0e9h,020h,0efh,0e2h	; 6a15  ............. ..
	defb 094h,092h,0a1h,00dh,0cch,0d8h,0ddh,0c4h,0a5h,0cch,0a7h,0b2h,0b1h,0cch,0abh,0b0h	; 6a25  ................
	defb 0bch,0deh,096h,0f7h,00dh,09eh,092h,09fh,0deh,0fdh,09ch,0deh,08dh,0e2h,086h,020h	; 6a35  ...............
	defb 0efh,0e5h,0fdh,0e0h,0deh,0a1h,00dh,0e4h,0ebh,0deh,0e4h,0deh,093h,098h,0deh,0e9h	; 6a45  ................
	defb 020h,09ch,0f6h,093h,0eah,00dh,095h,098h,0ebh,0deh,08eh,093h,0e0h,0deh,0e4h,096h	; 6a55   ...............
	defb 0fdh,096h,0deh,094h,0a4h,00dh,09eh,08fh,097h,0fdh,09eh,0fdh,086h,020h,09ah,0e9h	; 6a65  ............. ..
	defb 0f0h,0a4h,00dh,0f8h,08eh,093h,0e3h,0f3h,0e1h,0e9h,00dh,0cch,0deh,0dbh,0b0h,0c4h	; 6a75  ................
	defb 0deh,0bfh,0b0h,0c4h,0deh,086h,020h,0e2h,096h,093h,0a1h,000h	; 6a85  ...... .....

; ----------------------------------------------------------------------
; DATOS texto_02_ja: Texto 0x02, en japones
;   0x6a91..0x6af7  (102 bytes)
DATA_texto_02_ja:
	defb 00fh,012h,043h,041h,052h,041h,04dh,04fh,04eh,020h,04dh,041h,04ah,045h,052h,045h	; 6a91  ..CARAMON MAJERE
	defb 00dh,028h,0b7h,0ach,0d7h,0d3h,0ddh,0a5h,0cfh,0bch,0deh,0aah,0b0h,0dah,029h,00dh	; 6aa1  .(............).
	defb 00dh,098h,0fdh,0fah,0fdh,086h,020h,0e2h,0fdh,0e0h,0deh,020h,09eh,0fdh,09ch,0a1h	; 6ab1  ...... .... ....
	defb 00dh,0f4h,0f8h,0e4h,020h,0dbh,0ddh,0b8h,0deh,0bfh,0b0h,0c4h,0deh,086h,00dh,09fh	; 6ac1  .... ...........
	defb 093h,0ebh,0deh,09dh,0fah,0eah,0deh,0a4h,096h,0fah,0eah,00dh,0cah,0dfh,0b0h,0c3h	; 6ad1  ................
	defb 0a8h,0b0h,0e9h,020h,097h,08eh,093h,0f8h,08eh,098h,0e5h,00dh,0d2h,0ddh,0cah,0deh	; 6ae1  ... ............
	defb 0b0h,0e4h,0e5h,0f9h,0a1h,000h	; 6af1

; ----------------------------------------------------------------------
; DATOS texto_03_ja: Texto 0x03, en japones
;   0x6af7..0x6b5b  (100 bytes)
DATA_texto_03_ja:
	defb 00eh,012h,052h,041h,049h,053h,054h,04ch,049h,04eh,020h,04dh,041h,04ah,045h,052h	; 6af7  ..RAISTLIN MAJER
	defb 045h,00dh,028h,0dah,0b2h,0bdh,0c4h,0d8h,0ddh,0a5h,0cfh,0bch,0deh,0aah,0b0h,0dah	; 6b07  E.(.............
	defb 029h,00dh,00dh,0f3h,08fh,0e4h,0f3h,0fch,096h,098h,09ch,0e3h,00dh,022h,0e0h,0deh	; 6b17  )............"..
	defb 092h,09ch,0fdh,0f3h,0fdh,022h,0e6h,020h,09ah,0deh,093h,096h,098h,00dh,09ch,0e0h	; 6b27  .....". ........
	defb 020h,0efh,0eeh,093h,0e2h,096h,092h,0a1h,00dh,09fh,0e9h,0e4h,097h,020h,096h,0fah	; 6b37   ............ ..
	defb 0eah,0a4h,00dh,0cfh,0b7h,0deh,0b3h,0bdh,0e9h,0e2h,094h,086h,020h,0e3h,0e6h,092h	; 6b47  ............ ...
	defb 0fah,0e0h,0a1h,000h	; 6b57

; ----------------------------------------------------------------------
; DATOS texto_04_ja: Texto 0x04, en japones
;   0x6b5b..0x6bca  (111 bytes)
DATA_texto_04_ja:
	defb 00ch,012h,054h,041h,04eh,054h,048h,041h,04ch,041h,053h,00dh,028h,0c0h,0ddh,0bbh	; 6b5b  ..TANTHALAS.(...
	defb 0d7h,0bdh,029h,00dh,00dh,09ah,0deh,09fh,0deh,0fdh,09ch,0deh,020h,0c0h,0c6h,0bdh	; 6b6b  ..)......... ...
	defb 0a1h,00dh,0e6h,0fdh,099h,0deh,0fdh,0e4h,020h,0b4h,0d9h,0cch,0e9h,020h,09ah,0fdh	; 6b7b  ........ .... ..
	defb 099h,0e2h,0a4h,00dh,022h,0cah,0b0h,0cch,0a5h,0b4h,0d9h,0cch,022h,0e9h,020h,09eh	; 6b8b  ....".......". .
	defb 0fdh,09ch,0a1h,00dh,0f5h,0f0h,0e9h,020h,0e0h,0e2h,09ch,0deh,0fdh,0a1h,00dh,09eh	; 6b9b  ....... ........
	defb 0fdh,0e4h,093h,0e3h,0deh,020h,096h,0fah,0e6h,020h,0ebh,08fh,0e3h,097h,09dh,0f9h	; 6bab  ..... ... ......
	defb 00dh,099h,0fdh,09ch,0eah,020h,096h,09dh,0deh,09dh,098h,0e5h,092h,0a1h,000h	; 6bbb  ..... .........

; ----------------------------------------------------------------------
; DATOS texto_05_ja: Texto 0x05, en japones
;   0x6bca..0x6c4f  (133 bytes)
DATA_texto_05_ja:
	defb 00bh,012h,054h,041h,053h,053h,04ch,045h,048h,04fh,046h,046h,020h,042h,055h,052h	; 6bca  ..TASSLEHOFF BUR
	defb 052h,046h,04fh,04fh,054h,00dh,028h,0c0h,0afh,0bdh,0d9h,0ceh,0afh,0cch,0a5h,0cah	; 6bda  RFOOT.(.........
	defb 0deh,0b0h,0cch,0afh,0c4h,029h,00dh,00dh,0b9h,0ddh,0c0h,0deh,0b0h,09fh,0deh,098h	; 6bea  .....)..........
	defb 0a1h,00dh,095h,095h,098h,0e9h,020h,0ebh,0e4h,0ebh,0deh,0e4h,0eah,0a4h,00dh,0e0h	; 6bfa  ...... .........
	defb 0e6h,0fdh,0e9h,020h,09ch,08eh,0f5h,093h,0ech,0deh,0e2h,0e6h,020h,0e0h,092h,09dh	; 6c0a  ... ........ ...
	defb 0f9h,00dh,096h,0fah,0f7h,0e9h,020h,091h,098h,09ah,0e4h,0e5h,097h,020h,09ah,093h	; 6c1a  ...... ...... ..
	defb 097h,09ch,0fdh,086h,00dh,0fch,0f9h,098h,092h,093h,0a1h,00dh,0cch,0b0h,0cah,0dfh	; 6c2a  ................
	defb 0afh,0b8h,086h,020h,0e4h,0ebh,0deh,0e4h,0deh,093h,098h,0deh,0e4h,09ch,0e3h,00dh	; 6c3a  ... ............
	defb 0e2h,096h,093h,0a1h,000h	; 6c4a

; ----------------------------------------------------------------------
; DATOS texto_06_ja: Texto 0x06, en japones
;   0x6c4f..0x6cc8  (121 bytes)
DATA_texto_06_ja:
	defb 00fh,012h,052h,049h,056h,045h,052h,057h,049h,04eh,044h,00dh,028h,0d8h,0b3h,0deh	; 6c4f  ..RIVERWIND.(...
	defb 0a7h,0b0h,0b3h,0b2h,0ddh,0c4h,0deh,029h,00dh,00dh,0b9h,0a5h,0bch,0adh,09fh,0deh	; 6c5f  .......)........
	defb 098h,096h,0f7h,020h,0e2h,092h,0eeh,093h,00dh,09bh,0fah,0e0h,0a4h,0e6h,0fdh,099h	; 6c6f  ... ............
	defb 0deh,0fdh,0e9h,00dh,0dah,0ddh,0bch,0deh,0ach,0b0h,0a1h,00dh,0f5h,0f0h,0e4h,020h	; 6c7f  ...............
	defb 0dbh,0ddh,0b8h,0deh,0bfh,0b0h,0c4h,0deh,086h,00dh,0e2h,096h,093h,0a1h,00dh,0bah	; 6c8f  ................
	defb 0deh,0b0h,0d9h,0c4h,0deh,0d1h,0b0h,0ddh,0e4h,020h,0e4h,0f3h,0e6h,00dh,091h,095h	; 6c9f  ......... ......
	defb 09dh,0deh,092h,09ch,08eh,093h,0e9h,0e2h,094h,0e9h,00dh,0ebh,0f0h,0e2h,086h,020h	; 6caf  ...............
	defb 09bh,096h,0deh,09ch,0e3h,092h,0f9h,0a1h,000h	; 6cbf  .........

; ----------------------------------------------------------------------
; DATOS texto_07_ja: Texto 0x07, en japones
;   0x6cc8..0x6d4c  (132 bytes)
DATA_texto_07_ja:
	defb 00fh,012h,046h,04ch,049h,04eh,054h,020h,046h,049h,052h,045h,046h,04fh,052h,047h	; 6cc8  ..FLINT FIREFORG
	defb 045h,00dh,028h,0cch,0d8h,0ddh,0c4h,0a5h,0cch,0a7h,0b2h,0b1h,0cch,0abh,0b0h,0bch	; 6cd8  E.(.............
	defb 0deh,029h,00dh,00dh,095h,096h,0c4h,0deh,0dch,0b0h,0cch,0a1h,00dh,09ch,0deh,08dh	; 6ce8  .)..............
	defb 098h,0fah,0fdh,09ch,0e0h,00dh,097h,0fdh,09fh,0deh,098h,09bh,0deh,092h,098h,09ch	; 6cf8  ................
	defb 0e3h,0deh,091h,0f8h,0a4h,00dh,095h,09fh,0fah,086h,020h,09ch,0f7h,0e5h,092h,020h	; 6d08  .......... ....
	defb 09eh,0fdh,09ch,0a1h,00dh,09eh,0fdh,0e4h,093h,0e1h,08dh,093h,0eah,0a4h,00dh,0cah	; 6d18  ................
	defb 0deh,0c4h,0d9h,0a5h,0b1h,0afh,0b8h,0bdh,0e4h,00dh,0bdh,0dbh,0b0h,0b2h,0ddh,0b8h	; 6d28  ................
	defb 0deh,0a5h,0b1h,0afh,0b8h,0bdh,086h,00dh,098h,0f0h,091h,0fch,09eh,0e3h,020h,0e2h	; 6d38  .............. .
	defb 096h,093h,0a1h,000h	; 6d48

; ----------------------------------------------------------------------
; DATOS texto_0C_ja: Texto 0x0C, en japones
;   0x6d4c..0x6d4e  (2 bytes)
DATA_texto_0C_ja:
	defb 00ah,010h	; 6d4c

; ----------------------------------------------------------------------
; DATOS texto_0D_ja: Texto 0x0D, en japones
;   0x6d4e..0x6d58  (10 bytes)
DATA_texto_0D_ja:
	defb 0bah,0deh,02dh,0d9h,0c4h,0deh,0d1h,02dh,0ddh,000h	; 6d4e  ..-....-..

; ----------------------------------------------------------------------
; DATOS texto_0E_ja: Texto 0x0E, en japones
;   0x6d58..0x6d5a  (2 bytes)
DATA_texto_0E_ja:
	defb 006h,010h	; 6d58

; ----------------------------------------------------------------------
; DATOS texto_0F_ja: Texto 0x0F, en japones
;   0x6d5a..0x6d6b  (17 bytes)
DATA_texto_0F_ja:
	defb 0bdh,0c0h,02dh,0d1h,0a5h,0cch,0deh,0d7h,0b2h,0c4h,0cch,0deh,0dah,0b2h,0c4h,0deh	; 6d5a  ..-.............
	defb 000h	; 6d6a

; ----------------------------------------------------------------------
; DATOS texto_10_ja: Texto 0x10, en japones
;   0x6d6b..0x6d6d  (2 bytes)
DATA_texto_10_ja:
	defb 008h,010h	; 6d6b

; ----------------------------------------------------------------------
; DATOS texto_11_ja: Texto 0x11, en japones
;   0x6d6d..0x6d7a  (13 bytes)
DATA_texto_11_ja:
	defb 0b7h,0ach,0d7h,0d3h,0ddh,0a5h,0cfh,0bch,0deh,0aah,02dh,0dah,000h	; 6d6d  ..........-..

; ----------------------------------------------------------------------
; DATOS texto_12_ja: Texto 0x12, en japones
;   0x6d7a..0x6d7c  (2 bytes)
DATA_texto_12_ja:
	defb 008h,010h	; 6d7a

; ----------------------------------------------------------------------
; DATOS texto_13_ja: Texto 0x13, en japones
;   0x6d7c..0x6d8a  (14 bytes)
DATA_texto_13_ja:
	defb 0dah,0b2h,0bdh,0c4h,0d8h,0ddh,0a5h,0cfh,0bch,0deh,0aah,02dh,0dah,000h	; 6d7c  ...........-..

; ----------------------------------------------------------------------
; DATOS texto_14_ja: Texto 0x14, en japones
;   0x6d8a..0x6d8c  (2 bytes)
DATA_texto_14_ja:
	defb 00dh,010h	; 6d8a

; ----------------------------------------------------------------------
; DATOS texto_15_ja: Texto 0x15, en japones
;   0x6d8c..0x6d90  (4 bytes)
DATA_texto_15_ja:
	defb 0c0h,0c6h,0bdh,000h	; 6d8c

; ----------------------------------------------------------------------
; DATOS texto_16_ja: Texto 0x16, en japones
;   0x6d90..0x6d92  (2 bytes)
DATA_texto_16_ja:
	defb 007h,010h	; 6d90

; ----------------------------------------------------------------------
; DATOS texto_17_ja: Texto 0x17, en japones
;   0x6d92..0x6da1  (15 bytes)
DATA_texto_17_ja:
	defb 0c0h,0afh,0bdh,0d9h,0ceh,0afh,0cch,0a5h,0cah,0deh,02dh,0cch,0afh,0c4h,000h	; 6d92  ..........-....

; ----------------------------------------------------------------------
; DATOS texto_18_ja: Texto 0x18, en japones
;   0x6da1..0x6da3  (2 bytes)
DATA_texto_18_ja:
	defb 00ah,010h	; 6da1

; ----------------------------------------------------------------------
; DATOS texto_19_ja: Texto 0x19, en japones
;   0x6da3..0x6dae  (11 bytes)
DATA_texto_19_ja:
	defb 0d8h,0b3h,0deh,0a7h,02dh,0b3h,0b2h,0ddh,0c4h,0deh,000h	; 6da3  ....-......

; ----------------------------------------------------------------------
; DATOS texto_1A_ja: Texto 0x1A, en japones
;   0x6dae..0x6db0  (2 bytes)
DATA_texto_1A_ja:
	defb 008h,010h	; 6dae

; ----------------------------------------------------------------------
; DATOS texto_1B_ja: Texto 0x1B, en japones
;   0x6db0..0x6dbe  (14 bytes)
DATA_texto_1B_ja:
	defb 0cch,0d8h,0ddh,0c4h,0a5h,0cch,0a7h,0b2h,0b1h,0ceh,02dh,0bch,0deh,000h	; 6db0  ..........-...

; ----------------------------------------------------------------------
; DATOS texto_7C_ja: Texto 0x7C, en japones
;   0x6dbe..0x6dc8  (10 bytes)
DATA_texto_7C_ja:
	defb 0bah,0deh,02dh,0d9h,0c4h,0deh,0d1h,02dh,0ddh,000h	; 6dbe  ..-....-..

; ----------------------------------------------------------------------
; DATOS texto_7D_ja: Texto 0x7D, en japones
;   0x6dc8..0x6dcd  (5 bytes)
DATA_texto_7D_ja:
	defb 0bdh,0c0h,02dh,0d1h,000h	; 6dc8

; ----------------------------------------------------------------------
; DATOS texto_7E_ja: Texto 0x7E, en japones
;   0x6dcd..0x6dd3  (6 bytes)
DATA_texto_7E_ja:
	defb 0b7h,0ach,0d7h,0d3h,0ddh,000h	; 6dcd

; ----------------------------------------------------------------------
; DATOS texto_7F_ja: Texto 0x7F, en japones
;   0x6dd3..0x6dda  (7 bytes)
DATA_texto_7F_ja:
	defb 0dah,0b2h,0bdh,0c4h,0d8h,0ddh,000h	; 6dd3

; ----------------------------------------------------------------------
; DATOS texto_80_ja: Texto 0x80, en japones
;   0x6dda..0x6dde  (4 bytes)
DATA_texto_80_ja:
	defb 0c0h,0c6h,0bdh,000h	; 6dda

; ----------------------------------------------------------------------
; DATOS texto_81_ja: Texto 0x81, en japones
;   0x6dde..0x6de6  (8 bytes)
DATA_texto_81_ja:
	defb 0c0h,0afh,0bdh,0d9h,0ceh,0afh,0cch,000h	; 6dde  ........

; ----------------------------------------------------------------------
; DATOS texto_82_ja: Texto 0x82, en japones
;   0x6de6..0x6df1  (11 bytes)
DATA_texto_82_ja:
	defb 0d8h,0b3h,0deh,0a7h,02dh,0b3h,0b2h,0ddh,0c4h,0deh,000h	; 6de6  ....-......

; ----------------------------------------------------------------------
; DATOS texto_83_ja: Texto 0x83, en japones
;   0x6df1..0x6df6  (5 bytes)
DATA_texto_83_ja:
	defb 0cch,0d8h,0ddh,0c4h,000h	; 6df1

; ----------------------------------------------------------------------
; DATOS texto_84_ja: Texto 0x84, en japones
;   0x6df6..0x6e09  (19 bytes)
DATA_texto_84_ja:
	defb 00eh,01ch,0bbh,0deh,0b8h,0a5h,0c2h,0a7h,0dbh,0bdh,0edh,020h,0eah,092h,0f8h,0efh	; 6df6  ........... ....
	defb 09dh,0a1h,000h	; 6e06

; ----------------------------------------------------------------------
; DATOS texto_65_ja: Texto 0x65, en japones
;   0x6e09..0x6e14  (11 bytes)
DATA_texto_65_ja:
	defb 009h,010h,099h,092h,099h,0fdh,0e3h,0fdh,00dh,00dh,000h	; 6e09  ...........

; ----------------------------------------------------------------------
; DATOS texto_66_ja: Texto 0x66, en japones
;   0x6e14..0x6e1e  (10 bytes)
DATA_texto_66_ja:
	defb 0c4h,0b0h,0c0h,0d9h,0ceh,0dfh,0b2h,0ddh,0c4h,000h	; 6e14  ..........

; ----------------------------------------------------------------------
; DATOS texto_67_ja: Texto 0x67, en japones
;   0x6e1e..0x6e28  (10 bytes)
DATA_texto_67_ja:
	defb 0b9h,0deh,0b0h,0d1h,0ceh,0dfh,0b2h,0ddh,0c4h,000h	; 6e1e  ..........

; ----------------------------------------------------------------------
; DATOS texto_68_ja: Texto 0x68, en japones
;   0x6e28..0x6e4b  (35 bytes)
DATA_texto_68_ja:
	defb 0d0h,0bch,0ach,0b6h,0d9h,0e9h,094h,0fdh,0eah,0deh,0fdh,086h,00dh,00dh,0e3h,0e6h	; 6e28  ................
	defb 092h,0fah,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0e5h,096h,08fh,0e0h,0a1h	; 6e38  ....... ........
	defb 00dh,00dh,000h	; 6e48

; ----------------------------------------------------------------------
; DATOS texto_69_ja: Texto 0x69, en japones
;   0x6e4b..0x6e6c  (33 bytes)
DATA_texto_69_ja:
	defb 095h,0f2h,0e3h,0deh,0e4h,093h,021h,00dh,00dh,0d0h,0bch,0ach,0b6h,0d9h,0e9h,094h	; 6e4b  ......!.........
	defb 0fdh,0eah,0deh,0fdh,086h,020h,0e4h,0f8h,0f3h,0e4h,0deh,09ch,0e0h,0a1h,00dh,00dh	; 6e5b  ..... ..........
	defb 000h	; 6e6b

; ----------------------------------------------------------------------
; DATOS texto_6A_ja: Texto 0x6A, en japones
;   0x6e6c..0x6ea0  (52 bytes)
DATA_texto_6A_ja:
	defb 0b7h,0bbh,0ddh,0bdh,086h,020h,0f4h,08fh,0e2h,099h,0e0h,0a1h,00dh,00dh,09ch,096h	; 6e6c  ..... ..........
	defb 09ch,0a4h,0d0h,0bch,0ach,0b6h,0d9h,0e9h,094h,0fdh,0eah,0deh,0fdh,086h,00dh,00dh	; 6e7c  ................
	defb 0e9h,09ah,09ch,0e3h,020h,0f3h,0e4h,0deh,08fh,0e3h,097h,0e3h,09ch,0efh,08fh,0e0h	; 6e8c  .... ...........
	defb 0a1h,00dh,00dh,000h	; 6e9c

; ----------------------------------------------------------------------
; DATOS texto_6E_ja: Texto 0x6E, en japones
;   0x6ea0..0x6eac  (12 bytes)
DATA_texto_6E_ja:
	defb 005h,03dh,092h,098h,0e2h,0e3h,0deh,09dh,096h,020h,03fh,000h	; 6ea0  .=....... ?.

; ----------------------------------------------------------------------
; DATOS texto_70_ja: Texto 0x70, en japones
;   0x6eac..0x6ebd  (17 bytes)
DATA_texto_70_ja:
	defb 005h,061h,09ah,0e0h,094h,020h,020h,03ah,020h,020h,020h,020h,020h,020h,020h,020h	; 6eac  .a...  :
	defb 000h	; 6ebc

; ----------------------------------------------------------------------
; DATOS espacios: Veinte espacios sueltos
;   0x6ebd..0x6ed1  (20 bytes)
DATA_espacios:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 6ebd
	defb 020h,020h,020h,020h	; 6ecd

; ----------------------------------------------------------------------
; DATOS texto_71_ja: Texto 0x71, en japones
;   0x6ed1..0x6eed  (28 bytes)
DATA_texto_71_ja:
	defb 005h,06ah,0e1h,096h,0deh,092h,0efh,09dh,0a1h,00dh,0f3h,093h,092h,0e1h,0e4h,0deh	; 6ed1  .j..............
	defb 020h,09ah,0e0h,094h,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,000h	; 6ee1   ...........

; ----------------------------------------------------------------------
; DATOS texto_72_ja: Texto 0x72, en japones
;   0x6eed..0x6f05  (24 bytes)
DATA_texto_72_ja:
	defb 005h,038h,0e1h,096h,0deh,092h,0efh,09dh,0a1h,00dh,00dh,0d8h,0beh,0afh,0c4h,09ch	; 6eed  .8..............
	defb 0e3h,098h,0e0h,0deh,09bh,092h,0a1h,000h	; 6efd  ........

; ----------------------------------------------------------------------
; DATOS texto_73_ja: Texto 0x73, en japones
;   0x6f05..0x6f14  (15 bytes)
DATA_texto_73_ja:
	defb 0e9h,00dh,00dh,0e0h,092h,0f8h,08eh,098h,0e4h,0deh,0eah,0a4h,00dh,00dh,000h	; 6f05  ...............

; ----------------------------------------------------------------------
; DATOS texto_74_ja: Texto 0x74, en japones
;   0x6f14..0x6f21  (13 bytes)
DATA_texto_74_ja:
	defb 0e9h,00dh,00dh,0e1h,09ch,097h,0e4h,0deh,0eah,0a4h,00dh,00dh,000h	; 6f14  .............

; ----------------------------------------------------------------------
; DATOS texto_75_ja: Texto 0x75, en japones
;   0x6f21..0x6f2f  (14 bytes)
DATA_texto_75_ja:
	defb 0e9h,00dh,00dh,099h,0fdh,0f2h,092h,0e4h,0deh,0eah,0a4h,00dh,00dh,000h	; 6f21  ..............

; ----------------------------------------------------------------------
; DATOS texto_76_ja: Texto 0x76, en japones
;   0x6f2f..0x6f3f  (16 bytes)
DATA_texto_76_ja:
	defb 0e9h,00dh,00dh,0ebh,0deh,0fdh,09ch,08eh,093h,0e4h,0deh,0eah,0a4h,00dh,00dh,000h	; 6f2f  ................

; ----------------------------------------------------------------------
; DATOS texto_77_ja: Texto 0x77, en japones
;   0x6f3f..0x6f4e  (15 bytes)
DATA_texto_77_ja:
	defb 0e9h,00dh,00dh,0e0h,092h,097h,08dh,093h,0e4h,0deh,0eah,0a4h,00dh,00dh,000h	; 6f3f  ...............

; ----------------------------------------------------------------------
; DATOS texto_78_ja: Texto 0x78, en japones
;   0x6f4e..0x6f5c  (14 bytes)
DATA_texto_78_ja:
	defb 0e9h,00dh,00dh,0f0h,0f8h,08eh,098h,0e4h,0deh,0eah,0a4h,00dh,00dh,000h	; 6f4e  ..............

; ----------------------------------------------------------------------
; DATOS texto_79_ja: Texto 0x79, en japones
;   0x6f5c..0x6f6b  (15 bytes)
DATA_texto_79_ja:
	defb 0e9h,00dh,00dh,0c1h,0ach,0b0h,0bch,0deh,09dh,093h,0eah,0a4h,00dh,00dh,000h	; 6f5c  ...............

; ----------------------------------------------------------------------
; DATOS texto_7A_ja: Texto 0x7A, en japones
;   0x6f6b..0x6f75  (10 bytes)
DATA_texto_7A_ja:
	defb 0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0e9h,00dh,00dh,000h	; 6f6b  ..........

; ----------------------------------------------------------------------
; DATOS texto_7B_ja: Texto 0x7B, en japones
;   0x6f75..0x6f7e  (9 bytes)
DATA_texto_7B_ja:
	defb 09ch,0deh,08dh,0f3h,0fdh,0e9h,00dh,00dh,000h	; 6f75  .........

; ----------------------------------------------------------------------
; DATOS texto_6C_ja: Texto 0x6C, en japones
;   0x6f7e..0x6f8f  (17 bytes)
DATA_texto_6C_ja:
	defb 004h,056h,0e5h,0efh,094h,086h,020h,092h,0fah,0e3h,098h,0e0h,0deh,09bh,092h,0a1h	; 6f7e  .V.... .........
	defb 000h	; 6f8e

; ----------------------------------------------------------------------
; DATOS texto_1D_ja: Texto 0x1D, en japones
;   0x6f8f..0x6fd6  (71 bytes)
DATA_texto_1D_ja:
	defb 004h,02fh,0bah,0deh,0b0h,0d9h,0c4h,0deh,0d1h,0b0h,0ddh,096h,0f7h,020h,091h,095h	; 6f8f  ./........... ..
	defb 09dh,0deh,092h,09ch,08eh,093h,0e9h,0e2h,094h,086h,00dh,00dh,0e4h,0f8h,091h,099h	; 6f9f  ................
	defb 0deh,0f9h,020h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0f9h,0e9h,0eah,0a4h,00dh	; 6faf  .. .... ........
	defb 00dh,096h,0e9h,09ch,0deh,08eh,096h,0deh,020h,09ch,0fdh,0e0h,0deh,020h,0e4h,097h	; 6fbf  ........ .... ..
	defb 0e0h,0deh,099h,0e0h,0deh,0a1h,000h	; 6fcf

; ----------------------------------------------------------------------
; DATOS texto_1E_ja: Texto 0x1E, en japones
;   0x6fd6..0x6ff3  (29 bytes)
DATA_texto_1E_ja:
	defb 004h,038h,0bah,0deh,0b0h,0d9h,0c4h,0deh,0d1h,0b0h,0ddh,0eah,00dh,00dh,0ech,0deh	; 6fd6  .8..............
	defb 097h,086h,020h,0f3h,08fh,0e0h,020h,0efh,0efh,0e0h,0deh,0a1h,000h	; 6fe6  .. ... ......

; ----------------------------------------------------------------------
; DATOS texto_1F_ja: Texto 0x1F, en japones
;   0x6ff3..0x700b  (24 bytes)
DATA_texto_1F_ja:
	defb 005h,038h,0dah,0b2h,0bdh,0c4h,0d8h,0ddh,0eah,00dh,00dh,0e2h,094h,086h,020h,0e3h	; 6ff3  .8............ .
	defb 0eah,0deh,0e5h,09bh,0e5h,092h,0a1h,000h	; 7003  ........

; ----------------------------------------------------------------------
; DATOS texto_20_ja: Texto 0x20, en japones
;   0x700b..0x701f  (20 bytes)
DATA_texto_20_ja:
	defb 005h,038h,0bdh,0c0h,0b0h,0d1h,0eah,00dh,00dh,099h,0fdh,086h,020h,0fch,0e0h,09bh	; 700b  .8.......... ...
	defb 0e5h,092h,0a1h,000h	; 701b

; ----------------------------------------------------------------------
; DATOS texto_21_ja: Texto 0x21, en japones
;   0x701f..0x7041  (34 bytes)
DATA_texto_21_ja:
	defb 005h,038h,0c0h,0afh,0bdh,0d9h,0ceh,0afh,0cch,0eah,00dh,00dh,0bch,0deh,0aeh,0b0h	; 701f  .8..............
	defb 0a5h,0bdh,0c3h,0a8h,0afh,0b8h,086h,020h,0f3h,08fh,0e0h,020h,0efh,0efh,0e0h,0deh	; 702f  ....... ... ....
	defb 0a1h,000h	; 703f

; ----------------------------------------------------------------------
; DATOS texto_22_ja: Texto 0x22, en japones
;   0x7041..0x705e  (29 bytes)
DATA_texto_22_ja:
	defb 005h,038h,0c0h,0afh,0bdh,0d9h,0ceh,0afh,0cch,0eah,00dh,00dh,0bdh,0d8h,0ddh,0b8h	; 7041  .8..............
	defb 0deh,086h,020h,0f3h,08fh,0e0h,020h,0efh,0efh,0e0h,0deh,0a1h,000h	; 7051  .. ... ......

; ----------------------------------------------------------------------
; DATOS texto_23_ja: Texto 0x23, en japones
;   0x705e..0x707c  (30 bytes)
DATA_texto_23_ja:
	defb 003h,02fh,0fch,0e0h,09fh,093h,0e4h,020h,09dh,0f9h,0e4h,00dh,00dh,0e2h,094h,096h	; 705e  ./..... ........
	defb 0f7h,020h,0eeh,0e9h,093h,096h,0deh,020h,0f3h,094h,0e0h,0e2h,0a1h,000h	; 706e  . ..... ......

; ----------------------------------------------------------------------
; DATOS texto_24_ja: Texto 0x24, en japones
;   0x707c..0x708c  (16 bytes)
DATA_texto_24_ja:
	defb 005h,038h,09dh,0e3h,0f9h,020h,0b1h,0b2h,0c3h,0d1h,0eah,020h,0e5h,092h,0a1h,000h	; 707c  .8... ..... ....

; ----------------------------------------------------------------------
; DATOS texto_25_ja: Texto 0x25, en japones
;   0x708c..0x709d  (17 bytes)
DATA_texto_25_ja:
	defb 005h,038h,0e2h,096h,094h,0f9h,020h,0b1h,0b2h,0c3h,0d1h,0eah,020h,0e5h,092h,0a1h	; 708c  .8.... ..... ...
	defb 000h	; 709c

; ----------------------------------------------------------------------
; DATOS texto_27_ja: Texto 0x27, en japones
;   0x709d..0x70ad  (16 bytes)
DATA_texto_27_ja:
	defb 005h,038h,0e4h,0fah,0f9h,020h,0b1h,0b2h,0c3h,0d1h,0eah,020h,0e5h,092h,0a1h,000h	; 709d  .8... ..... ....

; ----------------------------------------------------------------------
; DATOS texto_26_ja: Texto 0x26, en japones
;   0x70ad..0x70c5  (24 bytes)
DATA_texto_26_ja:
	defb 005h,038h,0eeh,096h,0e9h,020h,0ebh,0e4h,0e6h,020h,0fch,0e0h,09dh,020h,0b1h,0b2h	; 70ad  .8... ... ... ..
	defb 0c3h,0d1h,0eah,020h,0e5h,092h,0a1h,000h	; 70bd  ... ....

; ----------------------------------------------------------------------
; DATOS texto_29_ja: Texto 0x29, en japones
;   0x70c5..0x70f3  (46 bytes)
DATA_texto_29_ja:
	defb 004h,038h,0eeh,0fdh,0e4h,093h,0e6h,020h,0e2h,096h,093h,0e5h,0f7h,020h,0bdh,0cdh	; 70c5  .8..... ..... ..
	defb 0dfh,02dh,0bdh,0b7h,02dh,00dh,00dh,0f4h,0f2h,0f9h,0e5h,0f7h,020h,045h,053h,043h	; 70d5  .-..-....... ESC
	defb 0b7h,02dh,086h,020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,000h	; 70e5  .-. ..........

; ----------------------------------------------------------------------
; DATOS texto_2A_ja: Texto 0x2A, en japones
;   0x70f3..0x7111  (30 bytes)
DATA_texto_2A_ja:
	defb 004h,02fh,0cfh,0b7h,0deh,0b3h,0bdh,0e9h,0e2h,094h,0e6h,020h,09bh,0fch,0f9h,0e4h	; 70f3  ./......... ....
	defb 00dh,00dh,0e3h,0e6h,020h,0f4h,099h,0e4h,0deh,086h,09ch,0e0h,0a1h,000h	; 7103  .... .........

; ----------------------------------------------------------------------
; DATOS texto_2B_ja: Texto 0x2B, en japones
;   0x7111..0x7138  (39 bytes)
DATA_texto_2B_ja:
	defb 004h,02fh,0e2h,094h,096h,0f7h,020h,0e0h,0e1h,0e9h,0eeh,0deh,0f9h,020h,091h,095h	; 7111  ./.... ...... ..
	defb 092h,020h,0eeh,0e9h,093h,0e3h,0deh,00dh,00dh,093h,0e3h,0deh,0e6h,020h,0f4h,099h	; 7121  . ........... ..
	defb 0e4h,0deh,086h,09ch,0e0h,0a1h,000h	; 7131

; ----------------------------------------------------------------------
; DATOS texto_2C_ja: Texto 0x2C, en japones
;   0x7138..0x715b  (35 bytes)
DATA_texto_2C_ja:
	defb 004h,038h,0b7h,0ach,0d7h,0b8h,0c0h,0b0h,0eah,020h,09ch,0fdh,0e3h,0deh,092h,0f9h	; 7138  .8....... ......
	defb 0e9h,0e3h,0deh,00dh,00dh,0b1h,0b2h,0c3h,0d1h,086h,020h,093h,099h,0e4h,0f7h,0e5h	; 7148  .......... .....
	defb 092h,0a1h,000h	; 7158

; ----------------------------------------------------------------------
; DATOS texto_2D_ja: Texto 0x2D, en japones
;   0x715b..0x716b  (16 bytes)
DATA_texto_2D_ja:
	defb 003h,041h,0f3h,0e3h,0e5h,092h,0a4h,0f3h,0e1h,09dh,097h,0deh,0e0h,0deh,0a1h,000h	; 715b  .A..............

; ----------------------------------------------------------------------
; DATOS texto_2F_ja: Texto 0x2F, en japones
;   0x716b..0x718e  (35 bytes)
DATA_texto_2F_ja:
	defb 004h,038h,0dah,0b2h,0bdh,0c4h,0d8h,0ddh,0eah,020h,0cah,0dfh,0b0h,0c3h,0a8h,0b0h	; 716b  .8....... ......
	defb 0e9h,020h,0efh,094h,034h,0e6h,0fdh,0e9h,00dh,00dh,0e5h,096h,0e6h,020h,092h,0e5h	; 717b  . ..4........ ..
	defb 092h,0a1h,000h	; 718b

; ----------------------------------------------------------------------
; DATOS texto_30_ja: Texto 0x30, en japones
;   0x718e..0x71bb  (45 bytes)
DATA_texto_30_ja:
	defb 004h,02fh,0cah,0dfh,0b0h,0c3h,0a8h,0b0h,0e9h,020h,0efh,094h,034h,0e6h,0fdh,0eah	; 718e  ./....... ..4...
	defb 00dh,00dh,0e0h,0deh,0fah,0f3h,020h,091h,095h,09dh,0deh,092h,09ch,08eh,093h,0e9h	; 719e  ...... .........
	defb 0e2h,094h,086h,00dh,00dh,0f3h,08fh,0e3h,092h,0e5h,092h,0a1h,000h	; 71ae  .............

; ----------------------------------------------------------------------
; DATOS texto_31_ja: Texto 0x31, en japones
;   0x71bb..0x71ed  (50 bytes)
DATA_texto_31_ja:
	defb 004h,038h,0cah,0dfh,0b0h,0c3h,0a8h,0b0h,0e9h,020h,09eh,0fdh,0e4h,093h,0e6h,020h	; 71bb  .8....... .....
	defb 0e3h,0deh,0e5h,099h,0fah,0eah,0deh,0a4h,00dh,00dh,0dah,0b2h,0bdh,0c4h,0d8h,0ddh	; 71cb  ................
	defb 0eah,020h,09ah,0e9h,09ch,0deh,08dh,0f3h,0fdh,086h,020h,0e2h,096h,094h,0e5h,092h	; 71db  . ........ .....
	defb 0a1h,000h	; 71eb

; ----------------------------------------------------------------------
; DATOS texto_32_ja: Texto 0x32, en japones
;   0x71ed..0x720a  (29 bytes)
DATA_texto_32_ja:
	defb 003h,032h,0cfh,0b7h,0deh,0b3h,0bdh,0e9h,0e2h,094h,0eah,0a4h,092h,0efh,0eah,020h	; 71ed  .2.............
	defb 0e5h,0e6h,0f3h,020h,0e1h,096h,0f7h,096h,0deh,0e5h,092h,0a1h,000h	; 71fd  ... .........

; ----------------------------------------------------------------------
; DATOS texto_33_ja: Texto 0x33, en japones
;   0x720a..0x722b  (33 bytes)
DATA_texto_33_ja:
	defb 005h,029h,091h,095h,09dh,0deh,092h,09ch,08eh,093h,0e9h,0e2h,094h,0eah,0a4h,092h	; 720a  .)..............
	defb 0efh,0eah,00dh,00dh,0e5h,0e6h,0f3h,020h,0e1h,096h,0f7h,096h,0deh,0e5h,092h,0a1h	; 721a  ....... ........
	defb 000h	; 722a

; ----------------------------------------------------------------------
; DATOS texto_34_ja: Texto 0x34, en japones
;   0x722b..0x7246  (27 bytes)
DATA_texto_34_ja:
	defb 003h,038h,0c0h,0afh,0bdh,0d9h,0ceh,0afh,0cch,0eah,020h,0fch,0e5h,086h,020h,0f0h	; 722b  .8........ ... .
	defb 0e2h,099h,0e3h,020h,0eah,09dh,0deh,09ch,0e0h,0a1h,000h	; 723b  ... .......

; ----------------------------------------------------------------------
; DATOS texto_86_ja: Texto 0x86, en japones
;   0x7246..0x725a  (20 bytes)
DATA_texto_86_ja:
	defb 004h,038h,0e0h,097h,0e3h,0deh,020h,097h,09dh,0deh,096h,0deh,096h,092h,0ech,098h	; 7246  .8.... .........
	defb 09ch,0e0h,0a1h,000h	; 7256

; ----------------------------------------------------------------------
; DATOS texto_87_ja: Texto 0x87, en japones
;   0x725a..0x7279  (31 bytes)
DATA_texto_87_ja:
	defb 005h,038h,0e4h,095h,098h,0e3h,0deh,020h,099h,092h,0eeh,093h,0cdh,0deh,0d9h,096h	; 725a  .8..... ........
	defb 0deh,00dh,00dh,0e5h,0f9h,0e9h,096h,0deh,020h,097h,09ah,094h,0f9h,0a1h,000h	; 726a  ........ ......

; ----------------------------------------------------------------------
; DATOS texto_35_ja: Texto 0x35, en japones
;   0x7279..0x72a3  (42 bytes)
DATA_texto_35_ja:
	defb 003h,038h,0d8h,0b3h,0deh,0a7h,0b0h,0b3h,0a8h,0ddh,0c4h,0deh,0eah,020h,020h,0bah	; 7279  .8...........  .
	defb 0deh,0b0h,0d9h,0c4h,0deh,0d1h,0b0h,0ddh,086h,00dh,00dh,0efh,0f3h,0f9h,0e0h,0f2h	; 7289  ................
	defb 0e6h,020h,0efh,094h,0e6h,0e3h,0deh,0e0h,0a1h,000h	; 7299  . ........

; ----------------------------------------------------------------------
; DATOS texto_36_ja: Texto 0x36, en japones
;   0x72a3..0x72be  (27 bytes)
DATA_texto_36_ja:
	defb 003h,038h,0ceh,0dfh,0b0h,0bch,0aeh,0ddh,0e3h,0deh,020h,092h,098h,0f7h,096h,020h	; 72a3  .8........ ....
	defb 097h,09dh,0deh,096h,0deh,0e5h,095h,08fh,0e0h,0a1h,000h	; 72b3  ...........

; ----------------------------------------------------------------------
; DATOS texto_37_ja: Texto 0x37, en japones
;   0x72be..0x72d5  (23 bytes)
DATA_texto_37_ja:
	defb 004h,041h,09dh,09ah,09ch,020h,0e2h,0f6h,098h,0e5h,08fh,0e0h,0f6h,093h,0e5h,020h	; 72be  .A... .........
	defb 097h,096h,0deh,09dh,0f9h,0a1h,000h	; 72ce

; ----------------------------------------------------------------------
; DATOS texto_38_ja: Texto 0x38, en japones
;   0x72d5..0x72e6  (17 bytes)
DATA_texto_38_ja:
	defb 004h,038h,0d3h,0ddh,0bdh,0c0h,0b0h,0eah,020h,095h,09fh,098h,0e5h,08fh,0e0h,0a1h	; 72d5  .8...... .......
	defb 000h	; 72e5

; ----------------------------------------------------------------------
; DATOS texto_39_ja: Texto 0x39, en japones
;   0x72e6..0x72fc  (22 bytes)
DATA_texto_39_ja:
	defb 004h,041h,09ch,0deh,09ch,0fdh,096h,0deh,020h,0fch,092h,0e3h,097h,0e0h,020h,097h	; 72e6  .A...... ..... .
	defb 096h,0deh,09dh,0f9h,0a1h,000h	; 72f6

; ----------------------------------------------------------------------
; DATOS texto_3A_ja: Texto 0x3A, en japones
;   0x72fc..0x7322  (38 bytes)
DATA_texto_3A_ja:
	defb 004h,038h,0d8h,0ddh,0b8h,0deh,086h,020h,09dh,0f9h,0e4h,0a4h,0efh,094h,0f6h,0f8h	; 72fc  .8..... ........
	defb 00dh,00dh,09ch,0deh,09ch,0fdh,096h,0deh,020h,0fch,092h,0e3h,097h,0e0h,020h,097h	; 730c  ........ ..... .
	defb 096h,0deh,09dh,0f9h,0a1h,000h	; 731c

; ----------------------------------------------------------------------
; DATOS texto_3B_ja: Texto 0x3B, en japones
;   0x7322..0x733b  (25 bytes)
DATA_texto_3B_ja:
	defb 0eah,00dh,00dh,09ah,0e9h,0b1h,0b2h,0c3h,0d1h,086h,020h,0e2h,096h,093h,09ah,0e4h	; 7322  .......... .....
	defb 0eah,020h,0e3h,0deh,097h,0e5h,092h,0a1h,000h	; 7332  . .......

; ----------------------------------------------------------------------
; DATOS texto_3C_ja: Texto 0x3C, en japones
;   0x733b..0x736c  (49 bytes)
DATA_texto_3C_ja:
	defb 004h,02fh,0c4h,0deh,0d7h,0bah,0deh,0ddh,0e9h,020h,09dh,0f0h,096h,0a5h,0a5h,0a5h	; 733b  ./....... ......
	defb 00dh,00dh,09ah,09ah,0e3h,0deh,020h,0b9h,0deh,0b0h,0d1h,0e9h,020h,0beh,0b0h,0cch	; 734b  ...... ..... ...
	defb 0deh,0a4h,0dbh,0b0h,0c4h,0deh,0eah,00dh,00dh,0e3h,0deh,097h,0efh,09eh,0fdh,0a1h	; 735b  ................
	defb 000h	; 736b

; ----------------------------------------------------------------------
; DATOS texto_3D_ja: Texto 0x3D, en japones
;   0x736c..0x738c  (32 bytes)
DATA_texto_3D_ja:
	defb 004h,038h,0dah,0b2h,0bdh,0c4h,0d8h,0ddh,0eah,00dh,00dh,09ah,0e9h,09ch,0deh,08dh	; 736c  .8..............
	defb 0f3h,0fdh,086h,020h,0e2h,096h,093h,020h,0f6h,093h,092h,086h,09dh,0f9h,0a1h,000h	; 737c  ... ... ........

; ----------------------------------------------------------------------
; DATOS texto_3E_ja: Texto 0x3E, en japones
;   0x738c..0x7393  (7 bytes)
DATA_texto_3E_ja:
	defb 003h,010h,0d2h,0c6h,0adh,0b0h,000h	; 738c

; ----------------------------------------------------------------------
; DATOS texto_3F_ja: Texto 0x3F, en japones
;   0x7393..0x73a0  (13 bytes)
DATA_texto_3F_ja:
	defb 003h,019h,0cbh,0b0h,0dbh,0b0h,086h,020h,094h,0f7h,0ech,0deh,000h	; 7393  ....... .....

; ----------------------------------------------------------------------
; DATOS texto_40_ja: Texto 0x40, en japones
;   0x73a0..0x73b3  (19 bytes)
DATA_texto_40_ja:
	defb 003h,022h,0efh,0eeh,093h,0e2h,096h,092h,0e9h,020h,0efh,0eeh,093h,086h,020h,096h	; 73a0  ."....... .... .
	defb 099h,0f9h,000h	; 73b0

; ----------------------------------------------------------------------
; DATOS texto_41_ja: Texto 0x41, en japones
;   0x73b3..0x73c4  (17 bytes)
DATA_texto_41_ja:
	defb 003h,02bh,09fh,093h,0f8h,08eh,0e9h,020h,0efh,0eeh,093h,086h,020h,096h,099h,0f9h	; 73b3  .+..... .... ...
	defb 000h	; 73c3

; ----------------------------------------------------------------------
; DATOS texto_42_ja: Texto 0x42, en japones
;   0x73c4..0x73ca  (6 bytes)
DATA_texto_42_ja:
	defb 003h,034h,0e2h,096h,093h,000h	; 73c4

; ----------------------------------------------------------------------
; DATOS texto_43_ja: Texto 0x43, en japones
;   0x73ca..0x73cf  (5 bytes)
DATA_texto_43_ja:
	defb 003h,03dh,0e4h,0f9h,000h	; 73ca

; ----------------------------------------------------------------------
; DATOS texto_44_ja: Texto 0x44, en japones
;   0x73cf..0x73d5  (6 bytes)
DATA_texto_44_ja:
	defb 003h,046h,0fch,0e0h,09dh,000h	; 73cf

; ----------------------------------------------------------------------
; DATOS texto_45_ja: Texto 0x45, en japones
;   0x73d5..0x73db  (6 bytes)
DATA_texto_45_ja:
	defb 003h,04fh,09dh,0e3h,0f9h,000h	; 73d5

; ----------------------------------------------------------------------
; DATOS texto_46_ja: Texto 0x46, en japones
;   0x73db..0x73e4  (9 bytes)
DATA_texto_46_ja:
	defb 003h,058h,0beh,0b0h,0cch,0deh,09dh,0f9h,000h	; 73db  .X.......

; ----------------------------------------------------------------------
; DATOS texto_47_ja: Texto 0x47, en japones
;   0x73e4..0x73f9  (21 bytes)
DATA_texto_47_ja:
	defb 003h,061h,0beh,0b0h,0cch,0deh,09ch,0e0h,020h,0b9h,0deh,0b0h,0d1h,086h,020h,0eah	; 73e4  .a...... ..... .
	defb 09ch,0deh,0f2h,0f9h,000h	; 73f4

; ----------------------------------------------------------------------
; DATOS texto_48_ja: Texto 0x48, en japones
;   0x73f9..0x73ff  (6 bytes)
DATA_texto_48_ja:
	defb 003h,06ah,0bdh,0bah,0b1h,000h	; 73f9

; ----------------------------------------------------------------------
; DATOS texto_49_ja: Texto 0x49, en japones
;   0x73ff..0x7401  (2 bytes)
DATA_texto_49_ja:
	defb 003h,073h	; 73ff

; ----------------------------------------------------------------------
; DATOS texto_4A_ja: Texto 0x4A, en japones
;   0x7401..0x740c  (11 bytes)
DATA_texto_4A_ja:
	defb 0d2h,0c6h,0adh,0b0h,096h,0f7h,020h,0e3h,0deh,0f9h,000h	; 7401  ...... ....

; ----------------------------------------------------------------------
; DATOS texto_4B_ja: Texto 0x4B, en japones
;   0x740c..0x741d  (17 bytes)
DATA_texto_4B_ja:
	defb 003h,010h,0efh,0eeh,093h,0e2h,096h,092h,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,00dh	; 740c  ......... ......
	defb 000h	; 741c

; ----------------------------------------------------------------------
; DATOS texto_4C_ja: Texto 0x4C, en japones
;   0x741d..0x7422  (5 bytes)
DATA_texto_4C_ja:
	defb 0c1h,0ach,0b0h,0d1h,000h	; 741d

; ----------------------------------------------------------------------
; DATOS texto_4D_ja: Texto 0x4D, en japones
;   0x7422..0x7428  (6 bytes)
DATA_texto_4D_ja:
	defb 0bdh,0d8h,0b0h,0cch,0dfh,000h	; 7422

; ----------------------------------------------------------------------
; DATOS texto_4E_ja: Texto 0x4E, en japones
;   0x7428..0x7433  (11 bytes)
DATA_texto_4E_ja:
	defb 0cfh,0bch,0deh,0afh,0b8h,0a5h,0d0h,0bbh,0b2h,0d9h,000h	; 7428  ...........

; ----------------------------------------------------------------------
; DATOS texto_4F_ja: Texto 0x4F, en japones
;   0x7433..0x7439  (6 bytes)
DATA_texto_4F_ja:
	defb 0b3h,0b4h,0afh,0cch,0deh,000h	; 7433

; ----------------------------------------------------------------------
; DATOS texto_50_ja: Texto 0x50, en japones
;   0x7439..0x7447  (14 bytes)
DATA_texto_50_ja:
	defb 0c3h,0deh,0a8h,0c3h,0a8h,0b8h,0c4h,0a5h,0cfh,0bch,0deh,0afh,0b8h,000h	; 7439  ..............

; ----------------------------------------------------------------------
; DATOS texto_51_ja: Texto 0x51, en japones
;   0x7447..0x745a  (19 bytes)
DATA_texto_51_ja:
	defb 0c3h,0deh,0a8h,0c3h,0a8h,0b8h,0c4h,0a5h,0b2h,0ddh,0b3h,0deh,0a8h,0bch,0deh,0cch	; 7447  ................
	defb 0deh,0d9h,000h	; 7457

; ----------------------------------------------------------------------
; DATOS texto_52_ja: Texto 0x52, en japones
;   0x745a..0x7466  (12 bytes)
DATA_texto_52_ja:
	defb 0cch,0a7h,0b2h,0c5h,0d9h,0a5h,0bdh,0c4h,0d7h,0b2h,0b8h,000h	; 745a  ............

; ----------------------------------------------------------------------
; DATOS texto_53_ja: Texto 0x53, en japones
;   0x7466..0x7473  (13 bytes)
DATA_texto_53_ja:
	defb 0cah,0deh,0b0h,0c6h,0ddh,0b8h,0deh,0a5h,0cah,0ddh,0bdh,0deh,000h	; 7466  .............

; ----------------------------------------------------------------------
; DATOS texto_54_ja: Texto 0x54, en japones
;   0x7473..0x7482  (15 bytes)
DATA_texto_54_ja:
	defb 003h,010h,09fh,093h,0f8h,08eh,0e9h,020h,09ch,0deh,08dh,0f3h,0fdh,00dh,000h	; 7473  ....... .......

; ----------------------------------------------------------------------
; DATOS texto_55_ja: Texto 0x55, en japones
;   0x7482..0x7490  (14 bytes)
DATA_texto_55_ja:
	defb 0b7h,0adh,0b1h,0a5h,0d7h,0b2h,0c4h,0a5h,0b3h,0b0h,0ddh,0bdh,0deh,000h	; 7482  ..............

; ----------------------------------------------------------------------
; DATOS texto_56_ja: Texto 0x56, en japones
;   0x7490..0x74a4  (20 bytes)
DATA_texto_56_ja:
	defb 0cch,0dfh,0dbh,0c3h,0b8h,0bch,0aeh,0ddh,0a5h,0cch,0dbh,0d1h,0a5h,0b2h,0b0h,0b3h	; 7490  ................
	defb 0deh,0a8h,0d9h,000h	; 74a0

; ----------------------------------------------------------------------
; DATOS texto_57_ja: Texto 0x57, en japones
;   0x74a4..0x74b2  (14 bytes)
DATA_texto_57_ja:
	defb 0cch,0a7h,0b2h,0ddh,0c4h,0deh,0a5h,0c4h,0d7h,0afh,0cch,0dfh,0bdh,000h	; 74a4  ..............

; ----------------------------------------------------------------------
; DATOS texto_58_ja: Texto 0x58, en japones
;   0x74b2..0x74be  (12 bytes)
DATA_texto_58_ja:
	defb 0ceh,0b0h,0d9h,0c4h,0deh,0a5h,0cah,0dfh,0b0h,0bfh,0ddh,000h	; 74b2  ............

; ----------------------------------------------------------------------
; DATOS texto_59_ja: Texto 0x59, en japones
;   0x74be..0x74cd  (15 bytes)
DATA_texto_59_ja:
	defb 0bdh,0cbh,0dfh,0d8h,0c1h,0adh,0d8h,0b1h,0d9h,0a5h,0cah,0ddh,0cfh,0b0h,000h	; 74be  ...............

; ----------------------------------------------------------------------
; DATOS texto_5A_ja: Texto 0x5A, en japones
;   0x74cd..0x74d4  (7 bytes)
DATA_texto_5A_ja:
	defb 0cch,0dfh,0dah,0b2h,0d4h,0b0h,000h	; 74cd

; ----------------------------------------------------------------------
; DATOS texto_5B_ja: Texto 0x5B, en japones
;   0x74d4..0x74e5  (17 bytes)
DATA_texto_5B_ja:
	defb 0b7h,0adh,0b1h,0a5h,0b8h,0d8h,0c3h,0a8h,0b6h,0d9h,0a5h,0b3h,0b0h,0ddh,0bdh,0deh	; 74d4  ................
	defb 000h	; 74e4

; ----------------------------------------------------------------------
; DATOS texto_5C_ja: Texto 0x5C, en japones
;   0x74e5..0x74f0  (11 bytes)
DATA_texto_5C_ja:
	defb 0dah,0b2h,0bdh,0deh,0a5h,0c3h,0deh,0afh,0c4h,0deh,000h	; 74e5  ...........

; ----------------------------------------------------------------------
; DATOS texto_5D_ja: Texto 0x5D, en japones
;   0x74f0..0x7503  (19 bytes)
DATA_texto_5D_ja:
	defb 0c3h,0deh,0cch,0dah,0b8h,0c4h,0a5h,0c4h,0deh,0d7h,0bah,0deh,0ddh,0a5h,0cch,0deh	; 74f0  ................
	defb 0dah,0bdh,000h	; 7500

; ----------------------------------------------------------------------
; DATOS texto_A9_ja: Texto 0xA9, en japones
;   0x7503..0x750e  (11 bytes)
DATA_texto_A9_ja:
	defb 009h,010h,0cah,0b2h,020h,0bdh,0bah,0b1h,00dh,00dh,000h	; 7503  .... ......

; ----------------------------------------------------------------------
; DATOS texto_vacio_2: Otro texto vacio
;   0x750e..0x7512  (4 bytes)
DATA_texto_vacio_2:
	defb 003h,022h,000h,000h	; 750e

; ----------------------------------------------------------------------
; DATOS texto_5E_ja: Texto 0x5E, en japones
;   0x7512..0x7519  (7 bytes)
DATA_texto_5E_ja:
	defb 003h,010h,0e2h,096h,093h,00dh,000h	; 7512

; ----------------------------------------------------------------------
; DATOS texto_5F_ja: Texto 0x5F, en japones
;   0x7519..0x7520  (7 bytes)
DATA_texto_5F_ja:
	defb 003h,010h,09dh,0e3h,0f9h,00dh,000h	; 7519

; ----------------------------------------------------------------------
; DATOS texto_60_ja: Texto 0x60, en japones
;   0x7520..0x7526  (6 bytes)
DATA_texto_60_ja:
	defb 003h,010h,0e4h,0f9h,00dh,000h	; 7520

; ----------------------------------------------------------------------
; DATOS texto_61_ja: Texto 0x61, en japones
;   0x7526..0x752d  (7 bytes)
DATA_texto_61_ja:
	defb 003h,010h,0fch,0e0h,09dh,00dh,000h	; 7526

; ----------------------------------------------------------------------
; DATOS texto_62_ja: Texto 0x62, en japones
;   0x752d..0x753e  (17 bytes)
DATA_texto_62_ja:
	defb 003h,010h,020h,020h,020h,020h,020h,020h,020h,020h,0bdh,020h,0bah,020h,0b1h,00dh	; 752d  ..        . . ..
	defb 000h	; 753d

; ----------------------------------------------------------------------
; DATOS texto_63_ja: Texto 0x63, en japones
;   0x753e..0x75c3  (133 bytes)
DATA_texto_63_ja:
	defb 020h,020h,020h,020h,020h,020h,0f4h,08fh,0e2h,099h,0e0h,0d3h,0ddh,0bdh,0c0h,0b0h	; 753e        ..........
	defb 00dh,0cah,0deh,0b1h,0bdh,0deh,020h,020h,020h,020h,020h,020h,020h,0ceh,0deh,0bbh	; 754e  ......       ...
	defb 0deh,0b8h,00dh,0c4h,0dbh,0b0h,0d9h,020h,020h,020h,020h,020h,020h,020h,020h,0dah	; 755e  .......        .
	defb 0b2h,0bdh,00dh,0f5h,093h,0fah,092h,020h,020h,020h,020h,020h,020h,020h,020h,0d7h	; 756e  .......        .
	defb 02dh,0bch,0deh,0b1h,0b6h,0deh,0b0h,00dh,0b1h,0b6h,0deh,0b0h,020h,020h,020h,020h	; 757e  -...........
	defb 020h,020h,020h,020h,0e6h,0fdh,099h,0deh,0fdh,00dh,0bdh,0cah,0dfh,0b2h,0c0h,0deh	; 758e      ............
	defb 02dh,020h,020h,020h,020h,020h,0d0h,0c6h,0c4h,0deh,0d7h,0bah,0deh,0ddh,00dh,00dh	; 759e  -     ..........
	defb 09eh,0fdh,0e4h,093h,0e3h,0deh,0e9h,00dh,0cah,0dfh,0b0h,0c3h,0a8h,0b0h,099h,092h	; 75ae  ................
	defb 099h,0fdh,0e3h,0fdh,000h	; 75be

; ----------------------------------------------------------------------
; DATOS texto_64_ja: Texto 0x64, en japones
;   0x75c3..0x768d  (202 bytes)
DATA_texto_64_ja:
	defb 003h,019h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,04dh	; 75c3  ..             M
	defb 069h,06eh,020h,020h,020h,020h,04dh,061h,078h,00dh,0e0h,092h,0f8h,08eh,098h,0e4h	; 75d3  in    Max.......
	defb 0deh,020h,020h,020h,020h,020h,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 75e3  .      {||||||||
	defb 07dh,00dh,0e1h,09ch,097h,0e4h,0deh,020h,020h,020h,020h,020h,020h,020h,020h,07bh	; 75f3  }......        {
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,00dh,099h,0fdh,0f2h,092h,0e4h,0deh	; 7603  ||||||||}.......
	defb 020h,020h,020h,020h,020h,020h,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 7613         {||||||||
	defb 07dh,00dh,0ebh,0deh,0fdh,09ch,08eh,093h,0e4h,0deh,020h,020h,020h,020h,020h,07bh	; 7623  }.........     {
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,00dh,0e0h,092h,097h,08dh,093h,0e4h	; 7633  ||||||||}.......
	defb 0deh,020h,020h,020h,020h,020h,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 7643  .      {||||||||
	defb 07dh,00dh,0f0h,0f8h,08eh,098h,0e4h,0deh,020h,020h,020h,020h,020h,020h,020h,07bh	; 7653  }.......       {
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,00dh,00dh,0cbh,0afh,0c4h,0ceh,0dfh	; 7663  ||||||||}.......
	defb 0b2h,0ddh,0c4h,020h,020h,020h,020h,020h,07bh,07ch,07ch,07ch,07ch,07ch,07ch,07ch	; 7673  ...     {|||||||
	defb 07ch,07dh,00dh,00dh,09fh,093h,0ebh,0deh,03ah,000h	; 7683  |}......:.

; ----------------------------------------------------------------------
; DATOS texto_AA_en: Texto 0xAA, en ingles
;   0x768d..0x76a3  (22 bytes)
DATA_texto_AA_en:
	defb 003h,019h,020h,020h,020h,0e6h,0eeh,0fdh,09ah,0deh,00dh,028h,04ah,041h,050h,041h	; 768d  ..   ......(JAPA
	defb 04eh,045h,053h,045h,029h,000h	; 769d

; ----------------------------------------------------------------------
; DATOS texto_AB_en: Texto 0xAB, en ingles
;   0x76a3..0x76b7  (20 bytes)
DATA_texto_AB_en:
	defb 00fh,019h,020h,020h,020h,094h,092h,09ah,0deh,00dh,028h,045h,04eh,047h,04ch,049h	; 76a3  ..   .....(ENGLI
	defb 053h,048h,029h,000h	; 76b3

; ----------------------------------------------------------------------
; DATOS texto_AC_en: Texto 0xAC, en ingles
;   0x76b7..0x76c2  (11 bytes)
DATA_texto_AC_en:
	defb 003h,034h,053h,04fh,055h,04eh,044h,020h,04fh,04eh,000h	; 76b7  .4SOUND ON.

; ----------------------------------------------------------------------
; DATOS texto_AD_en: Texto 0xAD, en ingles
;   0x76c2..0x76ce  (12 bytes)
DATA_texto_AD_en:
	defb 00fh,034h,053h,04fh,055h,04eh,044h,020h,04fh,046h,046h,000h	; 76c2  .4SOUND OFF.

; ----------------------------------------------------------------------
; DATOS texto_AE_en: Texto 0xAE, en ingles
;   0x76ce..0x76dc  (14 bytes)
DATA_texto_AE_en:
	defb 003h,046h,0c0h,0b2h,0c4h,0d9h,096h,0deh,0f2h,0fdh,086h,0f0h,0f9h,000h	; 76ce  .F............

; ----------------------------------------------------------------------
; DATOS texto_AF_en: Texto 0xAF, en ingles
;   0x76dc..0x76eb  (15 bytes)
DATA_texto_AF_en:
	defb 00fh,046h,0c0h,0b2h,0c4h,0d9h,096h,0deh,0f2h,0fdh,086h,0f0h,0e5h,092h,000h	; 76dc  .F.............

; ----------------------------------------------------------------------
; DATOS texto_B0_en: Texto 0xB0, en ingles
;   0x76eb..0x76ff  (20 bytes)
DATA_texto_B0_en:
	defb 006h,061h,0bdh,0edh,0dfh,0b0h,0bdh,0b7h,0b0h,086h,020h,095h,09ch,0e3h,098h,0e0h	; 76eb  .a........ .....
	defb 0deh,09bh,092h,000h	; 76fb

; ----------------------------------------------------------------------
; DATOS texto_sin_uso: «Hit Space To Start», que no esta en la tabla
;   0x76ff..0x7712  (19 bytes)
DATA_texto_sin_uso:
	defb 048h,069h,074h,020h,053h,070h,061h,063h,065h,020h,054h,06fh,020h,053h,074h,061h,072h,074h,000h	; 76ff  Hit Space To Start.

; ----------------------------------------------------------------------
; DATOS texto_88_ja: Texto 0x88, en japones
;   0x7712..0x772b  (25 bytes)
DATA_texto_88_ja:
	defb 00dh,0c1h,0ach,0b0h,0bch,0deh,09dh,093h,020h,020h,020h,020h,020h,020h,07bh,07ch	; 7712  ........      {|
	defb 07ch,07ch,07ch,07ch,07ch,07ch,07ch,07dh,000h	; 7722  |||||||}.

; ----------------------------------------------------------------------
; DATOS texto_85_ja: Texto 0x85, en japones
;   0x772b..0x7741  (22 bytes)
DATA_texto_85_ja:
	defb 003h,038h,020h,020h,0cah,0dfh,0b0h,0c3h,0a8h,0b0h,0eah,020h,0e0h,097h,086h,020h	; 772b  .8  ....... ...
	defb 0f0h,0e2h,099h,0e0h,0a1h,000h	; 773b

; ----------------------------------------------------------------------
; DATOS texto_6D_ja: Texto 0x6D, en japones
;   0x7741..0x7797  (86 bytes)
DATA_texto_6D_ja:
	defb 003h,022h,020h,020h,020h,020h,020h,020h,020h,020h,095h,0f2h,0e3h,0deh,0e4h,093h	; 7741  ."        ......
	defb 021h,00dh,00dh,097h,0f0h,0eah,020h,0d0h,0bch,0ach,0b6h,0d9h,0e9h,094h,0fdh,0eah	; 7751  !..... .........
	defb 0deh,0fdh,086h,020h,0e4h,0f8h,0f3h,0e4h,0deh,09ch,0a4h,00dh,00dh,020h,020h,020h	; 7761  ... .........
	defb 020h,020h,096h,0f0h,096h,0deh,0f0h,0eah,020h,097h,0f0h,0e0h,0e1h,086h,00dh,00dh	; 7771    ...... .......
	defb 020h,020h,0bbh,0deh,0b8h,0a5h,0c2h,0a7h,0dbh,0bdh,096h,0f7h,020h,09dh,098h,092h	; 7781    .......... ...
	defb 0e0h,0deh,09ch,0e0h,0a1h,000h	; 7791

; ----------------------------------------------------------------------
; DATOS texto_B1_ja: Texto 0xB1, en japones
;   0x7797..0x77c2  (43 bytes)
DATA_texto_B1_ja:
	defb 005h,038h,0beh,0b0h,0cch,0deh,09dh,0f9h,0e5h,0f7h,020h,0bdh,0cdh,0dfh,0b0h,0bdh	; 7797  .8........ .....
	defb 0b7h,02dh,00dh,00dh,0f4h,0f2h,0f9h,0e5h,0f7h,020h,045h,053h,043h,0b7h,0b0h,086h	; 77a7  .-....... ESC...
	defb 020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,000h	; 77b7   ..........

; ----------------------------------------------------------------------
; DATOS texto_B2_ja: Texto 0xB2, en japones
;   0x77c2..0x77ed  (43 bytes)
DATA_texto_B2_ja:
	defb 005h,038h,0dbh,02dh,0c4h,0deh,09dh,0f9h,0e5h,0f7h,020h,0bdh,0cdh,0dfh,0b0h,0bdh	; 77c2  .8.-...... .....
	defb 0b7h,0b0h,00dh,00dh,0f4h,0f2h,0f9h,0e5h,0f7h,020h,045h,053h,043h,0b7h,02dh,086h	; 77d2  ......... ESC.-.
	defb 020h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,000h	; 77e2   ..........

; ----------------------------------------------------------------------
; DATOS libre: Hueco: 0xFF
;   0x77ed..0x8000  (2067 bytes)
DATA_libre:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 780d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 781d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 782d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 783d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 784d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 785d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 786d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 787d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 788d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 789d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 790d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 791d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 792d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 793d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 794d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 795d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 796d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 797d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 798d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 799d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7aad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7abd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7acd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7add  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7aed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7afd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ccd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ced  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ddd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ded  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ead  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ebd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ecd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7edd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7efd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fed  ................
	defb 0ffh,0ffh,0ffh	; 7ffd
