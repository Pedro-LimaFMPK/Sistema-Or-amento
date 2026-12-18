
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
IF !WEXIST("recalger") .OR. UPPER(FX20("RECALGER")) == "RECALGER.PJX" .OR. UPPER(FX20("RECALGER")) == "RECALGER.SCX" .OR. UPPER(FX20("RECALGER")) == "RECALGER.MNX" .OR. UPPER(FX20("RECALGER")) == "RECALGER.PRG" .OR. UPPER(FX20("RECALGER")) == "RECALGER.FRX" .OR. UPPER(FX20("RECALGER")) == "RECALGER.QPR"
  DEFINE k2c RECALGER k05 0.00 , 0.00 ke0 15.23 , 79.00 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 0 , 0 kcc kd0 k27 "Recálculo dos Orçamentos" kca ke1
  RELEASE k2c RECALGER kca
ENDIF
IF WVISIBLE("recalger")
  ACTIVATE k2c kdc RECALGER
ELSE
  ACTIVATE k2c kdb RECALGER
ENDIF
@ 10.15 , 21.00 k0d k42 255 , 255 , 0 , 255 , 255 , 0 TO 13.00 , 57.80 k41 "16" k44 1 k43 1 , 8
@ 1.77 , 5.00 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 5.00 , 73.80 k41 "16" k44 1 k43 1 , 8
@ 10.69 , 23.80 GET RL k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.769 , 11.333 , 3.333 GETS "@*HN \<Recálcula ;\<Saída" k2a <MARK> ; F:_2770LNKFA
@ 2.31 , 7.40 SAY "Está opção recálcula todos os Orçamentos com os preços" + F20(13) + "atuais cadastrados." k40 "Arial" , 8 k41 "BT" ke0 2.000 , 64.000 , 0.000
@ 6.54 , 20.80 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 8.46 , 58.20 k41 "16" k44 1 k43 1 , 8
@ 6.92 , 24.60 SAY "Orçamento Nº :" k40 "Arial" , 8 k41 "BT"
@ 6.92 , 42.40 k0d k42 0 , 0 , 255 , 255 , 255 , 255 SAY FICHAORC.A02 k40 "Arial" , 8 k41 "B" ke0 1.000 , 10.200
IF !WVISIBLE("recalger")
  ACTIVATE k2c RECALGER
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNKN6
RELEASE k2c RECALGER
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNKFA   && @651
SELECT 1
SET TO TO "Orc"
IF RL = 2
  CLEAR kd5
  RETURN
ENDIF
IF RL = 1
  LPG = " "
  DO WHILE LPG <> "S" 8480
    SELECT 1
    IF EOF()
      LPG = "S"
      LOOP
    ENDIF
    IF A04 = 0
      CMD48
      LOOP
    ENDIF
    SHOW GETS
    SET , TO
    LP0 = " "
    DO WHILE LP0 <> "S" 308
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
      REPLACE A19 WITH A05 * MPCO
      CH = "*02"
      SELECT 2
      SET TO TO "Cod"
      SEEK CH
      MPCO = PCOME
      SELECT 1
      M20 = MPCO * (A08 / P1)
      M20 = M20 * A05
      CH = "*16"
      SELECT 2
      SET TO TO "Cod"
      SEEK CH
      MPCO = PCOME
      SELECT 1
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
      M20 = M20 + (MPCO * XX5)
      R = ((A11A * A11B) / 10000) * A09
      R = R / 450
      REPLACE A20 WITH M20
    ENDIF
    R = ((A11A * A11B) / 10000) * A09
    R = R / 450
    LPG = " "
    DO WHILE LPG <> "S" 5486
      LP0 = " "
      DO WHILE LP0 <> "S" 2935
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
      DO WHILE LP0 <> "S" 3509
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
      DO WHILE LP0 <> "S" 4052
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
      DO WHILE LP0 <> "S" 4545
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
      DO WHILE LP0 <> "S" 4988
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
      DO WHILE LP0 <> "S" 5381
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
      MCOD = TIPO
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
    IF X40 = 1
      REPLACE A40A WITH 0.00
    ENDIF
    IF X40 = 2
      SELECT 2
      SET TO TO "Cod"
      CH = "*08"
      SEEK CH
      MPCO = PCOME
      SELECT 1
      R4 = A04 * ((A06 / 100) + 1)
      REPLACE A40A WITH R4 * MPCO
    ENDIF
    IF X40 = 3
      SELECT 2
      SET TO TO "Cod"
      CH = "*08A"
      SEEK CH
      MPCO = PCOME
      SELECT 1
      R4 = A04 * ((A06 / 100) + 1)
      REPLACE A40A WITH R4 * MPCO
    ENDIF
    IF X41 = 2
      REPLACE A41A WITH 0.00
      REPLACE A41 WITH "N"
    ENDIF
    IF X41 = 1
      SELECT 2
      SET TO TO "Cod"
      CH = "*09"
      SEEK CH
      MPCO = PCOME
      SELECT 1
      R4 = A04 * ((A06 / 100) + 1)
      REPLACE A41A WITH R4 * MPCO
      REPLACE A41 WITH "S"
    ENDIF
    SELECT 1
    SHOW GETS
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
    SELECT 1
    CMD48
    LPG = " "
  ENDDO
ENDIF
CLEAR kd5
RETURN

PROCEDURE _2770LNKN6   && @2d65
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "RECALGER" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc RECALGER
  @ 6.92 , 42.40 k0d k42 0 , 0 , 255 , 255 , 255 , 255 SAY FICHAORC.A02 k40 "Arial" , 8 k41 "B" ke0 1.000 , 10.200 , 0.000
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
