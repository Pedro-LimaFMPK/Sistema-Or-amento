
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
IF !WEXIST("tplast") .OR. UPPER(FX20("TPLAST")) == "TPLAST.PJX" .OR. UPPER(FX20("TPLAST")) == "TPLAST.SCX" .OR. UPPER(FX20("TPLAST")) == "TPLAST.MNX" .OR. UPPER(FX20("TPLAST")) == "TPLAST.PRG" .OR. UPPER(FX20("TPLAST")) == "TPLAST.FRX" .OR. UPPER(FX20("TPLAST")) == "TPLAST.QPR"
  DEFINE k2c TPLAST k05 0.00 , 0.00 ke0 13.61 , 89.80 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kcb k27 "Tipo de Plástico" kca ke1
  RELEASE k2c TPLAST kca
ENDIF
IF WVISIBLE("tplast")
  ACTIVATE k2c kdc TPLAST
ELSE
  ACTIVATE k2c kdb TPLAST
ENDIF
@ 10.00 , 38.60 k0d k42 192 , 192 , 192 , 0 , 255 , 255 TO 12.92 , 51.20 k41 "16" k44 1 k43 2 , 8
@ 1.92 , 4.40 k0d k42 0 , 0 , 0 , , , , SAY "Código................:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 4.23 , 4.40 k0d k42 0 , 0 , 0 , , , , SAY "Descrição ..........:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.54 , 4.40 k0d k42 0 , 0 , 0 , , , , SAY "Preço $ ..............:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.54 , 50.00 k0d k42 0 , 0 , 0 , , , , SAY "Valor Plástico $ :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 1.92 , 26.80 k0d , k42 , , , 255 , 255 , 255 GET MCOD k0e " " k40 "Times New Roman" , 9 k41 "B" ke0 1.000 , 4.000 GETS "@K XX" k2a <MARK> ; F:_2770LNVWF
@ 4.31 , 26.80 k0d k42 0 , 0 , 0 , 0 , 255 , 255 SAY PLASTICO.DESC k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 6.61 , 26.80 k0d k42 0 , 0 , 0 , 0 , 255 , 255 SAY PLASTICO.PCOM2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 15.800 GETS "99,999.999"
@ 6.61 , 70.40 k0d k42 0 , 0 , 0 , 0 , 255 , 255 SAY FICHAORC.A33 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 11.600 GETS "99,999.99"
@ 10.61 , 40.40 GET SR k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.769 , 7.500 , 0.667 GETS "@*HN \<Saida" k2a <MARK> ; F:_2770LNVWW
IF !WVISIBLE("tplast")
  ACTIVATE k2c TPLAST
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNVX2
RELEASE k2c TPLAST
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNVWF   && @7de
IF EMPTY(MCOD)
  ked k21 = 4
  SHOW GETS
ELSE
  SELECT 6
  MCH = MCOD
  SEEK MCH
  IF EOF()
    WAIT k2c kdb 2 " Código Não Existe "
    DO "bplas.prg"
    MCOD = COD
    ked k21 = 1
    SHOW GETS
  ELSE
    SELECT 1
    REPLACE TIPO WITH MCOD
    SELECT 6
    MPCO = PCOM2
    SELECT 1
    XA1 = (FC1 * FC2) / 10000
    XA2 = XA1 * A08
    XA3 = XA2 * MPCO
    REPLACE A33 WITH XA3 , A34 WITH 0.00 , APV WITH "P"
    SELECT 6
    ked k21 = 2
    SHOW GETS
  ENDIF
ENDIF

PROCEDURE _2770LNVWW   && @9eb
CLEAR kd5
RETURN

PROCEDURE _2770LNVX2   && @9fb
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "TPLAST" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc TPLAST
  @ 4.31 , 26.80 k0d k42 0 , 0 , 0 , 0 , 255 , 255 SAY PLASTICO.DESC k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 6.61 , 26.80 k0d k42 0 , 0 , 0 , 0 , 255 , 255 SAY PLASTICO.PCOM2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 15.800 , 0.000 GETS "99,999.999"
  @ 6.61 , 70.40 k0d k42 0 , 0 , 0 , 0 , 255 , 255 SAY FICHAORC.A33 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 11.600 , 0.000 GETS "99,999.99"
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
