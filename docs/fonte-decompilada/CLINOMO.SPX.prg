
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
IF !WEXIST("clinomo") .OR. UPPER(FX20("CLINOMO")) == "CLINOMO.PJX" .OR. UPPER(FX20("CLINOMO")) == "CLINOMO.SCX" .OR. UPPER(FX20("CLINOMO")) == "CLINOMO.MNX" .OR. UPPER(FX20("CLINOMO")) == "CLINOMO.PRG" .OR. UPPER(FX20("CLINOMO")) == "CLINOMO.FRX" .OR. UPPER(FX20("CLINOMO")) == "CLINOMO.QPR"
  DEFINE k2c CLINOMO k05 21.33 , 63.38 ke0 7.31 , 91.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 0 , 255 , 255 kcc kd0 k27 "Display por Nome de Cliente " kca ke1
  RELEASE k2c CLINOMO kca
ENDIF
IF WVISIBLE("clinomo")
  ACTIVATE k2c kdc CLINOMO
ELSE
  ACTIVATE k2c kdb CLINOMO
ENDIF
@ 0.85 , 21.00 k0d k42 0 , 0 , 0 , , , , SAY "Imposte o Nome do Cliente" k40 "Arial" , 14 k41 "BT"
@ 3.77 , 11.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET m.COD k0e " " k40 "Arial" , 14 k41 "B" ke0 0.957 , 37.556 GETS "@K!" k2a <MARK> ; F:_2770LOFHV
IF !WVISIBLE("clinomo")
  ACTIVATE k2c CLINOMO
ENDIF
READ kcb
RELEASE k2c CLINOMO
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LOFHV   && @416
SELECT 1
SET TO TO "Orc"
IF !EMPTY(m.COD)
  m.XCOD = Faf(m.COD)
  SELECT 1
  SET TO TO "Orc"
  GO k29
  A = m.XCOD
  PRC = Faf(A)
  Y = LEN(PRC)
  ACEITO = " "
  DW = " "
  DO WHILE DW <> "S" 415
    IF EOF()
      DW = "S"
      LOOP
    ENDIF
    DW1 = " "
    X = 0
    DO WHILE DW1 <> "S" 400
      X = X + 1
      IF X + Y > 40
        REPLACE FLAG WITH " "
        DW1 = "S"
        LOOP
      ENDIF
      MPRC = SUBSTR(CLI, X, Y)
      IF MPRC = PRC
        REPLACE FLAG WITH "S"
        DW1 = "S"
        LOOP
      ENDIF
    ENDDO
    SELECT 1
    CMD48
  ENDDO
  CLEAR kd5
  RETURN
ELSE
  GO k29
ENDIF
CLEAR kd5
RETURN
