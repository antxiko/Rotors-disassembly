; ==========================================================================
; Rotors - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT, y la direccion del programa en BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0x8DF0: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 0f0h,08dh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 97 lineas. En texto, src/rotors.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    lo que devuelven las rutinas, y para contar
;   A$   la tecla, o el renglon de ladrillos
;   A1   las vidas del primero
;   A2   las vidas del segundo
;   B    lo que queda del BONUS, la parte alta
;   B1   su primera cifra
;   B2   su segunda cifra
;   B3   su tercera cifra
;   B4   su cuarta cifra
;   BO   lo que queda del BONUS
;   C    cual de las dos posturas
;   CR   nada: se pone a cero y no se usa
;   D$   las cuatro filas del rotulo
;   D1   con que juega el primero
;   D2   con que juega el segundo
;   ER   no es una variable: el BASIC guarda INTERVAL como INT, ER y VAL
;   H$   los nombres; o el letrero "HIT BUTTON PLAYER"
;   L    el nivel
;   LL   el nivel, de 1 a 25
;   M    cuantos juegan
;   ME   cuantos jugaron la ultima vez
;   N    1, ha pasado el intervalo; como lista, quien hizo cada trabajo
;   NN   por que credito va
;   Q    la postura del primero
;   Q1   la postura del segundo
;   R    de cuanto en cuanto baja el BONUS, o que boton se mira
;   S    que boton, o que jugador
;   S$   los caracteres de "SCORE"
;   S1   los puntos del primero
;   S2   los puntos del segundo
;   SD   los puntos que va a tener
;   SH   el record
;   T    para contar
;   TQ   la fila del rotulo que gira
;   TX   cuantos pasos
;   W    para esperar
;   W$   los trabajos
;   WW   para esperar
;   X    la columna
;   XA   cuanto cambia la columna
;   XQ   cuanto ha girado la fila
;   Y    la linea
;   YA   cuanto cambia la linea
;   Z    para contar
;   ZX   cuantos tramos tiene el paseo

programa:

; ===== EL ARRANQUE =====
; La cortinilla del logotipo de ASCII, en codigo maquina, y una espera
l1:
	defw l1_fin,1		;8013   1
	defb 097h,0ddh,0efh,00ch,00ch,08eh,03ah	;8017   DEFUSR=&H8E0C:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;801e   A=USR(0):
	defb 082h,054h,0efh,012h,0d9h,01ch,0e8h,003h,03ah	;8025   FORT=1TO1000:
	defb 083h	;802e   NEXT
	defb 000h	;802f
l1_fin:
; SCREEN 1 con sprites de 16 x 16; el record empieza en 5.000 y se ofrecen dos jugadores. Los dibujos, en codigo maquina
l2:
	defw l2_fin,2		;8030   2
	defb 0c5h,012h,02ch,013h,03ah	;8034   SCREEN1,2:
	defb 0bdh,00fh,00fh,02ch,00fh,00ch,03ah	;8039   COLOR15,12:
	defb 092h,00fh,0c8h,02ch,00ch,0ffh,0f2h,03ah	;8040   CLEAR200,&HF2FF:
	defb 0ach,041h,0f2h,05ah,03ah	;8048   DEFINTA-Z:
	defb 0adh,053h,03ah	;804d   DEFSNGS:
	defb 0a0h,00fh,020h,03ah	;8050   WIDTH32:
	defb 0cch,0ebh,03ah	;8054   KEYOFF:
	defb 053h,048h,0efh,01ch,0f4h,001h,03ah	;8057   SH=500:
	defb 04dh,045h,0efh,013h,03ah	;805e   ME=2:
	defb 097h,0ddh,0efh,00ch,000h,08eh,03ah	;8063   DEFUSR=&H8E00:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;806a   A=USR(0):
	defb 089h,00dh,075h,088h	;8071   GOTO10000
	defb 000h	;8075
l2_fin:

; ===== UN NIVEL =====
; "LEVEL n". E836, el nivel; E838, cual de los 25 dibujos de piedras toca
l10:
	defw l10_fin,10		;8076   10
	defb 0bdh,02ch,02ch,00fh,00ch,03ah	;807a   COLOR,,12:
	defb 08dh,00dh,098h,087h,03ah	;8080   GOSUB970:
	defb 08dh,00dh,066h,087h,03ah	;8085   GOSUB960:
	defb 09fh,03ah	;808a   CLS:
	defb 0d8h,00fh,00dh,02ch,00fh,00bh,03ah	;808c   LOCATE13,11:
	defb 091h,022h,04ch,045h,056h,045h,04ch,022h,03bh,04ch,03ah	;8093   PRINT"LEVEL";L:
	defb 04ch,04ch,0efh,028h,04ch,0f2h,012h,029h,0fbh,00fh,019h,0f1h,012h,03ah	;809e   LL=(L-1)MOD25+1:
	defb 082h,054h,0efh,012h,0d9h,01ch,0a0h,00fh,03ah	;80ac   FORT=1TO4000:
	defb 083h,03ah	;80b5   NEXT:
	defb 098h,00ch,036h,0e8h,02ch,04ch,03ah	;80b7   POKE&HE836,L:
	defb 098h,00ch,038h,0e8h,02ch,04ch,04ch	;80be   POKE&HE838,LL
	defb 000h	;80c5
l10_fin:
; Monta el campo: 25 frutas al azar, las piedras y los bordes. "HIGH", "SCORE" y el record
l11:
	defw l11_fin,11		;80c6   11
	defb 097h,0ddh,0efh,00ch,003h,08eh,03ah	;80ca   DEFUSR=&H8E03:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;80d1   A=USR(0):
	defb 043h,052h,0efh,011h,03ah	;80d8   CR=0:
	defb 0d8h,00fh,01ah,02ch,011h,03ah	;80dd   LOCATE26,0:
	defb 053h,024h,0efh,022h,076h,077h,078h,079h,022h,03ah	;80e3   S$="vwxy":
	defb 091h,022h,048h,049h,047h,048h,022h,03ah	;80ed   PRINT"HIGH":
	defb 0d8h,00fh,01ah,02ch,012h,03ah	;80f5   LOCATE26,1:
	defb 091h,022h,020h,022h,03bh,053h,024h,03ah	;80fb   PRINT" ";S$:
	defb 0d8h,00fh,019h,02ch,014h,03ah	;8103   LOCATE25,3:
	defb 091h,0e4h,022h,023h,023h,023h,023h,023h,023h,022h,03bh,053h,048h,0f3h,00fh,00ah	;8109   PRINTUSING"######";SH*10
	defb 000h	;8119
l11_fin:
; Calla la voz C
l13:
	defw l13_fin,13		;811a   13
	defb 0c4h,020h,00fh,00ah,02ch,011h,03ah	;811e   SOUND 10,0:
	defb 0c4h,015h,02ch,011h,03ah	;8125   SOUND4,0:
	defb 0c4h,016h,02ch,011h	;812a   SOUND5,0
	defb 000h	;812e
l13_fin:
; Los dos letreros "SCORE"
l20:
	defw l20_fin,20		;812f   20
	defb 0d8h,00fh,01ah,02ch,016h,03ah	;8133   LOCATE26,5:
	defb 091h,053h,024h,022h,031h,022h,03ah	;8139   PRINTS$"1":
	defb 0d8h,00fh,01ah,02ch,01ah,03ah	;8140   LOCATE26,9:
	defb 091h,053h,024h,022h,032h,022h	;8146   PRINTS$"2"
	defb 000h	;814c
l20_fin:
; Los puntos del primero
l22:
	defw l22_fin,22		;814d   22
	defb 0d8h,00fh,019h,02ch,018h,03ah	;8151   LOCATE25,7:
	defb 091h,0e4h,022h,023h,023h,023h,023h,023h,023h,022h,03bh,053h,031h,0f3h,00fh,00ah	;8157   PRINTUSING"######";S1*10
	defb 000h	;8167
l22_fin:
; Los del segundo
l23:
	defw l23_fin,23		;8168   23
	defb 0d8h,00fh,019h,02ch,00fh,00bh,03ah	;816c   LOCATE25,11:
	defb 091h,0e4h,022h,023h,023h,023h,023h,023h,023h,022h,03bh,053h,032h,0f3h,00fh,00ah	;8173   PRINTUSING"######";S2*10
	defb 000h	;8183
l23_fin:
; El BONUS, que es el reloj
l24:
	defw l24_fin,24		;8184   24
	defb 0d8h,00fh,01ah,02ch,00fh,00dh,03ah	;8188   LOCATE26,13:
	defb 091h,022h,042h,04fh,04eh,055h,053h,022h,03ah	;818f   PRINT"BONUS":
	defb 0d8h,00fh,01eh,02ch,00fh,00fh,03ah	;8198   LOCATE30,15:
	defb 091h,022h,030h,022h	;819f   PRINT"0"
	defb 000h	;81a3
l24_fin:
; El letrero del nivel
l25:
	defw l25_fin,25		;81a4   25
	defb 0d8h,00fh,01ah,02ch,00fh,011h,03ah	;81a8   LOCATE26,17:
	defb 091h,022h,04ch,045h,056h,045h,04ch,022h	;81af   PRINT"LEVEL"
	defb 000h	;81b7
l25_fin:
; Y su numero
l27:
	defw l27_fin,27		;81b8   27
	defb 0d8h,00fh,01dh,02ch,00fh,013h,03ah	;81bc   LOCATE29,19:
	defb 091h,0e4h,022h,023h,023h,022h,03bh,04ch	;81c3   PRINTUSING"##";L
	defb 000h	;81cb
l27_fin:
; La musica 2, a su velocidad
l31:
	defw l31_fin,31		;81cc   31
	defb 098h,00ch,02ch,0e8h,02ch,013h,03ah	;81d0   POKE&HE82C,2:
	defb 098h,00ch,02eh,0e8h,02ch,014h	;81d7   POKE&HE82E,3
	defb 000h	;81dd
l31_fin:
; Lo que tardan en moverse los jugadores: cada tres niveles, un poco menos
l50:
	defw l50_fin,50		;81de   50
	defb 098h,00ch,030h,0e8h,02ch,00fh,00fh,0f2h,04ch,04ch,0f4h,014h,03ah	;81e2   POKE&HE830,15-LL/3:
	defb 098h,00ch,031h,0e8h,02ch,00fh,00fh,0f2h,04ch,04ch,0f4h,014h	;81ef   POKE&HE831,15-LL/3
	defb 000h	;81fb
l50_fin:
; Lo que tardan los bichos, hasta el nivel 12
l51:
	defw l51_fin,51		;81fc   51
	defb 098h,00ch,032h,0e8h,02ch,0f2h,028h,00fh,00ch,0f2h,04ch,04ch,029h,0f3h,028h,04ch,04ch,0f0h,00fh,00ch,029h,0f1h,014h	;8200   POKE&HE832,-(12-LL)*(LL<12)+3
	defb 000h	;8217
l51_fin:
; Con que juega cada uno: 0 cursores, 1 y 2 mandos, 3 las teclas 2, Q, W y E
l60:
	defw l60_fin,60		;8218   60
	defb 098h,00ch,00ah,0e8h,02ch,044h,031h,03ah	;821c   POKE&HE80A,D1:
	defb 098h,00ch,015h,0e8h,02ch,044h,032h	;8224   POKE&HE815,D2
	defb 000h	;822b
l60_fin:
; Desde el nivel 2 hay un segundo bicho
l71:
	defw l71_fin,71		;822c   71
	defb 08bh,04ch,0efh,012h,0dah	;8230   IFL=1THEN
	defb 098h,00ch,034h,0e8h,02ch,011h	;8235   POKE&HE834,0
	defb 03ah,0a1h,020h,098h,00ch,034h,0e8h,02ch,00fh,0ffh	;823b   ELSE POKE&HE834,255
	defb 000h	;8245
l71_fin:
; Baraja el campo a la vista, y la musica
l80:
	defw l80_fin,80		;8246   80
	defb 097h,0ddh,0efh,00ch,00fh,08eh,03ah	;824a   DEFUSR=&H8E0F:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;8251   A=USR(0):
	defb 097h,0ddh,0efh,00ch,009h,08eh,03ah	;8258   DEFUSR=&H8E09:
	defb 041h,0efh,0ddh,028h,011h,029h	;825f   A=USR(0)
	defb 000h	;8265
l80_fin:
; Las vidas del primero, en caritas
l90:
	defw l90_fin,90		;8266   90
	defb 08bh,041h,031h,0dah	;826a   IFA1THEN
	defb 0d8h,00fh,01ah,02ch,00fh,015h,03ah	;826e   LOCATE26,21:
	defb 091h,0e3h,028h,017h,0f2h,041h,031h,02ch,022h,020h,022h,029h,03bh,0e3h,028h,041h,031h,0f2h,012h,02ch,022h,064h,022h,029h	;8275   PRINTSTRING$(6-A1," ");STRING$(A1-1,"d");
	defb 03bh	;828d
	defb 000h	;828e
l90_fin:
; Y las del segundo
l91:
	defw l91_fin,91		;828f   91
	defb 08bh,041h,032h,0dah	;8293   IFA2THEN
	defb 0d8h,00fh,01ah,02ch,00fh,016h,03ah	;8297   LOCATE26,22:
	defb 091h,0e3h,028h,017h,0f2h,041h,032h,02ch,022h,020h,022h,029h,03bh,0e3h,028h,041h,032h,0f2h,012h,02ch,022h,065h,022h,029h	;829e   PRINTSTRING$(6-A2," ");STRING$(A2-1,"e");
	defb 03bh	;82b6
	defb 000h	;82b7
l91_fin:
; Juega, en codigo maquina, hasta que pase algo
l100:
	defw l100_fin,100		;82b8   100
	defb 097h,0ddh,0efh,00ch,006h,08eh,03ah	;82bc   DEFUSR=&H8E06:
	defb 041h,0efh,0ddh,028h,011h,029h	;82c3   A=USR(0)
	defb 000h	;82c9
l100_fin:
; El primero ha hecho puntos
l101:
	defw l101_fin,101		;82ca   101
	defb 08bh,0ffh,097h,028h,00ch,000h,0e8h,029h,0dah	;82ce   IFPEEK(&HE800)THEN
	defb 053h,044h,0efh,053h,031h,0f1h,0ffh,097h,028h,00ch,000h,0e8h,029h,0f3h,00fh,00ah,03ah	;82d7   SD=S1+PEEK(&HE800)*10:
	defb 08dh,00dh,045h,087h,03ah	;82e8   GOSUB950:
	defb 053h,031h,0efh,053h,044h,03ah	;82ed   S1=SD:
	defb 0d8h,00fh,019h,02ch,018h,03ah	;82f3   LOCATE25,7:
	defb 091h,020h,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,053h,031h,03ah	;82f9   PRINT USING"#####";S1:
	defb 098h,00ch,000h,0e8h,02ch,011h	;8307   POKE&HE800,0
	defb 000h	;830d
l101_fin:
; El segundo ha hecho puntos
l102:
	defw l102_fin,102		;830e   102
	defb 08bh,0ffh,097h,028h,00ch,001h,0e8h,029h,0dah	;8312   IFPEEK(&HE801)THEN
	defb 053h,044h,0efh,053h,032h,0f1h,0ffh,097h,028h,00ch,001h,0e8h,029h,0f3h,00fh,00ah,03ah	;831b   SD=S2+PEEK(&HE801)*10:
	defb 08dh,00dh,045h,087h,03ah	;832c   GOSUB950:
	defb 053h,032h,0efh,053h,044h,03ah	;8331   S2=SD:
	defb 0d8h,00fh,019h,02ch,00fh,00bh,03ah	;8337   LOCATE25,11:
	defb 091h,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,053h,032h,03ah	;833e   PRINTUSING"#####";S2:
	defb 098h,00ch,001h,0e8h,02ch,011h	;834b   POKE&HE801,0
	defb 000h	;8351
l102_fin:
; El primero ha caido
l103:
	defw l103_fin,103		;8352   103
	defb 08bh,0ffh,097h,028h,00ch,002h,0e8h,029h,0dah	;8356   IFPEEK(&HE802)THEN
	defb 098h,00ch,002h,0e8h,02ch,011h,03ah	;835f   POKE&HE802,0:
	defb 041h,031h,0efh,041h,031h,0f2h,012h,03ah	;8366   A1=A1-1:
	defb 089h,00dh,00dh,085h	;836e   GOTO300
	defb 000h	;8372
l103_fin:
; El segundo ha caido
l104:
	defw l104_fin,104		;8373   104
	defb 08bh,0ffh,097h,028h,00ch,003h,0e8h,029h,0dah	;8377   IFPEEK(&HE803)THEN
	defb 098h,00ch,003h,0e8h,02ch,011h,03ah	;8380   POKE&HE803,0:
	defb 041h,032h,0efh,041h,032h,0f2h,012h,03ah	;8387   A2=A2-1:
	defb 089h,00dh,065h,085h	;838f   GOTO310
	defb 000h	;8393
l104_fin:
; Se acabo el BONUS
l110:
	defw l110_fin,110		;8394   110
	defb 08bh,0ffh,097h,028h,00ch,004h,0e8h,029h,0f1h,0ffh,097h,028h,00ch,005h,0e8h,029h,0efh,011h,0dah	;8398   IFPEEK(&HE804)+PEEK(&HE805)=0THEN
	defb 00dh,01bh,086h	;83ab   499
	defb 000h	;83ae
l110_fin:
; Campo terminado; si no, sigue
l111:
	defw l111_fin,111		;83af   111
	defb 08bh,0ffh,097h,028h,00ch,037h,0e8h,029h,0dah	;83b3   IFPEEK(&HE837)THEN
	defb 00dh,0c4h,083h	;83bc   200
	defb 03ah,0a1h,00dh,0b7h,082h	;83bf   ELSE100
	defb 000h	;83c4
l111_fin:

; ===== CAMPO TERMINADO =====
; Otro nivel, y lo que quedaba del BONUS, que va en decimal empaquetado
l200:
	defw l200_fin,200		;83c5   200
	defb 04ch,0efh,028h,04ch,0f1h,012h,029h,0fbh,00fh,0ffh,03ah	;83c9   L=(L+1)MOD255:
	defb 041h,0efh,0ffh,097h,028h,00ch,004h,0e8h,029h,03ah	;83d4   A=PEEK(&HE804):
	defb 042h,0efh,0ffh,097h,028h,00ch,005h,0e8h,029h	;83de   B=PEEK(&HE805)
	defb 000h	;83e7
l200_fin:
; A numero normal, y un pitido
l210:
	defw l210_fin,210		;83e8   210
	defb 042h,031h,0efh,0ffh,085h,028h,042h,0f4h,00fh,010h,029h,03ah	;83ec   B1=INT(B/16):
	defb 042h,032h,0efh,042h,0f2h,042h,031h,0f3h,00fh,010h,03ah	;83f8   B2=B-B1*16:
	defb 042h,033h,0efh,0ffh,085h,028h,041h,0f4h,00fh,010h,029h,03ah	;8403   B3=INT(A/16):
	defb 042h,034h,0efh,041h,0f2h,042h,033h,0f3h,00fh,010h,03ah	;840f   B4=A-B3*16:
	defb 042h,04fh,0efh,042h,031h,0f3h,01ch,0e8h,003h,0f1h,042h,032h,0f3h,00fh,064h,0f1h,042h,033h,0f3h,00fh,00ah,0f1h,042h,034h	;841a   BO=B1*1000+B2*100+B3*10+B4:
	defb 03ah	;8432
	defb 0c4h,00fh,00ah,02ch,00fh,00fh,03ah	;8433   SOUND10,15:
	defb 0c4h,015h,02ch,00fh,032h,03ah	;843a   SOUND4,50:
	defb 052h,0efh,00fh,00ah,03ah	;8440   R=10:
	defb 042h,04fh,0efh,042h,04fh,0f3h,00fh,00ah	;8445   BO=BO*10
	defb 000h	;844d
l210_fin:
; De cien en cien, y al final de diez en diez
l215:
	defw l215_fin,215		;844e   215
	defb 042h,04fh,0efh,042h,04fh,0f2h,052h,0f3h,00fh,00ah,03ah	;8452   BO=BO-R*10:
	defb 08bh,042h,04fh,0efh,011h,0dah	;845d   IFBO=0THEN
	defb 00dh,0f3h,084h	;8463   235
	defb 03ah,0a1h,08bh,042h,04fh,0f0h,011h,0dah	;8466   ELSEIFBO<0THEN
	defb 042h,04fh,0efh,042h,04fh,0f1h,00fh,05ah,03ah	;846e   BO=BO+90:
	defb 052h,0efh,012h	;8477   R=1
	defb 000h	;847a
l215_fin:
; Se lo suma a los que sigan vivos, con ruido
l220:
	defw l220_fin,220		;847b   220
	defb 0c4h,00fh,00ah,02ch,028h,054h,0fbh,013h,029h,0f3h,00fh,00fh,03ah	;847f   SOUND10,(TMOD2)*15:
	defb 053h,044h,0efh,053h,031h,0f2h,052h,0f3h,028h,041h,031h,0f0h,0eeh,011h,029h,03ah	;848c   SD=S1-R*(A1<>0):
	defb 08dh,00dh,045h,087h,03ah	;849c   GOSUB950:
	defb 053h,031h,0efh,053h,044h,03ah	;84a1   S1=SD:
	defb 053h,044h,0efh,053h,032h,0f2h,052h,0f3h,028h,041h,032h,0f0h,0eeh,011h,029h,03ah	;84a7   SD=S2-R*(A2<>0):
	defb 08dh,00dh,045h,087h,03ah	;84b7   GOSUB950:
	defb 053h,032h,0efh,053h,044h,03ah	;84bc   S2=SD:
	defb 0d8h,00fh,019h,02ch,018h,03ah	;84c2   LOCATE25,7:
	defb 091h,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,053h,031h,03ah	;84c8   PRINTUSING"#####";S1:
	defb 0d8h,00fh,019h,02ch,00fh,00bh,03ah	;84d5   LOCATE25,11:
	defb 091h,0e4h,022h,023h,023h,023h,023h,023h,022h,03bh,053h,032h,03ah	;84dc   PRINTUSING"#####";S2:
	defb 054h,0efh,054h,0f1h,012h,03ah	;84e9   T=T+1:
	defb 089h,00dh,04dh,084h	;84ef   GOTO215
	defb 000h	;84f3
l220_fin:
; Calla, espera un poco y al siguiente
l235:
	defw l235_fin,235		;84f4   235
	defb 0c4h,00fh,00ah,02ch,011h,03ah	;84f8   SOUND10,0:
	defb 082h,054h,0efh,012h,0d9h,01ch,0b8h,00bh,03ah	;84fe   FORT=1TO3000:
	defb 083h,03ah	;8507   NEXT:
	defb 089h,00dh,075h,080h	;8509   GOTO10
	defb 000h	;850d
l235_fin:

; ===== UNA VIDA MENOS =====
; Donde cayo el primero
l300:
	defw l300_fin,300		;850e   300
	defb 058h,0efh,0ffh,097h,028h,00ch,006h,0e8h,029h,03ah	;8512   X=PEEK(&HE806):
	defb 059h,0efh,0ffh,097h,028h,00ch,007h,0e8h,029h	;851c   Y=PEEK(&HE807)
	defb 000h	;8525
l300_fin:
; Da vueltas y desaparece
l301:
	defw l301_fin,301		;8526   301
	defb 053h,0efh,011h,03ah	;852a   S=0:
	defb 08dh,00dh,0bdh,085h,03ah	;852e   GOSUB400:
	defb 098h,00ch,006h,0e8h,02ch,011h	;8533   POKE&HE806,0
	defb 000h	;8539
l301_fin:
; Si no le quedan, fuera; y si tampoco al otro, se acabo
l302:
	defw l302_fin,302		;853a   302
	defb 08bh,041h,031h,0efh,011h,0dah	;853e   IFA1=0THEN
	defb 098h,00ch,035h,0e8h,02ch,011h,03ah	;8544   POKE&HE835,0:
	defb 098h,00ch,007h,0e8h,02ch,011h,03ah	;854b   POKE&HE807,0:
	defb 08bh,041h,032h,0efh,011h,0dah	;8552   IFA2=0THEN
	defb 00dh,034h,086h	;8558   500
	defb 03ah,0a1h,00dh,065h,082h	;855b   ELSE90
	defb 03ah,0a1h,00dh,065h,082h	;8560   ELSE90
	defb 000h	;8565
l302_fin:
; Lo mismo, el segundo
l310:
	defw l310_fin,310		;8566   310
	defb 058h,0efh,0ffh,097h,028h,00ch,011h,0e8h,029h,03ah	;856a   X=PEEK(&HE811):
	defb 059h,0efh,0ffh,097h,028h,00ch,012h,0e8h,029h	;8574   Y=PEEK(&HE812)
	defb 000h	;857d
l310_fin:
; Da vueltas
l311:
	defw l311_fin,311		;857e   311
	defb 053h,0efh,012h,03ah	;8582   S=1:
	defb 08dh,00dh,0bdh,085h,03ah	;8586   GOSUB400:
	defb 098h,00ch,011h,0e8h,02ch,011h	;858b   POKE&HE811,0
	defb 000h	;8591
l311_fin:
; Si no le quedan
l312:
	defw l312_fin,312		;8592   312
	defb 08bh,041h,032h,0efh,011h,0dah	;8596   IFA2=0THEN
	defb 098h,00ch,033h,0e8h,02ch,011h,03ah	;859c   POKE&HE833,0:
	defb 098h,00ch,012h,0e8h,02ch,011h,03ah	;85a3   POKE&HE812,0:
	defb 08bh,041h,031h,0efh,011h,0dah	;85aa   IFA1=0THEN
	defb 00dh,034h,086h	;85b0   500
	defb 03ah,0a1h,00dh,065h,082h	;85b3   ELSE90
	defb 03ah,0a1h,00dh,065h,082h	;85b8   ELSE90
	defb 000h	;85bd
l312_fin:

da_vueltas:
; Treinta posturas, subiendo el tono
l400:
	defw l400_fin,400		;85be   400
	defb 0c4h,00fh,00ah,02ch,00fh,00fh,03ah	;85c2   SOUND10,15:
	defb 0c4h,015h,02ch,011h,03ah	;85c9   SOUND4,0:
	defb 0c4h,016h,02ch,011h,03ah	;85ce   SOUND5,0:
	defb 082h,054h,0efh,012h,0d9h,00fh,01eh,03ah	;85d3   FORT=1TO30:
	defb 0c4h,015h,02ch,054h,0f3h,019h,03ah	;85db   SOUND4,T*8:
	defb 0b3h,0c7h,020h,053h,02ch,028h,058h,02ch,059h,0f2h,013h,029h,02ch,00fh,00fh,02ch,028h,054h,0fbh,015h,029h,0f3h,013h,0f2h	;85e2   PUTSPRITE S,(X,Y-2),15,(TMOD4)*2-(S=1)*8:
	defb 028h,053h,0efh,012h,029h,0f3h,019h,03ah	;85fa
	defb 08dh,00dh,0b8h,086h,03ah	;8602   GOSUB900:
	defb 083h,03ah	;8607   NEXT:
	defb 0b3h,0c7h,053h,02ch,028h,011h,02ch,00fh,0c7h,029h,03ah	;8609   PUTSPRITES,(0,199):
	defb 0c4h,00fh,00ah,02ch,011h,03ah	;8614   SOUND10,0:
	defb 08eh	;861a   RETURN
	defb 000h	;861b
l400_fin:

; ===== EL FINAL =====
; "TIME OUT"
l499:
	defw l499_fin,499		;861c   499
	defb 0d8h,019h,02ch,00fh,00bh,03ah	;8620   LOCATE8,11:
	defb 091h,022h,020h,054h,049h,04dh,045h,020h,020h,04fh,055h,054h,020h,022h	;8626   PRINT" TIME  OUT "
	defb 000h	;8634
l499_fin:
; "GAME OVER"
l500:
	defw l500_fin,500		;8635   500
	defb 0d8h,019h,02ch,00fh,00ch,03ah	;8639   LOCATE8,12:
	defb 091h,022h,020h,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,020h,022h,03ah	;863f   PRINT" GAME OVER ":
	defb 08dh,00dh,098h,087h,03ah	;864e   GOSUB970:
	defb 08dh,00dh,066h,087h	;8653   GOSUB960
	defb 000h	;8657
l500_fin:
; El record, si lo es
l501:
	defw l501_fin,501		;8658   501
	defb 08bh,053h,048h,0f0h,053h,031h,0dah	;865c   IFSH<S1THEN
	defb 053h,048h,0efh,053h,031h	;8663   SH=S1
	defb 000h	;8668
l501_fin:
; El del segundo
l502:
	defw l502_fin,502		;8669   502
	defb 08bh,053h,048h,0f0h,053h,032h,0dah	;866d   IFSH<S2THEN
	defb 053h,048h,0efh,053h,032h	;8674   SH=S2
	defb 000h	;8679
l502_fin:
; Un tono que baja medio segundo
l510:
	defw l510_fin,510		;867a   510
	defb 0c4h,00fh,00ah,02ch,00fh,00fh,03ah	;867e   SOUND10,15:
	defb 082h,053h,0efh,00fh,014h,0d9h,00fh,0f5h,0dch,01dh,040h,050h,000h,000h,03ah	;8685   FORS=20TO245STEP.5:
	defb 0c4h,015h,02ch,053h,0f1h,053h,0fbh,019h,03ah	;8694   SOUND4,S+SMOD8:
	defb 083h,03ah	;869d   NEXT:
	defb 0c4h,00fh,00ah,02ch,011h	;869f   SOUND10,0
	defb 000h	;86a4
l510_fin:
; Espera y vuelve a la portada
l520:
	defw l520_fin,520		;86a5   520
	defb 082h,054h,0efh,012h,0d9h,01ch,088h,013h,03ah	;86a9   FORT=1TO5000:
	defb 083h,03ah	;86b2   NEXT:
	defb 089h,00dh,075h,088h	;86b4   GOTO10000
	defb 000h	;86b8
l520_fin:

espera:
; Cien vueltas
l900:
	defw l900_fin,900		;86b9   900
	defb 082h,057h,0efh,012h,0d9h,00fh,064h,03ah	;86bd   FORW=1TO100:
	defb 083h,03ah	;86c5   NEXT:
	defb 08eh	;86c7   RETURN
	defb 000h	;86c8
l900_fin:

anima_la_portada:
; Dos de cada cien veces gira un trozo del rotulo; las demas, cada diez, un credito: el trabajo y quien lo hizo
l910:
	defw l910_fin,910		;86c9   910
	defb 08bh,0ffh,088h,028h,012h,029h,0f0h,01dh,03fh,020h,000h,000h,0dah	;86cd   IFRND(1)<.02THEN
	defb 08dh,00dh,01eh,088h	;86da   GOSUB5000
	defb 03ah,0a1h,04eh,04eh,0efh,028h,04eh,04eh,0f1h,012h,029h,0fbh,00fh,032h,03ah	;86de   ELSENN=(NN+1)MOD50:
	defb 08bh,04eh,04eh,0fbh,00fh,00ah,0efh,011h,0dah	;86ed   IFNNMOD10=0THEN
	defb 041h,0efh,04eh,04eh,0fch,00fh,00ah,03ah	;86f6   A=NN\10:
	defb 0d8h,016h,02ch,00fh,00fh,03ah	;86fe   LOCATE5,15:
	defb 091h,057h,024h,028h,041h,029h,03ah	;8704   PRINTW$(A):
	defb 0d8h,00fh,014h,02ch,00fh,00fh,03ah	;870b   LOCATE20,15:
	defb 091h,048h,024h,028h,04eh,028h,041h,029h,029h	;8712   PRINTH$(N(A))
	defb 03ah,0a1h,08bh,04eh,04eh,0fbh,00fh,00ah,0efh,019h,0dah	;871b   ELSEIFNNMOD10=8THEN
	defb 0d8h,014h,02ch,00fh,00fh,03ah	;8726   LOCATE3,15:
	defb 091h,0dfh,00fh,01ch,029h	;872c   PRINTSPC(28)
	defb 000h	;8731
l910_fin:
; Espera a que pase el intervalo, para ir siempre igual de deprisa
l911:
	defw l911_fin,911		;8732   911
	defb 08bh,04eh,0efh,011h,0dah	;8736   IFN=0THEN
	defb 00dh,031h,087h	;873b   911
	defb 03ah,0a1h,04eh,0efh,011h,03ah	;873e   ELSEN=0:
	defb 08eh	;8744   RETURN
	defb 000h	;8745
l911_fin:

da_la_vuelta_al_marcador:
; De 100.000 en adelante, quita 100.000: el marcador da la vuelta
l950:
	defw l950_fin,950		;8746   950
	defb 08bh,053h,044h,0eeh,01dh,045h,099h,099h,090h,020h,0dah	;874a   IFSD>99999 THEN
	defb 053h,044h,0efh,053h,044h,0f2h,01dh,046h,010h,000h,000h,03ah	;8755   SD=SD-100000:
	defb 08eh,03ah	;8761   RETURN:
	defb 03ah,0a1h,08eh	;8763   ELSERETURN
	defb 000h	;8766
l950_fin:

quita_los_sprites:
; Los cuatro
l960:
	defw l960_fin,960		;8767   960
	defb 0b3h,0c7h,011h,02ch,028h,011h,02ch,00fh,0c7h,029h,03ah	;876b   PUTSPRITE0,(0,199):
	defb 0b3h,0c7h,012h,02ch,028h,011h,02ch,00fh,0c7h,029h,03ah	;8776   PUTSPRITE1,(0,199):
	defb 0b3h,0c7h,013h,02ch,028h,011h,02ch,00fh,0c7h,029h,03ah	;8781   PUTSPRITE2,(0,199):
	defb 0b3h,0c7h,014h,02ch,028h,011h,02ch,00fh,0c7h,029h,03ah	;878c   PUTSPRITE3,(0,199):
	defb 08eh	;8797   RETURN
	defb 000h	;8798
l960_fin:

calla_la_musica:
; Un RET en el gancho y los volumenes a cero
l970:
	defw l970_fin,970		;8799   970
	defb 098h,00ch,09ah,0fdh,02ch,00ch,0c9h,000h,03ah	;879d   POKE&HFD9A,&HC9:
	defb 0c4h,01ah,02ch,011h,03ah	;87a6   SOUND9,0:
	defb 0c4h,00fh,00ah,02ch,011h,03ah	;87ab   SOUND10,0:
	defb 08eh	;87b1   RETURN
	defb 000h	;87b2
l970_fin:

borra_los_letreros:
; Los renglones 11 a 20
l980:
	defw l980_fin,980		;87b3   980
	defb 082h,054h,0efh,00fh,00bh,0d9h,00fh,014h,03ah	;87b7   FORT=11TO20:
	defb 0d8h,011h,02ch,054h,03ah	;87c0   LOCATE0,T:
	defb 091h,0dfh,00fh,020h,029h,03ah	;87c5   PRINTSPC(32):
	defb 083h,03ah	;87cb   NEXT:
	defb 08eh	;87cd   RETURN
	defb 000h	;87ce
l980_fin:

que_boton:
; S: 0 el espacio, 1 y 2 los mandos, 3 el tabulador, 255 nada
l990:
	defw l990_fin,990		;87cf   990
	defb 04eh,04eh,0efh,012h,03ah	;87d3   NN=1:
	defb 082h,020h,053h,0efh,011h,0d9h,013h,03ah	;87d8   FOR S=0TO2:
	defb 08bh,0ffh,0a3h,028h,053h,029h,0dah	;87e0   IFSTRIG(S)THEN
	defb 08eh	;87e7   RETURN
	defb 03ah,0a1h,083h,03ah	;87e8   ELSENEXT:
	defb 041h,024h,0efh,0ech,03ah	;87ec   A$=INKEY$:
	defb 08bh,041h,024h,0efh,0ffh,096h,028h,01ah,029h,0dah	;87f1   IFA$=CHR$(9)THEN
	defb 053h,0efh,014h,03ah	;87fb   S=3:
	defb 08eh	;87ff   RETURN
	defb 03ah,0a1h,053h,0efh,00fh,0ffh,03ah	;8800   ELSES=255:
	defb 08eh	;8807   RETURN
	defb 000h	;8808
l990_fin:

espera_un_poco:
; Siete esperas
l995:
	defw l995_fin,995		;8809   995
	defb 082h,057h,057h,0efh,012h,0d9h,018h,020h,03ah	;880d   FORWW=1TO7 :
	defb 08dh,00dh,0b8h,086h,03ah	;8816   GOSUB900:
	defb 083h,03ah	;881b   NEXT:
	defb 08eh	;881d   RETURN
	defb 000h	;881e
l995_fin:

; ===== EL ROTULO =====

gira_un_trozo:
; Una de sus cuatro filas, al azar
l5000:
	defw l5000_fin,5000		;881f   5000
	defb 054h,051h,0efh,0ffh,088h,028h,012h,029h,0f3h,015h,03ah	;8823   TQ=RND(1)*4:
	defb 082h,058h,051h,0efh,012h,0d9h,00fh,00ch	;882e   FORXQ=1TO12
	defb 000h	;8836
l5000_fin:
; Da la vuelta entera, caracter a caracter
l5010:
	defw l5010_fin,5010		;8837   5010
	defb 0d8h,00fh,00ah,02ch,014h,0f1h,054h,051h,03ah	;883b   LOCATE10,3+TQ:
	defb 091h,0ffh,082h,028h,044h,024h,028h,054h,051h,029h,02ch,058h,051h,029h,0f1h,0ffh,083h,028h,044h,024h,028h,054h,051h,029h	;8844   PRINTRIGHT$(D$(TQ),XQ)+MID$(D$(TQ),1,12-XQ):
	defb 02ch,012h,02ch,00fh,00ch,0f2h,058h,051h,029h,03ah	;885c
	defb 082h,057h,0efh,012h,0d9h,00fh,00ah,03ah	;8866   FORW=1TO10:
	defb 083h,057h,02ch,058h,051h,03ah	;886e   NEXTW,XQ:
	defb 08eh	;8874   RETURN
	defb 000h	;8875
l5010_fin:

; ===== LA PORTADA =====
; Cada 24 cincuentavos, o sesentavos, avisa
l10000:
	defw l10000_fin,10000		;8876   10000
	defb 0bdh,02ch,02ch,015h,03ah	;887a   COLOR,,4:
	defb 09fh,03ah	;887f   CLS:
	defb 095h,0ffh,085h,045h,052h,0ffh,094h,0efh,00fh,018h,08dh,00eh,074h,027h	;8881   ONINTERVAL=24GOSUB10100
	defb 000h	;888f
l10000_fin:
; Los nombres, los trabajos y quien hizo cual
l10001:
	defw l10001_fin,10001		;8890   10001
	defb 08ch,00eh,038h,0c7h,03ah	;8894   RESTORE51000:
	defb 082h,054h,0efh,011h,0d9h,013h,03ah	;8899   FORT=0TO2:
	defb 087h,048h,024h,028h,054h,029h,03ah	;88a0   READH$(T):
	defb 083h,03ah	;88a7   NEXT:
	defb 082h,054h,0efh,011h,0d9h,015h,03ah	;88a9   FORT=0TO4:
	defb 087h,057h,024h,028h,054h,029h,03ah	;88b0   READW$(T):
	defb 083h,03ah	;88b7   NEXT:
	defb 082h,054h,0efh,011h,0d9h,015h,03ah	;88b9   FORT=0TO4:
	defb 087h,04eh,028h,054h,029h,03ah	;88c0   READN(T):
	defb 083h,03ah	;88c6   NEXT:
	defb 04eh,04eh,0efh,00fh,031h	;88c8   NN=49
	defb 000h	;88cd
l10001_fin:
; "PUSH BUTTON OR SPACE BAR."
l10003:
	defw l10003_fin,10003		;88ce   10003
	defb 0d8h,015h,02ch,00fh,013h,03ah	;88d2   LOCATE4,19:
	defb 091h,022h,050h,055h,053h,048h,020h,042h,055h,054h,054h,04fh,04eh,020h,04fh,052h,020h,053h,050h,041h,043h,045h,020h,042h	;88d8   PRINT"PUSH BUTTON OR SPACE BAR[
	defb 041h,052h,05bh	;88f0
	defb 000h	;88f3
l10003_fin:
; "COPYRIGHT 1984 ASCII" y Hibiki Godai, escrito con cinco caracteres
l10004:
	defw l10004_fin,10004		;88f4   10004
	defb 0d8h,013h,02ch,00fh,016h,03ah	;88f8   LOCATE2,22:
	defb 091h,022h,043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,031h,039h,038h,034h,020h,020h,041h,053h,043h,049h,049h,020h	;88fe   PRINT"COPYRIGHT 1984  ASCII "+H$(0)
	defb 022h,0f1h,048h,024h,028h,011h,029h	;8916
	defb 000h	;891d
l10004_fin:
; El rotulo: cuatro filas de doce caracteres, en la pantalla y en textos
l10005:
	defw l10005_fin,10005		;891e   10005
	defb 041h,0efh,011h,03ah	;8922   A=0:
	defb 082h,054h,0efh,011h,0d9h,014h,03ah	;8926   FORT=0TO3:
	defb 044h,024h,028h,054h,029h,0efh,022h,022h,03ah	;892d   D$(T)="":
	defb 082h,05ah,0efh,011h,0d9h,00fh,00bh,03ah	;8936   FORZ=0TO11:
	defb 0c6h,00ch,060h,018h,0f1h,054h,0f3h,00fh,020h,0f1h,05ah,0f1h,00fh,00ah,02ch,041h,0f1h,00fh,0c0h,03ah	;893e   VPOKE&H1860+T*32+Z+10,A+192:
	defb 044h,024h,028h,054h,029h,0efh,044h,024h,028h,054h,029h,0f1h,0ffh,096h,028h,041h,0f1h,00fh,0c0h,029h,03ah	;8952   D$(T)=D$(T)+CHR$(A+192):
	defb 041h,0efh,041h,0f1h,012h	;8967   A=A+1
	defb 000h	;896c
l10005_fin:
; Otro
l10006:
	defw l10006_fin,10006		;896d   10006
	defb 083h,020h,05ah,02ch,054h	;8971   NEXT Z,T
	defb 000h	;8976
l10006_fin:
; La pared de ladrillos
l10007:
	defw l10007_fin,10007		;8977   10007
	defb 041h,024h,0efh,0e3h,028h,00fh,018h,02ch,022h,072h,022h,029h,03ah	;897b   A$=STRING$(24,"r"):
	defb 0d8h,015h,02ch,011h,03ah	;8988   LOCATE4,0:
	defb 091h,041h,024h,03ah	;898d   PRINTA$:
	defb 0d8h,015h,02ch,012h,03ah	;8991   LOCATE4,1:
	defb 091h,041h,024h,03ah	;8996   PRINTA$:
	defb 0d8h,015h,02ch,019h,03ah	;899a   LOCATE4,8:
	defb 091h,041h,024h,03ah	;899f   PRINTA$:
	defb 0d8h,015h,02ch,01ah,03ah	;89a3   LOCATE4,9:
	defb 091h,041h,024h,03ah	;89a8   PRINTA$:
	defb 082h,054h,0efh,013h,0d9h,018h,03ah	;89ac   FORT=2TO7:
	defb 0d8h,015h,02ch,054h,03ah	;89b3   LOCATE4,T:
	defb 091h,022h,072h,072h,072h,072h,072h,022h,03ah	;89b8   PRINT"rrrrr":
	defb 0d8h,00fh,017h,02ch,054h,03ah	;89c1   LOCATE23,T:
	defb 091h,022h,072h,072h,072h,072h,072h,022h,03ah	;89c7   PRINT"rrrrr":
	defb 083h	;89d0   NEXT
	defb 000h	;89d1
l10007_fin:
; La musica 1 y un poco de ruido
l10009:
	defw l10009_fin,10009		;89d2   10009
	defb 098h,00ch,02ch,0e8h,02ch,012h,03ah	;89d6   POKE&HE82C,1:
	defb 098h,00ch,02dh,0e8h,02ch,014h,03ah	;89dd   POKE&HE82D,3:
	defb 097h,0ddh,0efh,00ch,009h,08eh,03ah	;89e4   DEFUSR=&H8E09:
	defb 041h,0efh,0ddh,028h,011h,029h,03ah	;89eb   A=USR(0):
	defb 0c4h,018h,02ch,00ch,0d8h,000h,03ah	;89f2   SOUND7,&HD8:
	defb 0c4h,017h,02ch,012h,03ah	;89f9   SOUND6,1:
	defb 05ah,058h,0efh,01ah	;89fe   ZX=9
	defb 000h	;8a02
l10009_fin:
; Donde empieza el corredor
l10010:
	defw l10010_fin,10010		;8a03   10010
	defb 0ffh,085h,045h,052h,0ffh,094h,095h,03ah	;8a07   INTERVALON:
	defb 058h,0efh,00fh,00eh,03ah	;8a0f   X=14:
	defb 059h,0efh,015h,03ah	;8a14   Y=4:
	defb 08ch,00eh,050h,0c3h	;8a18   RESTORE50000
	defb 000h	;8a1c
l10010_fin:
; Un tramo cada vez
l10011:
	defw l10011_fin,10011		;8a1d   10011
	defb 082h,05ah,0efh,012h,0d9h,05ah,058h	;8a21   FORZ=1TOZX
	defb 000h	;8a28
l10011_fin:
; Las posturas de los dos, hacia donde van y cuantos pasos
l10012:
	defw l10012_fin,10012		;8a29   10012
	defb 087h,020h,051h,02ch,051h,031h,02ch,058h,041h,02ch,059h,041h,02ch,054h,058h	;8a2d   READ Q,Q1,XA,YA,TX
	defb 000h	;8a3c
l10012_fin:
; Un paso
l10020:
	defw l10020_fin,10020		;8a3d   10020
	defb 082h,054h,0efh,012h,0d9h,054h,058h,03ah	;8a41   FORT=1TOTX:
	defb 058h,0efh,058h,0f1h,058h,041h,03ah	;8a49   X=X+XA:
	defb 059h,0efh,059h,0f1h,059h,041h	;8a50   Y=Y+YA
	defb 000h	;8a56
l10020_fin:
; El jugador 1
l10040:
	defw l10040_fin,10040		;8a57   10040
	defb 08dh,00dh,0c8h,086h,03ah	;8a5b   GOSUB910:
	defb 0b3h,0c7h,011h,02ch,028h,058h,02ch,059h,029h,02ch,00fh,00fh,02ch,051h,0f1h,043h,03ah	;8a60   PUTSPRITE0,(X,Y),15,Q+C:
	defb 043h,0efh,028h,043h,0f1h,012h,029h,0fbh,013h	;8a71   C=(C+1)MOD2
	defb 000h	;8a7a
l10040_fin:
; El 2, en espejo
l10041:
	defw l10041_fin,10041		;8a7b   10041
	defb 0b3h,0c7h,012h,02ch,028h,00fh,0f0h,0f2h,058h,02ch,059h,029h,02ch,00fh,00eh,02ch,051h,031h,0f1h,043h	;8a7f   PUTSPRITE1,(240-X,Y),14,Q1+C
	defb 000h	;8a93
l10041_fin:
; Si alguien aprieta, a empezar
l10042:
	defw l10042_fin,10042		;8a94   10042
	defb 082h,052h,0efh,011h,0d9h,013h,03ah	;8a98   FORR=0TO2:
	defb 08bh,0ffh,0a3h,028h,052h,029h,0dah	;8a9f   IFSTRIG(R)THEN
	defb 00dh,0ceh,08ah	;8aa6   11000
	defb 03ah,0a1h,083h	;8aa9   ELSENEXT
	defb 000h	;8aac
l10042_fin:
; Otra vuelta; ya sin el primer tramo
l10050:
	defw l10050_fin,10050		;8aad   10050
	defb 083h,054h,02ch,05ah,03ah	;8ab1   NEXTT,Z:
	defb 05ah,058h,0efh,019h,03ah	;8ab6   ZX=8:
	defb 08ch,00eh,055h,0c3h,03ah	;8abb   RESTORE50005:
	defb 089h,00dh,01ch,08ah	;8ac0   GOTO10011
	defb 000h	;8ac4
l10050_fin:

cada_intervalo:
; Ha pasado un intervalo
l10100:
	defw l10100_fin,10100		;8ac5   10100
	defb 04eh,0efh,012h,03ah	;8ac9   N=1:
	defb 08eh	;8acd   RETURN
	defb 000h	;8ace
l10100_fin:

; ===== CUANTOS JUEGAN =====
; Espera a que suelten y pregunta: "HOW MANY PLAYERS 1-2 ?"
l11000:
	defw l11000_fin,11000		;8acf   11000
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah	;8ad3   IFINKEY$<>""THEN
	defb 00dh,0ceh,08ah	;8ada   11000
	defb 03ah,0a1h,08dh,00dh,0b2h,087h,03ah	;8add   ELSEGOSUB980:
	defb 08dh,00dh,066h,087h,03ah	;8ae4   GOSUB960:
	defb 08dh,00dh,008h,088h,03ah	;8ae9   GOSUB995:
	defb 04eh,04eh,0efh,019h,03ah	;8aee   NN=8:
	defb 08dh,00dh,0c8h,086h,03ah	;8af3   GOSUB910:
	defb 0d8h,020h,016h,02ch,00fh,00fh,03ah	;8af8   LOCATE 5,15:
	defb 091h,022h,048h,04fh,057h,020h,04dh,041h,04eh,059h,020h,050h,04ch,041h,059h,045h,052h,053h,020h,031h,06dh,032h,020h,03fh	;8aff   PRINT"HOW MANY PLAYERS 1m2 ?";ME
	defb 022h,03bh,04dh,045h	;8b17
	defb 000h	;8b1b
l11000_fin:
; Una tecla o un boton
l11001:
	defw l11001_fin,11001		;8b1c   11001
	defb 08dh,00dh,0ceh,087h,03ah	;8b20   GOSUB990:
	defb 08bh,041h,024h,0efh,022h,022h,0f6h,053h,0efh,00fh,0ffh,0dah	;8b25   IFA$=""ANDS=255THEN
	defb 00dh,01bh,08bh	;8b31   11001
	defb 000h	;8b34
l11001_fin:
; El boton acepta el numero que se ve
l11002:
	defw l11002_fin,11002		;8b35   11002
	defb 041h,0efh,0ffh,094h,028h,041h,024h,029h,03ah	;8b39   A=VAL(A$):
	defb 08bh,053h,0f0h,0eeh,00fh,0ffh,0dah	;8b42   IFS<>255THEN
	defb 041h,0efh,04dh,045h	;8b49   A=ME
	defb 03ah,0a1h,04dh,045h,0efh,041h	;8b4d   ELSEME=A
	defb 000h	;8b53
l11002_fin:
; Solo vale 1 o 2
l11003:
	defw l11003_fin,11003		;8b54   11003
	defb 08bh,041h,0f0h,012h,0f7h,041h,0eeh,013h,0dah	;8b58   IFA<1ORA>2THEN
	defb 00dh,01bh,08bh	;8b61   11001
	defb 03ah,0a1h,0d8h,00fh,01bh,02ch,00fh,00fh,03ah	;8b64   ELSELOCATE27,15:
	defb 091h,04dh,045h,03ah	;8b6d   PRINTME:
	defb 04dh,0efh,041h,03ah	;8b71   M=A:
	defb 08dh,00dh,0b8h,086h	;8b75   GOSUB900
	defb 000h	;8b79
l11003_fin:
; "HIT BUTTON PLAYER 1": el que apriete, con eso juega
l11010:
	defw l11010_fin,11010		;8b7a   11010
	defb 08dh,00dh,008h,088h,03ah	;8b7e   GOSUB995:
	defb 08dh,00dh,0b2h,087h,03ah	;8b83   GOSUB980:
	defb 048h,024h,0efh,022h,048h,049h,054h,020h,042h,055h,054h,054h,04fh,04eh,020h,050h,04ch,041h,059h,045h,052h,020h,022h,03ah	;8b88   H$="HIT BUTTON PLAYER ":
	defb 0d8h,018h,02ch,00fh,00fh,03ah	;8ba0   LOCATE7,15:
	defb 091h,048h,024h,022h,031h,022h	;8ba6   PRINTH$"1"
	defb 000h	;8bac
l11010_fin:
; El jugador 1 baila
l11020:
	defw l11020_fin,11020		;8bad   11020
	defb 04eh,04eh,0efh,012h,03ah	;8bb1   NN=1:
	defb 08dh,00dh,0c8h,086h,03ah	;8bb6   GOSUB910:
	defb 0b3h,0c7h,011h,02ch,028h,00fh,00fh,0f3h,019h,02ch,00fh,00bh,0f3h,019h,029h,02ch,00fh,00fh,02ch,013h,0f1h,043h,03ah	;8bbb   PUTSPRITE0,(15*8,11*8),15,2+C:
	defb 043h,0efh,028h,043h,0f1h,012h,029h,0fbh,013h	;8bd2   C=(C+1)MOD2
	defb 000h	;8bdb
l11020_fin:
; Ya ha apretado
l11030:
	defw l11030_fin,11030		;8bdc   11030
	defb 08dh,00dh,0ceh,087h,03ah	;8be0   GOSUB990:
	defb 08bh,053h,0eeh,014h,0dah	;8be5   IFS>3THEN
	defb 00dh,0ach,08bh	;8bea   11020
	defb 03ah,0a1h,044h,031h,0efh,053h	;8bed   ELSED1=S
	defb 000h	;8bf3
l11030_fin:
; Solo uno
l11040:
	defw l11040_fin,11040		;8bf4   11040
	defb 08bh,04dh,0efh,012h,0dah	;8bf8   IFM=1THEN
	defb 00dh,06dh,08ch	;8bfd   11500
	defb 000h	;8c00
l11040_fin:
; "HIT BUTTON PLAYER 2"
l11050:
	defw l11050_fin,11050		;8c01   11050
	defb 08dh,00dh,008h,088h,03ah	;8c05   GOSUB995:
	defb 08dh,00dh,066h,087h,03ah	;8c0a   GOSUB960:
	defb 08dh,00dh,0b2h,087h,03ah	;8c0f   GOSUB980:
	defb 0d8h,018h,02ch,00fh,00fh,03ah	;8c14   LOCATE7,15:
	defb 091h,048h,024h,022h,032h,022h	;8c1a   PRINTH$"2"
	defb 000h	;8c20
l11050_fin:
; El jugador 2 baila
l11060:
	defw l11060_fin,11060		;8c21   11060
	defb 08dh,00dh,0c8h,086h,03ah	;8c25   GOSUB910:
	defb 0b3h,0c7h,012h,02ch,028h,00fh,00fh,0f3h,019h,02ch,00fh,00bh,0f3h,019h,029h,02ch,00fh,00fh,02ch,00fh,00ah,0f1h,043h,03ah	;8c2a   PUTSPRITE1,(15*8,11*8),15,10+C:
	defb 043h,0efh,028h,043h,0f1h,012h,029h,0fbh,013h	;8c42   C=(C+1)MOD2
	defb 000h	;8c4b
l11060_fin:
; No puede ser el mismo boton
l11070:
	defw l11070_fin,11070		;8c4c   11070
	defb 04eh,04eh,0efh,012h,03ah	;8c50   NN=1:
	defb 08dh,00dh,0ceh,087h,03ah	;8c55   GOSUB990:
	defb 08bh,053h,0eeh,014h,0f7h,053h,0efh,044h,031h,0dah	;8c5a   IFS>3ORS=D1THEN
	defb 00dh,020h,08ch	;8c64   11060
	defb 03ah,0a1h,044h,032h,0efh,053h	;8c67   ELSED2=S
	defb 000h	;8c6d
l11070_fin:
; Cinco vidas cada uno, nivel 1 y cero puntos
l11500:
	defw l11500_fin,11500		;8c6e   11500
	defb 098h,00ch,033h,0e8h,02ch,00fh,0ffh,03ah	;8c72   POKE&HE833,255:
	defb 098h,00ch,035h,0e8h,02ch,00fh,0ffh,03ah	;8c7a   POKE&HE835,255:
	defb 04ch,0efh,012h,03ah	;8c82   L=1:
	defb 041h,031h,0efh,016h,03ah	;8c86   A1=5:
	defb 041h,032h,0efh,016h,03ah	;8c8b   A2=5:
	defb 053h,031h,0efh,011h,03ah	;8c90   S1=0:
	defb 053h,032h,0efh,011h,03ah	;8c95   S2=0:
	defb 08bh,04dh,0efh,012h,0dah	;8c9a   IFM=1THEN
	defb 041h,032h,0efh,011h,03ah	;8c9f   A2=0:
	defb 098h,00ch,033h,0e8h,02ch,011h	;8ca4   POKE&HE833,0
	defb 000h	;8caa
l11500_fin:
; Sin ruido, y a jugar
l12000:
	defw l12000_fin,12000		;8cab   12000
	defb 0c4h,018h,02ch,00ch,0f8h,000h,03ah	;8caf   SOUND7,&HF8:
	defb 089h,00dh,075h,080h	;8cb6   GOTO10
	defb 000h	;8cba
l12000_fin:

; ===== DATOS =====
; El primer tramo del paseo: posturas, paso y cuantos
l50000:
	defw l50000_fin,50000		;8cbb   50000
	defb 084h,032h,02ch,031h,030h,02ch,030h,02ch,030h,02ch,037h	;8cbf   DATA2,10,0,0,7
	defb 000h	;8cca
l50000_fin:
; Los otros ocho, que se repiten: de lado, abajo, arriba...
l50005:
	defw l50005_fin,50005		;8ccb   50005
	defb 084h,032h,02ch,031h,030h,02ch,030h,02ch,032h,02ch,034h,030h	;8ccf   DATA2,10,0,2,40
	defb 000h	;8cdb
l50005_fin:
; A la derecha
l50010:
	defw l50010_fin,50010		;8cdc   50010
	defb 084h,036h,02ch,038h,02ch,032h,02ch,030h,02ch,034h,038h	;8ce0   DATA6,8,2,0,48
	defb 000h	;8ceb
l50010_fin:
; Hacia abajo
l50020:
	defw l50020_fin,50020		;8cec   50020
	defb 084h,032h,02ch,031h,030h,02ch,030h,02ch,032h,02ch,032h,034h	;8cf0   DATA2,10,0,2,24
	defb 000h	;8cfc
l50020_fin:
; Hacia arriba
l50025:
	defw l50025_fin,50025		;8cfd   50025
	defb 084h,034h,02ch,031h,032h,02ch,030h,02ch,02dh,032h,02ch,031h,036h	;8d01   DATA4,12,0,-2,16
	defb 000h	;8d0e
l50025_fin:
; Hacia abajo
l50026:
	defw l50026_fin,50026		;8d0f   50026
	defb 084h,032h,02ch,031h,030h,02ch,030h,02ch,032h,02ch,031h,036h	;8d13   DATA2,10,0,2,16
	defb 000h	;8d1f
l50026_fin:
; Hacia arriba
l50030:
	defw l50030_fin,50030		;8d20   50030
	defb 084h,034h,02ch,031h,032h,02ch,030h,02ch,02dh,032h,02ch,032h,034h	;8d24   DATA4,12,0,-2,24
	defb 000h	;8d31
l50030_fin:
; A la izquierda
l50040:
	defw l50040_fin,50040		;8d32   50040
	defb 084h,030h,02ch,031h,034h,02ch,02dh,032h,02ch,030h,02ch,034h,038h	;8d36   DATA0,14,-2,0,48
	defb 000h	;8d43
l50040_fin:
; Hacia arriba
l50050:
	defw l50050_fin,50050		;8d44   50050
	defb 084h,034h,02ch,031h,032h,02ch,030h,02ch,02dh,032h,02ch,034h,030h	;8d48   DATA4,12,0,-2,40
	defb 000h	;8d55
l50050_fin:
; Los nombres: Hibiki Godai, M. Uemura y S. Uesaka
l51000:
	defw l51000_fin,51000		;8d56   51000
	defb 084h,06ah,06bh,06ch,073h,074h,075h,02ch,04dh,05bh,055h,045h,04dh,055h,052h,041h,02ch,053h,05bh,055h,045h,053h,041h,04bh	;8d5a   DATAjklstu,M[UEMURA,S[UESAKA
	defb 041h	;8d72
	defb 000h	;8d73
l51000_fin:
; Programa, graficos, rotulo, musica y personajes
l51010:
	defw l51010_fin,51010		;8d74   51010
	defb 084h,050h,052h,04fh,047h,052h,041h,04dh,02ch,047h,052h,041h,050h,048h,049h,043h,053h,02ch,054h,049h,054h,04ch,045h,02ch	;8d78   DATAPROGRAM,GRAPHICS,TITLE,MUSIC,CHARACTER
	defb 04dh,055h,053h,049h,043h,02ch,043h,048h,041h,052h,041h,043h,054h,045h,052h	;8d90
	defb 000h	;8d9f
l51010_fin:
; Quien hizo cada cosa: Godai, Uemura, Uesaka, Godai, Uesaka
l51020:
	defw l51020_fin,51020		;8da0   51020
	defb 084h,030h,02ch,031h,02ch,032h,02ch,030h,02ch,032h	;8da4   DATA0,1,2,0,2
	defb 000h	;8dae
l51020_fin:

; No hay mas lineas
	defw 00000h		;8daf

; ----------------------------------------------------------------------
; DATOS resto_del_programa: Un trozo del final del programa, repetido: los
;   trabajos y quien los hizo. No lo lee nadie
;   0x8db1..0x8df0  (63 bytes)
DATA_resto_del_programa:
	defb 04dh,050h,052h,04fh,047h,052h,041h,04dh,02ch,047h,052h,041h,050h,048h,049h,043h	; 8db1  MPROGRAM,GRAPHIC
	defb 053h,02ch,054h,049h,054h,04ch,045h,02ch,04dh,055h,053h,049h,043h,02ch,043h,048h	; 8dc1  S,TITLE,MUSIC,CH
	defb 041h,052h,041h,043h,054h,045h,052h,000h,0e8h,08dh,04ch,0c7h,084h,030h,02ch,031h	; 8dd1  ARACTER...L..0,1
	defb 02ch,032h,02ch,030h,02ch,032h,000h,000h,000h,01ah,001h,03ah,0a1h,00eh,05ah	; 8de1  ,2,0,2.....:..Z

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX". No la lee nadie
;   0x8df0..0x8df9  (9 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h	; 8df0  ASCII-MSX

; ----------------------------------------------------------------------
; DATOS cabecera_de_la_cinta: Siete bytes que iban delante del codigo maquina.
;   No los lee nadie
;   0x8df9..0x8e00  (7 bytes)
DATA_cabecera_de_la_cinta:
	defb 011h,04dh,003h,000h,025h,000h,030h	; 8df9

; ======================================================================
; CODIGO 0x8e00..0x8e94  (148 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS SEIS PUERTAS DESDE EL BASIC =====
; ----------------------------------------------------------------------
usr_dibujos:		; Carga los dibujos
	jp carga_los_dibujos		;8e00
usr_campo:		; Monta el campo
	jp monta_el_campo		;8e03
usr_juega:		; Juega hasta que pase algo
	jp juega		;8e06
usr_musica:		; Pone la musica
	jp pon_la_musica		;8e09
usr_logotipo:		; La cortinilla de ASCII
	jp cortinilla_del_logotipo		;8e0c   ; Borra la pantalla anterior linea a linea y deja el logotipo de ASCII
usr_baraja:		; Baraja a la vista
	jp baraja_a_la_vista		;8e0f   ; Setenta empujones, con ruido, cada vez mas abajo
juega:
	ld a,(0e835h)		;8e12   ; FFh, juega el primero
	or a			;8e15   ; ¿juega el primero?
	jr z,el_segundo_jugador		;8e16
	ld hl,0e9a8h		;8e18   ; lo que falta para mover al primero
	dec (hl)			;8e1b   ; lo que falta para mover al primero
	call z,mueve_al_primero		;8e1c   ; le toca
el_segundo_jugador:
	ld a,(0e833h)		;8e1f   ; FFh, juega el segundo
	or a			;8e22   ; ¿juega el segundo?
	jr z,el_primer_bicho		;8e23
	ld hl,0e9a9h		;8e25   ; lo que falta para mover al segundo
	dec (hl)			;8e28   ; lo que falta para mover al segundo
	call z,mueve_al_segundo		;8e29
el_primer_bicho:
	ld hl,0e8f8h		;8e2c   ; lo que falta para mover al primer bicho
	dec (hl)			;8e2f   ; lo que falta para mover al primer bicho
	call z,mueve_al_primer_bicho		;8e30
	ld a,(0e834h)		;8e33   ; FFh, hay segundo bicho
	or a			;8e36   ; ¿hay segundo bicho?
	jr z,el_reloj		;8e37
	ld hl,0e8f9h		;8e39   ; lo que falta para mover al segundo
	dec (hl)			;8e3c   ; lo que falta para mover al segundo
	call z,mueve_al_segundo_bicho		;8e3d
el_reloj:
	ld hl,0e8f5h		;8e40   ; lo que falta para que baje el BONUS
	dec (hl)			;8e43   ; lo que falta para que baje el BONUS
	call z,baja_el_BONUS		;8e44
	ld hl,(0e804h)		;8e47   ; el BONUS, en decimal empaquetado
	ld a,h			;8e4a
	or l			;8e4b   ; se acabo el BONUS?
	ld a,000h		;8e4c
	jr nz,ha_pasado_algo		;8e4e
	ld a,0ffh		;8e50
ha_pasado_algo:
	ld hl,0e800h		;8e52   ; los puntos que acaba de hacer el primero
	or (hl)			;8e55   ; puntos de uno o de otro, o uno que ha caido
	inc hl			;8e56
	or (hl)			;8e57
	inc hl			;8e58
	or (hl)			;8e59
	inc hl			;8e5a
	or (hl)			;8e5b
	or a			;8e5c
	ret nz			;8e5d   ; al BASIC
	ld hl,0e924h		;8e5e   ; lo que falta para revisar el campo
	dec (hl)			;8e61   ; lo que falta para revisar el campo
	ld a,(hl)			;8e62   ; lo que falta para revisar el campo
	or a			;8e63
	call z,esta_todo_hecho		;8e64   ; revisa el campo de vez en cuando
	call espera_y_ruido		;8e67   ; Una espera, y el ruido que este sonando
	jr juega		;8e6a
esta_todo_hecho:
	call borra_el_letrero_de_puntos		;8e6c   ; Ladrillos, en el renglon de arriba
	ld hl,0e861h		;8e6f   ; FFh, ese sitio ya esta hecho
	ld a,0ffh		;8e72
	ld b,019h		;8e74   ; los 25
otro_sitio:
	and (hl)			;8e76   ; FFh, ese sitio ya esta hecho
	inc hl			;8e77
	djnz otro_sitio		;8e78
	cp 0ffh		;8e7a   ; ¿ya hecho?
	ret nz			;8e7c
	ld a,0ffh		;8e7d
	ld (0e837h),a		;8e7f   ; FFh, campo terminado
	pop hl			;8e82   ; sale de las dos
	ret			;8e83
borra_el_letrero_de_puntos:		; Ladrillos, en el renglon de arriba
	push hl			;8e84
	push bc			;8e85
	ld hl,01805h		;8e86   ; el renglon de arriba
	ld bc,00011h		;8e89   ; diecisiete ladrillos
	ld a,072h		;8e8c
	call 00056h		;8e8e   ; BIOS FILVRM - Fills VRAM with value
	pop bc			;8e91
	pop hl			;8e92
	ret			;8e93

; ----------------------------------------------------------------------
; DATOS prueba_sin_usar: Un RET y una rutina que pintaba las 25 frutas de otra
;   manera. No la llama nadie
;   0x8e94..0x8ebe  (42 bytes)
DATA_prueba_sin_usar:
	defb 0d9h,021h,058h,0e9h,011h,059h,0e9h,001h,018h,000h,036h,000h,0edh,0b0h,0d9h,07eh	; 8e94  .!X..Y....6....~
	defb 021h,058h,0e9h,006h,019h,0e6h,040h,0b7h,028h,008h,078h,03dh,0cdh,0f8h,093h,010h	; 8ea4  !X....@.(.x=....
	defb 0f9h,0c9h,078h,03dh,0cdh,00dh,094h,010h,0f9h,0c9h	; 8eb4  ..x=......

; ======================================================================
; CODIGO 0x8ebe..0x93f8  (1338 bytes)
; ======================================================================


espera_19:
	ld b,013h		;8ebe
	jr otra_espera		;8ec0
espera_30:
	ld b,01eh		;8ec2
otra_espera:
	push bc			;8ec4
	call espera_y_ruido		;8ec5   ; Una espera, y el ruido que este sonando
	pop bc			;8ec8
	djnz otra_espera		;8ec9   ; B veces
	ret			;8ecb
espera_y_ruido:		; Una espera, y el ruido que este sonando
	ld bc,00200h		;8ecc   ; 512 vueltas
cuenta_atras:
	dec bc			;8ecf
	ld a,b			;8ed0   ; ¿ha llegado a cero?
	or c			;8ed1
	jr nz,cuenta_atras		;8ed2
	push hl			;8ed4
	push de			;8ed5
	push af			;8ed6
	call sigue_el_ruido		;8ed7   ; y el ruido
	pop af			;8eda
	pop de			;8edb
	pop hl			;8edc
	ret			;8edd
mueve_al_primero:
	ld a,(0e830h)		;8ede   ; lo que tarda en moverse el primero
	ld (hl),a			;8ee1
	ld ix,0e806h		;8ee2   ; el jugador 1: columna, linea, paso, botones, postura, color y parpadeo
	ld a,(ix+000h)		;8ee6   ; su columna
	or a			;8ee9
	jp z,sale_el_primero		;8eea   ; esta volviendo a salir
	call nada_delante		;8eed   ; nada bajo los pies, de momento
	ld iy,0e811h		;8ef0   ; el jugador 2, lo mismo
	call anda_el_jugador		;8ef4   ; anda
	ld hl,01b00h		;8ef7   ; los atributos de los sprites
	ld a,(ix+00ah)		;8efa   ; lo que le queda de parpadear
	or a			;8efd
	jr z,empuja_y_cuenta		;8efe
	dec a			;8f00
	ld (ix+00ah),a		;8f01   ; lo que le queda de parpadear
	and 001h		;8f04
	ld a,00fh		;8f06
	jr z,su_color		;8f08
	ld a,008h		;8f0a
su_color:
	ld (ix+007h),a		;8f0c   ; su color
empuja_y_cuenta:
	xor a			;8f0f
	ld (0e926h),a		;8f10   ; FFh, se ha topado con una calavera
	call pon_el_sprite		;8f13   ; pinta su sprite
	call empuja		;8f16   ; empuja
	ld a,(0e926h)		;8f19   ; FFh, se ha topado con una calavera
	ld (0e802h),a		;8f1c   ; FFh, el primero ha caido
	ld a,(0e8efh)		;8f1f   ; los puntos de este empujon
	or a			;8f22   ; ¿ha hecho puntos?
	ret z			;8f23
	ld (0e800h),a		;8f24   ; los puntos que acaba de hacer el primero
	ld a,010h		;8f27
	ld (ix+00ah),a		;8f29   ; dieciseis parpadeos
	ret			;8f2c
mueve_al_segundo:
	ld a,(0e831h)		;8f2d   ; lo que tarda en moverse el segundo
	ld (hl),a			;8f30
	ld ix,0e811h		;8f31   ; el jugador 2, lo mismo
	ld a,(ix+000h)		;8f35   ; su columna
	or a			;8f38
	jr z,sale_el_segundo		;8f39
	call nada_delante		;8f3b   ; de momento
	ld iy,0e806h		;8f3e   ; el jugador 1: columna, linea, paso, botones, postura, color y parpadeo
	call anda_el_jugador		;8f42   ; Solo cambia de direccion en una casilla justa
	ld hl,01b04h		;8f45   ; los atributos de los sprites
	ld a,(ix+00ah)		;8f48   ; lo que le queda de parpadear
	or a			;8f4b
	jr z,empuja_y_cuenta_2		;8f4c
	dec a			;8f4e
	ld (ix+00ah),a		;8f4f   ; lo que le queda de parpadear
	and 001h		;8f52
	or a			;8f54
	ld a,00eh		;8f55
	jr z,su_color_2		;8f57
	ld a,008h		;8f59
su_color_2:
	ld (ix+007h),a		;8f5b   ; su color
empuja_y_cuenta_2:
	xor a			;8f5e
	ld (0e926h),a		;8f5f   ; FFh, se ha topado con una calavera
	ld a,008h		;8f62
	call pon_el_sprite		;8f64   ; HL, sus atributos
	call empuja		;8f67   ; Si aprieta el boton delante de una fruta
	ld a,(0e926h)		;8f6a   ; FFh, se ha topado con una calavera
	ld (0e803h),a		;8f6d   ; FFh, el segundo ha caido
	ld a,(0e8efh)		;8f70   ; los puntos de este empujon
	or a			;8f73   ; ¿ha hecho puntos?
	ret z			;8f74
	ld (0e801h),a		;8f75   ; los puntos que acaba de hacer el segundo
	ld a,010h		;8f78
	ld (ix+00ah),a		;8f7a   ; lo que le queda de parpadear
	ret			;8f7d
sale_el_primero:		; Parpadea hasta que mueve la palanca
	ld e,020h		;8f7e   ; columna
	ld d,028h		;8f80   ; linea
	ld c,00fh		;8f82
	ld b,000h		;8f84
	ld hl,01b00h		;8f86   ; los atributos de los sprites
	jr parpadea		;8f89
sale_el_segundo:
	ld e,0a0h		;8f8b
	ld d,028h		;8f8d
	ld c,00eh		;8f8f
	ld b,008h		;8f91
	ld hl,01b04h		;8f93   ; los atributos de los sprites
parpadea:
	inc (ix+005h)		;8f96   ; hacia donde va
	bit 2,(ix+005h)		;8f99   ; hacia donde va
	ld a,000h		;8f9d
	jr z,pintalo		;8f9f
	ld a,c			;8fa1
pintalo:
	ld (ix+007h),a		;8fa2   ; su color
	ld (ix+000h),e		;8fa5   ; su columna
	ld (ix+001h),d		;8fa8   ; su linea
	ld a,b			;8fab
	push bc			;8fac
	call pon_el_sprite		;8fad   ; HL, sus atributos
	pop bc			;8fb0
	ld (ix+007h),c		;8fb1   ; su color
	ld a,(ix+004h)		;8fb4   ; con que juega, y si tiene el boton apretado
	and 00fh		;8fb7
	call mira_la_palanca		;8fb9   ; A, cual: 0 cursores, 1 y 2 mandos, 3 teclas
	or a			;8fbc
	ret nz			;8fbd
	ld (ix+000h),a		;8fbe   ; su columna
	ld (ix+001h),a		;8fc1   ; su linea
	ret			;8fc4
mueve_al_primer_bicho:
	ld a,(0e832h)		;8fc5   ; lo que tardan en moverse los bichos
	ld (hl),a			;8fc8
	ld ix,0e81ch		;8fc9   ; el primer bicho
	call piensa_el_bicho		;8fcd   ; Solo cuando esta justo en una casilla
	ld hl,01b08h		;8fd0   ; los atributos de los sprites
	jp pinta_y_mira_si_toca		;8fd3
mueve_al_segundo_bicho:
	ld a,(0e832h)		;8fd6   ; lo que tardan en moverse los bichos
	ld (hl),a			;8fd9
	ld ix,0e824h		;8fda   ; el segundo bicho
	call piensa_el_bicho		;8fde   ; Solo cuando esta justo en una casilla
	ld hl,01b0ch		;8fe1   ; los atributos de los sprites
	jp pinta_y_mira_si_toca		;8fe4
piensa_el_bicho:		; Solo cuando esta justo en una casilla
	ld a,(ix+000h)		;8fe7   ; su columna
	and 007h		;8fea   ; ¿justo en una casilla?
	or a			;8fec
	jp nz,a_medio_paso		;8fed
	ld a,(ix+001h)		;8ff0   ; su linea
	and 007h		;8ff3   ; ¿justo en una casilla?
	or a			;8ff5
	jp nz,a_medio_paso		;8ff6
	xor a			;8ff9
	ld (0e8e9h),a		;8ffa   ; a quien persigue
	ld hl,0e806h		;8ffd   ; el jugador 1: columna, linea, paso, botones, postura, color y parpadeo
	call azar		;9000   ; a cual de los dos jugadores, al azar
	bit 0,a		;9003   ; cara o cruz
	jr z,a_quien_persigue		;9005
	ld hl,0e811h		;9007   ; el jugador 2, lo mismo
a_quien_persigue:
	ld a,(ix+005h)		;900a   ; hacia donde va
	ld (ix+004h),a		;900d   ; con que juega, y si tiene el boton apretado
	ld a,(ix+000h)		;9010   ; su columna
	ld b,(hl)			;9013   ; el jugador 2, lo mismo
	cp b			;9014   ; en la misma columna?
	jr nz,en_la_misma_linea		;9015
	inc hl			;9017
	ld a,(ix+001h)		;9018   ; su linea
	ld b,(hl)			;901b
	cp b			;901c
	ld a,005h		;901d   ; hacia abajo
	jr c,va_hacia_el		;901f
	ld a,001h		;9021   ; hacia arriba
	jr va_hacia_el		;9023
en_la_misma_linea:
	inc hl			;9025
	ld a,(ix+001h)		;9026   ; su linea
	ld b,(hl)			;9029
	cp b			;902a
	jr nz,prueba_a_seguir		;902b
	dec hl			;902d
	ld a,(ix+000h)		;902e   ; su columna
	ld b,(hl)			;9031
	cp b			;9032
	ld a,003h		;9033   ; a la derecha
	jr c,va_hacia_el		;9035
	ld a,007h		;9037   ; a la izquierda
	jr va_hacia_el		;9039
va_hacia_el:
	ld (ix+005h),a		;903b   ; hacia donde va
	ld a,0ffh		;903e
	ld (0e902h),a		;9040   ; si el bicho ya ha cambiado de idea
prueba_a_seguir:
	ld iy,0a858h		;9043
	ld a,(ix+005h)		;9047   ; hacia donde va
	call su_postura		;904a   ; segun a donde mire
	call mira_si_cabe		;904d   ; puede?
	or a			;9050
	jr z,anda		;9051
	ld a,(0e902h)		;9053   ; si el bicho ya ha cambiado de idea
	or a			;9056   ; ¿ya lo ha pensado?
	jr z,gira		;9057   ; Un cuarto de vuelta, y otra vez
	inc a			;9059
	ld (0e902h),a		;905a   ; si el bicho ya ha cambiado de idea
	ld a,(ix+004h)		;905d   ; con que juega, y si tiene el boton apretado
	ld (ix+005h),a		;9060   ; hacia donde va
	jr prueba_a_seguir		;9063
gira:		; Un cuarto de vuelta, y otra vez
	ld a,(ix+005h)		;9065   ; hacia donde va
	inc a			;9068
	inc a			;9069
	and 007h		;906a   ; ¿justo en una casilla?
	or 001h		;906c
	ld (ix+005h),a		;906e   ; hacia donde va
anda:
	jr suma_el_paso		;9071
a_medio_paso:
	ld a,(ix+000h)		;9073   ; su columna
	and 007h		;9076   ; ¿justo en una casilla?
	or a			;9078
	jr nz,cambia_de_pie		;9079
	ld a,(ix+001h)		;907b   ; su linea
	and 007h		;907e   ; ¿justo en una casilla?
cambia_de_pie:
	cp 004h		;9080
	jr nz,suma_el_paso		;9082
	inc (ix+006h)		;9084   ; su postura
suma_el_paso:
	ld a,(ix+000h)		;9087   ; su columna
	ld b,(ix+002h)		;908a   ; su paso a lo ancho
	add a,b			;908d
	ld (ix+000h),a		;908e   ; su columna
	ld a,(ix+001h)		;9091   ; su linea
	ld b,(ix+003h)		;9094   ; su paso a lo alto
	add a,b			;9097
	ld (ix+001h),a		;9098   ; su linea
	ret			;909b
pinta_y_mira_si_toca:
	ld a,010h		;909c
	call pon_el_sprite		;909e   ; HL, sus atributos
	ld iy,0e806h		;90a1   ; el jugador 1: columna, linea, paso, botones, postura, color y parpadeo
	call se_tocan		;90a5   ; al primero
	or a			;90a8
	jr z,y_al_segundo		;90a9
	ld (0e802h),a		;90ab   ; FFh, el primero ha caido
y_al_segundo:
	ld iy,0e811h		;90ae   ; el jugador 2, lo mismo
	call se_tocan		;90b2   ; A menos de diez puntos
	or a			;90b5
	ret z			;90b6
	ld (0e803h),a		;90b7   ; FFh, el segundo ha caido
	ret			;90ba
se_tocan:		; A menos de diez puntos
	ld a,(ix+000h)		;90bb   ; su columna
	ld b,(iy+000h)		;90be   ; la columna del otro
	sub b			;90c1   ; sin signo
	jr nc,a_lo_alto		;90c2
	neg		;90c4   ; cambia de signo
a_lo_alto:
	cp 00ah		;90c6
	ld a,000h		;90c8
	ret nc			;90ca
	ld a,(ix+001h)		;90cb   ; su linea
	ld b,(iy+001h)		;90ce   ; la linea del otro
	sub b			;90d1
	jr nc,se_tocan_de_verdad		;90d2
	neg		;90d4   ; cambia de signo
se_tocan_de_verdad:
	cp 00ah		;90d6
	ld a,000h		;90d8
	ret nc			;90da
	dec a			;90db
	ret			;90dc
anda_el_jugador:		; Solo cambia de direccion en una casilla justa
	ld a,(ix+000h)		;90dd   ; su columna
	and 007h		;90e0   ; ¿justo en una casilla?
	or a			;90e2
	jr nz,cambia_de_pie_2		;90e3
	ld a,(ix+001h)		;90e5   ; su linea
	and 007h		;90e8   ; ¿justo en una casilla?
	or a			;90ea
	jr nz,cambia_de_pie_2		;90eb
	ld a,(ix+004h)		;90ed   ; con que juega, y si tiene el boton apretado
	and 00fh		;90f0
	call mira_la_palanca		;90f2   ; la palanca
	ld (ix+005h),a		;90f5   ; hacia donde va
	call su_postura		;90f8   ; su postura
	call mira_si_cabe		;90fb   ; cabe?
	jr avanza		;90fe
cambia_de_pie_2:
	inc (ix+006h)		;9100   ; su postura
avanza:
	call medio_paso_mas		;9103   ; Cuatro puntos
	ret			;9106
empuja:		; Si aprieta el boton delante de una fruta
	xor a			;9107
	ld (0e8efh),a		;9108   ; los puntos de este empujon
	ld a,(ix+004h)		;910b   ; con que juega, y si tiene el boton apretado
	and 00fh		;910e
	call mira_el_boton		;9110   ; El tabulador, para las teclas
	or a			;9113
	jr nz,acaba_de_apretar		;9114
	res 7,(ix+004h)		;9116   ; lo ha soltado
	ret			;911a
acaba_de_apretar:
	bit 7,(ix+004h)		;911b   ; con que juega, y si tiene el boton apretado
	ret nz			;911f
	set 7,(ix+004h)		;9120   ; hasta que lo suelte, no vale otra vez
	ld hl,0e8e1h		;9124   ; los cuatro caracteres que va a pisar
	ld b,004h		;9127
busca_una_fruta:
	bit 6,(hl)		;9129   ; de las cuatro casillas de delante
	jr nz,hay_una		;912b
	inc hl			;912d
	djnz busca_una_fruta		;912e   ; las cuatro
	ret			;9130
hay_una:
	ld a,(hl)			;9131
	and 01fh		;9132   ; su numero, de 0 a 24
	ld b,a			;9134
	exx			;9135
	ld e,a			;9136
	ld d,000h		;9137
	ld hl,0e839h		;9139   ; que fruta hay en cada uno de los 25 sitios
	add hl,de			;913c
	ld a,(hl)			;913d   ; que fruta hay en cada uno de los 25 sitios
	ld hl,0e861h		;913e   ; FFh, ese sitio ya esta hecho
	add hl,de			;9141
	or (hl)			;9142   ; FFh, ese sitio ya esta hecho
	exx			;9143
	cp 00eh		;9144   ; una calavera
	jr nz,desliza_la_fila		;9146
	ld a,0ffh		;9148
	ld (0e926h),a		;914a   ; FFh, se ha topado con una calavera
	ret			;914d
desliza_la_fila:
	call empieza_el_ruido_del_empujon		;914e
	ld a,b			;9151
	ld e,b			;9152
	call fila_del_sitio		;9153   ; su fila
	ld b,a			;9156
	ld a,e			;9157
	call columna_del_sitio		;9158   ; su columna
	ld c,a			;915b
	ld hl,se_deslizan		;915c   ; volvera por ahi
	push hl			;915f
	ld a,(ix+005h)		;9160   ; hacia donde va
	cp 003h		;9163   ; a la derecha
	jp z,a_la_derecha		;9165
	cp 007h		;9168   ; a la izquierda
	jp z,a_la_izquierda		;916a
	cp 005h		;916d   ; hacia abajo
	jp z,hacia_abajo		;916f
	cp 001h		;9172   ; hacia arriba
	jp z,hacia_arriba		;9174
	pop hl			;9177
	ret			;9178
apunta_los_cinco_sitios:		; De donde sale cada fruta y a donde va
	ld de,0e927h		;9179   ; los sitios que se mueven
	ld b,005h		;917c   ; cinco
	ld c,a			;917e
	exx			;917f
	ld de,0e930h		;9180   ; a donde van
	ld c,a			;9183
	exx			;9184
otro_de_los_cinco:
	ld a,(hl)			;9185
	add a,c			;9186   ; mas lo de la fila o la columna
	ld (de),a			;9187   ; de que sitio
	inc hl			;9188
	inc de			;9189
	exx			;918a
	ld a,(hl)			;918b
	add a,c			;918c
	ld (de),a			;918d   ; a cual
	inc hl			;918e
	inc de			;918f
	exx			;9190
	djnz otro_de_los_cinco		;9191
	ld hl,0e839h		;9193   ; que fruta hay en cada uno de los 25 sitios
	ld de,0e93eh		;9196   ; copia de las 25 frutas
	ld bc,00019h		;9199   ; y una copia del campo
	ldir		;919c   ; 25 bytes
	ret			;919e
mueve_las_cinco:
	ld hl,0e927h		;919f   ; los sitios que se mueven
	exx			;91a2
	ld hl,0e930h		;91a3   ; a donde van
	exx			;91a6
	ld b,005h		;91a7   ; cinco
otra_de_las_cinco:
	push bc			;91a9
	ld a,(hl)			;91aa
	push hl			;91ab
	ld hl,0e93eh		;91ac   ; copia de las 25 frutas
	ld c,a			;91af
	ld b,000h		;91b0
	add hl,bc			;91b2
	ld e,(hl)			;91b3   ; la fruta que habia
	exx			;91b4
	ld a,(hl)			;91b5
	exx			;91b6
	ld hl,0e839h		;91b7   ; que fruta hay en cada uno de los 25 sitios
	ld c,a			;91ba
	ld b,000h		;91bb
	add hl,bc			;91bd
	ld (hl),e			;91be   ; en su sitio nuevo
	pop hl			;91bf
	call pinta_la_fruta_del_sitio		;91c0   ; A, el sitio
	inc hl			;91c3
	exx			;91c4
	inc hl			;91c5
	exx			;91c6
	pop bc			;91c7
	djnz otra_de_las_cinco		;91c8
	ret			;91ca
se_deslizan:		; A la vista, y revisa el campo
	call apunta_los_cinco_sitios		;91cb   ; De donde sale cada fruta y a donde va
	ld hl,0e927h		;91ce   ; los sitios que se mueven
	exx			;91d1
	ld hl,0e930h		;91d2   ; a donde van
	exx			;91d5
	ld b,005h		;91d6   ; cinco
otra_que_se_desliza:
	ld e,(hl)			;91d8   ; de donde
	exx			;91d9
	ld a,(hl)			;91da   ; a donde
	exx			;91db
	ld d,a			;91dc
	call desliza_una		;91dd   ; Cuatro caracteres, uno a uno
	inc hl			;91e0
	exx			;91e1
	inc hl			;91e2
	exx			;91e3
	djnz otra_que_se_desliza		;91e4
	call espera_19		;91e6
	call mueve_las_cinco		;91e9   ; ya sin animar
	call revisa_el_campo		;91ec   ; Las doce lineas, y las veces que haga falta
	ret			;91ef
a_la_derecha:
	ld a,c			;91f0
	cp 004h		;91f1   ; en la ultima columna no hay a donde
	jr z,no_se_puede		;91f3
	inc a			;91f5   ; empieza en la de al lado
	ld c,a			;91f6
	add a,a			;91f7   ; por cinco: que caso es
	add a,a			;91f8
	add a,c			;91f9
	ld e,a			;91fa
	ld d,000h		;91fb
	ld hl,0a243h		;91fd   ; los cinco casos
	add hl,de			;9200
	ld a,001h		;9201   ; 1, a la derecha
	ld (0e999h),a		;9203   ; hacia donde se empuja, o cuantas calaveras seguidas
	ld a,b			;9206
	add a,a			;9207   ; por cinco
	add a,a			;9208
	add a,b			;9209
	exx			;920a   ; en el otro juego de registros, la linea que se mueve
	ld hl,0a243h		;920b
	exx			;920e
	ret			;920f
a_la_izquierda:
	ld a,c			;9210
	cp 000h		;9211
	jr z,no_se_puede		;9213
	add a,a			;9215   ; por 4
	add a,a			;9216
	add a,c			;9217
	ld e,a			;9218
	ld d,000h		;9219
	ld hl,0a25ch		;921b   ; los cinco casos
	add hl,de			;921e
	ld a,002h		;921f   ; 2, a la izquierda
	ld (0e999h),a		;9221   ; hacia donde se empuja, o cuantas calaveras seguidas
	ld a,b			;9224
	add a,a			;9225   ; por cinco
	add a,a			;9226
	add a,b			;9227
	exx			;9228
	ld hl,0a25ch		;9229
	exx			;922c
	ret			;922d
hacia_abajo:
	ld a,b			;922e
	cp 004h		;922f
	jr z,no_se_puede		;9231
	inc a			;9233
	ld b,a			;9234
	add a,a			;9235   ; por 4
	add a,a			;9236
	add a,b			;9237
	ld e,a			;9238
	ld d,000h		;9239
	ld hl,0a275h		;923b   ; los cinco casos
	add hl,de			;923e
	ld a,003h		;923f   ; 3, hacia abajo
	ld (0e999h),a		;9241   ; hacia donde se empuja, o cuantas calaveras seguidas
	ld a,c			;9244
	exx			;9245
	ld hl,0a275h		;9246
	exx			;9249
	ret			;924a
hacia_arriba:
	ld a,b			;924b
	cp 000h		;924c
	jr z,no_se_puede		;924e
	add a,a			;9250   ; por cinco
	add a,a			;9251
	add a,b			;9252
	ld e,a			;9253
	ld d,000h		;9254
	ld hl,0a28eh		;9256   ; los cinco casos
	add hl,de			;9259
	ld a,004h		;925a   ; 4, hacia arriba
	ld (0e999h),a		;925c   ; hacia donde se empuja, o cuantas calaveras seguidas
	ld a,c			;925f
	exx			;9260
	ld hl,0a28eh		;9261
	exx			;9264
	ret			;9265
no_se_puede:
	pop hl			;9266   ; no vuelve por 91CB
	ret			;9267
revisa_el_campo:		; Las doce lineas, y las veces que haga falta
	xor a			;9268
	ld (0e8efh),a		;9269   ; los puntos de este empujon
	ld (0e91dh),a		;926c   ; por cuanto se multiplica
otra_vuelta:
	xor a			;926f
	ld (0e91ch),a		;9270   ; FFh, ha caido alguna fila
	ld b,00ch		;9273
otra_linea:
	push bc			;9275
	ld a,b			;9276
	dec a			;9277
	ld c,a			;9278
	add a,a			;9279   ; por cinco
	add a,a			;927a
	add a,c			;927b
	ld e,a			;927c
	ld d,000h		;927d
	ld hl,0a2a7h		;927f
	add hl,de			;9282
	ld (0e9a0h),hl		;9283   ; por que lista va
	exx			;9286
	ld hl,0e839h		;9287   ; que fruta hay en cada uno de los 25 sitios
	exx			;928a
	ld b,005h		;928b   ; cinco
	ld e,0feh		;928d   ; todavia no se de que fruta es
otra_de_la_linea:
	ld a,(hl)			;928f   ; que fruta
	exx			;9290
	ld e,a			;9291
	ld d,000h		;9292
	push hl			;9294
	add hl,de			;9295
	ld a,(hl)			;9296   ; y si esta hecho
	exx			;9297
	ld d,a			;9298
	exx			;9299
	ld hl,0e861h		;929a   ; FFh, ese sitio ya esta hecho
	add hl,de			;929d
	ld a,(hl)			;929e   ; FFh, ese sitio ya esta hecho
	pop hl			;929f
	exx			;92a0
	cp 0ffh		;92a1   ; ese sitio ya esta hecho: vale por cualquiera
	jr z,sigue_la_linea		;92a3
	ld a,e			;92a5
	cp 0feh		;92a6   ; ¿254?
	jr nz,es_la_misma		;92a8
	ld e,d			;92aa
es_la_misma:
	ld a,d			;92ab
	cp e			;92ac
	jr nz,siguiente_linea		;92ad
	cp 00eh		;92af   ; las calaveras no cuentan
	jr z,siguiente_linea		;92b1
sigue_la_linea:
	inc hl			;92b3
	djnz otra_de_la_linea		;92b4
	ld a,e			;92b6
	cp 0feh		;92b7   ; las cinco estaban hechas ya
	jr z,siguiente_linea		;92b9
	push af			;92bb
	call borra_el_letrero_de_puntos		;92bc   ; Ladrillos, en el renglon de arriba
	pop af			;92bf
	call empieza_el_ruido_de_la_linea		;92c0   ; ruido
	call puntos_de_la_linea		;92c3   ; puntos
	ld a,0ffh		;92c6
	ld (0e91ch),a		;92c8   ; FFh, ha caido alguna fila
	ld b,005h		;92cb   ; cinco parpadeos
parpadea_la_linea:
	push bc			;92cd
	ld hl,(0e9a0h)		;92ce   ; por que lista va
	ld b,005h		;92d1   ; cinco
con_la_fruta:
	ld a,(hl)			;92d3
	call pinta_la_fruta_del_sitio		;92d4   ; A, el sitio
	inc hl			;92d7
	djnz con_la_fruta		;92d8
	call espera_30		;92da   ; un rato
	ld hl,(0e9a0h)		;92dd   ; por que lista va
	ld b,005h		;92e0   ; cinco
y_sin_ella:
	ld a,(hl)			;92e2
	ld c,00ch		;92e3   ; en blanco
	call pinta_esa_fruta		;92e5   ; C, cual
	inc hl			;92e8
	djnz y_sin_ella		;92e9
	call espera_30		;92eb   ; un rato
	pop bc			;92ee
	djnz parpadea_la_linea		;92ef
	ld hl,(0e9a0h)		;92f1   ; por que lista va
	exx			;92f4
	ld a,(0e836h)		;92f5   ; el nivel
	and 00fh		;92f8   ; cuantas calaveras tocan en este nivel
	ld e,a			;92fa
	add a,a			;92fb   ; por 4
	add a,a			;92fc
	add a,e			;92fd
	ld e,a			;92fe
	ld d,000h		;92ff
	ld hl,0a2fbh		;9301
	add hl,de			;9304
	ex de,hl			;9305
	exx			;9306
	ld b,005h		;9307   ; cinco
pon_lo_hecho:
	ld a,(hl)			;9309
	exx			;930a
	ld c,a			;930b
	ld b,000h		;930c
	ld hl,0e861h		;930e   ; FFh, ese sitio ya esta hecho
	add hl,bc			;9311
	ld (hl),0ffh		;9312   ; FFh, ese sitio ya esta hecho
	ld hl,0e839h		;9314   ; que fruta hay en cada uno de los 25 sitios
	add hl,bc			;9317
	ex af,af'			;9318   ; lo guarda en los de repuesto
	ld a,(de)			;9319
	inc de			;931a
	or a			;931b
	jr z,pintala		;931c
	ld (hl),00eh		;931e   ; una calavera
pintala:
	ex af,af'			;9320   ; y lo recupera
	exx			;9321
	call pinta_la_fruta_del_sitio		;9322   ; A, el sitio
	inc hl			;9325
	djnz pon_lo_hecho		;9326
siguiente_linea:
	pop bc			;9328
	dec b			;9329
	jp nz,otra_linea		;932a
	ld a,(0e91ch)		;932d   ; FFh, ha caido alguna fila
	or a			;9330   ; ¿ha caido alguna?
	jp nz,otra_vuelta		;9331
	ld b,00ch		;9334
mira_las_calaveras:		; Tres seguidas
	push bc			;9336
	ld a,b			;9337
	dec a			;9338
	ld c,a			;9339
	add a,a			;933a   ; por cinco
	add a,a			;933b
	add a,c			;933c
	ld e,a			;933d
	ld d,000h		;933e
	ld hl,0e92dh		;9340   ; las tres calaveras en fila
	ld (0e997h),hl		;9343   ; por cual de las tres calaveras va
	ld hl,0a2a7h		;9346
	add hl,de			;9349
	exx			;934a
	ld hl,0e839h		;934b   ; que fruta hay en cada uno de los 25 sitios
	exx			;934e
	ld b,005h		;934f   ; cinco
	ld e,0feh		;9351
	xor a			;9353
	ld (0e999h),a		;9354   ; hacia donde se empuja, o cuantas calaveras seguidas
otra_casilla:
	ld a,(hl)			;9357   ; que hay
	exx			;9358
	ld e,a			;9359
	ld d,000h		;935a
	push hl			;935c
	add hl,de			;935d
	ld a,(hl)			;935e   ; y si esta hecho
	exx			;935f
	ld d,a			;9360
	exx			;9361
	ld hl,0e861h		;9362   ; FFh, ese sitio ya esta hecho
	add hl,de			;9365
	ld a,(hl)			;9366   ; FFh, ese sitio ya esta hecho
	pop hl			;9367
	exx			;9368
	cp 0ffh		;9369   ; ¿ya hecho?
	jr z,no_va_seguida		;936b
	ld a,d			;936d
	cp 00eh		;936e   ; ¿una calavera?
	jr nz,no_va_seguida		;9370
	ld a,(0e999h)		;9372   ; hacia donde se empuja, o cuantas calaveras seguidas
	inc a			;9375   ; una mas seguida
	ld (0e999h),a		;9376   ; hacia donde se empuja, o cuantas calaveras seguidas
	push af			;9379
	ld a,(hl)			;937a
	push hl			;937b
	ld hl,(0e997h)		;937c   ; por cual de las tres calaveras va
	ld (hl),a			;937f   ; apunta donde
	inc hl			;9380
	ld (0e997h),hl		;9381   ; por cual de las tres calaveras va
	pop hl			;9384
	pop af			;9385
	cp 003h		;9386
	jr z,tres_calaveras		;9388   ; Parpadean, y el reloj y los bichos se disparan
	jr sigue		;938a
no_va_seguida:
	xor a			;938c
	ld (0e999h),a		;938d   ; hacia donde se empuja, o cuantas calaveras seguidas
	push hl			;9390
	ld hl,0e92dh		;9391   ; las tres calaveras en fila
	ld (0e997h),hl		;9394   ; por cual de las tres calaveras va
	pop hl			;9397
sigue:
	inc hl			;9398
	djnz otra_casilla		;9399
	pop bc			;939b
	djnz mira_las_calaveras		;939c
	ld a,000h		;939e
	ld (0e924h),a		;93a0   ; lo que falta para revisar el campo
	ret			;93a3
tres_calaveras:		; Parpadean, y el reloj y los bichos se disparan
	ld a,(0e82eh)		;93a4   ; lo deprisa que va la musica 2; un 2 es que ya corre
	cp 002h		;93a7   ; ya estaba
	jr z,no_pasa_nada		;93a9
	call quita_la_musica		;93ab   ; calla
	ld a,008h		;93ae   ; volumen de la voz A
	ld e,000h		;93b0
	call 00093h		;93b2   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;93b5
	call 00093h		;93b6   ; BIOS WRTPSG - Writes data to PSG-register
	ld b,00ah		;93b9   ; diez veces
otro_parpadeo:
	push bc			;93bb
	ld b,003h		;93bc
	ld hl,0e92dh		;93be   ; las tres calaveras en fila
apagadas:
	ld a,(hl)			;93c1   ; las tres calaveras en fila
	ld c,00ch		;93c2
	call pinta_esa_fruta		;93c4   ; C, cual
	inc hl			;93c7
	djnz apagadas		;93c8
	call espera_30		;93ca   ; un rato
	ld b,003h		;93cd
	ld hl,0e92dh		;93cf   ; las tres calaveras en fila
encendidas:
	ld a,(hl)			;93d2   ; las tres calaveras en fila
	ld c,00eh		;93d3
	call pinta_esa_fruta		;93d5   ; C, cual
	inc hl			;93d8
	djnz encendidas		;93d9
	call espera_30		;93db   ; un rato
	pop bc			;93de
	djnz otro_parpadeo		;93df
	ld a,002h		;93e1   ; la musica 2
	ld (0e82ch),a		;93e3   ; cual de las tres musicas
	ld (0e82eh),a		;93e6   ; lo deprisa que va la musica 2; un 2 es que ya corre
	ld a,003h		;93e9   ; los bichos, lo mas deprisa
	ld (0e832h),a		;93eb   ; lo que tardan en moverse los bichos
	ld a,014h		;93ee   ; el BONUS baja cinco veces mas deprisa
	ld (0e925h),a		;93f0   ; cada cuanto baja el BONUS
	call pon_la_musica		;93f3   ; otra vez, a su ritmo
no_pasa_nada:
	pop bc			;93f6
	ret			;93f7

; ----------------------------------------------------------------------
; DATOS resto_suelto_1: El final de otra rutina
;   0x93f8..0x9403  (11 bytes)
DATA_resto_suelto_1:
	defb 0e5h,021h,019h,0e9h,036h,000h,021h,058h,0e9h,018h,013h	; 93f8  .!..6.!X...

; ======================================================================
; CODIGO 0x9403..0x9612  (527 bytes)
; ======================================================================


pinta_esa_fruta:		; C, cual
	push hl			;9403
	ld hl,0e919h		;9404   ; 0, la fruta que toque; 2, la de E91A
	ld (hl),002h		;9407   ; 0, la fruta que toque; 2, la de E91A
	inc hl			;9409
	ld (hl),c			;940a
	jr pinta_en_su_sitio		;940b
pinta_la_fruta_del_sitio:		; A, el sitio
	push hl			;940d
	ld hl,0e919h		;940e   ; 0, la fruta que toque; 2, la de E91A
	ld (hl),000h		;9411   ; 0, la fruta que toque; 2, la de E91A
pinta_en_su_sitio:
	ld hl,0e861h		;9413   ; FFh, ese sitio ya esta hecho
	ld (0e995h),hl		;9416   ; que lista se mira
	push de			;9419
	push bc			;941a
	ld c,a			;941b
	ld hl,0a816h		;941c   ; donde va
	add a,a			;941f   ; por 2
	ld e,a			;9420
	ld d,000h		;9421
	add hl,de			;9423
	ld e,(hl)			;9424
	inc hl			;9425
	ld d,(hl)			;9426
	ld hl,01800h		;9427   ; la pantalla
	add hl,de			;942a
	push hl			;942b
	ld hl,0e839h		;942c   ; que fruta hay en cada uno de los 25 sitios
	ld e,c			;942f
	ld d,000h		;9430
	add hl,de			;9432
	push hl			;9433
	ld hl,(0e995h)		;9434   ; que lista se mira
	add hl,de			;9437
	ld e,(hl)			;9438   ; hecho?
	pop hl			;9439
	ld d,(hl)			;943a   ; que fruta
	pop hl			;943b
	ld a,e			;943c
	cp 0ffh		;943d   ; si esta hecho, el marco
	jr nz,cual		;943f
	ld d,00fh		;9441
cual:
	ld a,(0e919h)		;9443   ; 0, la fruta que toque; 2, la de E91A
	or a			;9446   ; ¿una en particular?
	ld a,d			;9447
	jr z,sus_cuatro_caracteres		;9448
	ld a,(0e91ah)		;944a   ; que fruta se pinta
sus_cuatro_caracteres:
	add a,a			;944d   ; por 2
	add a,080h		;944e   ; las frutas empiezan en el caracter 80h
	ld b,a			;9450
	ld de,0001fh		;9451   ; un renglon menos uno
	call 0004dh		;9454   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9457
	inc b			;9458   ; los cuatro caracteres van seguidos: dos arriba...
	ld a,b			;9459
	call 0004dh		;945a   ; BIOS WRTVRM - Writes data in VRAM
	add hl,de			;945d
	ld a,b			;945e
	add a,01fh		;945f   ; ...y dos un renglon mas abajo
	ld b,a			;9461
	call 0004dh		;9462   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9465
	ld a,b			;9466
	inc a			;9467
	call 0004dh		;9468   ; BIOS WRTVRM - Writes data in VRAM
	pop bc			;946b
	pop de			;946c
	pop hl			;946d
	ret			;946e
desliza_una:		; Cuatro caracteres, uno a uno
	exx			;946f
	push hl			;9470
	exx			;9471
	push bc			;9472
	push hl			;9473
	push de			;9474
	ld a,d			;9475   ; si no se mueve, nada
	cp e			;9476
	jr z,no_se_mueve		;9477
	ld e,d			;9479
	ld d,000h		;947a
	ld hl,0e861h		;947c   ; FFh, ese sitio ya esta hecho
	add hl,de			;947f
	ld a,(hl)			;9480   ; FFh, ese sitio ya esta hecho
	cp 0ffh		;9481   ; ¿ya hecho?
	jr z,no_se_mueve		;9483
	ld hl,0e839h		;9485   ; que fruta hay en cada uno de los 25 sitios
	add hl,de			;9488
	ld a,(hl)			;9489   ; que fruta hay en cada uno de los 25 sitios
	add a,a			;948a   ; por 2
	add a,080h		;948b   ; de fruta a caracter
	ld hl,0e936h		;948d   ; los cuatro caracteres de la fruta que sale
	ld (hl),a			;9490   ; los cuatro caracteres de la fruta que sale
	inc a			;9491
	inc hl			;9492
	ld (hl),a			;9493
	add a,01fh		;9494
	inc hl			;9496
	ld (hl),a			;9497
	inc a			;9498
	inc hl			;9499
	ld (hl),a			;949a
	pop de			;949b
	push de			;949c
	ld d,000h		;949d
	ld hl,0e839h		;949f   ; que fruta hay en cada uno de los 25 sitios
	add hl,de			;94a2
	ld a,(hl)			;94a3   ; que fruta hay en cada uno de los 25 sitios
	add a,a			;94a4   ; por 2
	add a,080h		;94a5   ; de fruta a caracter
	ld hl,0e93ah		;94a7   ; los cuatro caracteres de la fruta que entra
	ld (hl),a			;94aa   ; los cuatro caracteres de la fruta que entra
	inc a			;94ab
	inc hl			;94ac
	ld (hl),a			;94ad
	add a,01fh		;94ae
	inc hl			;94b0
	ld (hl),a			;94b1
	inc a			;94b2
	inc hl			;94b3
	ld (hl),a			;94b4
	pop de			;94b5
	push de			;94b6
	ld a,d			;94b7
	add a,a			;94b8   ; por 2
	ld e,a			;94b9
	ld d,000h		;94ba
	ld hl,0a816h		;94bc
	add hl,de			;94bf
	ld e,(hl)			;94c0
	inc hl			;94c1
	ld d,(hl)			;94c2
	ld a,(0e999h)		;94c3   ; hacia donde se empuja, o cuantas calaveras seguidas
	dec a			;94c6
	add a,a			;94c7   ; por 4
	add a,a			;94c8
	ld c,a			;94c9
	ld b,000h		;94ca
	ld hl,0a755h		;94cc   ; en que orden
	add hl,bc			;94cf
	ex de,hl			;94d0
	ld bc,01800h		;94d1
	add hl,bc			;94d4
	ld bc,0001fh		;94d5   ; un renglon menos uno
	call cambia_un_caracter		;94d8   ; uno de los cuatro
	inc hl			;94db
	inc de			;94dc
	call cambia_un_caracter		;94dd   ; uno de los cuatro
	add hl,bc			;94e0
	inc de			;94e1
	call cambia_un_caracter		;94e2   ; uno de los cuatro
	inc hl			;94e5
	inc de			;94e6
	call cambia_un_caracter		;94e7   ; uno de los cuatro
no_se_mueve:
	pop de			;94ea   ; como estaba todo
	pop hl			;94eb
	pop bc			;94ec
	exx			;94ed
	pop hl			;94ee
	exx			;94ef
	ret			;94f0
cambia_un_caracter:
	ld a,(de)			;94f1
	exx			;94f2
	ld hl,0e936h		;94f3   ; los cuatro caracteres de la fruta que sale
	ld e,a			;94f6
	ld d,000h		;94f7
	add hl,de			;94f9
	ld a,(hl)			;94fa   ; los cuatro caracteres de la fruta que sale
	exx			;94fb
	call 0004dh		;94fc   ; BIOS WRTVRM - Writes data in VRAM
	ret			;94ff
nada_delante:
	push hl			;9500
	ld hl,00000h		;9501
	ld (0e8e1h),hl		;9504   ; los cuatro caracteres que va a pisar
	ld (0e8e3h),hl		;9507   ; los cuatro caracteres que va a pisar
	pop hl			;950a
	ret			;950b
mira_si_cabe:		; Los cuatro caracteres de alli; menos de 40h, paso
	ld a,(ix+005h)		;950c   ; hacia donde va
	ld bc,00000h		;950f
	cp 007h		;9512
	ld de,0ffffh		;9514   ; una columna menos
	jr z,donde_va_a_pisar		;9517
	cp 003h		;9519
	ld de,00001h		;951b   ; una mas
	jr z,donde_va_a_pisar		;951e
	ld de,00000h		;9520
	cp 001h		;9523
	ld bc,0ffffh		;9525   ; una fila menos
	jr z,donde_va_a_pisar		;9528
	cp 005h		;952a
	ld bc,00001h		;952c   ; una mas
	jr z,donde_va_a_pisar		;952f
	ld bc,00000h		;9531
donde_va_a_pisar:
	ld (ix+002h),e		;9534   ; su paso a lo ancho
	ld (ix+003h),c		;9537   ; su paso a lo alto
	ld a,(ix+001h)		;953a   ; su linea
	srl a		;953d   ; entre ocho: de puntos a caracteres
	srl a		;953f
	srl a		;9541
	add a,c			;9543   ; y el paso
	push de			;9544
	call por_32		;9545   ; renglones
	ld hl,0e300h		;9548   ; el campo: 24 filas de 32 caracteres
	add hl,de			;954b
	pop de			;954c
	ld a,(ix+000h)		;954d   ; su columna
	srl a		;9550   ; entre 8
	srl a		;9552
	srl a		;9554
	ld c,a			;9556
	ld b,000h		;9557
	ex de,hl			;9559
	add hl,bc			;955a
	ex de,hl			;955b
	add hl,de			;955c
	ld (0e8d9h),hl		;955d   ; donde va a pisar
	ld de,0e8e1h		;9560   ; los cuatro caracteres que va a pisar
	ld a,(hl)			;9563   ; arriba a la izquierda
	cp 040h		;9564   ; ¿algo que no se pisa?
	ld (de),a			;9566
	jr nc,no_cabe		;9567   ; Se queda donde esta
	inc de			;9569
	inc hl			;956a
	ld a,(hl)			;956b   ; arriba a la derecha
	cp 040h		;956c   ; ¿algo que no se pisa?
	ld (de),a			;956e
	jr nc,no_cabe		;956f   ; Se queda donde esta
	inc de			;9571
	ld bc,0001fh		;9572   ; un renglon menos uno
	add hl,bc			;9575
	ld a,(hl)			;9576   ; abajo a la izquierda
	cp 040h		;9577   ; ¿algo que no se pisa?
	ld (de),a			;9579
	jr nc,no_cabe		;957a   ; Se queda donde esta
	inc de			;957c
	inc hl			;957d
	ld a,(hl)			;957e   ; abajo a la derecha
	cp 040h		;957f   ; ¿algo que no se pisa?
	ld (de),a			;9581
	jr nc,no_cabe		;9582   ; Se queda donde esta
	ld e,(ix+000h)		;9584   ; su columna
	ld d,(ix+001h)		;9587   ; su linea
	push de			;958a
	call medio_paso_mas		;958b   ; Cuatro puntos
	call medio_paso_mas		;958e   ; Cuatro puntos
	push iy		;9591
	pop hl			;9593
	call estan_pegados		;9594   ; ni encima del otro jugador
	pop de			;9597
	ld (ix+000h),e		;9598   ; su columna
	ld (ix+001h),d		;959b   ; su linea
	xor a			;959e
	ret			;959f
estan_pegados:
	ld e,(hl)			;95a0
	inc hl			;95a1
	ld d,(hl)			;95a2
	ld a,(ix+000h)		;95a3   ; su columna
	sub e			;95a6
	jr nc,a_lo_alto_2		;95a7
	neg		;95a9   ; cambia de signo
a_lo_alto_2:
	cp 006h		;95ab
	ret nc			;95ad
	ld a,(ix+001h)		;95ae   ; su linea
	sub d			;95b1
	jr nc,pegados		;95b2
	neg		;95b4   ; cambia de signo
pegados:
	cp 006h		;95b6
	ret nc			;95b8
	jr no_cabe		;95b9   ; Se queda donde esta
no_cabe:		; Se queda donde esta
	ld (ix+002h),000h		;95bb   ; su paso a lo ancho
	ld (ix+003h),000h		;95bf   ; su paso a lo alto
	ld a,0ffh		;95c3
	ret			;95c5
su_postura:
	or a			;95c6   ; quieto: la misma
	ret z			;95c7
	ld hl,0a85ch		;95c8
	ld c,a			;95cb
	ld b,000h		;95cc
	add hl,bc			;95ce
	ld a,(hl)			;95cf
	ld (ix+006h),a		;95d0   ; su postura
	ret			;95d3
pon_el_sprite:		; HL, sus atributos
	push af			;95d4
	ld a,(ix+001h)		;95d5   ; su linea
	dec a			;95d8   ; dos puntos por encima
	dec a			;95d9
	call 0004dh		;95da   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;95dd
	ld a,(ix+000h)		;95de   ; su columna
	call 0004dh		;95e1   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;95e4
	ld b,(ix+006h)		;95e5   ; su postura
	pop af			;95e8
	add a,b			;95e9
	add a,a			;95ea   ; cada sprite son cuatro dibujos
	add a,a			;95eb
	call 0004dh		;95ec   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;95ef
	ld a,(ix+007h)		;95f0   ; su color
	call 0004dh		;95f3   ; BIOS WRTVRM - Writes data in VRAM
	ret			;95f6
medio_paso_mas:		; Cuatro puntos
	ld a,(ix+002h)		;95f7   ; su paso a lo ancho
	add a,a			;95fa   ; por 4
	add a,a			;95fb
	ld e,a			;95fc
	ld a,(ix+003h)		;95fd   ; su paso a lo alto
	add a,a			;9600   ; por 4
	add a,a			;9601
	ld d,a			;9602
	ld a,(ix+000h)		;9603   ; su columna
	add a,e			;9606
	ld (ix+000h),a		;9607   ; su columna
	ld a,(ix+001h)		;960a   ; su linea
	add a,d			;960d
	ld (ix+001h),a		;960e   ; su linea
	ret			;9611

; ----------------------------------------------------------------------
; DATOS resto_suelto_2: El final de otra rutina
;   0x9612..0x9621  (15 bytes)
DATA_resto_suelto_2:
	defb 0f5h,0cdh,04ah,000h,0feh,020h,028h,005h,0f1h,0cdh,04dh,000h,0c9h,0f1h,0c9h	; 9612  ..J.. (...M....

; ======================================================================
; CODIGO 0x9621..0x9a53  (1074 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL CAMPO =====
; ----------------------------------------------------------------------
monta_el_campo:
	xor a			;9621
	ld (0e837h),a		;9622   ; FFh, campo terminado
	ld a,064h		;9625   ; lo que tarda en bajar el BONUS
	ld (0e925h),a		;9627   ; cada cuanto baja el BONUS
	ld a,(0e836h)		;962a   ; el nivel
	dec a			;962d
	and 007h		;962e   ; los colores de este nivel
	add a,a			;9630   ; por 2
	ld e,a			;9631
	ld d,000h		;9632
	ld hl,0a848h		;9634
	add hl,de			;9637
	ld e,(hl)			;9638
	inc hl			;9639
	ld d,(hl)			;963a
	ex de,hl			;963b   ; los dibujos
	ld (0e9a0h),hl		;963c   ; por que lista va
	ld de,00400h		;963f
	ld c,002h		;9642
otro_tercio:
	ld b,002h		;9644   ; dos mitades
otra_mitad:
	push bc			;9646
	push hl			;9647
	push de			;9648
	ld bc,00080h		;9649
	call a_los_tres_tercios		;964c   ; los tres tercios
	pop de			;964f
	pop hl			;9650
	ld bc,00100h		;9651   ; la otra mitad del dibujo
	ex de,hl			;9654
	add hl,bc			;9655
	ex de,hl			;9656
	add hl,bc			;9657
	pop bc			;9658
	djnz otra_mitad		;9659
	ld a,c			;965b
	cp 001h		;965c
	jr z,frutas_y_suelo		;965e
	dec c			;9660
	ld hl,(0e9a0h)		;9661   ; por que lista va
	ld de,00800h		;9664   ; los colores van detras
	add hl,de			;9667
	ld de,02400h		;9668
	jr otro_tercio		;966b
frutas_y_suelo:
	call reparte_las_frutas		;966d   ; 25, de ocho clases, al azar
	ld hl,00500h		;9670   ; 5.000 de BONUS
	ld (0e804h),hl		;9673   ; el BONUS, en decimal empaquetado
	call campo_vacio		;9676
	ld hl,0a2e3h		;9679
	ld ix,0e301h		;967c   ; el campo: 24 filas de 32 caracteres
	exx			;9680
	ld hl,0a78dh		;9681
	exx			;9684
	ld b,018h		;9685
otra_fila:
	ld a,(hl)			;9687   ; cual de las cinco
	add a,a			;9688   ; por 2
	inc hl			;9689
	exx			;968a
	ld e,a			;968b
	ld d,000h		;968c
	push hl			;968e
	add hl,de			;968f
	ld e,(hl)			;9690
	inc hl			;9691
	ld d,(hl)			;9692
	ex de,hl			;9693
	push ix		;9694
	pop de			;9696
	ld bc,00019h		;9697
	ldir		;969a   ; 25 caracteres
	ld de,00020h		;969c   ; y al renglon de abajo
	add ix,de		;969f   ; la siguiente
	pop hl			;96a1
	exx			;96a2
	djnz otra_fila		;96a3
	ld b,019h		;96a5
numera_los_sitios:		; Cada fruta, en el campo, es su numero mas 40h
	push bc			;96a7
	ld a,019h		;96a8
	sub b			;96aa
	ld b,a			;96ab
	ld c,a			;96ac
	call numera_un_sitio		;96ad
	pop bc			;96b0
	djnz numera_los_sitios		;96b1
	ld de,0e300h		;96b3   ; el campo: 24 filas de 32 caracteres
	ld hl,01800h		;96b6   ; la pantalla
a_la_pantalla:
	ld a,(de)			;96b9
	bit 6,a		;96ba   ; una fruta: luego
	jr z,suelo_o_pared		;96bc
	ld a,020h		;96be
	jr otro_caracter		;96c0
suelo_o_pared:
	cp 020h		;96c2
	jr z,otro_caracter		;96c4
	and 01fh		;96c6   ; los de abajo del todo
	add a,060h		;96c8
otro_caracter:
	call 0004dh		;96ca   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;96cd
	inc de			;96ce
	ld a,h			;96cf
	cp 01bh		;96d0   ; ¿27?
	jr nz,a_la_pantalla		;96d2
	ld b,019h		;96d4
pinta_las_frutas:
	ld a,b			;96d6
	dec a			;96d7
	call pinta_la_fruta_del_sitio		;96d8   ; A, el sitio
	djnz pinta_las_frutas		;96db
	call pon_las_piedras		;96dd   ; y las piedras
	ret			;96e0
baraja_a_la_vista:		; Setenta empujones, con ruido, cada vez mas abajo
	ld a,00fh		;96e1
	ld e,008h		;96e3
	call 00093h		;96e5   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,00fh		;96e8
	ld e,009h		;96ea
	call 00093h		;96ec   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;96ef   ; tono de la voz A, parte gruesa
	ld e,000h		;96f1
	call 00093h		;96f3   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;96f6   ; tono de la voz A, parte fina
	ld e,032h		;96f8
	call 00093h		;96fa   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,003h		;96fd   ; tono de la voz B, parte gruesa
	ld e,000h		;96ff
	call 00093h		;9701   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,033h		;9704
	ld a,002h		;9706   ; tono de la voz B, parte fina
	call 00093h		;9708   ; BIOS WRTPSG - Writes data to PSG-register
	ld b,046h		;970b
otro_empujon:
	push bc			;970d
	ld a,b			;970e
	cp 00ah		;970f
	ld c,004h		;9711   ; los diez ultimos, solo la fila de abajo
	jr c,todas_las_columnas		;9713
	cp 014h		;9715
	ld c,003h		;9717
	jr c,todas_las_columnas		;9719
	cp 01eh		;971b
	ld c,002h		;971d
	jr c,todas_las_columnas		;971f
	cp 028h		;9721
	ld c,001h		;9723
	jr c,todas_las_columnas		;9725
	ld c,000h		;9727   ; al principio, todas
todas_las_columnas:
	push bc			;9729
	ld b,000h		;972a
	call hacia_abajo		;972c
	call apunta_los_cinco_sitios		;972f   ; De donde sale cada fruta y a donde va
	call mueve_las_cinco		;9732   ; ya sin animar
	pop bc			;9735
	inc c			;9736
	ld a,c			;9737
	cp 005h		;9738
	jr nz,todas_las_columnas		;973a
	ld e,00fh		;973c
	ld a,008h		;973e   ; volumen de la voz A
	call 00093h		;9740   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,00fh		;9743
	ld a,009h		;9745   ; volumen de la voz B
	call 00093h		;9747   ; BIOS WRTPSG - Writes data to PSG-register
	ld b,008h		;974a
	call otra_espera		;974c
	ld e,000h		;974f
	ld a,008h		;9751   ; volumen de la voz A
	call 00093h		;9753   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,000h		;9756
	ld a,009h		;9758   ; volumen de la voz B
	call 00093h		;975a   ; BIOS WRTPSG - Writes data to PSG-register
	ld b,008h		;975d
	call otra_espera		;975f
	pop bc			;9762
	djnz otro_empujon		;9763
	call revisa_el_campo		;9765   ; por si ha salido alguna ya hecha
	ld a,(0e8efh)		;9768   ; los puntos de este empujon
	ld (0e800h),a		;976b   ; los puntos que acaba de hacer el primero
	ld (0e801h),a		;976e   ; los puntos que acaba de hacer el segundo
	ret			;9771
pon_las_piedras:
	ld hl,0a34bh		;9772
	ld a,(0e838h)		;9775   ; el nivel, de 1 a 25
	dec a			;9778
	add a,a			;9779   ; por 2
	ld e,a			;977a
	ld d,000h		;977b
	add hl,de			;977d   ; la lista de este nivel
	ld e,(hl)			;977e
	inc hl			;977f
	ld d,(hl)			;9780
	ex de,hl			;9781
otra_piedra:
	ld e,(hl)			;9782   ; la columna
	inc hl			;9783
	ld d,(hl)			;9784   ; la fila
	inc hl			;9785
	ld a,e			;9786
	cp 0ffh		;9787   ; ¿ya hecho?
	ret z			;9789
	push af			;978a
	ld a,d			;978b
	add a,a			;978c   ; por 2
	dec a			;978d
	call por_32		;978e   ; renglones
	pop af			;9791
	add a,a			;9792   ; por 2
	add a,e			;9793
	ld e,a			;9794
	ld a,000h		;9795
	adc a,d			;9797
	ld d,a			;9798
	push hl			;9799
	ld hl,0e300h		;979a   ; el campo: 24 filas de 32 caracteres
	add hl,de			;979d
	ld a,080h		;979e   ; no se puede pisar
	ld (hl),a			;97a0   ; cuatro caracteres
	inc hl			;97a1
	ld (hl),a			;97a2
	ld bc,0001fh		;97a3   ; un renglon menos uno
	add hl,bc			;97a6
	ld (hl),a			;97a7
	inc hl			;97a8
	ld (hl),a			;97a9
	ld a,072h		;97aa   ; un ladrillo
	ld hl,01800h		;97ac   ; la pantalla
	add hl,de			;97af
	call 0004dh		;97b0   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;97b3
	ld a,072h		;97b4
	call 0004dh		;97b6   ; BIOS WRTVRM - Writes data in VRAM
	add hl,bc			;97b9
	ld a,072h		;97ba
	call 0004dh		;97bc   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;97bf
	ld a,072h		;97c0
	call 0004dh		;97c2   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;97c5
	jr otra_piedra		;97c6
numera_un_sitio:
	ld a,c			;97c8
	add a,a			;97c9   ; dos bytes cada uno
	ld e,a			;97ca
	ld d,000h		;97cb
	ld hl,0a816h		;97cd
	add hl,de			;97d0
	ld e,(hl)			;97d1
	inc hl			;97d2
	ld d,(hl)			;97d3
	ld hl,0e300h		;97d4   ; el campo: 24 filas de 32 caracteres
	add hl,de			;97d7
	ld a,b			;97d8   ; el numero del sitio
	or 040h		;97d9
	ld de,0001fh		;97db   ; un renglon menos uno
	ld b,002h		;97de
dos_y_dos:
	ld (hl),a			;97e0   ; el campo: 24 filas de 32 caracteres
	inc hl			;97e1
	ld (hl),a			;97e2
	add hl,de			;97e3
	djnz dos_y_dos		;97e4
	ret			;97e6
carga_los_dibujos:
	call 0007eh		;97e7   ; BIOS SETGRP - Switches VDP to SCREEN 2 mode | SCREEN 2, sin cambiar lo demas
	ld hl,02000h		;97ea   ; los colores de los caracteres, tercio 1
	ld bc,01800h		;97ed
	ld a,0f0h		;97f0   ; letras blancas
	call 00056h		;97f2   ; BIOS FILVRM - Fills VRAM with value
	ld hl,02600h		;97f5   ; los colores de los caracteres, tercio 1
	ld bc,00200h		;97f8
	ld a,0b0h		;97fb   ; y amarillas
	call 00056h		;97fd   ; BIOS FILVRM - Fills VRAM with value
	ld hl,00000h		;9800
	ld bc,01800h		;9803
	ld a,000h		;9806
	call 00056h		;9808   ; BIOS FILVRM - Fills VRAM with value
	ld hl,0ac00h		;980b
	ld de,00000h		;980e
	ld bc,00400h		;9811
	call a_los_tres_tercios		;9814   ; los tres tercios
	ld hl,0ac00h		;9817
	ld de,00600h		;981a
	ld bc,00200h		;981d
	call 0005ch		;9820   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,00100h		;9823
	ld bc,00008h		;9826
	ld a,000h		;9829
	call rellena_los_tres_tercios		;982b   ; de un color
	ld hl,0a900h		;982e
	ld de,03800h		;9831
	ld bc,00400h		;9834
	call 0005ch		;9837   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0af00h		;983a
	ld de,004e0h		;983d
	ld bc,00010h		;9840
	push hl			;9843
	push bc			;9844
	call a_los_tres_tercios		;9845   ; los tres tercios
	pop bc			;9848
	pop hl			;9849
	add hl,bc			;984a
	ld de,005e0h		;984b
	call a_los_tres_tercios		;984e   ; los tres tercios
	ld bc,00010h		;9851
	ld hl,0af30h		;9854
	ld de,004f0h		;9857
	push hl			;985a
	push bc			;985b
	call a_los_tres_tercios		;985c   ; los tres tercios
	pop bc			;985f
	pop hl			;9860
	add hl,bc			;9861
	ld de,005f0h		;9862
	call a_los_tres_tercios		;9865   ; los tres tercios
	ld hl,024e0h		;9868   ; los colores de los caracteres, tercio 1
	ld bc,00010h		;986b
	ld a,01eh		;986e
	call rellena_los_tres_tercios		;9870   ; de un color
	ld hl,025e0h		;9873   ; los colores de los caracteres, tercio 1
	ld bc,00010h		;9876
	ld a,01eh		;9879
	call rellena_los_tres_tercios		;987b   ; de un color
	ld hl,024f0h		;987e   ; los colores de los caracteres, tercio 1
	ld bc,00010h		;9881
	ld a,01fh		;9884
	call rellena_los_tres_tercios		;9886   ; de un color
	ld hl,025f0h		;9889   ; los colores de los caracteres, tercio 1
	ld bc,00010h		;988c
	ld a,01fh		;988f
	call rellena_los_tres_tercios		;9891   ; de un color
	ld hl,02390h		;9894   ; los colores de los caracteres, tercio 1
	ld bc,00008h		;9897
	ld a,061h		;989a
	call rellena_los_tres_tercios		;989c   ; de un color
	ld hl,02370h		;989f   ; los colores de los caracteres, tercio 1
	ld bc,00020h		;98a2   ; 32 bytes
	ld a,040h		;98a5
	call rellena_los_tres_tercios		;98a7   ; de un color
	ret			;98aa
a_los_tres_tercios:
	push bc			;98ab
	push de			;98ac
	push hl			;98ad
	call 0005ch		;98ae   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;98b1
	pop de			;98b2
	ld bc,00800h		;98b3   ; un tercio de la pantalla
	ex de,hl			;98b6
	add hl,bc			;98b7   ; el tercio siguiente
	ex de,hl			;98b8
	pop bc			;98b9
	push bc			;98ba
	push de			;98bb
	push hl			;98bc
	call 0005ch		;98bd   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;98c0
	pop de			;98c1
	ld bc,00800h		;98c2   ; un tercio de la pantalla
	ex de,hl			;98c5
	add hl,bc			;98c6
	ex de,hl			;98c7
	pop bc			;98c8
	call 0005ch		;98c9   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ret			;98cc
rellena_los_tres_tercios:
	exx			;98cd
	ld b,003h		;98ce
otro_tercio_2:
	exx			;98d0
	ld de,00800h		;98d1   ; un tercio de la pantalla
	push hl			;98d4
	push de			;98d5
	push bc			;98d6
	push af			;98d7
	call 00056h		;98d8   ; BIOS FILVRM - Fills VRAM with value
	pop af			;98db
	pop bc			;98dc
	pop de			;98dd
	pop hl			;98de
	add hl,de			;98df   ; el tercio siguiente
	exx			;98e0
	djnz otro_tercio_2		;98e1
	exx			;98e3
	ret			;98e4
reparte_las_frutas:		; 25, de ocho clases, al azar
	ld hl,0a865h		;98e5
	ld de,0e806h		;98e8   ; el jugador 1: columna, linea, paso, botones, postura, color y parpadeo
	ld bc,00026h		;98eb
	ldir		;98ee   ; los dos jugadores y los bichos, a su sitio
	ld hl,0e8b1h		;98f0   ; once FFh. No los lee nadie
	ld de,0e8b2h		;98f3   ; once FFh. No los lee nadie
	ld bc,0000ah		;98f6
	ld a,0ffh		;98f9
	ld (hl),a			;98fb   ; once FFh. No los lee nadie
	ldir		;98fc   ; once FFh
	ld hl,0e861h		;98fe   ; FFh, ese sitio ya esta hecho
	ld de,0e862h		;9901   ; FFh, ese sitio ya esta hecho
	ld bc,0001eh		;9904
	xor a			;9907
	ld (hl),a			;9908   ; FFh, ese sitio ya esta hecho
	ldir		;9909   ; nada hecho
	ld hl,0e839h		;990b   ; que fruta hay en cada uno de los 25 sitios
	ld de,0e83ah		;990e   ; que fruta hay en cada uno de los 25 sitios
	ld bc,00019h		;9911
	dec a			;9914
	ld (hl),a			;9915   ; que fruta hay en cada uno de los 25 sitios
	ldir		;9916   ; nada puesto
	ld c,000h		;9918   ; la primera clase
	ld a,(0e836h)		;991a   ; el nivel
	dec a			;991d
	srl a		;991e   ; entre 2
	and 003h		;9920
	add a,a			;9922   ; por 8
	add a,a			;9923
	add a,a			;9924
	ld e,a			;9925
	ld d,000h		;9926
	ld hl,0a76dh		;9928   ; cuantas de cada
	add hl,de			;992b
	ld (0e9a0h),hl		;992c   ; por que lista va
otra_clase:
	ld hl,(0e9a0h)		;992f   ; por que lista va
	ld b,(hl)			;9932   ; cuantas
	inc hl			;9933
	ld (0e9a0h),hl		;9934   ; por que lista va
busca_un_hueco:
	call azar		;9937   ; Con el registro R y lo que salio antes
	cp 019h		;993a   ; de 0 a 24
	jr nc,busca_un_hueco		;993c
	ld e,a			;993e
	ld d,000h		;993f
	ld hl,0e839h		;9941   ; que fruta hay en cada uno de los 25 sitios
	add hl,de			;9944
	ld a,(hl)			;9945   ; que fruta hay en cada uno de los 25 sitios
	cp 0ffh		;9946   ; ya hay una
	jr nz,busca_un_hueco		;9948
	ld (hl),c			;994a   ; ahi se queda
	djnz busca_un_hueco		;994b
	inc c			;994d   ; otra clase
	ld a,c			;994e
	cp 008h		;994f
	jr nz,otra_clase		;9951
	ld hl,00000h		;9953
	ld (0e800h),hl		;9956   ; los puntos que acaba de hacer el primero
	ld (0e802h),hl		;9959   ; FFh, el primero ha caido
	ret			;995c
campo_vacio:
	ld hl,0e300h		;995d   ; el campo: 24 filas de 32 caracteres
	ld de,0e301h		;9960   ; el campo: 24 filas de 32 caracteres
	ld a,020h		;9963   ; suelo
	ld (hl),a			;9965   ; el campo: 24 filas de 32 caracteres
	ld bc,00300h		;9966
	ldir		;9969   ; 768 bytes
	ret			;996b
por_32:
	ld d,a			;996c
	ld e,000h		;996d
	srl d		;996f   ; entre ocho, con lo que sobra en E
	rr e		;9971
	srl d		;9973   ; entre 2
	rr e		;9975
	srl d		;9977   ; entre 2
	rr e		;9979
	ret			;997b
azar:		; Con el registro R y lo que salio antes
	push bc			;997c
	ld a,(0e918h)		;997d   ; la cuenta del azar
	ld b,a			;9980
	add a,a			;9981   ; por cinco
	add a,a			;9982
	add a,b			;9983
	ld b,a			;9984
	ld a,r		;9985
	add a,b			;9987
	ld (0e918h),a		;9988   ; la cuenta del azar
	pop bc			;998b
	ret			;998c
pon_la_musica:
	ld a,(0e82ch)		;998d   ; cual de las tres musicas
	call empieza_la_musica		;9990   ; Es el mismo motor que el de Ladder Building
	ld hl,0a10fh		;9993
	ld (0e977h),hl		;9996   ; voz A: el principio
	ld hl,09ecch		;9999
	ld (0e982h),hl		;999c   ; voz B: el principio
	ld hl,09fedh		;999f
	ld (0e98ch),hl		;99a2   ; voz C: el principio
	ret			;99a5
fila_del_sitio:
	push hl			;99a6
	push de			;99a7
	ld hl,0a22ah		;99a8   ; la tabla
	ld e,a			;99ab
	ld d,000h		;99ac
	add hl,de			;99ae   ; el sitio
	ld a,(hl)			;99af
	pop de			;99b0
	pop hl			;99b1
	ret			;99b2
columna_del_sitio:
	push hl			;99b3
	push de			;99b4
	ld hl,0a211h		;99b5
	ld e,a			;99b8
	ld d,000h		;99b9
	add hl,de			;99bb   ; el sitio
	ld a,(hl)			;99bc
	pop de			;99bd
	pop hl			;99be
	ret			;99bf

; ----------------------------------------------------------------------
; ===== PUNTOS, RELOJ Y RUIDOS =====
; ----------------------------------------------------------------------
puntos_de_la_linea:
	ld hl,0a765h		;99c0
	ld e,a			;99c3
	ld d,000h		;99c4
	add hl,de			;99c6
	ld a,(hl)			;99c7   ; los de esa fruta
	ld (0e999h),a		;99c8   ; hacia donde se empuja, o cuantas calaveras seguidas
	ld b,a			;99cb
	xor a			;99cc
a_decimal:
	add a,001h		;99cd
	daa			;99cf   ; en decimal
	djnz a_decimal		;99d0
	ld h,a			;99d2
	ld l,000h		;99d3
	ld (0e91eh),hl		;99d5   ; los puntos de la fruta, en decimal
	ld de,0e91eh		;99d8   ; los puntos de la fruta, en decimal
	ld hl,0e922h		;99db   ; sus cifras
	call dos_cifras		;99de   ; de decimal empaquetado a dos cifras
	inc de			;99e1
	dec hl			;99e2
	dec hl			;99e3
	dec hl			;99e4
	call dos_cifras		;99e5   ; de decimal empaquetado a dos cifras
	ld hl,0e920h		;99e8   ; sus cifras
	ld a,(hl)			;99eb   ; sus cifras
	ld b,003h		;99ec
quita_los_ceros:
	or a			;99ee   ; un cero delante
	jr nz,letrero_de_puntos		;99ef
	call un_hueco		;99f1   ; sin ceros delante
	djnz quita_los_ceros		;99f4
letrero_de_puntos:
	ld b,004h		;99f6
	ld hl,01806h		;99f8   ; fila 0, columna 6
	ld de,0e920h		;99fb   ; sus cifras
otra_cifra:
	ld a,(de)			;99fe
	add a,030h		;99ff
	call 0004dh		;9a01   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9a04
	inc de			;9a05
	djnz otra_cifra		;9a06
	ld hl,09a53h		;9a08   ; letrero POINT
	ld de,0180ah		;9a0b
	ld bc,00007h		;9a0e
	call 0005ch		;9a11   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,(0e8efh)		;9a14   ; los puntos de este empujon
	or a			;9a17   ; ¿ha hecho puntos?
	jr nz,multiplicado_por		;9a18   ; Si caen varias de un empujon, por dos, por tres...
	ld a,001h		;9a1a
	ld (0e91dh),a		;9a1c   ; por cuanto se multiplica
	jr suma_los_puntos		;9a1f
multiplicado_por:		; Si caen varias de un empujon, por dos, por tres...
	ld a,(0e91dh)		;9a21   ; por cuanto se multiplica
	ld hl,01811h		;9a24   ; fila 0, columna 17
	ld b,a			;9a27
	ld a,07ah		;9a28
	call 0004dh		;9a2a   ; BIOS WRTVRM - Writes data in VRAM
	ld a,020h		;9a2d
	inc hl			;9a2f
	call 0004dh		;9a30   ; BIOS WRTVRM - Writes data in VRAM
	ld a,b			;9a33
	add a,030h		;9a34
	inc hl			;9a36
	call 0004dh		;9a37   ; BIOS WRTVRM - Writes data in VRAM
	ld a,020h		;9a3a
	inc hl			;9a3c
	call 0004dh		;9a3d   ; BIOS WRTVRM - Writes data in VRAM
suma_los_puntos:
	ld a,(0e91dh)		;9a40   ; por cuanto se multiplica
	ld b,a			;9a43
	inc a			;9a44
	ld (0e91dh),a		;9a45   ; por cuanto se multiplica
	ld hl,0e8efh		;9a48   ; los puntos de este empujon
otra_vez:
	ld a,(0e999h)		;9a4b   ; hacia donde se empuja, o cuantas calaveras seguidas
	add a,(hl)			;9a4e   ; los puntos de este empujon
	ld (hl),a			;9a4f   ; los puntos de este empujon
	djnz otra_vez		;9a50
	ret			;9a52

; ----------------------------------------------------------------------
; DATOS letrero_POINT: " POINT" y un espacio
;   0x9a53..0x9a5a  (7 bytes)
DATA_letrero_POINT:
	defb 020h,050h,04fh,049h,04eh,054h,020h	; 9a53

; ======================================================================
; CODIGO 0x9a5a..0x9b62  (264 bytes)
; ======================================================================


baja_el_BONUS:
	ld a,(0e925h)		;9a5a   ; cada cuanto baja el BONUS
	ld (hl),a			;9a5d
	push bc			;9a5e
	push de			;9a5f
	push hl			;9a60
	ld hl,(0e804h)		;9a61   ; el BONUS, en decimal empaquetado
	ld a,l			;9a64
	ld l,001h		;9a65
	sub l			;9a67   ; uno menos
	daa			;9a68   ; en decimal
	ld l,a			;9a69
	ld a,h			;9a6a
	ld h,000h		;9a6b
	sbc a,h			;9a6d
	daa			;9a6e   ; en decimal
	ld h,a			;9a6f
	ld (0e804h),hl		;9a70   ; el BONUS, en decimal empaquetado
	ld de,0e804h		;9a73   ; el BONUS, en decimal empaquetado
	ld hl,0e8f2h		;9a76   ; las cifras del BONUS
	call dos_cifras		;9a79   ; de decimal empaquetado a dos cifras
	inc de			;9a7c
	dec hl			;9a7d
	dec hl			;9a7e
	dec hl			;9a7f
	call dos_cifras		;9a80   ; de decimal empaquetado a dos cifras
	ld hl,0e8f0h		;9a83   ; las cifras del BONUS
	ld a,(hl)			;9a86   ; las cifras del BONUS
	ld b,003h		;9a87
quita_los_ceros_2:
	or a			;9a89
	jr nz,pinta_el_BONUS		;9a8a
	call un_hueco		;9a8c   ; sin ceros delante
	djnz quita_los_ceros_2		;9a8f
pinta_el_BONUS:
	ld b,004h		;9a91
	ld hl,019fah		;9a93   ; fila 15, columna 26
	ld de,0e8f0h		;9a96   ; las cifras del BONUS
otra_cifra_2:
	ld a,(de)			;9a99
	add a,030h		;9a9a
	call 0004dh		;9a9c   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;9a9f
	inc de			;9aa0
	djnz otra_cifra_2		;9aa1
	ld hl,(0e804h)		;9aa3   ; el BONUS, en decimal empaquetado
	ld a,h			;9aa6
	or a			;9aa7
	jr nz,ya		;9aa8
	ld a,l			;9aaa
	cp 050h		;9aab   ; quedan 500: la musica, mas deprisa
	jr nz,ya		;9aad
	ld a,(0e82eh)		;9aaf   ; lo deprisa que va la musica 2; un 2 es que ya corre
	cp 002h		;9ab2   ; ¿ya va deprisa?
	jr z,ya		;9ab4
	ld a,002h		;9ab6
	ld (0e82eh),a		;9ab8   ; lo deprisa que va la musica 2; un 2 es que ya corre
	call pon_la_musica		;9abb   ; otra vez, a su ritmo
ya:
	pop hl			;9abe
	pop de			;9abf
	pop bc			;9ac0
	ret			;9ac1
un_hueco:
	ld a,0f0h		;9ac2
	ld (hl),a			;9ac4
	inc hl			;9ac5
	ld a,(hl)			;9ac6
	ret			;9ac7
dos_cifras:
	ld a,(de)			;9ac8   ; la cifra de la izquierda
	and 0f0h		;9ac9
	rrca			;9acb
	rrca			;9acc
	rrca			;9acd
	rrca			;9ace
	ld (hl),a			;9acf
	ld a,(de)			;9ad0   ; y la de la derecha
	and 00fh		;9ad1
	inc hl			;9ad3
	ld (hl),a			;9ad4
	ret			;9ad5
sigue_el_ruido:
	ld a,(0e8fbh)		;9ad6   ; por donde va ese ruido
	or a			;9ad9   ; ¿suena algo?
	ret z			;9ada
	ld a,(0e8fah)		;9adb   ; el ruido que suena: 1 o 2
	cp 001h		;9ade   ; ¿el del empujon?
	jp z,ruido_del_empujon		;9ae0
	cp 002h		;9ae3   ; ¿el de la linea?
	jp z,ruido_de_la_linea		;9ae5   ; Un tono que salta y baja
	ret			;9ae8
ruido_de_la_linea:		; Un tono que salta y baja
	ld a,(0e8fbh)		;9ae9   ; por donde va ese ruido
	add a,0fch		;9aec   ; cuatro menos
	ld (0e8fbh),a		;9aee   ; por donde va ese ruido
	ld b,a			;9af1
	bit 4,a		;9af2   ; a saltos
	jr z,escribelo		;9af4
	add a,00ah		;9af6
escribelo:
	ld e,a			;9af8
	ld a,004h		;9af9   ; tono de la voz C, parte fina
	call 00093h		;9afb   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,b			;9afe
	or a			;9aff   ; ¿ha terminado?
	ret nz			;9b00
calla_la_voz_C:
	ld e,000h		;9b01
	ld a,00ah		;9b03   ; volumen de la voz C
	call 00093h		;9b05   ; BIOS WRTPSG - Writes data to PSG-register
	ret			;9b08
ruido_del_empujon:
	call cuenta_del_ruido		;9b09
	ld l,a			;9b0c
	add a,011h		;9b0d
	ld e,a			;9b0f
	ld a,006h		;9b10   ; periodo del ruido
	call 00093h		;9b12   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,l			;9b15
	or a			;9b16
	ret nz			;9b17
	ld e,0b8h		;9b18
	ld a,007h		;9b1a   ; que voces suenan, y cual lleva ruido
	call 00093h		;9b1c   ; BIOS WRTPSG - Writes data to PSG-register
	jr calla_la_voz_C		;9b1f
cuenta_del_ruido:
	ld hl,0e8fbh		;9b21   ; por donde va ese ruido
	dec (hl)			;9b24   ; por donde va ese ruido
	ld a,(hl)			;9b25   ; por donde va ese ruido
	ret			;9b26
empieza_el_ruido_de_la_linea:
	push af			;9b27
	push de			;9b28
	ld de,0f002h		;9b29
	ld (0e8fah),de		;9b2c   ; el ruido que suena: 1 o 2
	ld a,00ah		;9b30   ; volumen de la voz C
	ld e,00fh		;9b32
	call 00093h		;9b34   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,005h		;9b37
	ld e,000h		;9b39
	call 00093h		;9b3b   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,007h		;9b3e   ; que voces suenan, y cual lleva ruido
	ld e,0b8h		;9b40
	call 00093h		;9b42   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;9b45
	pop af			;9b46
	ret			;9b47
empieza_el_ruido_del_empujon:
	push af			;9b48
	push de			;9b49
	ld de,00601h		;9b4a
	ld (0e8fah),de		;9b4d   ; el ruido que suena: 1 o 2
	ld e,00fh		;9b51
	ld a,00ah		;9b53   ; volumen de la voz C
	call 00093h		;9b55   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,098h		;9b58
	ld a,007h		;9b5a   ; que voces suenan, y cual lleva ruido
	call 00093h		;9b5c   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;9b5f
	pop af			;9b60
	ret			;9b61

; ----------------------------------------------------------------------
; DATOS resto_suelto_3: El final de otra rutina
;   0x9b62..0x9b74  (18 bytes)
DATA_resto_suelto_3:
	defb 021h,000h,01bh,00eh,0c7h,006h,020h,011h,004h,000h,079h,0cdh,04dh,000h,019h,010h	; 9b62  !..... ...y.M...
	defb 0f9h,0c9h	; 9b72

; ======================================================================
; CODIGO 0x9b74..0x9e0c  (664 bytes)
; ======================================================================


mira_la_palanca:		; A, cual: 0 cursores, 1 y 2 mandos, 3 teclas
	cp 003h		;9b74
	jp nz,000d5h		;9b76   ; BIOS GTSTCK - Returns the joystick status
	ld a,000h		;9b79   ; el 2: hacia arriba
	call 00141h		;9b7b   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;9b7e
	ld a,001h		;9b80
	ret z			;9b82   ; esa
	ld a,005h		;9b83   ; la W: hacia abajo
	call 00141h		;9b85   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 4,a		;9b88
	ld a,005h		;9b8a
	ret z			;9b8c
	ld a,004h		;9b8d   ; la Q: a la izquierda
	call 00141h		;9b8f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 6,a		;9b92
	ld a,007h		;9b94
	ret z			;9b96
	ld a,003h		;9b97   ; la E: a la derecha
	call 00141h		;9b99   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	bit 2,a		;9b9c
	ld a,003h		;9b9e
	ret z			;9ba0
	xor a			;9ba1
	ret			;9ba2
mira_el_boton:		; El tabulador, para las teclas
	cp 003h		;9ba3
	jp nz,000d8h		;9ba5   ; BIOS GTTRIG - Returns current trigger status
	ld a,007h		;9ba8   ; la fila 7 del teclado
	call 00141h		;9baa   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 0f7h		;9bad
	ld a,0ffh		;9baf
	ret z			;9bb1
	xor a			;9bb2
	ret			;9bb3
quita_la_musica:
	di			;9bb4
	ld a,0c9h		;9bb5   ; un RET en el gancho
	ld (0fd9ah),a		;9bb7
	ei			;9bba
	ret			;9bbb

; ----------------------------------------------------------------------
; ===== LA MUSICA =====
; ----------------------------------------------------------------------
empieza_la_musica:		; Es el mismo motor que el de Ladder Building
	di			;9bbc
	push af			;9bbd
	ld a,0c3h		;9bbe   ; un JP en el gancho
	ld (0fd9ah),a		;9bc0
	ld hl,interrupcion		;9bc3
	ld (0fd9bh),hl		;9bc6
	pop af			;9bc9
	ei			;9bca
	call prepara_las_tres_voces		;9bcb
	xor a			;9bce
	ld (0e993h),a		;9bcf   ; si ya esta dentro
	ld (0e994h),a		;9bd2   ; las vueltas que lleva la musica. No lo lee nadie
	ret			;9bd5
toca_la_voz_a:
	ld a,(0e97fh)		;9bd6   ; voz A: el volumen
	or a			;9bd9   ; ¿suena la voz A?
	ret z			;9bda
	ld hl,0e97bh		;9bdb   ; voz A: lo que le queda a la nota
	dec (hl)			;9bde   ; voz A: lo que le queda a la nota
	ret nz			;9bdf   ; la nota de antes sigue
	ld a,002h		;9be0
	ld (hl),a			;9be2   ; voz A: lo que le queda a la nota
	ld hl,(0e979h)		;9be3   ; voz A: por donde va
orden_de_la_voz_a:
	ld a,(hl)			;9be6
	or a			;9be7
	jr nz,cambia_la_envolvente		;9be8
	ld hl,(0e977h)		;9bea   ; voz A: el principio
	ld a,(hl)			;9bed
	push hl			;9bee
	ld hl,0e994h		;9bef   ; las vueltas que lleva la musica. No lo lee nadie
	inc (hl)			;9bf2   ; las vueltas que lleva la musica. No lo lee nadie
	pop hl			;9bf3
cambia_la_envolvente:
	and 0f0h		;9bf4
	cp 0e0h		;9bf6
	jr nz,nota_de_la_voz_a		;9bf8
	ld a,(hl)			;9bfa
	and 00fh		;9bfb
	rla			;9bfd
	rla			;9bfe
	ld e,a			;9bff
	ld a,00ch		;9c00   ; periodo de la envolvente
	call al_psg		;9c02   ; A, el registro; E, el valor
	inc hl			;9c05
	ld (0e979h),hl		;9c06   ; voz A: por donde va
	jr orden_de_la_voz_a		;9c09
nota_de_la_voz_a:
	ld a,(hl)			;9c0b
	inc hl			;9c0c
	ld (0e979h),hl		;9c0d   ; voz A: por donde va
	bit 7,a		;9c10   ; cuanto dura
	jr nz,lo_que_dura_a		;9c12
	ld hl,09e0ch		;9c14   ; los tonos
	ld c,a			;9c17
	ld b,000h		;9c18
	sla c		;9c1a   ; por 2
	rl b		;9c1c
	add hl,bc			;9c1e
	ld a,(hl)			;9c1f
	inc hl			;9c20
	add a,(hl)			;9c21
	jr c,tono_de_la_voz_a		;9c22
	or a			;9c24
	jr nz,suena_la_voz_a		;9c25
	ld e,000h		;9c27   ; un silencio
	ld a,008h		;9c29   ; volumen de la voz A
	call al_psg		;9c2b   ; A, el registro; E, el valor
	jr tono_de_la_voz_a		;9c2e
suena_la_voz_a:
	ld a,(0e97fh)		;9c30   ; voz A: el volumen
	ld e,a			;9c33
	ld a,008h		;9c34   ; volumen de la voz A
	call al_psg		;9c36   ; A, el registro; E, el valor
tono_de_la_voz_a:
	xor a			;9c39
	dec hl			;9c3a
	ld e,(hl)			;9c3b
	call al_psg		;9c3c   ; A, el registro; E, el valor
	inc hl			;9c3f
	inc a			;9c40
	ld e,(hl)			;9c41
	call al_psg		;9c42   ; A, el registro; E, el valor
	ld a,(0e981h)		;9c45   ; la forma de la envolvente
	ld e,a			;9c48
	ld a,00dh		;9c49   ; forma de la envolvente
	call al_psg		;9c4b   ; A, el registro; E, el valor
	ret			;9c4e
lo_que_dura_a:
	and 00fh		;9c4f
	rla			;9c51
	ld (0e97bh),a		;9c52   ; voz A: lo que le queda a la nota
	ret			;9c55
prepara_las_tres_voces:
	di			;9c56
	push af			;9c57
	ld a,008h		;9c58   ; volumen de la voz A
	ld e,01fh		;9c5a   ; el volumen lo lleva la envolvente
	call al_psg		;9c5c   ; A, el registro; E, el valor
	pop af			;9c5f
	cp 001h		;9c60
	jr z,musica_1		;9c62   ; La portada: con la voz C
	cp 002h		;9c64
	jr z,musica_2		;9c66   ; La misma, sin la voz C, que es para los ruidos
	cp 003h		;9c68
	jr z,musica_3		;9c6a   ; Vacia
musica_1:		; La portada: con la voz C
	ld hl,0a0efh		;9c6c
	ld bc,09ec2h		;9c6f   ; musica voz B
	ld de,09fcdh		;9c72   ; musica voz C
	ld a,00dh		;9c75
	ld (0e98ah),a		;9c77   ; voz B: el volumen
	ld a,01fh		;9c7a
	ld (0e97fh),a		;9c7c   ; voz A: el volumen
	ld (0e992h),a		;9c7f   ; voz C: el volumen
	ld a,010h		;9c82
	ld (0e988h),a		;9c84   ; lo que tarda en apagarse
	ld a,009h		;9c87
	ld (0e981h),a		;9c89   ; la forma de la envolvente
	ld a,(0e82dh)		;9c8c   ; lo deprisa que va la musica 1
	jr desde_el_principio		;9c8f
musica_2:		; La misma, sin la voz C, que es para los ruidos
	ld hl,0a0efh		;9c91
	ld bc,09ec2h		;9c94   ; musica voz B
	ld de,09fcdh		;9c97   ; musica voz C
	ld a,00ch		;9c9a
	ld (0e98ah),a		;9c9c   ; voz B: el volumen
	ld a,01fh		;9c9f
	ld (0e97fh),a		;9ca1   ; voz A: el volumen
	ld a,000h		;9ca4
	ld (0e992h),a		;9ca6   ; voz C: el volumen
	ld a,010h		;9ca9
	ld (0e988h),a		;9cab   ; lo que tarda en apagarse
	ld a,009h		;9cae
	ld (0e981h),a		;9cb0   ; la forma de la envolvente
	ld a,(0e82eh)		;9cb3   ; lo deprisa que va la musica 2; un 2 es que ya corre
	jr desde_el_principio		;9cb6
musica_3:		; Vacia
	ld hl,0a211h		;9cb8
	ld bc,0a211h		;9cbb
	ld de,0a211h		;9cbe
	ld a,01fh		;9cc1
	ld (0e97fh),a		;9cc3   ; voz A: el volumen
	ld (0e98ah),a		;9cc6   ; voz B: el volumen
	ld a,00eh		;9cc9
	ld (0e992h),a		;9ccb   ; voz C: el volumen
	ld a,00ch		;9cce
	ld (0e988h),a		;9cd0   ; lo que tarda en apagarse
	ld a,009h		;9cd3
	ld (0e981h),a		;9cd5   ; la forma de la envolvente
	ld a,(0e972h)		;9cd8   ; lo deprisa que va la musica 3
	jr desde_el_principio		;9cdb
desde_el_principio:
	ld (0e975h),a		;9cdd   ; cada cuantas interrupciones toca
	ld (0e977h),hl		;9ce0   ; voz A: el principio
	ld (0e979h),hl		;9ce3   ; voz A: por donde va
	ld (0e982h),bc		;9ce6   ; voz B: el principio
	ld (0e984h),bc		;9cea   ; voz B: por donde va
	ld (0e98ch),de		;9cee   ; voz C: el principio
	ld (0e98eh),de		;9cf2   ; voz C: por donde va
	ld a,001h		;9cf6
	ld (0e97dh),a		;9cf8   ; interrupciones que faltan
	ld (0e97bh),a		;9cfb   ; voz A: lo que le queda a la nota
	ld (0e986h),a		;9cfe   ; voz B: lo que le queda a la nota
	ld (0e990h),a		;9d01   ; voz C: lo que le queda a la nota
	dec a			;9d04
	ld (0e976h),a		;9d05   ; cuenta las veces que toca la voz C. No lo lee nadie
	ld a,(0e988h)		;9d08   ; lo que tarda en apagarse
	ld e,a			;9d0b
	ld a,00ch		;9d0c   ; periodo de la envolvente
	call al_psg		;9d0e   ; A, el registro; E, el valor
	ld a,(0e981h)		;9d11   ; la forma de la envolvente
	ld e,a			;9d14
	ld a,00dh		;9d15   ; forma de la envolvente
	call al_psg		;9d17   ; A, el registro; E, el valor
	ei			;9d1a
	ret			;9d1b
interrupcion:		; Cuelga de FD9A
	push af			;9d1c
	ld a,(0e97dh)		;9d1d   ; interrupciones que faltan
	dec a			;9d20
	jr z,toca		;9d21
	ld (0e97dh),a		;9d23   ; interrupciones que faltan
	pop af			;9d26
	di			;9d27
	ret			;9d28
toca:
	push bc			;9d29
	push de			;9d2a
	push hl			;9d2b
	ld a,(0e993h)		;9d2c   ; si ya esta dentro
	or a			;9d2f   ; ya estaba dentro?
	jr nz,vuelve_al_basic		;9d30
	dec a			;9d32
	ld (0e993h),a		;9d33   ; si ya esta dentro
	call toca_la_voz_a		;9d36
	call toca_la_voz_b		;9d39
	call toca_la_voz_c		;9d3c
	ld a,(0e975h)		;9d3f   ; cada cuantas interrupciones toca
	ld (0e97dh),a		;9d42   ; interrupciones que faltan
	xor a			;9d45
	ld (0e993h),a		;9d46   ; si ya esta dentro
vuelve_al_basic:
	pop hl			;9d49   ; lo que estuviera haciendo el BASIC
	pop de			;9d4a
	pop bc			;9d4b
	pop af			;9d4c
	di			;9d4d
	ret			;9d4e
al_psg:		; A, el registro; E, el valor
	call 00093h		;9d4f   ; BIOS WRTPSG - Writes data to PSG-register
	di			;9d52   ; la BIOS vuelve con las interrupciones puestas
	ret			;9d53
toca_la_voz_b:
	ld a,(0e98ah)		;9d54   ; voz B: el volumen
	or a			;9d57   ; ¿suena la voz B?
	ret z			;9d58
	ld hl,0e986h		;9d59   ; voz B: lo que le queda a la nota
	dec (hl)			;9d5c   ; voz B: lo que le queda a la nota
	ret nz			;9d5d
	ld a,002h		;9d5e
	ld (hl),a			;9d60   ; voz B: lo que le queda a la nota
	ld hl,(0e984h)		;9d61   ; voz B: por donde va
	ld a,(hl)			;9d64
	or a			;9d65
	jr nz,nota_de_la_voz_b		;9d66
	ld hl,(0e982h)		;9d68   ; voz B: el principio
	ld a,(hl)			;9d6b
nota_de_la_voz_b:
	inc hl			;9d6c
	ld (0e984h),hl		;9d6d   ; voz B: por donde va
	bit 7,a		;9d70
	jr nz,lo_que_dura_b		;9d72
	ld hl,09e0ch		;9d74   ; tonos
	ld c,a			;9d77
	ld b,000h		;9d78
	sla c		;9d7a   ; por 2
	rl b		;9d7c
	add hl,bc			;9d7e
	ld a,(hl)			;9d7f
	inc hl			;9d80
	add a,(hl)			;9d81
	jr c,suena_la_voz_b		;9d82
	or a			;9d84
	jr nz,suena_la_voz_b		;9d85
	ld a,009h		;9d87   ; volumen de la voz B
	ld e,000h		;9d89
	call al_psg		;9d8b   ; A, el registro; E, el valor
	jr tono_de_la_voz_b		;9d8e
suena_la_voz_b:
	ld a,(0e98ah)		;9d90   ; voz B: el volumen
	ld e,a			;9d93
	ld a,009h		;9d94   ; volumen de la voz B
	call al_psg		;9d96   ; A, el registro; E, el valor
tono_de_la_voz_b:
	dec hl			;9d99
	ld a,002h		;9d9a   ; tono de la voz B, parte fina
	ld e,(hl)			;9d9c
	call al_psg		;9d9d   ; A, el registro; E, el valor
	inc hl			;9da0
	inc a			;9da1
	ld e,(hl)			;9da2
	call al_psg		;9da3   ; A, el registro; E, el valor
	ret			;9da6
lo_que_dura_b:
	and 00fh		;9da7
	rla			;9da9
	ld (0e986h),a		;9daa   ; voz B: lo que le queda a la nota
	ret			;9dad
toca_la_voz_c:
	ld a,(0e992h)		;9dae   ; voz C: el volumen
	or a			;9db1   ; ¿suena la voz C?
	ret z			;9db2
	ld hl,0e976h		;9db3   ; cuenta las veces que toca la voz C. No lo lee nadie
	inc (hl)			;9db6   ; cuenta las veces que toca la voz C. No lo lee nadie
	ld hl,0e990h		;9db7   ; voz C: lo que le queda a la nota
	dec (hl)			;9dba   ; voz C: lo que le queda a la nota
	ret nz			;9dbb
	ld a,002h		;9dbc
	ld (hl),a			;9dbe   ; voz C: lo que le queda a la nota
	ld hl,(0e98eh)		;9dbf   ; voz C: por donde va
	ld a,(hl)			;9dc2
	or a			;9dc3
	jr nz,nota_de_la_voz_c		;9dc4
	ld hl,(0e98ch)		;9dc6   ; voz C: el principio
	ld a,(hl)			;9dc9
nota_de_la_voz_c:
	inc hl			;9dca
	ld (0e98eh),hl		;9dcb   ; voz C: por donde va
	bit 7,a		;9dce
	jr nz,lo_que_dura_c		;9dd0
	ld hl,09e0ch		;9dd2   ; tonos
	ld c,a			;9dd5
	ld b,000h		;9dd6
	sla c		;9dd8   ; por 2
	rl b		;9dda
	add hl,bc			;9ddc
	ld a,(hl)			;9ddd
	inc hl			;9dde
	add a,(hl)			;9ddf
	jr c,suena_la_voz_c		;9de0
	or a			;9de2
	jr nz,suena_la_voz_c		;9de3
	ld a,00ah		;9de5   ; volumen de la voz C
	ld e,000h		;9de7
	call al_psg		;9de9   ; A, el registro; E, el valor
	jr tono_de_la_voz_c		;9dec
suena_la_voz_c:
	ld a,(0e992h)		;9dee   ; voz C: el volumen
	ld e,a			;9df1
	ld a,00ah		;9df2   ; volumen de la voz C
	call al_psg		;9df4   ; A, el registro; E, el valor
tono_de_la_voz_c:
	dec hl			;9df7
	ld a,004h		;9df8   ; tono de la voz C, parte fina
	ld e,(hl)			;9dfa
	call al_psg		;9dfb   ; A, el registro; E, el valor
	inc hl			;9dfe
	inc a			;9dff
	ld e,(hl)			;9e00
	call al_psg		;9e01   ; A, el registro; E, el valor
	ret			;9e04
lo_que_dura_c:
	and 00fh		;9e05
	rla			;9e07
	ld (0e990h),a		;9e08   ; voz C: lo que le queda a la nota
	ret			;9e0b

; ----------------------------------------------------------------------
; DATOS tonos: Los tonos de las notas, dos bytes cada uno
;   0x9e0c..0x9ec2  (182 bytes)
DATA_tonos:
	defb 000h,000h,0f5h,002h,0d3h,002h,07ch,002h,035h,002h,0fch,001h,0dah,001h,0aah,001h	; 9e0c  ......|.5.......
	defb 07dh,001h,067h,001h,03ch,001h,01ch,001h,000h,001h,0efh,000h,0d5h,000h,0beh,000h	; 9e1c  }.g.<...........
	defb 0b2h,000h,0a0h,000h,08fh,000h,07eh,000h,078h,000h,02dh,001h,015h,002h,00dh,001h	; 9e2c  ......~.x.-.....
	defb 055h,001h,0c7h,000h,0e1h,000h,091h,001h,0c2h,001h,017h,002h,059h,002h,0a3h,002h	; 9e3c  U...........Y...
	defb 0a9h,000h,096h,000h,086h,000h,06ah,000h,05fh,000h,059h,000h,050h,000h,047h,000h	; 9e4c  ......j._.Y.P.G.
	defb 03fh,000h,03ch,000h,071h,000h,064h,000h,055h,000h,04bh,000h,043h,000h,096h,005h	; 9e5c  ?.<.q.d.U.K.C...
	defb 084h,003h,022h,003h,0fah,004h,06fh,004h,0f5h,003h,0bah,003h,052h,003h,001h,000h	; 9e6c  .."...o.....R...
	defb 000h,000h,074h,007h,0a4h,006h,0eah,005h,095h,005h,009h,007h,044h,006h,045h,005h	; 9e7c  ..t.........D.E.
	defb 0b2h,004h,02fh,004h,000h,000h,0e8h,00eh,012h,00eh,048h,00dh,089h,00ch,0d5h,00bh	; 9e8c  ../.......H.....
	defb 02bh,00bh,08ah,00ah,0f3h,009h,064h,009h,0ddh,008h,05eh,008h,0e5h,007h,038h,000h	; 9e9c  +.....d...^...8.
	defb 035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,023h,000h	; 9eac  5.2./.-.*.(.&.#.
	defb 021h,000h,020h,000h,000h,000h	; 9ebc

; ----------------------------------------------------------------------
; DATOS musica_voz_B: El acompanamiento
;   0x9ec2..0x9fcd  (267 bytes)
DATA_musica_voz_B:
	defb 038h,0ffh,038h,0f7h,038h,0f3h,038h,0f1h,00fh,010h,020h,0f1h,011h,0f1h,038h,0f1h	; 9ec2  8.8.8.8... ...8.
	defb 00fh,010h,020h,0f1h,011h,0f1h,038h,0f1h,00fh,010h,020h,0f1h,011h,0f1h,012h,0f1h	; 9ed2  .. ...8... .....
	defb 013h,0f1h,014h,00dh,013h,00ch,012h,00bh,011h,00ah,010h,009h,00eh,007h,00ah,003h	; 9ee2  ................
	defb 010h,009h,00eh,007h,00ah,003h,010h,009h,00eh,007h,00ah,003h,010h,009h,00eh,007h	; 9ef2  ................
	defb 00ah,003h,010h,009h,00eh,007h,038h,0f1h,00fh,010h,020h,0f1h,011h,0f1h,038h,0f1h	; 9f02  ......8... ...8.
	defb 00fh,010h,020h,0f1h,011h,0f1h,038h,0f1h,00fh,010h,020h,0f1h,011h,0f1h,012h,0f1h	; 9f12  .. ...8... .....
	defb 013h,0f1h,014h,00dh,013h,00ch,012h,00bh,014h,00dh,023h,0f1h,038h,0f1h,023h,0f2h	; 9f22  ..........#.8.#.
	defb 014h,013h,038h,011h,038h,012h,038h,013h,038h,014h,00dh,011h,00ah,00fh,008h,011h	; 9f32  ..8.8.8.8.......
	defb 00ah,006h,038h,006h,038h,007h,038h,01bh,038h,00fh,008h,021h,015h,013h,00ch,00fh	; 9f42  ..8.8.8.8..!....
	defb 008h,021h,015h,013h,00ch,00fh,008h,021h,015h,013h,00ch,00fh,008h,021h,015h,013h	; 9f52  .!.....!.....!..
	defb 00ch,00fh,008h,021h,015h,013h,00ch,00fh,008h,012h,00bh,014h,00dh,024h,00fh,012h	; 9f62  ...!.........$..
	defb 00bh,014h,00dh,024h,00fh,012h,00bh,014h,00dh,024h,00fh,012h,00bh,014h,00dh,024h	; 9f72  ...$.....$.....$
	defb 00fh,012h,00bh,014h,00dh,024h,00fh,012h,00bh,00fh,008h,021h,015h,013h,00ch,00fh	; 9f82  .....$.....!....
	defb 008h,021h,015h,013h,00ch,00fh,008h,021h,015h,013h,00ch,00fh,008h,021h,015h,013h	; 9f92  .!.....!.....!..
	defb 00ch,00fh,008h,021h,015h,013h,00ch,00fh,008h,011h,00ah,013h,00ch,023h,00eh,011h	; 9fa2  ...!.........#..
	defb 00ah,013h,00ch,023h,00eh,011h,00ah,013h,00ch,023h,00eh,014h,00dh,013h,00ch,012h	; 9fb2  ...#.....#......
	defb 00bh,011h,038h,010h,038h,00fh,038h,00fh,010h,000h,000h	; 9fc2  ..8.8.8....

; ----------------------------------------------------------------------
; DATOS musica_voz_C
;   0x9fcd..0xa0ef  (290 bytes)
DATA_musica_voz_C:
	defb 038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h	; 9fcd  8..88..88..88..8
	defb 038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h	; 9fdd  8..88..88..88..8
	defb 038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h	; 9fed  8..88..88..88..8
	defb 038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h	; 9ffd  8..88..88..88..8
	defb 038h,0f1h,003h,038h,038h,0f1h,003h,038h,038h,0f1h,003h,038h,038h,0f1h,003h,038h	; a00d  8..88..88..88..8
	defb 038h,0f1h,003h,038h,038h,0f1h,003h,038h,038h,0f1h,003h,038h,038h,0f1h,003h,038h	; a01d  8..88..88..88..8
	defb 038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h	; a02d  8..88..88..88..8
	defb 038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h	; a03d  8..88..88..88..8
	defb 038h,0f1h,007h,038h,038h,0f1h,007h,038h,038h,0f1h,00ah,038h,00bh,038h,00ch,038h	; a04d  8..88..88..8.8.8
	defb 038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h,038h,0f1h,006h,038h	; a05d  8..88..88..88..8
	defb 038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h	; a06d  8..88..88..88..8
	defb 038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h	; a07d  8..88..88..88..8
	defb 038h,0f1h,00bh,038h,038h,0f1h,00bh,038h,038h,0f1h,00bh,038h,038h,0f1h,00bh,038h	; a08d  8..88..88..88..8
	defb 038h,0f1h,00bh,038h,038h,0f1h,00bh,038h,038h,0f1h,00bh,038h,038h,0f1h,00bh,038h	; a09d  8..88..88..88..8
	defb 038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h	; a0ad  8..88..88..88..8
	defb 038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h,038h,0f1h,008h,038h	; a0bd  8..88..88..88..8
	defb 038h,0f1h,003h,038h,038h,0f1h,003h,038h,038h,0f1h,003h,038h,038h,0f1h,003h,038h	; a0cd  8..88..88..88..8
	defb 038h,0f1h,007h,038h,038h,0f1h,007h,038h,038h,0f1h,003h,038h,038h,0f1h,003h,038h	; a0dd  8..88..88..88..8
	defb 000h,000h	; a0ed

; ----------------------------------------------------------------------
; DATOS musica_voz_A: La melodia
;   0xa0ef..0xa211  (290 bytes)
DATA_musica_voz_A:
	defb 035h,0f1h,003h,003h,032h,0f1h,003h,003h,035h,0f1h,003h,003h,032h,0f1h,003h,003h	; a0ef  5...2...5...2...
	defb 035h,0f1h,003h,003h,032h,0f1h,003h,003h,035h,0f1h,003h,003h,032h,0f1h,003h,003h	; a0ff  5...2...5...2...
	defb 035h,0f1h,003h,003h,032h,0f1h,003h,003h,035h,0f1h,003h,003h,032h,0f1h,003h,003h	; a10f  5...2...5...2...
	defb 035h,0f1h,003h,003h,032h,0f1h,003h,003h,035h,0f1h,003h,003h,032h,0f1h,003h,003h	; a11f  5...2...5...2...
	defb 003h,0f1h,005h,005h,03ah,0f1h,005h,005h,003h,0f1h,005h,005h,03ah,0f1h,005h,005h	; a12f  ....:.......:...
	defb 003h,0f1h,005h,005h,03ah,0f1h,005h,005h,003h,0f1h,005h,005h,03ah,0f1h,005h,005h	; a13f  ....:.......:...
	defb 035h,0f1h,003h,003h,032h,0f1h,003h,003h,035h,0f1h,003h,003h,032h,0f1h,003h,003h	; a14f  5...2...5...2...
	defb 035h,0f1h,003h,003h,032h,0f1h,003h,003h,035h,0f1h,003h,003h,032h,0f1h,003h,003h	; a15f  5...2...5...2...
	defb 036h,0f1h,004h,004h,033h,0f1h,004h,004h,003h,0f1h,005h,005h,03ah,0f1h,005h,005h	; a16f  6...3.......:...
	defb 035h,0f1h,003h,003h,032h,0f1h,003h,003h,038h,0f1h,006h,038h,005h,038h,01dh,038h	; a17f  5...2...8..8.8.8
	defb 001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh,001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh	; a18f  ....4.......4...
	defb 001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh,001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh	; a19f  ....4.......4...
	defb 004h,0f1h,008h,008h,001h,0f1h,008h,008h,004h,0f1h,008h,008h,001h,0f1h,008h,008h	; a1af  ................
	defb 004h,0f1h,008h,008h,001h,0f1h,008h,008h,004h,0f1h,008h,008h,001h,0f1h,008h,008h	; a1bf  ................
	defb 001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh,001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh	; a1cf  ....4.......4...
	defb 001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh,001h,0f1h,01eh,01eh,034h,0f1h,01eh,01eh	; a1df  ....4.......4...
	defb 003h,0f1h,005h,005h,03ah,0f1h,005h,005h,003h,0f1h,005h,005h,03ah,0f1h,005h,005h	; a1ef  ....:.......:...
	defb 036h,0f1h,004h,004h,033h,0f1h,004h,004h,003h,038h,004h,038h,005h,038h,003h,003h	; a1ff  6...3....8.8.8..
	defb 000h,000h	; a20f

; ----------------------------------------------------------------------
; DATOS columna_de_cada_sitio: 0 a 4
;   0xa211..0xa22a  (25 bytes)
DATA_columna_de_cada_sitio:
	defb 000h,001h,002h,003h,004h,000h,001h,002h,003h,004h,000h,001h,002h,003h,004h,000h	; a211  ................
	defb 001h,002h,003h,004h,000h,001h,002h,003h,004h	; a221  .........

; ----------------------------------------------------------------------
; DATOS fila_de_cada_sitio: 0 a 4
;   0xa22a..0xa243  (25 bytes)
DATA_fila_de_cada_sitio:
	defb 000h,000h,000h,000h,000h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,003h	; a22a  ................
	defb 003h,003h,003h,003h,004h,004h,004h,004h,004h	; a23a  .........

; ----------------------------------------------------------------------
; DATOS empujar_a_la_derecha: Cinco casos: como quedan las columnas segun
;   desde donde se empuja
;   0xa243..0xa25c  (25 bytes)
DATA_empujar_a_la_derecha:
	defb 000h,001h,002h,003h,004h,004h,000h,001h,002h,003h,000h,004h,001h,002h,003h,000h	; a243  ................
	defb 001h,004h,002h,003h,000h,001h,002h,004h,003h	; a253  .........

; ----------------------------------------------------------------------
; DATOS empujar_a_la_izquierda
;   0xa25c..0xa275  (25 bytes)
DATA_empujar_a_la_izquierda:
	defb 000h,001h,002h,003h,004h,001h,000h,002h,003h,004h,001h,002h,000h,003h,004h,001h	; a25c  ................
	defb 002h,003h,000h,004h,001h,002h,003h,004h,000h	; a26c  .........

; ----------------------------------------------------------------------
; DATOS empujar_hacia_abajo
;   0xa275..0xa28e  (25 bytes)
DATA_empujar_hacia_abajo:
	defb 000h,005h,00ah,00fh,014h,014h,000h,005h,00ah,00fh,000h,014h,005h,00ah,00fh,000h	; a275  ................
	defb 005h,014h,00ah,00fh,000h,005h,00ah,014h,00fh	; a285  .........

; ----------------------------------------------------------------------
; DATOS empujar_hacia_arriba
;   0xa28e..0xa2a7  (25 bytes)
DATA_empujar_hacia_arriba:
	defb 000h,005h,00ah,00fh,014h,005h,000h,00ah,00fh,014h,005h,00ah,000h,00fh,014h,005h	; a28e  ................
	defb 00ah,00fh,000h,014h,005h,00ah,00fh,014h,000h	; a29e  .........

; ----------------------------------------------------------------------
; DATOS las_doce_lineas: Cinco filas, cinco columnas y dos diagonales
;   0xa2a7..0xa2e3  (60 bytes)
DATA_las_doce_lineas:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; a2a7  ................
	defb 010h,011h,012h,013h,014h,015h,016h,017h,018h,000h,005h,00ah,00fh,014h,001h,006h	; a2b7  ................
	defb 00bh,010h,015h,002h,007h,00ch,011h,016h,003h,008h,00dh,012h,017h,004h,009h,00eh	; a2c7  ................
	defb 013h,018h,000h,006h,00ch,012h,018h,004h,008h,00ch,010h,014h	; a2d7  ............

; ----------------------------------------------------------------------
; DATOS como_es_cada_fila: Las 24 del campo
;   0xa2e3..0xa2fb  (24 bytes)
DATA_como_es_cada_fila:
	defb 001h,002h,003h,004h,004h,005h,003h,004h,004h,005h,003h,004h,004h,005h,003h,004h	; a2e3  ................
	defb 004h,005h,003h,004h,004h,005h,002h,001h	; a2f3  ........

; ----------------------------------------------------------------------
; DATOS cuantas_calaveras: Dieciseis casos de cinco: donde salen al completar
;   una linea
;   0xa2fb..0xa34b  (80 bytes)
DATA_cuantas_calaveras:
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,001h,000h,000h,001h	; a2fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h,001h,000h,001h,000h	; a30b  ................
	defb 001h,000h,000h,000h,000h,001h,000h,001h,001h,000h,000h,000h,001h,001h,000h,000h	; a31b  ................
	defb 000h,001h,001h,000h,001h,000h,001h,001h,000h,001h,000h,001h,001h,000h,001h,000h	; a32b  ................
	defb 001h,000h,001h,001h,001h,000h,001h,001h,000h,001h,001h,001h,001h,001h,001h,001h	; a33b  ................

; ----------------------------------------------------------------------
; DATOS que_piedras_por_nivel: 25 direcciones
;   0xa34b..0xa37d  (50 bytes)
DATA_que_piedras_por_nivel:
	defb 07dh,0a3h,07fh,0a3h,08ah,0a3h,09dh,0a3h,0c0h,0a3h,0ebh,0a3h,006h,0a4h,031h,0a4h	; a34b  }.............1.
	defb 054h,0a4h,075h,0a4h,0b2h,0a4h,0e3h,0a4h,010h,0a5h,059h,0a5h,074h,0a5h,091h,0a5h	; a35b  T.u.......Y.t...
	defb 0c8h,0a5h,0edh,0a5h,020h,0a6h,03dh,0a6h,060h,0a6h,08bh,0a6h,0b2h,0a6h,005h,0a7h	; a36b  .... .=.`.......
	defb 02ah,0a7h	; a37b

; ----------------------------------------------------------------------
; DATOS las_piedras: 25 listas de columna y fila
;   0xa37d..0xa755  (984 bytes)
DATA_las_piedras:
	defb 0ffh,0ffh,003h,003h,003h,009h,009h,003h,009h,009h,0ffh,0ffh,000h,003h,003h,003h	; a37d  ................
	defb 006h,003h,009h,006h,003h,006h,009h,009h,003h,009h,006h,009h,009h,0ffh,0ffh,000h	; a38d  ................
	defb 004h,005h,004h,007h,005h,004h,005h,005h,005h,006h,005h,007h,005h,008h,006h,005h	; a39d  ................
	defb 006h,007h,007h,004h,007h,005h,007h,006h,007h,007h,007h,008h,008h,005h,008h,007h	; a3ad  ................
	defb 0ffh,0ffh,000h,003h,004h,003h,006h,003h,007h,003h,008h,004h,003h,004h,009h,005h	; a3bd  ................
	defb 003h,005h,006h,006h,003h,006h,005h,006h,007h,006h,009h,007h,006h,007h,009h,008h	; a3cd  ................
	defb 003h,008h,009h,009h,004h,009h,005h,009h,006h,009h,008h,0ffh,0ffh,000h,003h,006h	; a3dd  ................
	defb 004h,005h,004h,007h,005h,004h,005h,008h,006h,003h,006h,009h,007h,004h,007h,008h	; a3ed  ................
	defb 008h,005h,008h,007h,009h,006h,0ffh,0ffh,000h,003h,004h,003h,006h,003h,008h,004h	; a3fd  ................
	defb 003h,004h,005h,004h,007h,004h,009h,005h,004h,005h,008h,006h,003h,006h,009h,007h	; a40d  ................
	defb 004h,007h,008h,008h,003h,008h,005h,008h,007h,008h,009h,009h,004h,009h,006h,009h	; a41d  ................
	defb 008h,0ffh,0ffh,000h,001h,001h,001h,006h,001h,00bh,003h,006h,004h,005h,005h,008h	; a42d  ................
	defb 006h,001h,006h,003h,006h,009h,006h,00bh,007h,004h,008h,007h,009h,006h,00bh,001h	; a43d  ................
	defb 00bh,006h,00bh,00bh,0ffh,0ffh,000h,001h,005h,001h,009h,002h,001h,004h,005h,004h	; a44d  ................
	defb 007h,004h,00bh,005h,003h,005h,008h,007h,004h,007h,006h,007h,00ah,009h,003h,009h	; a45d  ................
	defb 007h,00ah,005h,00bh,00ah,0ffh,0ffh,000h,001h,001h,001h,002h,001h,008h,002h,001h	; a46d  ................
	defb 003h,001h,003h,002h,003h,003h,003h,004h,003h,006h,003h,007h,003h,008h,004h,00bh	; a47d  ................
	defb 005h,002h,005h,008h,005h,00ah,005h,00bh,006h,005h,006h,00bh,007h,002h,009h,006h	; a48d  ................
	defb 009h,007h,009h,008h,00ah,001h,00ah,00bh,00bh,001h,00bh,002h,00bh,004h,00bh,00ah	; a49d  ................
	defb 00bh,00bh,0ffh,0ffh,000h,001h,001h,001h,002h,001h,00ah,001h,00bh,002h,001h,002h	; a4ad  ................
	defb 00bh,003h,004h,003h,006h,003h,008h,004h,001h,005h,008h,006h,00bh,007h,004h,008h	; a4bd  ................
	defb 001h,009h,004h,009h,006h,009h,008h,00ah,001h,00ah,00bh,00bh,001h,00bh,002h,00bh	; a4cd  ................
	defb 00ah,00bh,00bh,0ffh,0ffh,000h,001h,004h,003h,002h,003h,003h,003h,004h,003h,006h	; a4dd  ................
	defb 004h,007h,004h,00bh,005h,004h,005h,00bh,006h,001h,006h,00bh,007h,008h,008h,003h	; a4ed  ................
	defb 008h,005h,008h,009h,009h,004h,00ah,001h,00bh,001h,00bh,002h,00bh,008h,00bh,00ah	; a4fd  ................
	defb 0ffh,0ffh,000h,002h,005h,003h,004h,003h,005h,003h,006h,004h,005h,005h,002h,005h	; a50d  ................
	defb 003h,005h,004h,005h,005h,005h,006h,005h,007h,005h,008h,005h,009h,005h,00ah,005h	; a51d  ................
	defb 00bh,006h,003h,006h,005h,006h,007h,006h,009h,006h,00bh,007h,002h,007h,003h,007h	; a52d  ................
	defb 004h,007h,005h,007h,006h,007h,007h,007h,008h,007h,009h,007h,00ah,007h,00bh,008h	; a53d  ................
	defb 005h,009h,004h,009h,005h,009h,006h,00ah,005h,0ffh,0ffh,000h,003h,003h,003h,007h	; a54d  ................
	defb 003h,009h,005h,008h,005h,009h,006h,001h,006h,00bh,007h,003h,007h,004h,009h,003h	; a55d  ................
	defb 009h,005h,009h,009h,0ffh,0ffh,000h,001h,006h,003h,006h,004h,001h,005h,001h,005h	; a56d  ................
	defb 002h,005h,006h,006h,001h,007h,001h,007h,002h,007h,006h,008h,001h,009h,006h,00bh	; a57d  ................
	defb 006h,0ffh,0ffh,000h,003h,004h,003h,006h,003h,009h,005h,002h,005h,003h,005h,004h	; a58d  ................
	defb 005h,006h,005h,007h,005h,008h,005h,009h,005h,00ah,006h,003h,006h,005h,006h,007h	; a59d  ................
	defb 006h,009h,007h,002h,007h,003h,007h,004h,007h,006h,007h,007h,007h,008h,007h,009h	; a5ad  ................
	defb 007h,00ah,009h,004h,009h,006h,009h,009h,0ffh,0ffh,000h,002h,005h,002h,007h,003h	; a5bd  ................
	defb 008h,004h,003h,004h,005h,004h,009h,005h,008h,006h,001h,006h,003h,006h,005h,006h	; a5cd  ................
	defb 00bh,008h,003h,008h,009h,009h,006h,009h,007h,00ah,005h,00bh,00ah,0ffh,0ffh,000h	; a5dd  ................
	defb 001h,004h,001h,005h,001h,006h,002h,005h,004h,00bh,005h,00ah,005h,00bh,006h,001h	; a5ed  ................
	defb 006h,009h,006h,00bh,007h,00ah,007h,00bh,008h,00bh,009h,006h,009h,00ah,009h,00bh	; a5fd  ................
	defb 00ah,001h,00ah,007h,00ah,00bh,00bh,004h,00bh,008h,00bh,009h,00bh,00ah,00bh,00bh	; a60d  ................
	defb 0ffh,0ffh,000h,001h,006h,003h,00ah,004h,005h,004h,009h,006h,001h,006h,009h,006h	; a61d  ................
	defb 00bh,008h,005h,008h,009h,009h,002h,009h,006h,009h,00ah,00bh,004h,0ffh,0ffh,000h	; a62d  ................
	defb 001h,008h,001h,009h,002h,007h,003h,004h,003h,008h,004h,003h,005h,004h,005h,008h	; a63d  ................
	defb 006h,003h,007h,004h,007h,008h,008h,003h,008h,00bh,009h,004h,00bh,004h,00bh,008h	; a64d  ................
	defb 0ffh,0ffh,000h,001h,001h,001h,002h,001h,006h,001h,00ah,001h,00bh,002h,001h,002h	; a65d  ................
	defb 00bh,003h,006h,006h,001h,006h,003h,006h,009h,006h,00bh,009h,006h,00ah,001h,00ah	; a66d  ................
	defb 00bh,00bh,001h,00bh,002h,00bh,006h,00bh,00ah,00bh,00bh,0ffh,0ffh,000h,002h,007h	; a67d  ................
	defb 003h,002h,003h,004h,003h,009h,005h,002h,005h,004h,005h,006h,005h,00ah,006h,005h	; a68d  ................
	defb 006h,007h,007h,002h,007h,006h,007h,008h,007h,00ah,009h,003h,009h,008h,009h,00ah	; a69d  ................
	defb 00ah,005h,0ffh,0ffh,000h,001h,001h,001h,004h,001h,005h,001h,006h,001h,007h,001h	; a6ad  ................
	defb 008h,001h,009h,001h,00ah,001h,00bh,002h,001h,003h,001h,003h,004h,004h,001h,004h	; a6bd  ................
	defb 007h,004h,009h,004h,00bh,005h,001h,005h,004h,005h,00bh,006h,001h,006h,00bh,007h	; a6cd  ................
	defb 001h,007h,008h,007h,00bh,008h,001h,008h,003h,008h,005h,008h,00bh,009h,008h,009h	; a6dd  ................
	defb 00bh,00ah,00bh,00bh,001h,00bh,002h,00bh,003h,00bh,004h,00bh,005h,00bh,006h,00bh	; a6ed  ................
	defb 007h,00bh,008h,00bh,00bh,0ffh,0ffh,000h,001h,002h,002h,005h,002h,007h,003h,004h	; a6fd  ................
	defb 003h,008h,003h,009h,003h,00ah,005h,004h,006h,001h,006h,005h,006h,009h,007h,006h	; a70d  ................
	defb 009h,008h,00ah,001h,00bh,001h,00bh,002h,00bh,006h,0ffh,0ffh,000h,002h,007h,003h	; a71d  ................
	defb 006h,003h,009h,003h,00bh,004h,00bh,005h,006h,005h,00bh,006h,001h,006h,003h,006h	; a72d  ................
	defb 005h,006h,007h,006h,009h,006h,00bh,007h,006h,007h,00bh,008h,00bh,009h,006h,009h	; a73d  ................
	defb 009h,009h,00bh,00ah,007h,0ffh,0ffh,000h	; a74d  ........

; ----------------------------------------------------------------------
; DATOS como_se_desliza: Cuatro direcciones: en que orden se cambian los
;   caracteres
;   0xa755..0xa765  (16 bytes)
DATA_como_se_desliza:
	defb 005h,000h,007h,002h,001h,004h,003h,006h,006h,007h,000h,001h,002h,003h,004h,005h	; a755  ................

; ----------------------------------------------------------------------
; DATOS puntos_de_cada_fruta: 1, 1, 2, 2, 3, 4, 5 y 6 cientos
;   0xa765..0xa76d  (8 bytes)
DATA_puntos_de_cada_fruta:
	defb 001h,001h,002h,002h,003h,004h,005h,006h	; a765  ........

; ----------------------------------------------------------------------
; DATOS cuantas_de_cada_fruta: Cuatro repartos de 25
;   0xa76d..0xa78d  (32 bytes)
DATA_cuantas_de_cada_fruta:
	defb 005h,005h,004h,004h,003h,002h,001h,001h,005h,005h,005h,004h,003h,001h,001h,001h	; a76d  ................
	defb 005h,004h,003h,003h,003h,003h,003h,001h,005h,005h,005h,005h,002h,001h,001h,001h	; a77d  ................

; ----------------------------------------------------------------------
; DATOS dibujos_de_las_filas_del_campo: Cinco direcciones
;   0xa78d..0xa797  (10 bytes)
DATA_dibujos_de_las_filas_del_campo:
	defb 099h,0a7h,099h,0a7h,0b2h,0a7h,0cbh,0a7h,0e4h,0a7h	; a78d  ..........

; ----------------------------------------------------------------------
; DATOS filas_del_campo: Cinco, de 25 caracteres
;   0xa797..0xa816  (127 bytes)
DATA_filas_del_campo:
	defb 0fdh,0a7h,092h,092h,092h,092h,092h,092h,092h,092h,092h,092h,092h,092h,092h,092h	; a797  ................
	defb 092h,092h,092h,092h,092h,092h,092h,092h,092h,092h,020h,092h,020h,020h,020h,020h	; a7a7  .......... .    
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; a7b7                  
	defb 020h,020h,092h,020h,092h,020h,020h,00fh,00fh,020h,020h,00fh,00fh,020h,020h,00fh	; a7c7    . .  ..  ..  .
	defb 00fh,020h,020h,00fh,00fh,020h,020h,00fh,00fh,020h,020h,092h,020h,092h,020h,011h	; a7d7  .  ..  ..  . . .
	defb 0c2h,0c2h,010h,011h,0c2h,0c2h,010h,011h,0c2h,0c2h,010h,011h,0c2h,0c2h,010h,011h	; a7e7  ................
	defb 0c2h,0c2h,010h,020h,092h,020h,092h,020h,020h,00eh,00eh,020h,020h,00eh,00eh,020h	; a7f7  ... . .  ..  .. 
	defb 020h,00eh,00eh,020h,020h,00eh,00eh,020h,020h,00eh,00eh,020h,020h,092h,020h	; a807   ..  ..  ..  . 

; ----------------------------------------------------------------------
; DATOS donde_va_cada_fruta: 25 direcciones de la pantalla
;   0xa816..0xa848  (50 bytes)
DATA_donde_va_cada_fruta:
	defb 064h,000h,068h,000h,06ch,000h,070h,000h,074h,000h,0e4h,000h,0e8h,000h,0ech,000h	; a816  d.h.l.p.t.......
	defb 0f0h,000h,0f4h,000h,064h,001h,068h,001h,06ch,001h,070h,001h,074h,001h,0e4h,001h	; a826  ....d.h.l.p.t...
	defb 0e8h,001h,0ech,001h,0f0h,001h,0f4h,001h,064h,002h,068h,002h,06ch,002h,070h,002h	; a836  ........d.h.l.p.
	defb 074h,002h	; a846

; ----------------------------------------------------------------------
; DATOS colores_por_nivel: Ocho direcciones: los dibujos de las frutas
;   0xa848..0xa858  (16 bytes)
DATA_colores_por_nivel:
	defb 000h,0b0h,080h,0b0h,000h,0b2h,080h,0b2h,000h,0b4h,080h,0b4h,000h,0b6h,080h,0b6h	; a848  ................

; ----------------------------------------------------------------------
; DATOS media_vuelta: No se usa como tal
;   0xa858..0xa85c  (4 bytes)
DATA_media_vuelta:
	defb 000h,000h,000h,000h	; a858

; ----------------------------------------------------------------------
; DATOS postura_de_cada_direccion
;   0xa85c..0xa865  (9 bytes)
DATA_postura_de_cada_direccion:
	defb 000h,004h,004h,006h,002h,002h,002h,000h,004h	; a85c  .........

; ----------------------------------------------------------------------
; DATOS los_que_empiezan: Los dos jugadores y los dos bichos
;   0xa865..0xa88b  (38 bytes)
DATA_los_que_empiezan:
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,000h,000h,000h,000h,000h,003h	; a865  ................
	defb 000h,000h,00eh,0ffh,0ffh,000h,0a0h,088h,001h,000h,003h,003h,000h,001h,020h,088h	; a875  .............. .
	defb 001h,000h,001h,001h,000h,001h	; a885

; ======================================================================
; CODIGO 0xa88b..0xa8d8  (77 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL LOGOTIPO =====
; ----------------------------------------------------------------------
cortinilla_del_logotipo:		; Borra la pantalla anterior linea a linea y deja el logotipo de ASCII
	ld bc,002ffh		;a88b   ; dos colores, dos barridos
otro_barrido:
	ld de,00007h		;a88e
desde_arriba:
	ld hl,00000h		;a891
otra_celda:
	push hl			;a894
	add hl,de			;a895   ; un punto de cada ocho
	ld a,c			;a896
	call 0004dh		;a897   ; BIOS WRTVRM - Writes data in VRAM
	pop hl			;a89a
	push de			;a89b
	ld de,00008h		;a89c
	add hl,de			;a89f
	pop de			;a8a0
	bit 3,h		;a8a1   ; un tercio de pantalla
	jr z,otra_celda		;a8a3
	dec e			;a8a5   ; la linea de encima
	bit 7,e		;a8a6
	jr z,desde_arriba		;a8a8
	dec b			;a8aa   ; el segundo barrido, y fuera
	ret z			;a8ab
	inc c			;a8ac
	ld hl,00101h		;a8ad
	ld (0f3eah),hl		;a8b0
	exx			;a8b3
	call 00062h		;a8b4   ; BIOS CHGCLR - Changes the screen colors
	ld bc,0e101h		;a8b7
	call 00047h		;a8ba   ; BIOS WRTVDP - Writes data in the VDP-register | enciende
	ld hl,0a8e0h		;a8bd
	ld de,03800h		;a8c0
	ld bc,00010h		;a8c3
	call 0005ch		;a8c6   ; BIOS LDIRVM - Block transfers to VRAM from memory | su dibujo
	ld hl,0a8d8h		;a8c9
	ld de,01b00h		;a8cc
	ld bc,00008h		;a8cf
	call 0005ch		;a8d2   ; BIOS LDIRVM - Block transfers to VRAM from memory | y donde va
	exx			;a8d5
	jr otro_barrido		;a8d6

; ----------------------------------------------------------------------
; DATOS sprites_del_logotipo
;   0xa8d8..0xa8e0  (8 bytes)
DATA_sprites_del_logotipo:
	defb 050h,070h,000h,00fh,050h,080h,001h,00fh	; a8d8  Pp..P...

; ----------------------------------------------------------------------
; DATOS dibujo_del_logotipo
;   0xa8e0..0xa8f2  (18 bytes)
DATA_dibujo_del_logotipo:
	defb 0ffh,080h,080h,0ffh,08eh,099h,0aeh,0c9h,0dbh,02ah,02ah,0cah,0eah,04ah,04ah,05bh	; a8e0  .........**..JJ[
	defb 000h,000h	; a8f0

; ----------------------------------------------------------------------
; DATOS resto_suelto_4: "CHGET", el nombre de una rutina de la BIOS, y un
;   "CHP"
;   0xa8f2..0xa900  (14 bytes)
DATA_resto_suelto_4:
	defb 000h,043h,048h,047h,045h,054h,020h,09fh,000h,000h,000h,043h,048h,050h	; a8f2  .CHGET ....CHP

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_sprites: Los dos jugadores y los bichos
;   0xa900..0xac00  (768 bytes)
DATA_dibujos_de_los_sprites:
	defb 000h,000h,003h,00fh,01fh,019h,039h,03fh,03fh,003h,007h,01fh,00fh,027h,03ch,018h	; a900  ......9??....'<.
	defb 000h,000h,0c0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,0fch,0fah,0fch,0f8h,0dch,01ch,038h	; a910  ...............8
	defb 000h,003h,00fh,01fh,019h,039h,03fh,03fh,000h,001h,01fh,00fh,003h,003h,003h,006h	; a920  .....9??........
	defb 000h,0c0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,0fch,0f8h,0f8h,0f4h,0e0h,060h,060h,0e0h	; a930  .............``.
	defb 000h,000h,003h,00fh,01fh,019h,039h,03fh,03fh,038h,01ch,01fh,00fh,003h,006h,00eh	; a940  ......9??8......
	defb 000h,000h,0c0h,0f0h,0f8h,098h,09ch,0fch,0fch,01ch,038h,0f8h,0f0h,0d8h,038h,010h	; a950  ..........8...8.
	defb 000h,003h,00fh,01fh,019h,039h,03fh,03fh,030h,018h,01ch,00fh,01bh,01ch,008h,000h	; a960  .....9??0.......
	defb 000h,0c0h,0f0h,0f8h,098h,09ch,0fch,0fch,00ch,018h,038h,0f0h,0c0h,020h,060h,070h	; a970  ..........8.. `p
	defb 000h,000h,003h,00fh,01fh,01fh,03fh,03fh,03fh,03eh,01dh,01dh,00eh,003h,006h,00eh	; a980  ......???>......
	defb 000h,000h,0c0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,0fch,078h,0f8h,0f0h,0d8h,038h,010h	; a990  ..........x...8.
	defb 000h,003h,00fh,01fh,01fh,03fh,03fh,03fh,03fh,01eh,01fh,00fh,01bh,01ch,008h,000h	; a9a0  .....????.......
	defb 000h,0c0h,0f0h,0f8h,0f8h,0fch,0fch,0fch,07ch,0b8h,0b8h,070h,0c0h,020h,060h,070h	; a9b0  ........|..p. `p
	defb 000h,000h,003h,00fh,01fh,01fh,03fh,03fh,03fh,03fh,05fh,03fh,01fh,03bh,038h,01ch	; a9c0  ......????_?.;8.
	defb 000h,000h,0c0h,0f0h,0f8h,098h,09ch,0fch,0fch,0c0h,0e0h,0f8h,0f0h,0e4h,03ch,018h	; a9d0  ..............<.
	defb 000h,003h,00fh,01fh,01fh,03fh,03fh,03fh,03fh,01fh,01fh,02fh,007h,006h,006h,007h	; a9e0  .....????../....
	defb 000h,0c0h,0f0h,0f8h,098h,09ch,0fch,0fch,000h,080h,0fch,0f8h,0f0h,0e0h,060h,070h	; a9f0  ..............`p
	defb 000h,000h,001h,007h,00fh,013h,013h,01fh,003h,006h,000h,000h,000h,000h,003h,001h	; aa00  ................
	defb 000h,000h,0f0h,0f8h,0f8h,0f0h,0e4h,0e4h,06ch,078h,060h,0f0h,0f0h,0f8h,08ch,018h	; aa10  ........lx`.....
	defb 000h,00fh,013h,013h,01fh,003h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,001h	; aa20  ................
	defb 000h,080h,0e0h,0f0h,0f8h,0f8h,0f0h,060h,078h,06ch,0f4h,0f4h,0f0h,0b0h,0b0h,070h	; aa30  .......`xl.....p
	defb 000h,000h,003h,00fh,019h,019h,01fh,00eh,003h,000h,006h,00dh,00bh,003h,001h,003h	; aa40  ................
	defb 000h,000h,0c0h,0f0h,098h,098h,0f8h,070h,0c8h,098h,0b0h,0c0h,0e0h,0d0h,070h,020h	; aa50  .......p......p 
	defb 000h,003h,00fh,019h,019h,01fh,00eh,013h,018h,00dh,003h,007h,017h,01ch,008h,000h	; aa60  ................
	defb 000h,0c0h,0f0h,098h,098h,0f8h,070h,0e0h,000h,060h,0b0h,0d0h,0c0h,040h,040h,060h	; aa70  ......p..`...@@`
	defb 000h,000h,003h,00fh,01fh,01fh,01eh,00eh,002h,000h,006h,00dh,00bh,003h,001h,003h	; aa80  ................
	defb 000h,000h,0c0h,0f0h,0f8h,0f8h,0b8h,0b0h,088h,098h,0b0h,0c0h,0e0h,0d0h,070h,020h	; aa90  ..............p 
	defb 000h,003h,00fh,01fh,01fh,01dh,00dh,011h,019h,00dh,003h,007h,017h,01ch,008h,000h	; aaa0  ................
	defb 000h,0c0h,0f0h,0f8h,0f8h,078h,070h,040h,000h,060h,0b0h,0d0h,0c0h,040h,040h,060h	; aab0  .....xp@.`...@@`
	defb 000h,000h,00fh,01fh,01fh,00fh,027h,027h,036h,01eh,006h,00fh,00fh,01fh,031h,018h	; aac0  ......''6.....1.
	defb 000h,000h,080h,0e0h,0f0h,0c8h,0c8h,0f8h,0c0h,060h,000h,000h,000h,040h,0c0h,080h	; aad0  .........`...@..
	defb 000h,001h,007h,00fh,01fh,01fh,00fh,006h,01eh,036h,02fh,00fh,00fh,00dh,00dh,00eh	; aae0  .........6/.....
	defb 000h,0f0h,0c8h,0c8h,0f8h,0c0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,080h	; aaf0  ................
	defb 000h,001h,007h,009h,009h,01fh,01dh,00fh,036h,036h,02fh,00fh,00eh,007h,000h,000h	; ab00  ........66/.....
	defb 000h,080h,0e0h,030h,030h,0f8h,0f8h,078h,0d8h,0b8h,078h,0fch,0dch,06eh,000h,000h	; ab10  ...00..x..x..n..
	defb 001h,007h,009h,009h,01fh,01dh,00fh,037h,036h,02eh,00fh,00fh,00dh,006h,002h,000h	; ab20  .......76.......
	defb 080h,0e0h,030h,030h,0f8h,0f8h,0f8h,078h,0d8h,0b8h,078h,0f8h,0d8h,0d8h,048h,000h	; ab30  ..00...x..x...H.
	defb 000h,001h,007h,009h,009h,01fh,01eh,01fh,015h,015h,00bh,00fh,00eh,007h,000h,000h	; ab40  ................
	defb 000h,080h,0e0h,090h,090h,0f8h,0f8h,0f8h,0a8h,0a8h,0d8h,0f8h,0d8h,068h,000h,000h	; ab50  .............h..
	defb 000h,001h,007h,009h,009h,01fh,01eh,01fh,015h,015h,01bh,01fh,01bh,016h,000h,000h	; ab60  ................
	defb 000h,080h,0e0h,090h,090h,0f8h,0f8h,0f8h,0a8h,0a8h,0d0h,0f0h,070h,0e0h,000h,000h	; ab70  ............p...
	defb 000h,001h,007h,00fh,00fh,01fh,01fh,01fh,01fh,01fh,00fh,00fh,00eh,007h,000h,000h	; ab80  ................
	defb 000h,080h,0e0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0d8h,068h,000h,000h	; ab90  .............h..
	defb 000h,001h,007h,00fh,00fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01bh,016h,000h,000h	; aba0  ................
	defb 000h,080h,0e0h,0f0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f0h,070h,0e0h,000h,000h	; abb0  ............p...
	defb 001h,007h,00ch,00ch,01fh,01fh,01eh,01bh,01dh,01eh,01fh,01fh,01bh,01bh,036h,000h	; abc0  ..............6.
	defb 080h,0e0h,090h,090h,0f8h,0b8h,0f0h,06ch,06ch,0f4h,0f8h,0f8h,0b0h,070h,0e0h,000h	; abd0  .......ll....p..
	defb 000h,001h,007h,00ch,00ch,01fh,01fh,01eh,01bh,01dh,01eh,03fh,03bh,076h,000h,000h	; abe0  ...........?;v..
	defb 000h,080h,0e0h,090h,090h,0f8h,0b8h,0f0h,06ch,06ch,0f4h,0f0h,070h,0e0h,000h,000h	; abf0  ........ll..p...

; ----------------------------------------------------------------------
; DATOS dibujos_de_las_letras: Y el rotulo
;   0xac00..0xb000  (1024 bytes)
DATA_dibujos_de_las_letras:
	defb 007h,01fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac00  ..?.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0f0h,0efh,0dfh,0dfh,0dfh,0dfh,0efh	; ac10  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,003h,087h,0cfh,0dfh,0bfh,07fh,0ffh	; ac20  ................
	defb 0feh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,01fh,000h,080h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h	; ac30  ......?.........
	defb 007h,01fh,03fh,03fh,07fh,07fh,07fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac40  ..??...?........
	defb 0fch,0feh,0feh,0feh,0feh,0feh,0feh,0ffh,076h,0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,076h	; ac50  ........v......v
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0e0h,0c0h,0c0h,0c0h,0c0h,0c0h	; ac60  ................
	defb 0ffh,00fh,007h,003h,003h,003h,003h,003h,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac70  ................
	defb 001h,003h,003h,003h,001h,000h,000h,000h,0feh,0feh,0ffh,0ffh,0ffh,0e7h,007h,00fh	; ac80  ................
	defb 01fh,01fh,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,0e0h,0e0h,0e0h,0c0h,0bfh,07fh,07fh	; ac90  ..?.............
	defb 03fh,01fh,007h,000h,000h,0fch,0feh,0feh,0ffh,0ffh,0ffh,003h,001h,001h,001h,001h	; aca0  ?...............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0c0h	; acb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0c0h,0c0h,0c0h,0c0h,0e0h,0f0h,0ffh	; acc0  ................
	defb 003h,003h,003h,003h,003h,007h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd0  ................
	defb 01fh,03fh,07fh,07fh,07fh,07fh,03fh,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace0  .?....?.........
	defb 0ffh,0ffh,0ffh,0feh,0feh,0fch,0f8h,0e0h,07fh,07fh,03fh,000h,000h,000h,000h,000h	; acf0  ..........?.....
	defb 0feh,0feh,0fch,000h,007h,01fh,03fh,03fh,003h,003h,00fh,07fh,0ffh,0ffh,0ffh,0ffh	; ad00  ......??........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0c0h,0c0h,080h,000h,000h,080h,0f0h,0f8h	; ad10  ................
	defb 0ffh,0ffh,0ffh,07fh,07fh,03fh,01fh,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,080h	; ad20  .....?..........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,007h,001h,0ffh,0ffh,0ffh,0feh,0feh,0fch,0f8h,0e0h	; ad30  ................
	defb 000h,078h,06dh,06dh,079h,079h,06ch,000h,000h,0efh,0b6h,0b6h,0b6h,0b6h,0e6h,000h	; ad40  .xmmyyl.........
	defb 000h,073h,0dbh,0dbh,0dbh,0dbh,073h,000h,000h,0c7h,06ch,06eh,0c7h,0e3h,06eh,000h	; ad50  .s....s...ln..n.
	defb 07fh,07fh,07fh,07fh,03fh,03fh,01fh,007h,0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f0h,080h	; ad60  ....??..........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,03fh,01fh,007h,0f8h,0fch,0fch,0fch,0f8h,0f8h,0f0h,0e0h	; ad70  .....?..........
	defb 038h,06ch,0eeh,0eeh,0eeh,06ch,038h,000h,038h,078h,0f8h,038h,038h,038h,07ch,000h	; ad80  8l...l8.8x.888|.
	defb 07ch,0c6h,0c6h,01ch,070h,0e2h,0feh,000h,07ch,0ceh,00eh,03ch,00eh,0ceh,07ch,000h	; ad90  |...p...|..<..|.
	defb 01ch,03ch,05ch,09ch,0feh,01ch,01ch,000h,0feh,0c0h,0fch,01eh,00eh,01eh,0fch,000h	; ada0  .<\.............
	defb 03ch,040h,080h,0fch,08eh,08eh,07ch,000h,0feh,08eh,01ch,038h,038h,038h,038h,000h	; adb0  <@....|....8888.
	defb 07ch,0ceh,0ceh,07ch,0ceh,0ceh,07ch,000h,07ch,08eh,08eh,07eh,00eh,01ch,078h,000h	; adc0  |..|..|.|..~..x.
	defb 04ch,0d6h,056h,056h,056h,056h,0ech,000h,044h,0cch,044h,044h,044h,044h,0eeh,000h	; add0  L.VVVV..D.DDDD..
	defb 04ch,0d2h,042h,044h,048h,050h,0feh,000h,04ch,0d2h,042h,044h,042h,052h,0ech,000h	; ade0  L.BDHP..L.BDBR..
	defb 04ch,0d4h,054h,054h,05eh,044h,0e4h,000h,07ch,08eh,00eh,01ch,038h,000h,038h,000h	; adf0  L.TT^D..|...8.8.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,07ch,0eeh,0eeh,0feh,0eeh,0eeh,000h	; ae00  ........8|......
	defb 0fch,06eh,06eh,07ch,06eh,06eh,0fch,000h,07ch,0eeh,0eeh,0e0h,0eeh,0eeh,07ch,000h	; ae10  .nn|nn..|.....|.
	defb 0fch,06eh,06eh,06eh,06eh,06eh,0fch,000h,0feh,0e0h,0e0h,0f8h,0e0h,0e0h,0feh,000h	; ae20  .nnnnn..........
	defb 0feh,0e0h,0e0h,0fch,0e0h,0e0h,0e0h,000h,07ch,0ceh,0c0h,0dch,0ceh,0ceh,07ch,000h	; ae30  ........|.....|.
	defb 0ceh,0ceh,0ceh,0feh,0ceh,0ceh,0ceh,000h,07ch,038h,038h,038h,038h,038h,07ch,000h	; ae40  ........|88888|.
	defb 03eh,01ch,01ch,01ch,09ch,09ch,078h,000h,0ceh,0dch,0f8h,0f0h,0f8h,0dch,0ceh,000h	; ae50  >.....x.........
	defb 0e0h,0e0h,0e0h,0e0h,0e0h,0e2h,0feh,000h,08eh,0deh,0eeh,0eeh,0ceh,0ceh,0ceh,000h	; ae60  ................
	defb 08eh,0ceh,0ceh,0eeh,0deh,0deh,0ceh,000h,07ch,0ceh,0ceh,0ceh,0ceh,0ceh,07ch,000h	; ae70  ........|.....|.
	defb 0fch,0e6h,0e6h,0e6h,0fch,0e0h,0e0h,000h,07ch,0ceh,0ceh,0ceh,0deh,0dch,076h,000h	; ae80  ........|.....v.
	defb 0fch,0ceh,0ceh,0fch,0f8h,0dch,0ceh,000h,07ch,0ceh,0c0h,07ch,00eh,0ceh,07ch,000h	; ae90  ........|..|..|.
	defb 0feh,038h,038h,038h,038h,038h,038h,000h,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,07ch,000h	; aea0  .888888.......|.
	defb 08eh,08eh,08eh,08eh,05ch,05ch,038h,000h,08eh,08eh,08eh,0aeh,0aeh,0deh,08eh,000h	; aeb0  ....\\8.........
	defb 08eh,08eh,05ch,038h,05ch,08eh,08eh,000h,08eh,08eh,0ceh,07ch,038h,038h,038h,000h	; aec0  ..\8\......|888.
	defb 0feh,00eh,01ch,038h,070h,0e0h,0feh,000h,000h,000h,000h,000h,000h,060h,060h,000h	; aed0  ...8p........``.
	defb 007h,007h,007h,003h,003h,001h,000h,001h,099h,0efh,0d7h,06fh,0beh,0c1h,07ah,083h	; aee0  ...........o..z.
	defb 0eah,0f0h,0e0h,060h,0c0h,0a0h,070h,0b8h,000h,000h,000h,000h,000h,000h,0f8h,000h	; aef0  ...`..p.........
	defb 003h,00fh,01fh,01fh,03dh,0bdh,0fdh,0ffh,0c0h,0f0h,0f8h,0f8h,0bch,0bdh,0bfh,0ffh	; af00  ....=...........
	defb 07eh,03dh,03dh,03eh,03fh,03fh,03fh,019h,07eh,0bch,0bch,07ch,0fch,0fch,0fch,098h	; af10  ~==>???.~..|....
	defb 01ch,03eh,06bh,07fh,041h,022h,01ch,022h,01ch,02ah,01ch,008h,01ch,02ah,008h,014h	; af20  .>k.A".".*...*..
	defb 000h,000h,000h,000h,000h,029h,02ah,055h,000h,000h,000h,000h,000h,0f2h,012h,08ch	; af30  .....)*U........
	defb 054h,047h,000h,000h,000h,000h,000h,000h,052h,092h,000h,000h,000h,000h,000h,000h	; af40  TG......R.......
	defb 0cch,0cch,0cch,0fdh,0fch,0cdh,0cdh,0cdh,000h,000h,000h,045h,041h,075h,055h,075h	; af50  ...........EAuUu
	defb 000h,000h,000h,010h,000h,050h,090h,054h,000h,000h,000h,07eh,07eh,000h,000h,000h	; af60  .....P.T...~~...
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; af70  ................
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,003h,003h,003h,003h,003h,003h,003h,003h	; af80  ................
	defb 0fbh,0fbh,0fbh,000h,0dfh,0dfh,0dfh,000h,0fch,0fch,0c0h,0c0h,0cdh,0cdh,0fdh,0fdh	; af90  ................
	defb 000h,000h,000h,004h,0c5h,05dh,055h,0ddh,000h,000h,000h,010h,0c0h,050h,0d0h,054h	; afa0  .....]U......P.T
	defb 038h,06dh,061h,039h,00dh,06dh,038h,000h,0e3h,0b6h,0b6h,086h,0b6h,0b6h,0e3h,000h	; afb0  8ma9.m8.........
	defb 09eh,0dbh,0dbh,0deh,0dah,0dbh,099h,000h,07ch,060h,060h,078h,060h,060h,07ch,000h	; afc0  ........|``x``|.
	defb 000h,0c6h,06ch,038h,038h,06ch,0c6h,000h,002h,006h,006h,000h,000h,003h,007h,000h	; afd0  ..l88l..........
	defb 002h,006h,006h,000h,000h,003h,007h,000h,0fbh,0fdh,0ffh,07fh,07fh,0ffh,0f7h,000h	; afe0  ................
	defb 098h,0b0h,070h,060h,000h,0e0h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aff0  ..p`............

; ----------------------------------------------------------------------
; DATOS dibujos_de_las_frutas
;   0xb000..0xb7fc  (2044 bytes)
DATA_dibujos_de_las_frutas:
	defb 000h,000h,003h,001h,001h,001h,002h,002h,000h,070h,0c0h,0c0h,040h,040h,040h,020h	; b000  .........p..@@@ 
	defb 010h,00dh,007h,01fh,01dh,03fh,03dh,037h,088h,0b0h,0f0h,0fch,0fch,0feh,0deh,0feh	; b010  .....?=7........
	defb 000h,000h,007h,01fh,03fh,037h,06fh,0ffh,000h,000h,0e0h,0f8h,0fch,0fch,0feh,0ffh	; b020  ....?7o.........
	defb 000h,001h,007h,01dh,03eh,07fh,07fh,07fh,080h,000h,060h,0b8h,07ch,0f6h,0fah,0fah	; b030  ....>.....`.|...
	defb 000h,000h,007h,03fh,070h,0c8h,0c1h,0e0h,000h,000h,0e0h,0fch,006h,021h,009h,003h	; b040  ...?p........!..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,03ch,018h,018h,03ch,03ch,074h,07ch	; b050  .........<..<<t|
	defb 019h,01dh,01eh,00fh,007h,00fh,01bh,015h,08ch,0dch,0b8h,0f8h,0e0h,070h,0b8h,050h	; b060  .............p.P
	defb 000h,007h,001h,007h,00fh,01bh,03bh,03bh,020h,0c0h,000h,0c0h,0f0h,038h,0d8h,0ech	; b070  ......;; ....8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,006h,00fh,00bh,01dh,03dh,073h,0f7h	; b080  .............=s.
	defb 000h,003h,007h,01fh,03fh,07fh,07ch,071h,000h,080h,0e0h,0f8h,0fch,0feh,03eh,00eh	; b090  ....?.|q......>.
	defb 000h,007h,007h,01ch,03bh,03bh,03bh,03bh,000h,080h,080h,0b0h,0b8h,0b8h,078h,078h	; b0a0  ....;;;;......xx
	defb 000h,003h,003h,003h,007h,00fh,00fh,01fh,000h,080h,080h,080h,0c0h,0e0h,0e0h,0f0h	; b0b0  ................
	defb 00ch,01eh,05eh,05fh,06fh,06fh,037h,01bh,0c0h,0e8h,058h,03ah,076h,076h,06ch,048h	; b0c0  ..^_oo7...X:vvlH
	defb 03fh,076h,03eh,07fh,0f7h,0fbh,07eh,03eh,0ach,0ceh,0bfh,0deh,0efh,0dfh,0bch,0aeh	; b0d0  ?v>...~>........
	defb 000h,003h,003h,00fh,07dh,03ah,017h,01fh,000h,080h,080h,0c0h,0a0h,0b8h,070h,0f0h	; b0e0  ....}:........p.
	defb 010h,018h,005h,007h,039h,077h,0f7h,0ffh,000h,088h,098h,070h,09ch,0deh,0dfh,0ffh	; b0f0  ....9w.....p....
	defb 004h,01ch,03eh,03eh,03eh,01ch,000h,000h,020h,020h,070h,0f8h,0f8h,0f8h,070h,000h	; b100  ..>>>...  p...p.
	defb 03fh,01bh,01fh,00fh,006h,003h,001h,000h,07ch,0ech,0f8h,0b8h,0f0h,0e0h,0c0h,000h	; b110  ?.......|.......
	defb 07fh,03fh,03fh,01fh,007h,000h,000h,000h,0feh,0ech,0dch,0f8h,0e0h,000h,000h,000h	; b120  .??.............
	defb 07fh,07fh,07fh,03fh,03fh,01fh,006h,000h,0feh,0feh,0feh,0fch,0fch,0f8h,060h,000h	; b130  ...??.........`.
	defb 0ffh,0edh,0edh,076h,076h,03ah,01dh,007h,0ffh,0dbh,0dbh,0bah,0b6h,0ach,058h,0e0h	; b140  ...vv:........X.
	defb 000h,001h,003h,007h,01fh,03fh,03ch,000h,0ech,0d8h,0f8h,0f0h,0e0h,080h,000h,000h	; b150  .....?<.........
	defb 01eh,01dh,01bh,01dh,01eh,00dh,00fh,003h,0e8h,058h,0b8h,058h,0f8h,070h,0f0h,0c0h	; b160  .........X.X.p..
	defb 035h,03fh,03dh,01eh,016h,00bh,007h,000h,0dch,0ech,0dch,0f8h,0e8h,090h,0e0h,000h	; b170  5?=.............
	defb 001h,007h,01fh,0fbh,05ah,027h,01fh,000h,0fbh,07ah,0a6h,0bch,078h,0e0h,080h,000h	; b180  ....Z'...z..x...
	defb 031h,00dh,003h,001h,001h,000h,000h,000h,04ch,070h,040h,030h,008h,088h,070h,000h	; b190  1.......Lp@0..p.
	defb 03dh,01dh,01dh,01dh,01dh,00dh,007h,000h,078h,0b0h,0b0h,0b0h,0b0h,060h,040h,000h	; b1a0  =.......x....`@.
	defb 03bh,073h,077h,077h,03bh,01fh,00bh,015h,0f8h,0dch,0dch,0dch,0f8h,0f0h,0a0h,050h	; b1b0  ;sww;..........P
	defb 003h,00fh,01fh,01fh,01fh,01fh,00dh,003h,0e0h,0f0h,038h,0f8h,0f8h,098h,0f0h,0c0h	; b1c0  ..........8.....
	defb 03eh,036h,037h,03bh,03bh,01fh,00fh,007h,0bch,0a8h,0a8h,0b8h,0b8h,0b8h,070h,0c0h	; b1d0  >67;;.........p.
	defb 00fh,00fh,00fh,00fh,00fh,007h,003h,000h,0f0h,0f8h,0ech,0ech,0fch,0f8h,0f0h,000h	; b1e0  ................
	defb 0ffh,0ffh,07fh,07fh,03fh,01fh,007h,000h,0ffh,0ffh,0feh,0feh,0fch,0f8h,0e0h,000h	; b1f0  ....?...........
	defb 000h,028h,07ch,07ch,07ch,03bh,011h,011h,004h,006h,01fh,00fh,007h,072h,022h,022h	; b200  .(|||;.......r""
	defb 00ch,01eh,016h,01bh,00bh,00dh,007h,007h,000h,000h,038h,07ch,07ch,07ch,06ch,0e8h	; b210  ..........8|||l.
	defb 000h,000h,01bh,03fh,03fh,07fh,07fh,0ffh,000h,000h,0d8h,0fch,0fch,0feh,0feh,0ffh	; b220  ...??...........
	defb 000h,010h,018h,014h,013h,010h,020h,026h,000h,000h,008h,018h,0e8h,008h,004h,00ah	; b230  ...... &........
	defb 000h,018h,01ch,01fh,01fh,03fh,07bh,07dh,000h,018h,038h,0f8h,0f8h,0fch,0ceh,0beh	; b240  .....?{}..8.....
	defb 000h,018h,03ch,027h,03bh,03bh,07fh,07fh,000h,018h,03ch,0e4h,0dch,0bch,0feh,0feh	; b250  ..<';;....<.....
	defb 002h,001h,003h,00fh,01fh,01fh,032h,02dh,052h,054h,0f8h,0fch,0fch,03eh,0deh,06eh	; b260  ......2-RT...>.n
	defb 007h,01fh,03fh,03fh,07dh,07fh,068h,020h,0e0h,0f8h,0fch,0fch,07eh,0feh,016h,004h	; b270  ..??}.h ....~...
	defb 001h,003h,003h,007h,007h,007h,0ffh,07dh,000h,080h,080h,0c0h,0c0h,0e0h,0ffh,0beh	; b280  .......}........
	defb 000h,003h,001h,007h,00fh,01fh,01fh,01fh,000h,080h,000h,0c0h,0e0h,0b0h,0d0h,0f0h	; b290  ................
	defb 000h,000h,001h,007h,00fh,01fh,01fh,03fh,080h,080h,0c0h,0f0h,0f8h,0fch,0fch,0feh	; b2a0  .......?........
	defb 060h,0f0h,0f0h,078h,01dh,00fh,007h,00fh,000h,000h,000h,000h,0c0h,0e0h,0e0h,0fch	; b2b0  `..x............
	defb 000h,000h,000h,000h,000h,002h,006h,00fh,003h,006h,00eh,010h,020h,040h,080h,000h	; b2c0  ............ @..
	defb 005h,00fh,01fh,01fh,00fh,021h,031h,03dh,040h,0e0h,0f0h,0f0h,0e0h,008h,018h,078h	; b2d0  .....!1=@......x
	defb 001h,00fh,03fh,01fh,00fh,00ch,00eh,00fh,0c0h,0f8h,0feh,0fch,0f8h,018h,038h,0f8h	; b2e0  ..?...........8.
	defb 000h,003h,002h,002h,002h,002h,002h,002h,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; b2f0  ................
	defb 017h,00fh,07fh,09fh,07bh,09ch,05fh,0a7h,0f4h,0feh,0fah,0fdh,0dah,03dh,0fah,0f5h	; b300  ....{._......=..
	defb 00fh,01fh,01eh,01eh,01fh,01fh,00eh,007h,0f0h,0f8h,0d8h,0d8h,0f8h,0b8h,070h,0e0h	; b310  ..............p.
	defb 0fdh,0ffh,01fh,01eh,01fh,00fh,007h,000h,0beh,0f8h,0f8h,078h,0f8h,0f0h,0e0h,000h	; b320  ...........x....
	defb 021h,0f0h,02ch,070h,008h,037h,000h,000h,017h,092h,027h,004h,00ah,0f0h,000h,000h	; b330  !.,p.7....'.....
	defb 07fh,078h,072h,038h,01fh,007h,000h,000h,0feh,01eh,04eh,01ch,0f8h,0e0h,000h,000h	; b340  .xr8......N.....
	defb 07fh,05dh,04fh,020h,018h,007h,000h,000h,0feh,07ah,0f2h,004h,018h,0e0h,000h,000h	; b350  .]O .....z......
	defb 029h,022h,01fh,07fh,0ffh,000h,07fh,01fh,08eh,0eeh,02eh,0deh,0ech,018h,0c0h,000h	; b360  )"..............
	defb 030h,018h,004h,007h,007h,003h,003h,001h,00ch,018h,020h,0e0h,0e0h,0f0h,0f8h,0f0h	; b370  0......... .....
	defb 03fh,01fh,01dh,01eh,03fh,03eh,03ch,030h,0fch,0f8h,0b8h,078h,0fch,03ch,01ch,00ch	; b380  ?...?><0...x.<..
	defb 01fh,03fh,03fh,07fh,07fh,002h,001h,000h,0d0h,0f8h,0f8h,0fch,0fch,080h,000h,000h	; b390  .??.............
	defb 03fh,03fh,033h,000h,000h,000h,004h,003h,0feh,0feh,032h,080h,080h,080h,080h,000h	; b3a0  ??3.......2.....
	defb 00fh,00fh,007h,001h,001h,001h,000h,000h,03eh,03fh,0ffh,0ffh,0feh,0feh,0fch,070h	; b3b0  ........>?.....p
	defb 03fh,0ffh,0ffh,0feh,07eh,03ch,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h	; b3c0  ?...~<..........
	defb 01fh,003h,07fh,07fh,07fh,01fh,01fh,01fh,0f0h,080h,0fch,0fch,0fch,0f0h,0f0h,0f0h	; b3d0  ................
	defb 00fh,00eh,00fh,00eh,00fh,01fh,03fh,03fh,0f8h,038h,0f8h,038h,078h,0fch,0feh,0feh	; b3e0  ......??.8.8x...
	defb 005h,01bh,02fh,04fh,0b7h,0bbh,05bh,000h,0feh,0feh,0feh,0f8h,0f6h,0eeh,0ech,000h	; b3f0  ../O..[.........
	defb 000h,007h,00fh,01fh,01fh,03fh,03fh,03fh,000h,0c0h,060h,0b0h,0b0h,0f8h,0f8h,0d8h	; b400  .....???..`.....
	defb 000h,00fh,010h,010h,020h,020h,07fh,06fh,000h,0e0h,010h,010h,008h,008h,0fch,0ech	; b410  ....  .o........
	defb 000h,000h,01ch,03eh,07fh,0ffh,003h,006h,000h,000h,000h,01ch,0feh,0ffh,0c0h,0e0h	; b420  ...>............
	defb 000h,000h,000h,000h,000h,03bh,07dh,0feh,000h,000h,000h,000h,000h,0dch,0eeh,0f7h	; b430  .....;}.........
	defb 000h,000h,000h,003h,00fh,01fh,01fh,0ffh,018h,064h,0e0h,080h,0e0h,0f0h,0f0h,0feh	; b440  .........d......
	defb 000h,000h,01eh,037h,06fh,07fh,06fh,06fh,000h,000h,038h,07ch,0feh,0feh,0feh,0feh	; b450  ...7o.oo..8|....
	defb 000h,000h,000h,007h,01fh,037h,06ch,068h,000h,000h,000h,0e0h,0f8h,0fch,03eh,01eh	; b460  .....7lh......>.
	defb 020h,005h,028h,004h,000h,03fh,03fh,03fh,080h,010h,0a0h,090h,000h,0f8h,0fch,0fah	; b470   .(..???........
	defb 000h,01fh,03fh,07fh,07fh,07ah,0bah,007h,000h,0f8h,0fch,0feh,0feh,05eh,05ch,0e0h	; b480  ..?..z.......^\.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,080h,0c0h,0a0h,0b0h,0b8h,098h	; b490  ................
	defb 000h,000h,003h,002h,003h,002h,002h,002h,000h,000h,0fch,004h,0fch,004h,004h,004h	; b4a0  ................
	defb 001h,007h,00ch,019h,019h,039h,038h,03ch,080h,0e0h,030h,018h,018h,01ch,09ch,03ch	; b4b0  .....98<..0....<
	defb 000h,000h,000h,003h,004h,009h,010h,020h,000h,000h,006h,009h,089h,008h,008h,008h	; b4c0  ....... ........
	defb 003h,003h,003h,002h,006h,00ch,00bh,008h,0e0h,0e0h,0e0h,020h,030h,018h,0e8h,008h	; b4d0  ........... 0...
	defb 003h,004h,009h,011h,016h,017h,016h,011h,0e0h,010h,0c8h,0c4h,0b4h,074h,0b4h,0c4h	; b4e0  .............t..
	defb 000h,006h,002h,01fh,020h,02fh,03fh,01fh,000h,060h,040h,0f8h,004h,0f4h,0fch,0f8h	; b4f0  .... /?..`@.....
	defb 03dh,03ch,038h,020h,03fh,003h,003h,003h,0c8h,088h,008h,008h,0f8h,080h,080h,080h	; b500  =<8 ?...........
	defb 06fh,077h,03fh,03fh,00fh,001h,00fh,000h,0f4h,0fch,0e8h,0f8h,0e0h,000h,0e0h,000h	; b510  ow??............
	defb 006h,007h,003h,03fh,03fh,01fh,00eh,000h,0e0h,0e0h,0c0h,0feh,0fch,0fch,030h,000h	; b520  ...??.........0.
	defb 0feh,0ffh,0ffh,07fh,000h,000h,000h,000h,0f7h,0ffh,0ffh,0feh,000h,000h,000h,000h	; b530  ................
	defb 0ffh,07fh,07fh,03fh,00fh,001h,001h,007h,0feh,0fch,0fch,0f8h,0e0h,000h,000h,0c0h	; b540  ...?............
	defb 07fh,03fh,03fh,01fh,00fh,007h,003h,000h,0feh,0fch,0fch,0e8h,0d0h,0e0h,0c0h,000h	; b550  .??.............
	defb 078h,07ch,07fh,03fh,03fh,01fh,007h,000h,01eh,036h,0f6h,0cch,0fch,0f8h,0e0h,000h	; b560  x|.??....6......
	defb 03fh,03fh,01fh,01fh,00fh,007h,000h,000h,0fah,0fah,0fch,0f0h,0e0h,0c0h,000h,000h	; b570  ??..............
	defb 09fh,03ch,0b9h,07bh,0f9h,07ch,0ffh,000h,0f8h,03ch,09ch,0deh,09eh,03eh,0feh,000h	; b580  .<.{.|...<...>..
	defb 000h,007h,00dh,00bh,00fh,007h,000h,000h,098h,090h,080h,080h,080h,000h,000h,000h	; b590  ................
	defb 002h,01eh,036h,02eh,03eh,01ch,000h,000h,004h,03ch,06ch,05ch,07ch,038h,000h,000h	; b5a0  ..6.>....<l\|8..
	defb 03fh,030h,030h,030h,030h,030h,03fh,000h,0fch,08ch,04ch,0ech,0ech,04ch,0fch,000h	; b5b0  ?00000?...L..L..
	defb 070h,048h,087h,085h,048h,030h,000h,000h,068h,098h,008h,008h,090h,060h,000h,000h	; b5c0  pH..H0..h....`..
	defb 008h,00fh,00fh,008h,00bh,008h,007h,000h,008h,0f8h,0f8h,008h,0fch,004h,0f8h,000h	; b5d0  ................
	defb 009h,004h,003h,000h,000h,000h,003h,007h,0c8h,010h,0e0h,080h,080h,080h,0e0h,0f0h	; b5e0  ................
	defb 01fh,03fh,037h,037h,03bh,01dh,00fh,000h,0fch,0feh,0f6h,0f6h,0eeh,0dch,0f8h,000h	; b5f0  .?77;...........
	defb 000h,000h,007h,00fh,01fh,03fh,07bh,07fh,000h,000h,080h,0e0h,0f8h,0fch,07eh,0feh	; b600  .....?{.......~.
	defb 000h,007h,00fh,01fh,01fh,01bh,01fh,03fh,000h,080h,0c0h,0e2h,0e1h,0e6h,0eeh,0feh	; b610  .......?........
	defb 080h,000h,083h,00fh,09fh,037h,0bfh,07dh,000h,000h,0c0h,0e0h,0f2h,0f3h,0fah,0feh	; b620  .....7.}........
	defb 007h,01fh,01fh,03fh,03bh,03fh,03fh,037h,0c0h,0f0h,0f8h,0f8h,07ch,0fch,0fch,0fch	; b630  ...?;??7....|...
	defb 000h,007h,001h,001h,007h,000h,024h,012h,000h,0c0h,0e0h,0f8h,0c4h,006h,086h,04eh	; b640  ......$........N
	defb 008h,008h,008h,0ffh,020h,020h,020h,0ffh,008h,008h,008h,0ffh,020h,020h,020h,0ffh	; b650  ....   .....   .
	defb 007h,01fh,01fh,03fh,03dh,03fh,03fh,03fh,0c0h,0f0h,0f8h,0f8h,0b8h,0f8h,0ffh,0ffh	; b660  ...?=???........
	defb 007h,01fh,013h,021h,021h,029h,033h,0ffh,0c0h,0f0h,088h,024h,004h,007h,08fh,0feh	; b670  ...!!)3....$....
	defb 000h,000h,000h,000h,000h,000h,007h,002h,000h,000h,000h,018h,004h,038h,010h,010h	; b680  .............8..
	defb 000h,000h,000h,000h,003h,003h,003h,003h,000h,000h,000h,0feh,0ffh,033h,033h,033h	; b690  .............333
	defb 0b0h,0cch,080h,007h,007h,03fh,036h,0ffh,000h,000h,000h,000h,000h,0f0h,0d0h,0ffh	; b6a0  .....?6.........
	defb 001h,003h,007h,006h,007h,007h,007h,007h,0c0h,0e0h,070h,0b0h,0f0h,0f0h,0f0h,0f0h	; b6b0  ..........p.....
	defb 000h,000h,000h,000h,001h,003h,006h,01dh,000h,0feh,0feh,0beh,0beh,07eh,0feh,0feh	; b6c0  .............~..
	defb 000h,000h,007h,00fh,01fh,01dh,018h,03fh,060h,080h,0e0h,0f0h,0f8h,0e8h,0c8h,0fch	; b6d0  .......?`.......
	defb 000h,000h,000h,000h,000h,00ch,00eh,01fh,000h,000h,000h,000h,000h,00ch,00eh,09dh	; b6e0  ................
	defb 000h,003h,007h,00fh,01fh,01fh,01fh,01fh,000h,0c0h,0e0h,0b0h,0d8h,0f8h,0d8h,0f8h	; b6f0  ................
	defb 077h,078h,03fh,01fh,009h,008h,004h,002h,0deh,03eh,0fch,0f8h,052h,0c9h,044h,024h	; b700  wx?......>..R.D$
	defb 07fh,00fh,00fh,007h,007h,003h,000h,001h,00eh,0eeh,0ech,0dch,0f8h,0f0h,0a0h,0e0h	; b710  ................
	defb 03eh,07ch,03fh,03fh,01fh,00fh,003h,000h,0fch,0fch,0f8h,0f8h,0f0h,0e0h,080h,000h	; b720  >|??............
	defb 037h,017h,01fh,00fh,01fh,0b3h,0b3h,06eh,0fch,0f8h,0f0h,0f8h,0f8h,06dh,067h,030h	; b730  7......n.....mg0
	defb 03fh,05fh,06fh,03fh,05fh,00ah,009h,012h,0feh,0fch,0fch,0f8h,0f0h,040h,020h,040h	; b740  ?_o?_........@ @
	defb 008h,008h,008h,0ffh,020h,020h,020h,0ffh,008h,008h,008h,0ffh,020h,020h,020h,0ffh	; b750  ....   .....   .
	defb 03fh,031h,03dh,03bh,03fh,03fh,07fh,07fh,0feh,0fch,0fch,0fch,0fch,0fch,0feh,0beh	; b760  ?1=;??..........
	defb 0e4h,070h,03ch,03fh,03fh,03fh,07fh,07ch,024h,004h,00ch,0fch,0fch,0fch,0feh,01eh	; b770  .p<???.|$.......
	defb 003h,035h,049h,095h,084h,048h,030h,000h,0f8h,02ch,05ah,0a9h,021h,012h,00ch,000h	; b780  .5I..H0..,Z.!...
	defb 00fh,01fh,01fh,01fh,01fh,00fh,006h,000h,033h,0ffh,007h,003h,0ffh,03ch,018h,000h	; b790  ........3....<..
	defb 0ffh,0ffh,07fh,07fh,03fh,000h,048h,001h,0ffh,0feh,0feh,0fch,0fch,080h,024h,041h	; b7a0  ....?.H.......$A
	defb 007h,00fh,01fh,03eh,03eh,03fh,00ch,012h,0f0h,078h,07ch,03eh,0beh,0feh,018h,024h	; b7b0  ...>>?...x|>...$
	defb 03fh,07fh,07fh,020h,06ch,01eh,01eh,00ch,0feh,0feh,0feh,000h,018h,03ch,03ch,018h	; b7c0  ?.. l........<<.
	defb 07fh,0ffh,0ffh,0e9h,0ffh,022h,01ch,000h,0feh,0ffh,0ffh,08bh,0ffh,044h,038h,000h	; b7d0  .....".......D8.
	defb 03fh,075h,07fh,01fh,001h,000h,001h,000h,0feh,07ch,0d8h,0e0h,0e0h,0f0h,030h,000h	; b7e0  ?u.......|....0.
	defb 00fh,007h,007h,003h,002h,003h,002h,001h,0f0h,0e0h,0e0h,0c0h	; b7f0  ............

; ----------------------------------------------------------------------
; DATOS colores_de_las_frutas
;   0xb7fc..0xc000  (2052 bytes)
DATA_colores_de_las_frutas:
	defb 040h,0c0h,040h,080h,06fh,06fh,02fh,02fh,02fh,02fh,02fh,02fh,06fh,02fh,02fh,02fh	; b7fc  @.@.oo//////o///
	defb 02fh,02fh,02fh,02fh,02bh,02bh,02bh,06bh,06bh,06bh,06bh,06bh,02bh,02bh,06bh,06bh	; b80c  ////+++kkkkk++kk
	defb 06bh,06bh,06bh,06bh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh	; b81c  kkkk............
	defb 0afh,0afh,0afh,0afh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; b82c  ....oooooooooooo
	defb 06fh,06fh,06fh,06fh,0c1h,0c1h,0c1h,0c1h,0c9h,0c9h,0c9h,0c9h,0c1h,0c1h,0c1h,0c1h	; b83c  oooo............
	defb 0c9h,0c9h,0c9h,0c9h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h	; b84c  ................
	defb 0b4h,0b4h,0b4h,0b4h,0cah,0cah,0cah,0cah,0cah,06ah,06ah,06ah,0cah,0cah,0cah,0cah	; b85c  .........jjj....
	defb 0cah,06ah,06ah,06ah,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; b86c  .jjj............
	defb 02eh,02eh,02eh,02eh,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; b87c  ................
	defb 0c1h,0c1h,0c1h,0c1h,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; b88c  ....kkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh	; b89c  kkkk............
	defb 0ceh,0ceh,0ceh,0ceh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh	; b8ac  ................
	defb 0afh,0afh,0afh,0afh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh,0cbh	; b8bc  ................
	defb 0cbh,0cbh,0cbh,0cbh,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h	; b8cc  ....111111111111
	defb 031h,031h,031h,031h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0d1h,0d1h,0c1h,0c1h,0c1h,0c1h	; b8dc  1111............
	defb 0c1h,0c1h,0d1h,0d1h,021h,021h,021h,021h,061h,061h,061h,061h,0c1h,021h,021h,021h	; b8ec  ....!!!!aaaa.!!!
	defb 061h,061h,061h,061h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,02fh,02fh,06fh,06fh	; b8fc  aaaaoooooooo//oo
	defb 06fh,06fh,06fh,06fh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; b90c  ooookkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh	; b91c  kkkk............
	defb 0afh,0afh,0afh,0afh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; b92c  ....oooooooooooo
	defb 06fh,06fh,06fh,06fh,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; b93c  oooo............
	defb 0c1h,0c1h,0c1h,0c1h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h	; b94c  ................
	defb 0b4h,0b4h,0b4h,0b4h,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah,06ah	; b95c  ....jjjjjjjjjjjj
	defb 06ah,06ah,06ah,06ah,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh,02eh	; b96c  jjjj............
	defb 02eh,02eh,02eh,02eh,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; b97c  ................
	defb 0c1h,0c1h,0c1h,0c1h,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; b98c  ....kkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh,0ceh	; b99c  kkkk............
	defb 0ceh,0ceh,0ceh,0ceh,0afh,0afh,0afh,0afh,0afh,0afh,06fh,06fh,0afh,0afh,0afh,0afh	; b9ac  ..........oo....
	defb 0afh,0afh,06fh,06fh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; b9bc  ..ookkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; b9cc  kkkk............
	defb 0f1h,0f1h,0f1h,0f1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0f1h,0d1h,0d1h,0d1h,0d1h	; b9dc  ................
	defb 0d1h,0d1h,0d1h,0f1h,061h,061h,061h,061h,061h,061h,061h,0f1h,061h,061h,061h,061h	; b9ec  ....aaaaaaa.aaaa
	defb 061h,061h,061h,0f1h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; b9fc  aaa.oooooooooooo
	defb 06fh,06fh,06fh,06fh,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; ba0c  oooo............
	defb 0f8h,0f8h,0f8h,0f8h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; ba1c  ................
	defb 0f4h,0f4h,0f4h,0f4h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; ba2c  ................
	defb 01fh,01fh,01fh,01fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh	; ba3c  ................
	defb 09fh,09fh,09fh,09fh,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; ba4c  ....!!!!!!!!!!!!
	defb 021h,021h,021h,021h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h	; ba5c  !!!!............
	defb 0d1h,0d1h,0d1h,0d1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; ba6c  ................
	defb 0b1h,0b1h,0b1h,0b1h,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh	; ba7c  ....____________
	defb 05fh,05fh,05fh,05fh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh	; ba8c  ____............
	defb 0afh,0afh,0afh,0afh,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; ba9c  ................
	defb 017h,017h,017h,017h,094h,094h,094h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; baac  ................
	defb 0a4h,0a4h,0a4h,0a4h,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh	; babc  ................
	defb 0cfh,0cfh,0cfh,0cfh,08fh,08fh,08fh,08fh,08fh,02fh,02fh,02fh,06fh,06fh,06fh,06fh	; bacc  .........///oooo
	defb 06fh,02fh,02fh,02fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; badc  o///oooooooooooo
	defb 06fh,06fh,06fh,06fh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh	; baec  oooo............
	defb 0deh,0deh,0deh,0deh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; bafc  ....oooooooooooo
	defb 06fh,06fh,06fh,06fh,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; bb0c  oooo............
	defb 0f8h,0f8h,0f8h,0f8h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; bb1c  ................
	defb 0f4h,0f4h,0f4h,0f4h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; bb2c  ................
	defb 01fh,01fh,01fh,01fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh	; bb3c  ................
	defb 09fh,09fh,09fh,09fh,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; bb4c  ....!!!!!!!!!!!!
	defb 021h,021h,021h,021h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h,0d1h	; bb5c  !!!!............
	defb 0d1h,0d1h,0d1h,0d1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; bb6c  ................
	defb 0b1h,0b1h,0b1h,0b1h,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh	; bb7c  ....____________
	defb 05fh,05fh,05fh,05fh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh,0afh	; bb8c  ____............
	defb 0afh,0afh,0afh,0afh,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bb9c  ................
	defb 017h,017h,017h,017h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h,0a4h	; bbac  ................
	defb 0a4h,0a4h,0a4h,0a4h,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh,0cfh	; bbbc  ................
	defb 0cfh,0cfh,0cfh,0cfh,02fh,02fh,09fh,09fh,09fh,09fh,09fh,09fh,02fh,02fh,09fh,09fh	; bbcc  ....//......//..
	defb 09fh,09fh,09fh,09fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; bbdc  ....oooooooooooo
	defb 06fh,06fh,06fh,06fh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh,0deh	; bbec  oooo............
	defb 0deh,0deh,0deh,0deh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; bbfc  ....oooooooooooo
	defb 06fh,06fh,06fh,06fh,07fh,07fh,07fh,07fh,07fh,07fh,06fh,06fh,07fh,07fh,07fh,07fh	; bc0c  oooo......oo....
	defb 07fh,07fh,08fh,08fh,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0bfh,0bfh,067h,067h,067h,0f7h	; bc1c  ............ggg.
	defb 0f7h,0f7h,0afh,0afh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh,08fh	; bc2c  ................
	defb 08fh,08fh,08fh,08fh,0b7h,0b7h,0b7h,0b7h,0b7h,0b7h,0b7h,0fbh,087h,087h,087h,0b7h	; bc3c  ................
	defb 0b7h,0b7h,0b7h,0f7h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; bc4c  ................
	defb 08eh,08eh,08eh,08eh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; bc5c  ....kkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h	; bc6c  kkkk............
	defb 0f3h,0f3h,0f3h,0f3h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; bc7c  ................
	defb 01fh,01fh,01fh,01fh,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; bc8c  ................
	defb 0f8h,0f8h,0f8h,0f8h,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh	; bc9c  ................
	defb 0fdh,0fdh,0fdh,0fdh,021h,021h,021h,021h,031h,031h,0a1h,0a1h,021h,021h,021h,021h	; bcac  ....!!!!11..!!!!
	defb 031h,031h,0a1h,0a1h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; bcbc  11..oooooooooooo
	defb 06fh,06fh,06fh,06fh,06fh,06fh,06fh,01fh,01fh,01fh,01fh,01fh,06fh,06fh,06fh,01fh	; bccc  ooooooo.....ooo.
	defb 01fh,01fh,01fh,01fh,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bcdc  ................
	defb 017h,017h,017h,017h,0f1h,021h,021h,021h,021h,021h,021h,021h,0f1h,021h,021h,021h	; bcec  .....!!!!!!!.!!!
	defb 021h,021h,021h,021h,06fh,06fh,06fh,06fh,09fh,09fh,09fh,09fh,06fh,06fh,06fh,06fh	; bcfc  !!!!oooo....oooo
	defb 09fh,09fh,09fh,09fh,06fh,06fh,06fh,06fh,06fh,07fh,07fh,07fh,08fh,08fh,08fh,08fh	; bd0c  ....ooooo.......
	defb 08fh,08fh,07fh,07fh,0bfh,0bfh,0bfh,0f7h,0f7h,0f7h,0f7h,0f7h,0bfh,0bfh,0bfh,0f7h	; bd1c  ................
	defb 0f7h,0f7h,0f7h,0f7h,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh,09fh	; bd2c  ................
	defb 09fh,09fh,09fh,09fh,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; bd3c  ................
	defb 0f7h,0f7h,0f7h,0f7h,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh,08eh	; bd4c  ................
	defb 08eh,08eh,08eh,08eh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; bd5c  ....kkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h,0f3h	; bd6c  kkkk............
	defb 0f3h,0f3h,0f3h,0f3h,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh,01fh	; bd7c  ................
	defb 01fh,01fh,01fh,01fh,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; bd8c  ................
	defb 0f8h,0f8h,0f8h,0f8h,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh	; bd9c  ................
	defb 0fdh,0fdh,0fdh,0fdh,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0f0h,0a1h,0a1h,0a1h,0a1h	; bdac  ................
	defb 0a1h,0a1h,0a1h,0f0h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; bdbc  ....oooooooooooo
	defb 06fh,06fh,06fh,06fh,01fh,06fh,06fh,01fh,01fh,01fh,01fh,01fh,01fh,06fh,06fh,01fh	; bdcc  oooo.oo......oo.
	defb 01fh,01fh,01fh,01fh,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h,017h	; bddc  ................
	defb 017h,017h,017h,017h,021h,021h,021h,021h,021h,021h,021h,0f1h,021h,021h,021h,021h	; bdec  ....!!!!!!!.!!!!
	defb 021h,021h,021h,0f1h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h,074h	; bdfc  !!!.tttttttttttt
	defb 074h,074h,074h,074h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h	; be0c  tttt............
	defb 0b4h,0b4h,0b4h,0b4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h,0e4h	; be1c  ................
	defb 0e4h,0e4h,0e4h,0e4h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; be2c  ................
	defb 091h,091h,091h,091h,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; be3c  ....kkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; be4c  kkkk............
	defb 016h,016h,016h,016h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; be5c  ................
	defb 0f1h,0f1h,0f1h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; be6c  ................
	defb 0b1h,0b1h,0b1h,0b1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; be7c  ................
	defb 0f4h,0f4h,0f4h,0f4h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; be8c  ....BBBBBBBBBBBB
	defb 042h,04ah,04ah,04ah,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; be9c  BJJJ............
	defb 0f7h,0f7h,0f7h,0f1h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; beac  ................
	defb 0f7h,0f7h,0f7h,0f7h,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh,06fh	; bebc  ....oooooooooooo
	defb 06fh,06fh,06fh,06fh,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h	; becc  oooo............
	defb 0f5h,0f5h,0f5h,0f5h,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh	; bedc  ....____________
	defb 05fh,05fh,05fh,05fh,0b1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0b1h,0f1h,0f1h,0f1h	; beec  ____............
	defb 0f1h,0f1h,0f1h,0f1h,0e4h,0e4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0e4h,0e4h,0f4h,0f4h	; befc  ................
	defb 0f4h,0f4h,0f4h,0f4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h	; bf0c  ................
	defb 0b4h,0b4h,0b4h,0b4h,0b4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0b4h,0b4h,0b4h,0f4h	; bf1c  ................
	defb 0f4h,0f4h,0f4h,0f4h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h,091h	; bf2c  ................
	defb 091h,091h,091h,091h,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh,06bh	; bf3c  ....kkkkkkkkkkkk
	defb 06bh,06bh,06bh,06bh,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; bf4c  kkkk............
	defb 016h,016h,016h,016h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; bf5c  ................
	defb 0f1h,0f1h,0f1h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; bf6c  ................
	defb 0b1h,0b1h,0b1h,0b1h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h	; bf7c  ................
	defb 0f4h,0f4h,0f4h,0f4h,042h,042h,042h,042h,042h,042h,042h,042h,04ah,042h,046h,046h	; bf8c  ....BBBBBBBBJBFF
	defb 042h,042h,042h,042h,09fh,09fh,097h,097h,097h,044h,074h,074h,09fh,097h,097h,097h	; bf9c  BBBB.....Dtt....
	defb 097h,074h,074h,074h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h	; bfac  .ttt............
	defb 0f7h,0f7h,0f7h,0f7h,06fh,06fh,06fh,06fh,04fh,04fh,04fh,04fh,06fh,06fh,06fh,06fh	; bfbc  ....ooooOOOOoooo
	defb 04fh,04fh,04fh,04fh,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h,0f5h	; bfcc  OOOO............
	defb 0f5h,0f5h,0f5h,0f5h,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh,05fh	; bfdc  ....____________
	defb 05fh,05fh,05fh,05fh,0f1h,0f1h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h,0f1h,0f1h,0f1h,0b1h	; bfec  ____............
	defb 0b1h,0b1h,0b1h,0b1h	; bffc
