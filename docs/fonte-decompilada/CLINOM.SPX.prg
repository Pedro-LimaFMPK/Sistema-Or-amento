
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
IF !WEXIST("dspcl") .OR. UPPER(FX20("DSPCL")) == "DSPCL.PJX" .OR. UPPER(FX20("DSPCL")) == "DSPCL.SCX" .OR. UPPER(FX20("DSPCL")) == "DSPCL.MNX" .OR. UPPER(FX20("DSPCL")) == "DSPCL.PRG" .OR. UPPER(FX20("DSPCL")) == "DSPCL.FRX" .OR. UPPER(FX20("DSPCL")) == "DSPCL.QPR"
  DEFINE k2c DSPCL k05 21.33 , 63.38 ke0 7.31 , 91.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 0 , 0 kcc kd0 k27 "Display por Nome de Cliente" kca ke1
  RELEASE k2c DSPCL kca
ENDIF
IF WVISIBLE("dspcl")
  ACTIVATE k2c kdc DSPCL
ELSE
  ACTIVATE k2c kdb DSPCL
ENDIF
@ 0.85 , 21.00 k0d k42 255 , 255 , 0 , , , , SAY "Imposte o Nome do Cliente" k40 "Arial" , 14 k41 "BT"
@ 3.77 , 11.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 0 GET m.COD k0e " " k40 "Arial" , 14 k41 "B" ke0 0.957 , 37.556 GETS "@K!" k2a <MARK> ; F:_2770LNUHC
IF !WVISIBLE("dspcl")
  ACTIVATE k2c DSPCL
ENDIF
READ
RELEASE k2c DSPCL
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNUHC   && @3f6
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Nome"
IF !EMPTY(m.COD)
  m.XCOD = Faf(m.COD)
  SELECT 4
  SET TO TO "NOME"
  GO k29
  A = m.XCOD
  PRC = Faf(A)
  Y = LEN(PRC)
  ACEITO = " "
  DW = " "
  DO WHILE DW <> "S" 462
    IF EOF()
      DW = "S"
      LOOP
    ENDIF
    DW1 = " "
    X = 0
    DO WHILE DW1 <> "S" 447
      X = X + 1
      IF X + Y > 40
        REPLACE FLAG WITH " "
        DW1 = "S"
        LOOP
      ENDIF
      MPRC = SUBSTR(C_NOME, X, Y)
      IF MPRC = PRC
        REPLACE FLAG WITH "S"
        DW1 = "S"
        LOOP
      ENDIF
    ENDDO
    SELECT 4
    CMD48
  ENDDO
  CLEAR kd5
  RETURN
ELSE
  GO k29
ENDIF
CLEAR kd5
RETURN
