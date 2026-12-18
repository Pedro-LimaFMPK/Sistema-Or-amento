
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
IF !WEXIST("hotf") .OR. UPPER(FX20("HOTF")) == "HOTF.PJX" .OR. UPPER(FX20("HOTF")) == "HOTF.SCX" .OR. UPPER(FX20("HOTF")) == "HOTF.MNX" .OR. UPPER(FX20("HOTF")) == "HOTF.PRG" .OR. UPPER(FX20("HOTF")) == "HOTF.FRX" .OR. UPPER(FX20("HOTF")) == "HOTF.QPR"
  DEFINE k2c HOTF k05 0.00 , 0.00 ke0 20.61 , 102.40 k40 "MS Sans Serif" , 8 k0d k42 , , , 0 , 255 , 255 kcc kcb k27 "Hot  Stamping" kca ke1
  RELEASE k2c HOTF kca
ENDIF
IF WVISIBLE("hotf")
  ACTIVATE k2c kdc HOTF
ELSE
  ACTIVATE k2c kdb HOTF
ENDIF
@ 14.69 , 36.60 k0d k42 , , , 255 , 255 , 255 TO 19.15 , 65.60 k41 "16" k44 1 k43 1 , 8
@ 0.85 , 35.00 k0d k42 0 , 0 , 255 , , , , SAY "HOT  STAMPING" k40 "MS Sans Serif" , 14 k41 "BT"
@ 5.23 , 2.40 k0d k42 0 , 0 , 128 , , , , SAY "Formato:" k40 "Times New Roman" , 10 k41 "BT"
@ 5.23 , 21.60 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 7.08 , 21.60 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 8.92 , 21.60 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 10.77 , 21.60 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 5.77 , 38.80 k0d k42 0 , 0 , 128 , , , , SAY "M.Prima ( 1-Nacional ou 2-Importada ) :" k40 "Times New Roman" , 10 k41 "BT"
@ 7.92 , 37.60 k0d k42 0 , 0 , 128 , , , , SAY "Qt.Vezes  :" k40 "Times New Roman" , 10 k41 "BT"
@ 17.46 , 40.00 k0d k42 255 , 0 , 0 , , , , SAY "Volta à tela Principal" k40 "Times New Roman" , 8 k41 "BT"
@ 10.23 , 37.60 k0d k42 0 , 0 , 128 , , , , SAY "Cor :" k40 "Times New Roman" , 10 k41 "BT"
@ 5.31 , 13.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H1A k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 5.31 , 25.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H1B k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 7.23 , 13.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H2A k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 7.23 , 25.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H2B k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 9.15 , 13.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H3A k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 9.15 , 25.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H3B k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 11.00 , 13.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H4A k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 11.00 , 25.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.H4B k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 5.000 GETS "@K"
@ 5.85 , 83.20 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.HT1 k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LO2EJ
@ 8.08 , 50.60 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.VEZ k0e 0 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 4.167 GETS "@K 999" k2a <MARK> ; F:_2770LO2JP
@ 10.31 , 44.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.DESCH k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 45.667 GETS "@K"
@ 15.23 , 48.60 GET HT11 k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LO2L4
@ 5.46 , 36.80 TO 7.23 , 87.40 k41 "16" k43 1 , 8
IF !WVISIBLE("hotf")
  ACTIVATE k2c HOTF
ENDIF
READ kcb
RELEASE k2c HOTF
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LO2EJ   && @dfa
SELECT 7
IF HT1 = 1
  REPLACE A46 WITH "NACIONAL"
ELSE
  REPLACE A46 WITH "IMPORTADO"
ENDIF
IF !EMPTY(H1A)
  X2 = H1A * H1B
  IF !EMPTY(H2A)
    X3 = H2A * H2B
  ELSE
    REPLACE H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
    X3 = 0
  ENDIF
  IF !EMPTY(H3A)
    X4 = H3A * H3B
  ELSE
    REPLACE H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
    X4 = 0
  ENDIF
  IF !EMPTY(H4A)
    X5 = H4A * H4B
  ELSE
    REPLACE H4A WITH 0 , H4B WITH 0
    X5 = 0
  ENDIF
  HTA = 0.00
  MHOT = 0.00
  SELECT 7
  REPLACE A46A WITH MHOT
  MVZ = 1
  PED = 0.00
  MPCO = 0.00
  M47 = 0.00
  REPLACE A47 WITH M47
ELSE
  REPLACE A46A WITH 0 , A47 WITH 0
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
ENDIF
SHOW GETS

PROCEDURE _2770LO2JP   && @118e
SELECT 7
IF HT1 = 1
  A46 = "N"
ELSE
  A46 = "I"
ENDIF
IF !EMPTY(H1A)
  X2 = H1A * H1B
  IF !EMPTY(H2A)
    X3 = H2A * H2B
  ELSE
    REPLACE H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
    X3 = 0
  ENDIF
  IF !EMPTY(H3A)
    X4 = H3A * H3B
  ELSE
    REPLACE H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
    X4 = 0
  ENDIF
  IF !EMPTY(H4A)
    X5 = H4A * H4B
  ELSE
    REPLACE H4A WITH 0 , H4B WITH 0
    X5 = 0
  ENDIF
  HTA = 0.00
  MHOT = 0.00
  SELECT 7
  REPLACE A46A WITH MHOT
  MVZ = 1
  PED = 0.00
  MPCO = 0.00
  M47 = 0.00
  MPCO = 0.00
  REPLACE A47 WITH M47
ELSE
  REPLACE A46A WITH 0 , A47 WITH 0
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
ENDIF
SHOW GETS

PROCEDURE _2770LO2L4   && @1528
SELECT 7
IF HT1 = 1
  A46 = "N"
ELSE
  A46 = "I"
ENDIF
IF !EMPTY(H1A)
  X2 = H1A * H1B
  IF !EMPTY(H2A)
    X3 = H2A * H2B
  ELSE
    REPLACE H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
    X3 = 0
  ENDIF
  IF !EMPTY(H3A)
    X4 = H3A * H3B
  ELSE
    REPLACE H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
    X4 = 0
  ENDIF
  IF !EMPTY(H4A)
    X5 = H4A * H4B
  ELSE
    REPLACE H4A WITH 0 , H4B WITH 0
    X5 = 0
  ENDIF
  HTA = 0.00
  IF A46 = "N"
    CH = "*13"
  ELSE
    CH = "*15"
  ENDIF
  MHOT = 0.00
  SELECT 7
  REPLACE A46A WITH MHOT
  MVZ = 1
  MPCO = 0.00
  M47 = 0.00
  MPCO = 0.00
  REPLACE A47 WITH M47
ELSE
  REPLACE A46A WITH 0 , A47 WITH 0
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
ENDIF
CLEAR kd5
RETURN
