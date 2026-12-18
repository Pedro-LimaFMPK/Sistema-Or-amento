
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
IF !WEXIST("prorcaf") .OR. UPPER(FX20("PRORCAF")) == "PRORCAF.PJX" .OR. UPPER(FX20("PRORCAF")) == "PRORCAF.SCX" .OR. UPPER(FX20("PRORCAF")) == "PRORCAF.MNX" .OR. UPPER(FX20("PRORCAF")) == "PRORCAF.PRG" .OR. UPPER(FX20("PRORCAF")) == "PRORCAF.FRX" .OR. UPPER(FX20("PRORCAF")) == "PRORCAF.QPR"
  DEFINE k2c PRORCAF k05 0.00 , 0.00 ke0 10.69 , 36.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 0 , 255 , 255 kcc kcb k27 "Ficha Técnica Produto" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRORCAF kca
ENDIF
IF WVISIBLE("prorcaf")
  ACTIVATE k2c kdc PRORCAF
ELSE
  ACTIVATE k2c kdb PRORCAF
ENDIF
@ 3.38 , 5.40 k0d k42 0 , 0 , 255 , , , , SAY " Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 5.15 , 5.60 k0d k42 0 , 0 , 255 , , , , SAY "   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.00 , 8.00 k0d k42 0 , 0 , 255 , , , , SAY "Por Ordem Código" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.00 , 7.40 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 2.00 , 29.00 k41 "1" k43 2 , 8
@ 3.38 , 18.00 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 9.500 GETS "@K XXXXX" k2a <MARK> ; F:_2770LO3TV
@ 5.31 , 18.00 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 9.500 GETS "@K XXXXX" k2a <MARK> ; F:_2770LO3U6
@ 7.85 , 1.40 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LO3UF
@ 7.85 , 14.80 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LO3VC
@ 7.85 , 28.20 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LO3VY
IF !WVISIBLE("prorcaf")
  ACTIVATE k2c PRORCAF
ENDIF
READ kcb
RELEASE k2c PRORCAF
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LO3TV   && @787
SELECT 7
USE
USE "FICTEC" GET "FICTEC"
SET TO TO "Cod"
CH1 = Faf(M1)
IF VAL(M1) <> 0
  SELECT 7
  A = VAL(M1) + 100000
  B = STR(A, 6)
  C = SUBSTR(B, 2, 5)
  M1 = C
  SHOW GETS
  CH1 = M1
  SEEK CH1
  IF EOF()
    WAIT k2c kdb 2 "Não Existe"
    ked k21 = 1
    SHOW GETS
  ENDIF
ELSE
  CLEAR kd5
  RETURN
ENDIF
SHOW GETS

PROCEDURE _2770LO3U6   && @8e5
SELECT 7
SET TO TO "Cod"
CH2 = Faf(M2)
IF !EMPTY(M2)
  A = VAL(M2) + 100000
  B = STR(A, 6)
  C = SUBSTR(B, 2, 5)
  M2 = C
  SHOW GETS
  CH2 = M2
  SEEK CH2
  IF EOF()
    WAIT k2c kdb 2 "Não Existe"
    ked k21 = 2
    SHOW GETS
  ENDIF
ELSE
  CLEAR kd5
  RETURN
ENDIF

PROCEDURE _2770LO3UF   && @a0f
SELECT 7
USE
USE "fictec" GET "fictec"
SET TO TO "Cod"
CH1 = M1
SEEK CH1
DW = " "
DO WHILE DW <> "s" 720
  IF EOF()
    DW = "s"
    LOOP
  ENDIF
  IF A03A > M2
    DW = "s"
    LOOP
  ENDIF
  IF A03A >= M1 .AND. A03A <= M2
    MAPV1 = SPACE(10)
    MAPV2 = SPACE(10)
    IF Faf(APV) = "P"
      SELECT 7
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 7
    IF Faf(APV) = "V"
      SELECT 7
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 7
    IF Faf(APV) = "*"
      SELECT 7
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
      SELECT 7
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 7
    CHAVE = A03A
    SET k0a k1f
    CMD3f k14 "fictec" TO k21 k13 A03A = CHAVE
    SET k0a k20
  ENDIF
  SELECT 7
  SEEK CHAVE
  CMD48
ENDDO

PROCEDURE _2770LO3VC   && @d80
SELECT 7
USE
USE "fictec" GET "fictec"
SET TO TO "Cod"
CH1 = M1
SEEK CH1
DW = " "
DO WHILE DW <> "s" 719
  IF EOF()
    DW = "s"
    LOOP
  ENDIF
  IF A03A > M2
    DW = "s"
    LOOP
  ENDIF
  IF A03A >= M1 .AND. A03A <= M2
    MAPV1 = SPACE(10)
    MAPV2 = SPACE(10)
    IF Faf(APV) = "P"
      SELECT 7
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 7
    IF Faf(APV) = "V"
      SELECT 7
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 7
    IF Faf(APV) = "*"
      SELECT 7
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
      SELECT 7
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 7
    CHAVE = A03A
    SET k0a k1f
    CMD3f k14 "fictec" GET k13 A03A = CHAVE
    SET k0a k20
  ENDIF
  SELECT 7
  SEEK CHAVE
  CMD48
ENDDO

PROCEDURE _2770LO3VY   && @10f0
SELECT 7
GO k36
CLEAR kd5
RETURN
