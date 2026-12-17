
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
IF !WEXIST("tinta") .OR. UPPER(FX20("TINTA")) == "TINTA.PJX" .OR. UPPER(FX20("TINTA")) == "TINTA.SCX" .OR. UPPER(FX20("TINTA")) == "TINTA.MNX" .OR. UPPER(FX20("TINTA")) == "TINTA.PRG" .OR. UPPER(FX20("TINTA")) == "TINTA.FRX" .OR. UPPER(FX20("TINTA")) == "TINTA.QPR"
  DEFINE k2c TINTA k05 0.00 , 0.00 ke0 17.92 , 100.40 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Orçamento das Tintas" kca ke1
  RELEASE k2c TINTA kca
ENDIF
IF WVISIBLE("tinta")
  ACTIVATE k2c kdc TINTA
ELSE
  ACTIVATE k2c kdb TINTA
ENDIF
@ 2.38 , 3.40 k0d k42 0 , 0 , 255 , , , , SAY "Codigo" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.38 , 25.00 k0d k42 0 , 0 , 255 , , , , SAY "Descrição" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.38 , 68.20 k0d k42 0 , 0 , 255 , , , , SAY "Perc.%" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.38 , 84.20 k0d k42 0 , 0 , 255 , , , , SAY "Valor $" k40 "MS Sans Serif" , 8 k41 "BT"
@ 7.00 , 5.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 7.08 , 5.20 k43 1 , 8
@ 0.00 , 40.80 k0d k42 0 , 0 , 0 , , , , SAY "TINTAS" k40 "MS Sans Serif" , 18 k41 "BT"
@ 2.15 , 2.20 k0d k42 255 , 255 , 0 , , , , TO 15.15 , 98.60 k41 "16" k43 2 , 8
@ 16.08 , 68.60 k0d k42 255 , 0 , 0 , , , , SAY "Volta à Tela Principal" k40 "Times New Roman" , 10 k41 "BT"
@ 3.77 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A21 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNRWT
@ 3.77 , 11.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS1 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 3.77 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A21A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNRX8
@ 3.77 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A22 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 5.08 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A23 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNRXG
@ 5.15 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS2 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 5.08 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A23A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNRXW
@ 5.08 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A24 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 6.38 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A25 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNRY4
@ 6.46 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS3 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 6.38 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A25A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNRYJ
@ 6.38 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A26 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 7.69 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A27 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNRYR
@ 7.77 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS4 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 7.69 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A27A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNRZ5
@ 7.69 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A28 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 9.00 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A29 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNRZE
@ 9.15 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS5 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 9.00 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A29A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNRZT
@ 9.00 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A30 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 10.31 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A31 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNS01
@ 10.38 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS6 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 10.31 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A31A k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNS0F
@ 10.31 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A32 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 11.69 , 4.40 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A31B k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNS0O
@ 11.77 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS7 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 11.69 , 68.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A31C k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNS15
@ 11.69 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A32A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 13.15 , 4.60 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A31D k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 5.800 GETS "@K" k2a <MARK> ; F:_2770LNS1D
@ 13.23 , 12.20 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.TDS8 k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 54.800 GETS "@K"
@ 13.23 , 69.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICHAORC.A31E k0e 0 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 6.400 GETS "@K" k2a <MARK> ; F:_2770LNS1R
@ 13.15 , 79.00 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A32B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 GETS "99,999,999.99"
@ 15.54 , 62.40 GET TCL k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNS20
IF !WVISIBLE("tinta")
  ACTIVATE k2c TINTA
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNS27
RELEASE k2c TINTA
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNRWT   && @1986
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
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
    SELECT 1
    IF EMPTY(TDS1)
      REPLACE TDS1 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNRX8   && @1ba6
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A21A / 100
MR = R * M1
REPLACE A22 WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNRXG   && @1c74
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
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
    SELECT 1
    IF EMPTY(TDS2)
      REPLACE TDS2 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNRXW   && @1e94
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A23A / 100
MR = R * M1
REPLACE A24 WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNRY4   && @1f62
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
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
    SELECT 1
    IF EMPTY(TDS3)
      REPLACE TDS3 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNRYJ   && @2182
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A25A / 100
MR = R * M1
REPLACE A26 WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNRYR   && @2250
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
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
    SELECT 1
    IF EMPTY(TDS4)
      REPLACE TDS4 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNRZ5   && @2470
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A27A / 100
MR = R * M1
REPLACE A28 WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNRZE   && @253e
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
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
    SELECT 1
    IF EMPTY(TDS5)
      REPLACE TDS5 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNRZT   && @275e
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A29A / 100
MR = R * M1
REPLACE A30 WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNS01   && @282c
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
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
    SELECT 1
    IF EMPTY(TDS6)
      REPLACE TDS6 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNS0F   && @2a4c
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A31A / 100
MR = R * M1
REPLACE A32 WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNS0O   && @2b1a
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
IF EMPTY(A31B)
  REPLACE A32A WITH 0.00 , TDS7 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A31B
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
    SELECT 1
    IF EMPTY(TDS7)
      REPLACE TDS7 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNS15   && @2d3a
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A31C / 100
MR = R * M1
REPLACE A32A WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNS1D   && @2e08
PUBLIC MPCO , MDS
MPCO = 0.00
MDS = " "
SELECT 1
SET TO TO "Orc"
IF EMPTY(A31D)
  REPLACE A32B WITH 0.00 , TDS8 WITH " "
  SHOW GETS
  ked k21 = 25
ELSE
  CH = A31D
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
    SELECT 1
    IF EMPTY(TDS8)
      REPLACE TDS8 WITH MDS
    ENDIF
  ENDIF
  SHOW GETS
ENDIF

PROCEDURE _2770LNS1R   && @3028
SELECT 1
R = ((A11A * A11B) / 10000) * A09
R = R / 450
M1 = A31E / 100
MR = R * M1
REPLACE A32B WITH MR * MPCO
SHOW GETS

PROCEDURE _2770LNS20   && @30f6
CLEAR kd5
RETURN

PROCEDURE _2770LNS27   && @3106
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "TINTA" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc TINTA
  @ 3.77 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A22 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 5.08 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A24 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 6.38 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A26 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 7.69 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A28 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 9.00 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A30 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 10.31 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A32 k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 11.69 , 78.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A32A k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
  @ 13.15 , 79.00 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A32B k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 17.200 , 0.000 GETS "99,999,999.99"
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
