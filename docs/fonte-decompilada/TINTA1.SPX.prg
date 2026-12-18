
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
IF !WEXIST("tinta1") .OR. UPPER(FX20("TINTA1")) == "TINTA1.PJX" .OR. UPPER(FX20("TINTA1")) == "TINTA1.SCX" .OR. UPPER(FX20("TINTA1")) == "TINTA1.MNX" .OR. UPPER(FX20("TINTA1")) == "TINTA1.PRG" .OR. UPPER(FX20("TINTA1")) == "TINTA1.FRX" .OR. UPPER(FX20("TINTA1")) == "TINTA1.QPR"
  DEFINE k2c TINTA1 k05 0.00 , 0.00 ke0 17.92 , 100.40 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 255 kcc kcb k27 "Orçamento das Tintas" kca ke1
  RELEASE k2c TINTA1 kca
ENDIF
IF WVISIBLE("tinta1")
  ACTIVATE k2c kdc TINTA1
ELSE
  ACTIVATE k2c kdb TINTA1
ENDIF
@ 2.15 , 3.40 k0d k42 0 , 0 , 255 , , , , SAY "Codigo" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.15 , 25.00 k0d k42 0 , 0 , 255 , , , , SAY "Descrição" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.15 , 68.20 k0d k42 0 , 0 , 255 , , , , SAY "Perc.%" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.15 , 84.20 k0d k42 0 , 0 , 255 , , , , SAY "Valor $" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.77 , 5.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 6.85 , 5.20 k43 1 , 8
@ 0.00 , 41.20 k0d k42 0 , 0 , 0 , , , , SAY "TINTAS" k40 "MS Sans Serif" , 18 k41 "T"
@ 1.92 , 2.20 k0d k42 255 , 255 , 0 , , , , TO 14.92 , 98.60 k41 "16" k43 2 , 8
@ 15.85 , 68.60 k0d k42 255 , 0 , 0 , , , , SAY "Volta à Tela Principal" k40 "Times New Roman" , 10 k41 "BT"
@ 3.54 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A21 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 3.54 , 11.80 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS1 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 3.54 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A21A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 3.54 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A22 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 4.85 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A23 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 4.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 4.85 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A23A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 4.85 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A24 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 6.15 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A25 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 6.23 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS3 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 6.15 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A25A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 6.15 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A26 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 7.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A27 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 7.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS4 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 7.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A27A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 7.46 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A28 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 8.77 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A29 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 8.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS5 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 8.77 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A29A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 8.77 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A30 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 10.08 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 10.15 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS6 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 15.31 , 62.40 GET TCL k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNSOT
@ 10.08 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 10.08 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A32 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 11.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 11.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS7 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 11.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31C k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 11.46 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A32A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 12.92 , 4.60 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31D k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800
@ 13.00 , 12.20 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS8 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 13.00 , 69.00 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31E k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400
@ 12.92 , 79.00 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A32B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
IF !WVISIBLE("tinta1")
  ACTIVATE k2c TINTA1
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNSPD
RELEASE k2c TINTA1
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNSOT   && @173c
CLEAR kd5
RETURN

PROCEDURE _2770LNSPD   && @174c
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "TINTA1" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc TINTA1
  @ 3.54 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A21 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 3.54 , 11.80 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS1 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 3.54 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A21A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 3.54 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A22 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 4.85 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A23 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 4.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 4.85 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A23A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 4.85 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A24 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 6.15 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A25 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 6.23 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS3 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 6.15 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A25A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 6.15 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A26 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 7.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A27 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 7.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS4 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 7.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A27A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 7.46 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A28 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 8.77 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A29 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 8.92 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS5 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 8.77 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A29A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 8.77 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A30 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 10.08 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 10.15 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS6 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 10.08 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 10.08 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A32 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 11.46 , 4.40 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 11.54 , 12.00 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS7 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 11.46 , 68.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31C k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 11.46 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A32A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 12.92 , 4.60 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31D k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 , 0.000
  @ 13.00 , 12.20 k0d k42 , , , 255 , 255 , 255 SAY FICHAORC.TDS8 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 13.00 , 69.00 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A31E k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 , 0.000
  @ 12.92 , 79.00 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A32B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
