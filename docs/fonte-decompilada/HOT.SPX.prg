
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
IF !WEXIST("hot") .OR. UPPER(FX20("HOT")) == "HOT.PJX" .OR. UPPER(FX20("HOT")) == "HOT.SCX" .OR. UPPER(FX20("HOT")) == "HOT.MNX" .OR. UPPER(FX20("HOT")) == "HOT.PRG" .OR. UPPER(FX20("HOT")) == "HOT.FRX" .OR. UPPER(FX20("HOT")) == "HOT.QPR"
  DEFINE k2c HOT k05 0.00 , 0.00 ke0 21.61 , 91.40 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 255 kcc kcb k27 "Hot  Stamping" kca ke1
  RELEASE k2c HOT kca
ENDIF
IF WVISIBLE("hot")
  ACTIVATE k2c kdc HOT
ELSE
  ACTIVATE k2c kdb HOT
ENDIF
@ 0.85 , 29.40 k0d k42 0 , 0 , 255 , , , , SAY "HOT  STAMPING" k40 "MS Sans Serif" , 14 k41 "BT"
@ 4.61 , 0.80 k0d k42 0 , 0 , 128 , , , , SAY "Formato:" k40 "Times New Roman" , 10 k41 "BT"
@ 4.61 , 20.00 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 6.46 , 20.00 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 8.31 , 20.00 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 10.15 , 20.00 k0d k42 0 , 0 , 128 , , , , SAY "x" k40 "Times New Roman" , 10 k41 "BT"
@ 4.61 , 38.80 k0d k42 0 , 0 , 128 , , , , SAY "M.Prima ( 1-Nacional ou 2-Importada ) :" k40 "Times New Roman" , 10 k41 "BT"
@ 8.23 , 44.60 k0d k42 0 , 0 , 128 , , , , SAY "Mão Obra :" k40 "Times New Roman" , 10 k41 "BT"
@ 9.92 , 44.60 k0d k42 0 , 0 , 128 , , , , SAY "Qt.Vezes  :" k40 "Times New Roman" , 10 k41 "BT"
@ 18.61 , 34.60 k0d k42 255 , 0 , 0 , , , , SAY "Volta à tela Principal" k40 "Times New Roman" , 8 k41 "BT"
@ 11.69 , 45.40 k0d k42 0 , 0 , 128 , , , , SAY "Cliche H :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 15.85 , 31.20 TO 20.31 , 60.20 k41 "16" k43 1 , 8
@ 13.69 , 7.20 k0d k42 0 , 0 , 128 , , , , SAY "Cor :" k40 "Times New Roman" , 10 k41 "BT"
@ 4.69 , 11.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H1A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 4.69 , 23.40 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H1B k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 6.61 , 11.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H2A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 6.61 , 23.40 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H2B k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 8.54 , 11.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H3A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 8.54 , 23.40 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H3B k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 10.38 , 11.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H4A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 10.38 , 23.40 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.H4B k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K"
@ 4.69 , 83.20 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.HT1 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 1.600 GETS "@K 9" k2a <MARK> ; F:_2770LNT18
@ 6.77 , 58.00 k0d k42 128 , 0 , 0 , 0 , 255 , 255 SAY FICHAORC.A46A k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 8.31 , 58.00 k0d k42 128 , 0 , 0 , 0 , 255 , 255 SAY FICHAORC.A47 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 10.00 , 58.20 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.VEZ k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 5.000 GETS "@K 999" k2a <MARK> ; F:_2770LNT23
@ 11.61 , 57.40 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICHAORC.A44 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 13.200 GETS "@K"
@ 13.77 , 14.60 k0d , k42 , , , 255 , 255 , 0 GET FICHAORC.DESCH k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 54.800 GETS "@K"
@ 16.38 , 43.00 GET HT11 k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNT2V
@ 4.31 , 36.80 TO 6.08 , 87.40 k41 "16" k43 1 , 8
IF !WVISIBLE("hot")
  ACTIVATE k2c HOT
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNT49
RELEASE k2c HOT
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNT18   && @fdb
SELECT 1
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
  HTA = A04 / (6000 / (X2 + X3 + X4 + X5))
  IF HT1 = 1
    CH = "*13"
  ELSE
    CH = "*15"
  ENDIF
  SELECT 2
  &&MACRO: F I N D   & C H
  IF !EOF()
    MHOT = HTA * PCOME
  ELSE
    MHOT = 0.00
  ENDIF
  SELECT 1
  REPLACE A46A WITH MHOT
  IF VEZ = 0
    MVZ = 1
  ELSE
    MVZ = VEZ
  ENDIF
  PED = (A08 / P2) * MVZ
  SELECT 2
  CH = "*14"
  &&MACRO: F I N D   & C H
  IF !EOF()
    MPCO = PCOME
  ELSE
    MPCO = 0.00
  ENDIF
  M47 = PED * MPCO
  SELECT 2
  CH = "*19"
  &&MACRO: F I N D   & C H
  IF !EOF()
    MPCO = PCOME
  ELSE
    MPCO = 0.00
  ENDIF
  M47 = M47 + MPCO
  SELECT 1
  REPLACE A47 WITH M47
ELSE
  REPLACE A46A WITH 0 , A47 WITH 0
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
ENDIF
SHOW GETS

PROCEDURE _2770LNT23   && @151a
SELECT 1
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
  HTA = A04 / (6000 / (X2 + X3 + X4 + X5))
  IF A46 = "N"
    CH = "*13"
  ELSE
    CH = "*15"
  ENDIF
  SELECT 2
  &&MACRO: F I N D   & C H
  IF !EOF()
    MHOT = HTA * PCOME
  ELSE
    MHOT = 0.00
  ENDIF
  SELECT 1
  REPLACE A46A WITH MHOT
  IF VEZ = 0
    MVZ = 1
  ELSE
    MVZ = VEZ
  ENDIF
  PED = (A08 / P2) * MVZ
  SELECT 2
  CH = "*14"
  &&MACRO: F I N D   & C H
  IF !EOF()
    MPCO = PCOME
  ELSE
    MPCO = 0.00
  ENDIF
  M47 = PED * MPCO
  SELECT 2
  CH = "*19"
  &&MACRO: F I N D   & C H
  IF !EOF()
    MPCO = PCOME
  ELSE
    MPCO = 0.00
  ENDIF
  M47 = M47 + MPCO
  SELECT 1
  REPLACE A47 WITH M47
ELSE
  REPLACE A46A WITH 0 , A47 WITH 0
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
ENDIF
SHOW GETS

PROCEDURE _2770LNT2V   && @1a4b
SELECT 1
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
  HTA = A04 / (6000 / (X2 + X3 + X4 + X5))
  IF A46 = "N"
    CH = "*13"
  ELSE
    CH = "*15"
  ENDIF
  SELECT 2
  &&MACRO: F I N D   & C H
  IF !EOF()
    MHOT = HTA * PCOME
  ELSE
    MHOT = 0.00
  ENDIF
  SELECT 1
  REPLACE A46A WITH MHOT
  IF VEZ = 0
    MVZ = 1
  ELSE
    MVZ = VEZ
  ENDIF
  PED = (A08 / P2) * MVZ
  SELECT 2
  CH = "*14"
  &&MACRO: F I N D   & C H
  IF !EOF()
    MPCO = PCOME
  ELSE
    MPCO = 0.00
  ENDIF
  M47 = PED * MPCO
  SELECT 2
  CH = "*19"
  &&MACRO: F I N D   & C H
  IF !EOF()
    MPCO = PCOME
  ELSE
    MPCO = 0.00
  ENDIF
  M47 = M47 + MPCO
  SELECT 1
  REPLACE A47 WITH M47
ELSE
  REPLACE A46A WITH 0 , A47 WITH 0
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
ENDIF
CLEAR kd5
RETURN

PROCEDURE _2770LNT49   && @1f80
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "HOT" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc HOT
  @ 6.77 , 58.00 k0d k42 128 , 0 , 0 , 0 , 255 , 255 SAY FICHAORC.A46A k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 8.31 , 58.00 k0d k42 128 , 0 , 0 , 0 , 255 , 255 SAY FICHAORC.A47 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
