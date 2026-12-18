
PROCEDURE MAIN   && @1e
PRIVATE m.CURRAREA , m.TALKSTAT , m.COMPSTAT
IF SET("TALK") = "ON"
  SET k32 k1f
  m.TALKSTAT = "ON"
ELSE
  m.TALKSTAT = "OFF"
ENDIF
m.COMPSTAT = SET("COMPATIBLE")
SET k41 k1f
m.RBORDER = SET("READBORDER")
SET k6a k20
IF !WEXIST("tinta1f") .OR. UPPER(FX20("TINTA1F")) == "TINTA1F.PJX" .OR. UPPER(FX20("TINTA1F")) == "TINTA1F.SCX" .OR. UPPER(FX20("TINTA1F")) == "TINTA1F.MNX" .OR. UPPER(FX20("TINTA1F")) == "TINTA1F.PRG" .OR. UPPER(FX20("TINTA1F")) == "TINTA1F.FRX" .OR. UPPER(FX20("TINTA1F")) == "TINTA1F.QPR"
  DEFINE k2c TINTA1F k05 0.00 , 0.00 ke0 18.00 , 80.80 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 255 kcc kcb k27 "Tintas" kca ke1
  RELEASE k2c TINTA1F kca
ENDIF
IF WVISIBLE("tinta1f")
  ACTIVATE k2c kdc TINTA1F
ELSE
  ACTIVATE k2c kdb TINTA1F
ENDIF
@ 2.15 , 3.40 k0d k42 0 , 0 , 255 , , , , SAY "Codigo" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.15 , 25.00 k0d k42 0 , 0 , 255 , , , , SAY "Descrição" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.15 , 68.20 k0d k42 0 , 0 , 255 , , , , SAY "Perc.%" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.77 , 5.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 6.85 , 5.20 k43 1 , 8
@ 0.00 , 31.60 k0d k42 0 , 0 , 0 , , , , SAY "TINTAS" k40 "MS Sans Serif" , 16 k41 "T"
@ 1.92 , 2.20 k0d k42 255 , 255 , 0 , , , , TO 14.92 , 78.20 k41 "16" k43 2 , 8
@ 16.08 , 51.40 k0d k42 255 , 0 , 0 , , , , SAY "Volta à Tela Principal" k40 "Times New Roman" , 10 k41 "BT"
@ 3.54 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A21 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 3.54 , 11.80 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS1 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 3.54 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A21A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 4.85 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A23 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 4.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 4.85 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A23A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 6.15 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A25 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 6.23 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS3 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 6.15 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A25A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 7.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A27 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 7.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS4 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 7.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A27A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 8.77 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A29 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 8.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS5 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 8.77 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A29A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 10.08 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 10.15 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS6 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 15.54 , 45.20 GET TCL k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNZQ0
@ 10.08 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 11.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 11.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS7 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 11.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31C k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 12.92 , 4.60 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31D k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 13.00 , 12.20 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS8 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 13.00 , 69.00 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31E k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
IF !WVISIBLE("tinta1f")
  ACTIVATE k2c TINTA1F
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNZQF
RELEASE k2c TINTA1F
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNZQ0   && @1229
CLEAR kd5
RETURN

PROCEDURE _2770LNZQF   && @1239
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "TINTA1F" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc TINTA1F
  @ 3.54 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A21 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 3.54 , 11.80 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS1 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 3.54 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A21A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 4.85 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A23 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 4.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 4.85 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A23A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 6.15 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A25 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 6.23 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS3 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 6.15 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A25A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 7.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A27 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 7.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS4 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 7.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A27A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 8.77 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A29 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 8.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS5 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 8.77 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A29A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 10.08 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 10.15 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS6 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 10.08 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 11.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 11.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS7 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 11.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31C k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 12.92 , 4.60 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31D k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 13.00 , 12.20 k0d k42 , , , 255 , 255 , 255 SAY FICTEC.TDS8 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 13.00 , 69.00 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.A31E k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
