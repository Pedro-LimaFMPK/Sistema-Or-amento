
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
IF !WEXIST("incli") .OR. UPPER(FX20("INCLI")) == "INCLI.PJX" .OR. UPPER(FX20("INCLI")) == "INCLI.SCX" .OR. UPPER(FX20("INCLI")) == "INCLI.MNX" .OR. UPPER(FX20("INCLI")) == "INCLI.PRG" .OR. UPPER(FX20("INCLI")) == "INCLI.FRX" .OR. UPPER(FX20("INCLI")) == "INCLI.QPR"
  DEFINE k2c INCLI k05 0.00 , 0.00 ke0 13.15 , 51.40 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kd0 k27 "inclusão de Clientes" kca ke1
  RELEASE k2c INCLI kca
ENDIF
IF WVISIBLE("incli")
  ACTIVATE k2c kdc INCLI
ELSE
  ACTIVATE k2c kdb INCLI
ENDIF
@ 2.77 , 12.80 k0d k42 0 , 0 , 128 , , , , SAY "C.G.G.  do  Cliente" k40 "Times New Roman" , 9 k41 "BT"
@ 8.31 , 12.80 k0d k42 0 , 0 , 128 , , , , SAY "Codigo do Cliente" k40 "Times New Roman" , 9 k41 "BT"
@ 4.15 , 11.40 k0d , k42 , , , 255 , 255 , 255 GET m.CGC k0e " " k40 "Times New Roman" , 9 k41 "B" ke0 1.000 , 25.400 GETS "@K x99.999.999/9999-99" k2a <MARK> ; F:_2770LNUCC
@ 9.92 , 16.80 k0d , k42 , , , 255 , 255 , 255 GET m.COD k0e " " k40 "Times New Roman" , 9 k41 "B" ke0 1.000 , 8.800 GETS "@K xxxxx" k2a <MARK> ; F:_2770LNUCV
IF !WVISIBLE("incli")
  ACTIVATE k2c INCLI
ENDIF
READ
RELEASE k2c INCLI
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNUCC   && @4fb
PUBLIC m.CGC , m.COD
SELECT 4
m.COD = SPACE(5)
IF !EMPTY(m.CGC)
  SET TO TO "Cgc"
  SEEK m.CGC
  IF !EOF()
    WAIT k2c kdb 3 F20(13) + "Ficha Já Existe"
    ked k21 = 1
    SHOW GETS
  ELSE
    SET TO TO "cod"
    GO k36
    m.COD = RIGHT(STR((VAL(C_COD) + 100001), 6), 5)
  ENDIF
ELSE
  SET TO TO "cod"
  GO k36
  m.COD = RIGHT(STR((VAL(C_COD) + 100001), 6), 5)
ENDIF
SET TO TO "cod"

PROCEDURE _2770LNUCV   && @63f
SELECT 4
IF !EMPTY(m.COD)
  SET TO TO "Cod"
  SEEK m.COD
  IF !EOF()
    WAIT k2c kdb 3 F20(13) + "Ficha Já Existe"
    ked k21 = 2
    SHOW GETS
  ELSE
    CMD06 k08
    CMD5e GETS
    m.C_COD = m.COD
    m.C_CGC = m.CGC
    CMD5f GETS
  ENDIF
ENDIF
