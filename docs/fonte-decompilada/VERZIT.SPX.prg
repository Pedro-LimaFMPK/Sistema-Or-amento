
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
IF !WEXIST("vrzit") .OR. UPPER(FX20("VRZIT")) == "VRZIT.PJX" .OR. UPPER(FX20("VRZIT")) == "VRZIT.SCX" .OR. UPPER(FX20("VRZIT")) == "VRZIT.MNX" .OR. UPPER(FX20("VRZIT")) == "VRZIT.PRG" .OR. UPPER(FX20("VRZIT")) == "VRZIT.FRX" .OR. UPPER(FX20("VRZIT")) == "VRZIT.QPR"
  DEFINE k2c VRZIT k05 0.00 , 0.00 ke0 13.61 , 89.80 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 0 , 255 kcc kcb k27 "Tipo de Verniz" kca ke1
  RELEASE k2c VRZIT kca
ENDIF
IF WVISIBLE("vrzit")
  ACTIVATE k2c kdc VRZIT
ELSE
  ACTIVATE k2c kdb VRZIT
ENDIF
@ 10.46 , 67.80 k0d k42 192 , 192 , 192 , 0 , 255 , 255 TO 13.38 , 80.40 k41 "16" k44 1 k43 2 , 8
@ 1.92 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Código................:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 3.77 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Descrição ..........:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 7.46 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Preço  m2  $ ......:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 7.46 , 50.00 k0d k42 255 , 255 , 255 , , , , SAY "Valor Verniz $ :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 9.31 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Preço Minimo .....:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 1.92 , 26.80 k0d , k42 , , , 255 , 255 , 255 GET MCOD k0e " " k40 "Times New Roman" , 9 k41 "B" ke0 1.000 , 4.000 GETS "@K XX" k2a <MARK> ; F:_2770LNSUM
@ 3.85 , 26.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY VERNIZ.DESC k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800
@ 7.54 , 26.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY VERNIZ.PCOM2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 15.800 GETS "99,999.999"
@ 9.46 , 26.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY VERNIZ.PCOMIN k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 13.000 GETS "99,999.99"
@ 7.54 , 69.20 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A34 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 11.600 GETS "99,999.99"
@ 11.08 , 69.60 GET SR k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.769 , 7.500 , 0.667 GETS "@*HN \<Saida" k2a <MARK> ; F:_2770LNSV6
IF !WVISIBLE("vrzit")
  ACTIVATE k2c VRZIT
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNSVE
RELEASE k2c VRZIT
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNSUM   && @8bc
IF EMPTY(MCOD)
  ked k21 = 4
  SHOW GETS
ELSE
  SELECT 5
  MCH = MCOD
  SEEK MCH
  IF EOF()
    WAIT k2c kdb 2 " Código Não Existe "
    DO "bverniz.prg"
    MCOD = COD
    ked k21 = 1
    SHOW GETS
  ELSE
    SELECT 1
    REPLACE TIPO1 WITH MCOD
    SELECT 5
    MPM2 = PCOM2
    SELECT 1
    MUNIT = ((((A11A * A11B) / 10000) / A07A) * MPM2)
    SELECT 5
    IF MUNIT > PCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ELSE
      MUNIT = PCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ENDIF
    SELECT 5
    ked k21 = 2
    SHOW GETS
  ENDIF
ENDIF

PROCEDURE _2770LNSV6   && @ae3
CLEAR kd5
RETURN

PROCEDURE _2770LNSVE   && @af3
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "VRZIT" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc VRZIT
  @ 3.85 , 26.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY VERNIZ.DESC k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 , 0.000
  @ 7.54 , 26.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY VERNIZ.PCOM2 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 15.800 , 0.000 GETS "99,999.999"
  @ 9.46 , 26.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY VERNIZ.PCOMIN k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 13.000 , 0.000 GETS "99,999.99"
  @ 7.54 , 69.20 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A34 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 11.600 , 0.000 GETS "99,999.99"
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
