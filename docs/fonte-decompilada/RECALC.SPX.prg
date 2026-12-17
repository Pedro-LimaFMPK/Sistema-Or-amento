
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
IF !WEXIST("recalc") .OR. UPPER(FX20("RECALC")) == "RECALC.PJX" .OR. UPPER(FX20("RECALC")) == "RECALC.SCX" .OR. UPPER(FX20("RECALC")) == "RECALC.MNX" .OR. UPPER(FX20("RECALC")) == "RECALC.PRG" .OR. UPPER(FX20("RECALC")) == "RECALC.FRX" .OR. UPPER(FX20("RECALC")) == "RECALC.QPR"
  DEFINE k2c RECALC k05 0.00 , 0.00 ke0 12.00 , 63.80 k40 "MS Sans Serif" , 8 kcc kd0 k27 "Recálculo de Orçamento" kca ke1
  RELEASE k2c RECALC kca
ENDIF
IF WVISIBLE("recalc")
  ACTIVATE k2c kdc RECALC
ELSE
  ACTIVATE k2c kdb RECALC
ENDIF
@ 6.00 , 15.00 k0d k42 255 , 0 , 0 , , , , SAY "Quantidade  :" k40 "Times New Roman" , 12 k41 "BT"
@ 0.92 , 7.40 k0d k42 255 , 0 , 0 , , , , SAY "Orçamento Anterior  :" k40 "Times New Roman" , 12 k41 "BT"
@ 0.92 , 39.00 k0d k42 , , , 255 , 255 , 0 SAY XA02 k40 "Times New Roman" , 12 k41 "B" ke0 0.950 , 8.000
@ 6.00 , 36.60 k0d , k42 0 , 0 , 0 , 192 , 192 , 192 GET XA04 k0e 0 k40 "Times New Roman" , 12 k41 "B" ke0 0.950 , 11.143 GETS "@K 9999999"
@ 9.15 , 23.20 GET RL k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.769 , 9.833 , 3.333 GETS "@*HN \<OK;\<Cancela" k2a <MARK> ; F:_2770LNTH9
@ 3.08 , 7.60 k0d k42 255 , 0 , 0 , , , , SAY "Orçamento Atual       :" k40 "Times New Roman" , 12 k41 "BT"
@ 3.15 , 39.00 k0d k42 , , , 255 , 255 , 0 SAY XCOD k40 "Times New Roman" , 12 k41 "B" ke0 0.950 , 8.000
IF !WVISIBLE("recalc")
  ACTIVATE k2c RECALC
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNTOM
RELEASE k2c RECALC
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNTH9   && @63e
SELECT 40
SET k17 k20
USE
USE "fichabkp" GET "fichabkp"
SET TO TO "Orc"
CMD14 k03
CMD33
CMD3b
CMD06 k15 "fichaorc.dbf" k13 A02 = XA02
GO 1
m.A04 = XA04
m.A02 = XCOD
m.A13 = 0.00
REPLACE A04 WITH XA04 , A02 WITH XCOD
USE
SET k17 k1f
SELECT 47
SET k17 k20
USE
USE "tabkp" GET "tabkp"
SET TO TO "Nrorc"
CMD14 k03
CMD33
CMD3b
CMD06 k15 "taborc.dbf" k13 NRORC = XA02
GO 1
REPLACE NRORC WITH XCOD
USE
SET k17 k1f
SELECT 1
SET TO TO "Orc"
IF RL = 2
  CLEAR kd5
  RETURN
ENDIF
IF RL = 1
  SELECT 1
  m.A04 = XA04
  m.A02 = XCOD
  m.A13 = 0.00
  CMD06 k15 "fichabkp.dbf"
  SEEK XCOD
  REPLACE A04 WITH XA04 , A02 WITH XCOD
  SELECT 46
  SET TO TO "Nrorc"
  m.A02 = XCOD
  CMD06 k15 "tabkp.dbf"
  SEEK XCOD
  REPLACE NRORC WITH XCOD
  SET , TO
  LP0 = " "
  DO WHILE LP0 <> "S" 706
    SELECT 1
    CLEAR GETS
    IF EMPTY(A01)
      LP0 = "S"
      LOOP
    ENDIF
    CH = A01
    SELECT 4
    &&MACRO: F I N D   & C H
    LP0 = "S"
  ENDDO
  SELECT 1
  STORE 0 TO P1 , P2 , P3 , P4
  IF MB = 1
    IF A08 < 3001
      P1 = 2800
      P2 = 1000
      P3 = 800
      P4 = 750
    ENDIF
    IF A08 < 6001 .AND. A08 > 3000
      P1 = 3000
      P2 = 1200
      P3 = 900
      P4 = 850
    ENDIF
    IF A08 < 10001 .AND. A08 > 6000
      P1 = 3100
      P2 = 1250
      P3 = 930
      P4 = 870
    ENDIF
    IF A08 < 20001 .AND. A08 > 10000
      P1 = 3300
      P2 = 1350
      P3 = 1000
      P4 = 930
    ENDIF
    IF A08 > 20000
      P1 = 3500
      P2 = 1420
      P3 = 1080
      P4 = 1000
    ENDIF
  ENDIF
  IF MB = 2
    IF A08 < 5001
      P1 = 6000
      P2 = 1000
      P3 = 800
      P4 = 750
    ENDIF
    IF A08 < 10001 .AND. A08 > 5000
      P1 = 7000
      P2 = 1200
      P3 = 900
      P4 = 850
    ENDIF
    IF A08 < 30001 .AND. A08 > 10000
      P1 = 7500
      P2 = 1250
      P3 = 930
      P4 = 870
    ENDIF
    IF A08 > 30000
      P1 = 8000
      P2 = 1420
      P3 = 1080
      P4 = 1000
    ENDIF
  ENDIF
  P1 = P1
  P2 = P2
  P3 = P3
  P4 = P4
  R4 = A04 * ((A06 / 100) + 1)
  D8 = A07 * A07A
  IF !EMPTY(A07)
    REPLACE A08 WITH R4 / A07
  ELSE
    REPLACE A08 WITH 0
  ENDIF
  IF !EMPTY(D8)
    REPLACE A09 WITH INT(R4 / D8) + 1
  ELSE
    REPLACE A09 WITH 0
  ENDIF
  SELECT 1
  MPAP = A10
  MPCO = 0.00
  MDES = " "
  IF !EMPTY(A10)
    SELECT 2
    SET TO TO "Cod"
    SEEK MPAP
    MPCO = PCOME
    MDES = DESC
  ENDIF
  SELECT 1
  FM1 = A11A / 100
  FM2 = A11B / 100
  GR = A12 / 1000
  KG = ((FM1 * FM2) * GR) * A09
  REPLACE PDS1 WITH MDES , A13 WITH MPCO * KG
  SELECT 1
  CLEAR GETS
  CM = (A17B * A17C) * A17A
  SELECT 2
  CH = "*21"
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A17 WITH CM * MPCO
  IF MB = 1
    CH = "*01"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    SET TO TO "Orc"
    REPLACE A19 WITH A05 * MPCO
    CH = "*02"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    SET TO TO "Orc"
    M20 = MPCO * (A08 / P1)
    M20 = M20 * A05
    CH = "*16"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    SET TO TO "Orc"
    M20 = M20 + (MPCO * A05)
    R = ((A11A * A11B) / 10000) * A09
    R = R / 450
    REPLACE A20 WITH M20
  ELSE
    CH = "*01B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    SET TO TO "Orc"
    XP5 = (A08 / 30000)
    XP = XP5 - INT(XP5)
    IF XP > 0
      XP5 = INT(XP5) + 1
    ELSE
      XP5 = INT(XP5)
    ENDIF
    REPLACE A19 WITH (A05 * MPCO) * XP5
    CH = "*02B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    SET TO TO "Orc"
    M20 = MPCO * (A08 / P1)
    XX5 = A05 / 2
    XX = XX5 - INT(XX5)
    IF XX > 0
      XX5 = INT(XX5) + 1
    ELSE
      XX5 = INT(XX5)
    ENDIF
    M20 = M20 * XX5
    CH = "*16B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    SET TO TO "Orc"
    M20 = M20 + (MPCO * XX5)
    R = ((A11A * A11B) / 10000) * A09
    R = R / 450
    REPLACE A20 WITH M20
  ENDIF
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  LPG = " "
  DO WHILE LPG <> "S" 5956
    LP0 = " "
    DO WHILE LP0 <> "S" 3405
      SELECT 1
      IF EMPTY(A21)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A21
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A21A / 100
      MR = R * M1
      REPLACE A22 WITH MPCO * MR
    ENDDO
    IF EMPTY(A21)
      REPLACE A21A WITH 0.00 , A22 WITH 0.00 , A23 WITH " " , A23A WITH 0.00 , A24 WITH 0.00
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 3979
      SELECT 1
      CLEAR GETS
      IF EMPTY(A23)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A23
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      M1 = A23A / 100
      MR = R * M1
      REPLACE A24 WITH MPCO * MR
    ENDDO
    IF EMPTY(A23)
      REPLACE A23 WITH " " , A23A WITH 0.00 , A24 WITH 0.00
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 4522
      SELECT 1
      CLEAR GETS
      IF EMPTY(A25)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A25
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A25A / 100
      MR = R * M1
      REPLACE A26 WITH MPCO * MR
    ENDDO
    IF EMPTY(A25)
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 5015
      SELECT 1
      CLEAR GETS
      IF EMPTY(A27)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A27
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A27A / 100
      MR = R * M1
      REPLACE A28 WITH MPCO * MR
    ENDDO
    IF EMPTY(A27)
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 5458
      SELECT 1
      CLEAR GETS
      IF EMPTY(A29)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A29
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A29A / 100
      MR = R * M1
      REPLACE A30 WITH MPCO * MR
    ENDDO
    IF EMPTY(A29)
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 5851
      SELECT 1
      CLEAR GETS
      IF EMPTY(A31)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A31
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A31A / 100
      MR = R * M1
      REPLACE A32 WITH MPCO * MR
    ENDDO
    IF EMPTY(A31)
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LPG = "S"
  ENDDO
  SET , TO
  SELECT 1
  CLEAR GETS
  REPLACE A33 WITH 0 , A34 WITH 0
  IF PV = 0
    SELECT 1
    REPLACE A34 WITH 0.00 , APV WITH " "
    REPLACE A33 WITH 0.00 , APV WITH " "
  ENDIF
  IF PV = 1
    REPLACE APV WITH "P"
  ENDIF
  IF PV = 2
    REPLACE APV WITH "V"
  ENDIF
  IF PV = 3
    REPLACE APV WITH "*"
  ENDIF
  IF APV = "P"
    SELECT 1
    MCOD = TIPO
    SELECT 6
    MCH = MCOD
    SEEK MCH
    MPCO = 0.00
    IF !EOF()
      SELECT 6
      MPCO = PCOM2
    ENDIF
    SELECT 1
    XA1 = (FC1 * FC2) / 10000
    XA2 = XA1 * A08
    XA3 = XA2 * MPCO
    REPLACE A33 WITH XA3 , A34 WITH 0.00 , APV WITH "P"
  ENDIF
  IF APV = "V"
    SELECT 1
    MCOD = TIPO1
    SELECT 5
    MCH = MCOD
    SEEK MCH
    MPM2 = 0.00
    MPCOMIN = 0.00
    IF !EOF()
      MPM2 = PCOM2
      MPCOMIN = PCOMIN
    ENDIF
    SELECT 1
    MUNIT = ((((A11A * A11B) / 10000) / A07A) * MPM2)
    IF MUNIT > MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ELSE
      MUNIT = MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ENDIF
  ENDIF
  IF APV = "*"
    SELECT 1
    MCOD = TIPO
    SELECT 6
    MCH = MCOD
    SEEK MCH
    MPCO = 0.00
    IF !EOF()
      SELECT 6
      MPCO = PCOM2
    ENDIF
    SELECT 1
    XA1 = (FC1 * FC2) / 10000
    XA2 = XA1 * A08
    XA3 = XA2 * MPCO
    REPLACE A33 WITH XA3
    SELECT 1
    MCOD = TIPO1
    SELECT 5
    MCH = MCOD
    SEEK MCH
    MPM2 = 0.00
    MPCOMIN = 0.00
    IF !EOF()
      MPM2 = PCOM2
      MPCOMIN = PCOMIN
    ENDIF
    SELECT 1
    MUNIT = ((((A11A * A11B) / 10000) / A07A) * MPM2)
    IF MUNIT > MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ELSE
      MUNIT = MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ENDIF
  ENDIF
  SELECT 1
  CLEAR GETS
  CH = "*05"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A35 WITH R4 * MPCO
  CLEAR GETS
  CLEAR GETS
  IF A37 = "S"
    CH = "*06"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M37 = MPCO * (A08 / P3)
    CH = "*17"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    M37 = M37 + MPCO
    SELECT 1
    REPLACE A37A WITH M37
  ELSE
    REPLACE A37A WITH 0
  ENDIF
  CLEAR GETS
  IF A38 = "S"
    CH = "*07"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M38 = MPCO * (A08 / P4)
    CH = "*18"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    M38 = M38 + MPCO
    SELECT 1
    REPLACE A38A WITH M38
  ELSE
    REPLACE A38A WITH 0
  ENDIF
  CLEAR GETS
  IF A40 = "1"
    CH = "*08"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M40 = MPCO * R4
    REPLACE A40A WITH M40
  ENDIF
  IF A40 = "2"
    CH = "*08A"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M40 = MPCO * R4
    REPLACE A40A WITH M40
  ENDIF
  IF A40 = "0"
    REPLACE A40A WITH 0
  ENDIF
  IF A41 = "S"
    CH = "*09"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M41 = MPCO * R4
    REPLACE A41A WITH M41
  ELSE
    REPLACE A41A WITH 0
  ENDIF
  SELECT 1
  SET TO TO "Orc"
  IF GOFR = 2
    REPLACE GOFR1 WITH 0.00
  ENDIF
  IF GOFR = 1
    SELECT 2
    SET TO TO "Cod"
    CH = "*GF"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    REPLACE GOFR1 WITH (A08 * MPCO) / 1000
  ENDIF
  IF A42 = "S"
    CH = CODP
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M42 = MPCO * R4
    REPLACE A42A WITH M42
  ELSE
    REPLACE A42A WITH 0
  ENDIF
  SELECT 2
  CMD22 "*12"
  MPCO = PCOME
  SELECT 1
  REPLACE A43 WITH MPCO
  IF !EMPTY(H1A)
    X2 = H1A * H1B
    IF !EMPTY(H2A)
      X3 = H2A * H2B
    ELSE
      X3 = 0
    ENDIF
    IF !EMPTY(H3A)
      X4 = H3A * H3B
    ELSE
      X4 = 0
    ENDIF
    IF !EMPTY(H4A)
      X5 = H4A * H4B
    ELSE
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
  ENDIF
  SET , TO
  S = " "
  SELECT 1
  XCH = A02
  SELECT 46
  SET TO TO "nrorc"
  &&MACRO: f i n d   & x c h
  IF !EOF()
    MFATOR = FAPRIPOR
  ELSE
    MFATOR = 0.00
  ENDIF
  SELECT 1
  REPLACE A48 WITH MFATOR
  M49 = A13 + A14 + A15 + A16 + A17 + A18 + A19 + A20 + A22 + A24 + A26 + A28 + A30 + A32 + A32A + A32B
  M49 = M49 + A33 + A34 + A35 + A36 + A37A + A38A + A39 + A40A + A41A + A42A + A43 + A44 + A46A + A47
  M51 = M49 * A48
  M50 = (M51 / A04)
  M52 = (M51 / A04)
  REPLACE A49 WITH M49 , A50 WITH M50 , A51 WITH M51 , A52 WITH M52
ENDIF
CLEAR kd5
RETURN

PROCEDURE _2770LNTOM   && @3200
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "RECALC" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc RECALC
  @ 0.92 , 39.00 k0d k42 , , , 255 , 255 , 0 SAY XA02 k40 "Times New Roman" , 12 k41 "B" ke0 0.950 , 8.000 , 0.000
  @ 3.15 , 39.00 k0d k42 , , , 255 , 255 , 0 SAY XCOD k40 "Times New Roman" , 12 k41 "B" ke0 0.950 , 8.000 , 0.000
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
