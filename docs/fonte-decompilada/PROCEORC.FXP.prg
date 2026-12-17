
PROCEDURE MAIN   && @1e

PROCEDURE CALCULO   && @25
SET , TO
SELECT 1
@ 3 , 15 SAY A02
LP0 = " "
DO WHILE LP0 <> "S" 210
  SELECT 1
  @ 1 , 15 GET A01
  CLEAR GETS
  IF EMPTY(A01)
    LP0 = "S"
    LOOP
  ENDIF
  CH = A01
  SELECT 4
  &&MACRO: F I N D   & C H
  LP0 = "S"
  @ 1 , 22 SAY SUBSTR(C_NOME, 1, 36)
ENDDO
SELECT 1
@ 1 , 67 GET ADT GETS "99/99/99"
@ 2 , 15 GET A03A
@ 2 , 39 GET A03
CLEAR GETS
@ 4 , 15 GET A04
READ
CLEAR GETS
STORE 0 TO P1 , P2 , P3 , P4
IF A04 < 3001
  P1 = 2800
  P2 = 1000
  P3 = 800
  P4 = 750
ENDIF
IF A04 < 6001
  P1 = 3000
  P2 = 1200
  P3 = 900
  P4 = 850
ENDIF
IF A04 < 10001
  P1 = 3100
  P2 = 1250
  P3 = 930
  P4 = 870
ENDIF
IF A04 < 20001
  P1 = 3300
  P2 = 1350
  P3 = 1000
  P4 = 930
ENDIF
IF A04 > 20000
  P1 = 3500
  P2 = 1420
  P3 = 1080
  P4 = 1000
ENDIF
@ 4 , 39 GET A05
@ 4 , 63 GET A06
@ 5 , 15 GET A07
@ 5 , 18 GET A07A
CLEAR GETS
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
@ 5 , 39 SAY A08
@ 5 , 68 SAY A09
LP0 = " "
DO WHILE LP0 <> "S" 1254
  SELECT 1
  @ 6 , 15 GET A10
  CLEAR GETS
  IF EMPTY(A10)
    LP0 = "S"
    MPCO = 0.00
    LOOP
  ENDIF
  CH = A10
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  @ 24 , 12 SAY SPACE(65)
  @ 24 , 12 SAY DESC
  LP0 = "S"
ENDDO
SELECT 1
@ 6 , 37 GET A11A
@ 6 , 41 GET A11B
@ 6 , 54 GET A12
CLEAR GETS
REPLACE A13 WITH A09 * MPCO
@ 6 , 64 SAY A13 GETS "999,999,999.99"
@ 24 , 12 SAY SPACE(65)
@ 7 , 15 GET A14
@ 7 , 39 GET A15
@ 7 , 65 GET A16
CLEAR GETS
CM = (A17B * A17C) * A17A
SELECT 2
CH = "*21"
&&MACRO: F I N D   & C H
MPCO = PCOME
SELECT 1
REPLACE A17 WITH CM * MPCO
@ 8 , 15 SAY A17
@ 8 , 39 GET A18
CLEAR GETS
SELECT 2
CH = "*01"
&&MACRO: F I N D   & C H
MPCO = 0.00
IF !EOF()
  MPCO = PCOME
ENDIF
SELECT 1
REPLACE A19 WITH MPCO * A05
SELECT 2
CH = "*02"
&&MACRO: F I N D   & C H
MPCO = 0.00
IF !EOF()
  MPCO = PCOME
ENDIF
SELECT 1
M20 = MPCO * (A08 / P1)
M20 = M20 * A05
SELECT 2
CH = "*16"
&&MACRO: F I N D   & C H
MPCO = 0.00
IF !EOF()
  MPCO = PCOME
ENDIF
SELECT 1
M20 = M20 + (MPCO * A05)
REPLACE A20 WITH M20
R = ((A11A * A11B) / 10000) * A09
R = R / 450
@ 9 , 15 SAY A19 GETS "9,999,999.99"
@ 9 , 39 SAY A20 GETS "999,999,999.99"
CMD44 k26
SET , TO 47
@ 6 , 5 k0c TO 14 , 76
@ 6 , 5 TO 14 , 76
@ 6 , 30 SAY "***  TINTAS  ***"
@ 7 , 7 SAY "Cod.      D e s c r i c a o                       %      Valor $"
LPG = " "
DO WHILE LPG <> "S" 5731
  LP0 = " "
  DO WHILE LP0 <> "S" 2680
    SELECT 1
    @ 8 , 7 GET A21
    CLEAR GETS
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
    @ 8 , 14 SAY MDESC
    @ 8 , 56 GET A21A
    CLEAR GETS
    M1 = A21A / 100
    MR = R * M1
    REPLACE A22 WITH MPCO * MR
    @ 8 , 62 SAY A22 GETS "99,999,999.99"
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
  DO WHILE LP0 <> "S" 3358
    SELECT 1
    @ 9 , 7 GET A23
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
    @ 9 , 14 SAY MDESC
    @ 9 , 56 GET A23A
    CLEAR GETS
    M1 = A23A / 100
    MR = R * M1
    REPLACE A24 WITH MPCO * MR
    @ 9 , 62 SAY A24 GETS "99,999,999.99"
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
  DO WHILE LP0 <> "S" 4000
    SELECT 1
    @ 10 , 7 GET A25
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
    @ 10 , 14 SAY MDESC
    @ 10 , 56 GET A25A
    CLEAR GETS
    M1 = A25A / 100
    MR = R * M1
    REPLACE A26 WITH MPCO * MR
    @ 10 , 62 SAY A26 GETS "99,999,999.99"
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
  DO WHILE LP0 <> "S" 4592
    SELECT 1
    @ 11 , 7 GET A27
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
    @ 11 , 14 SAY MDESC
    @ 11 , 56 GET A27A
    CLEAR GETS
    M1 = A27A / 100
    MR = R * M1
    REPLACE A28 WITH MPCO * MR
    @ 11 , 62 SAY A28 GETS "99,999,999.99"
  ENDDO
  IF EMPTY(A27)
    REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
    REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
    REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
    LPG = "S"
    LOOP
  ENDIF
  LP0 = " "
  DO WHILE LP0 <> "S" 5134
    SELECT 1
    @ 12 , 7 GET A29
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
    @ 12 , 14 SAY MDESC
    @ 12 , 56 GET A29A
    CLEAR GETS
    M1 = A29A / 100
    MR = R * M1
    REPLACE A30 WITH MPCO * MR
    @ 12 , 62 SAY A30 GETS "99,999,999.99"
  ENDDO
  IF EMPTY(A29)
    REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
    REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
    LPG = "S"
    LOOP
  ENDIF
  LP0 = " "
  DO WHILE LP0 <> "S" 5626
    SELECT 1
    @ 13 , 7 GET A31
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
    @ 13 , 14 SAY MDESC
    @ 13 , 56 GET A31A
    CLEAR GETS
    M1 = A31A / 100
    MR = R * M1
    REPLACE A32 WITH MPCO * MR
    @ 13 , 62 SAY A32 GETS "99,999,999.99"
  ENDDO
  IF EMPTY(A31)
    REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
    LPG = "S"
    LOOP
  ENDIF
  LPG = "S"
ENDDO
SET , TO
CMD40 k26
SELECT 1
DO TINTA
SELECT 1
@ 15 , 21 GET APV GETS "!"
CLEAR GETS
REPLACE A33 WITH 0 , A34 WITH 0
IF APV = "P"
  CH = "*03"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A33 WITH A08 * MPCO
  @ 15 , 39 SAY A33 GETS "99,999,999.99"
ENDIF
IF APV = "V"
  CH = "*04"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A34 WITH A08 * MPCO
  @ 15 , 64 SAY A34A
  @ 15 , 66 SAY A34 GETS "99,999,999.99"
ENDIF
CH = "*05"
SELECT 2
&&MACRO: F I N D   & C H
MPCO = PCOME
SELECT 1
REPLACE A35 WITH R4 * MPCO
@ 16 , 23 SAY A35 GETS "99,999,999.99"
@ 16 , 62 GET A36
CLEAR GETS
@ 17 , 17 GET A37 GETS "!" k2a (A37 $ "SN")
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
  @ 17 , 19 SAY A37A GETS "99,999,999.99"
ELSE
  REPLACE A37A WITH 0
ENDIF
@ 17 , 50 GET A38 GETS "!" k2a (A38 $ "SN")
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
  @ 17 , 52 SAY A38A GETS "99,999,999.99"
ELSE
  REPLACE A38A WITH 0
ENDIF
@ 18 , 12 GET A39
CLEAR GETS
@ 18 , 39 GET A40
CLEAR GETS
IF A40 = "1"
  CH = "*08"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  M40 = MPCO * R4
  REPLACE A40A WITH M40
  @ 18 , 41 SAY A40A GETS "999,999.99"
ENDIF
IF A40 = "2"
  CH = "*08A"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  M40 = MPCO * R4
  REPLACE A40A WITH M40
  @ 18 , 41 SAY A40A GETS "999,999.99"
ENDIF
IF A40 = "0"
  REPLACE A40A WITH 0
ENDIF
@ 18 , 63 GET A41 GETS "!" k2a (A41 $ "SN")
CLEAR GETS
IF A41 = "S"
  CH = "*09"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  M41 = MPCO * R4
  REPLACE A41A WITH M41
  @ 18 , 65 SAY A41A GETS "99,999,999.99"
ELSE
  REPLACE A41A WITH 0
ENDIF
@ 19 , 12 GET A42 GETS "!" k2a (A42 $ "SN")
CLEAR GETS
IF A42 = "S"
  CH = "*10"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  M42 = MPCO * R4
  REPLACE A42A WITH M42
  @ 19 , 14 SAY A42A GETS "99,999,999.99"
ELSE
  REPLACE A42A WITH 0
ENDIF
SELECT 2
CMD22 "*12"
MPCO = PCOME
SELECT 1
REPLACE A43 WITH MPCO
@ 19 , 39 GET A43
@ 19 , 65 GET A44
CLEAR GETS
CMD44 k26
SET , TO 47
@ 13 , 8 k0c TO 20 , 67
@ 13 , 8 TO 20 , 67
@ 14 , 22 SAY "**  HOT  STAMPING  **"
@ 16 , 10 SAY "FORMATO:       X             M.P. (N/I):"
@ 17 , 10 SAY "               X"
@ 18 , 10 SAY "               X             M.O. :  "
@ 19 , 10 SAY "               X             Qt.Vezes:"
@ 16 , 19 GET H1A
@ 16 , 27 GET H1B
@ 17 , 19 GET H2A
@ 17 , 27 GET H2B
@ 18 , 19 GET H3A
@ 18 , 27 GET H3B
@ 19 , 19 GET H4A
@ 19 , 27 GET H4B
CLEAR GETS
@ 16 , 50 GET A46 GETS "!" k2a (A46 $ "NI")
@ 19 , 48 GET VEZ GETS "99"
CLEAR GETS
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
@ 16 , 53 SAY A46A GETS "99,999,999.99"
@ 18 , 46 SAY A47 GETS "99,999,999.99"
SET , TO
S = " "
@ 24 , 12 SAY SPACE(65)
@ 24 , 12 SAY "!!!   Tecle  <Enter>  p/Continuar  !!! " GET S
READ
CLEAR GETS
@ 24 , 12 SAY SPACE(65)
CMD40 k26
@ 20 , 36 SAY A46
@ 20 , 38 SAY A46A GETS "9,999,999.99"
@ 20 , 66 SAY A47 GETS "9,999,999.99"
@ 21 , 10 GET A48
@ 21 , 33 GET A48A
CLEAR GETS
M49 = A13 + A14 + A15 + A16 + A17 + A18 + A19 + A20 + A22 + A24 + A26 + A28 + A30 + A32
M49 = M49 + A33 + A34 + A35 + A36 + A37A + A38A + A39 + A40A + A41A + A42A + A43 + A44 + A46A + A47
L8 = (A48A / 100) + 1
M51 = (M49 * A48) * L8
M50 = (M51 / A04)
M52 = (M51 / A04)
REPLACE A49 WITH M49 , A50 WITH M50 , A51 WITH M51 , A52 WITH M52
@ 21 , 58 SAY A49 GETS "999,999,999.99"
@ 22 , 12 SAY A50 GETS "9,999,999.99"
@ 22 , 39 SAY A51 GETS "999,999,999.99"
@ 22 , 66 SAY A52 GETS "99,999,999.99"
RETURN

PROCEDURE RECALCU   && @2b29
SET , TO
LP0 = " "
DO WHILE LP0 <> "S" 134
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
IF A04 < 3001
  P1 = 2800
  P2 = 1000
  P3 = 800
  P4 = 750
ENDIF
IF A04 < 6001
  P1 = 3000
  P2 = 1200
  P3 = 900
  P4 = 850
ENDIF
IF A04 < 10001
  P1 = 3100
  P2 = 1250
  P3 = 930
  P4 = 870
ENDIF
IF A04 < 20001
  P1 = 3300
  P2 = 1350
  P3 = 1000
  P4 = 930
ENDIF
IF A04 > 20000
  P1 = 3500
  P2 = 1420
  P3 = 1080
  P4 = 1000
ENDIF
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
LP0 = " "
DO WHILE LP0 <> "S" 888
  SELECT 1
  CLEAR GETS
  IF EMPTY(A10)
    LP0 = "S"
    MPCO = 0.00
    LOOP
  ENDIF
  CH = A10
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  LP0 = "S"
ENDDO
SELECT 1
CLEAR GETS
REPLACE A13 WITH A09 * MPCO
CLEAR GETS
CM = (A17B * A17C) * A17A
SELECT 2
CH = "*21"
&&MACRO: F I N D   & C H
MPCO = PCOME
SELECT 1
REPLACE A17 WITH CM * MPCO
SELECT 2
CH = "*01"
&&MACRO: F I N D   & C H
MPCO = 0.00
IF !EOF()
  MPCO = PCOME
ENDIF
SELECT 1
REPLACE A19 WITH MPCO * A05
SELECT 2
CH = "*02"
&&MACRO: F I N D   & C H
MPCO = 0.00
IF !EOF()
  MPCO = PCOME
ENDIF
SELECT 1
M20 = MPCO * (A08 / P1)
M20 = M20 * A05
SELECT 2
CH = "*16"
&&MACRO: F I N D   & C H
MPCO = 0.00
IF !EOF()
  MPCO = PCOME
ENDIF
SELECT 1
M20 = M20 + (MPCO * A05)
REPLACE A20 WITH M20
R = ((A11A * A11B) / 10000) * A09
R = R / 450
LPG = " "
DO WHILE LPG <> "S" 4267
  LP0 = " "
  DO WHILE LP0 <> "S" 1716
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
  DO WHILE LP0 <> "S" 2290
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
  DO WHILE LP0 <> "S" 2833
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
  DO WHILE LP0 <> "S" 3326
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
  DO WHILE LP0 <> "S" 3769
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
  DO WHILE LP0 <> "S" 4162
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
  CH = "*03"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A33 WITH A08 * MPCO
ENDIF
IF APV = "V"
  CH = "*04"
  SELECT 2
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A34 WITH A08 * MPCO
ENDIF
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
IF A42 = "S"
  CH = "*10"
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
M49 = A13 + A14 + A15 + A16 + A17 + A18 + A19 + A20 + A22 + A24 + A26 + A28 + A30 + A32
M49 = M49 + A33 + A34 + A35 + A36 + A37A + A38A + A39 + A40A + A41A + A42A + A43 + A44 + A46A + A47
L8 = (A48A / 100) + 1
M51 = (M49 * A48) * L8
M50 = (M51 / A04)
M52 = (M51 / A04)
REPLACE A49 WITH M49 , A50 WITH M50 , A51 WITH M51 , A52 WITH M52
RETURN
