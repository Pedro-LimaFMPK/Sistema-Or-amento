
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
IF !WEXIST("tintaf") .OR. UPPER(FX20("TINTAF")) == "TINTAF.PJX" .OR. UPPER(FX20("TINTAF")) == "TINTAF.SCX" .OR. UPPER(FX20("TINTAF")) == "TINTAF.MNX" .OR. UPPER(FX20("TINTAF")) == "TINTAF.PRG" .OR. UPPER(FX20("TINTAF")) == "TINTAF.FRX" .OR. UPPER(FX20("TINTAF")) == "TINTAF.QPR"
  DEFINE k2c TINTAF k05 0.00 , 0.00 ke0 18.00 , 80.20 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Tintas" kca ke1
  RELEASE k2c TINTAF kca
ENDIF
IF WVISIBLE("tintaf")
  ACTIVATE k2c kdc TINTAF
ELSE
  ACTIVATE k2c kdb TINTAF
ENDIF
@ 2.15 , 3.40 k0d k42 0 , 0 , 255 , , , , SAY "Codigo" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.15 , 25.00 k0d k42 0 , 0 , 255 , , , , SAY "Descrição" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.15 , 68.20 k0d k42 0 , 0 , 255 , , , , SAY "Perc.%" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.77 , 5.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 6.85 , 5.20 k43 1 , 8
@ 0.08 , 33.40 k0d k42 0 , 0 , 0 , , , , SAY "TINTAS" k40 "MS Sans Serif" , 16 k41 "T"
@ 1.92 , 2.20 k0d k42 255 , 255 , 0 , , , , TO 14.92 , 78.40 k41 "16" k43 2 , 8
@ 16.00 , 49.80 k0d k42 255 , 0 , 0 , , , , SAY "Volta à Tela Principal" k40 "Times New Roman" , 10 k41 "BT"
@ 3.54 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A21 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZBZ
@ 3.54 , 11.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS1 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 3.54 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A21A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZCE
@ 4.85 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A23 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZCL
@ 4.92 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS2 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 4.85 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A23A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZD1
@ 6.15 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A25 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZD8
@ 6.23 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS3 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 6.15 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A25A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZF1
@ 7.46 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A27 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZF9
@ 7.54 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS4 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 7.46 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A27A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZFN
@ 8.77 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A29 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZFT
@ 8.92 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS5 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 8.77 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A29A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZGZ
@ 10.08 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A31 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZHC
@ 10.15 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS6 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 10.08 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A31A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZI4
@ 11.46 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A31B k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZIB
@ 11.54 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS7 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 11.46 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A31C k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZIQ
@ 12.92 , 4.60 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A31D k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNZIY
@ 13.00 , 12.20 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.TDS8 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 13.00 , 69.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A31E k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNZJD
@ 15.46 , 43.60 GET TCL k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNZJK
IF !WVISIBLE("tintaf")
  ACTIVATE k2c TINTAF
ENDIF
READ kcb
RELEASE k2c TINTAF
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNZBZ   && @1461
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A21)
  REPLACE A22 WITH 0.00 , TDS1 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A21
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 1
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 1
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS1)
      REPLACE TDS1 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZCE   && @1677
SELECT 7
REPLACE A22 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZCL   && @16a9
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A23)
  REPLACE A24 WITH 0.00 , TDS2 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A23
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 4
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 4
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS2)
      REPLACE TDS2 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZD1   && @18bf
SELECT 7
REPLACE A24 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZD8   && @18f1
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A25)
  REPLACE A26 WITH 0.00 , TDS3 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A25
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 7
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 7
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS3)
      REPLACE TDS3 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZF1   && @1b07
SELECT 7
REPLACE A26 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZF9   && @1b39
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A27)
  REPLACE A28 WITH 0.00 , TDS4 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A27
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 10
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 10
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS4)
      REPLACE TDS4 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZFN   && @1d4f
SELECT 7
REPLACE A28 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZFT   && @1d81
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A29)
  REPLACE A30 WITH 0.00 , TDS5 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A29
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 13
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 13
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS5)
      REPLACE TDS5 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZGZ   && @1f97
SELECT 7
REPLACE A30 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZHC   && @1fc9
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A31)
  REPLACE A32 WITH 0.00 , TDS6 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A31
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 16
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 16
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS6)
      REPLACE TDS6 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZI4   && @21df
SELECT 7
REPLACE A32 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZIB   && @2211
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A31B)
  REPLACE A32A WITH 0.00 , TDS7 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A31
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 19
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 19
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS7)
      REPLACE TDS7 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZIQ   && @2431
SELECT 7
REPLACE A32A WITH 0.00
SHOW GETS

PROCEDURE _2770LNZIY   && @2463
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 7
SET TO TO "Cod"
IF EMPTY(A31D)
  REPLACE A32B WITH 0.00 , TDS8 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A31
  IF SUBSTR(CH, 1, 1) <> "T"
    WAIT k2c kdb 2 " !!! Código não é da Tinta !!! "
    SHOW GETS
    ked k21 = 22
  ENDIF
  SELECT 2
  SET TO TO "Cod"
  CH = CH
  SEEK CH
  IF EOF()
    WAIT k2c kdb 2 " !!! Não  Existe !!! "
    SHOW GETS
    ked k21 = 22
  ELSE
    MPCO = PCOME
    MDS = DESC
    SELECT 7
    IF EMPTY(TDS8)
      REPLACE TDS8 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNZJD   && @2683
SELECT 7
REPLACE A32B WITH 0.00
SHOW GETS

PROCEDURE _2770LNZJK   && @26b5
CLEAR kd5
RETURN
