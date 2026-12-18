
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
IF !WEXIST("prorca") .OR. UPPER(FX20("PRORCA")) == "PRORCA.PJX" .OR. UPPER(FX20("PRORCA")) == "PRORCA.SCX" .OR. UPPER(FX20("PRORCA")) == "PRORCA.MNX" .OR. UPPER(FX20("PRORCA")) == "PRORCA.PRG" .OR. UPPER(FX20("PRORCA")) == "PRORCA.FRX" .OR. UPPER(FX20("PRORCA")) == "PRORCA.QPR"
  DEFINE k2c PRORCA k05 0.00 , 0.00 ke0 10.69 , 36.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kcb k27 "Ficha de Custo" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRORCA kca
ENDIF
IF WVISIBLE("prorca")
  ACTIVATE k2c kdc PRORCA
ELSE
  ACTIVATE k2c kdb PRORCA
ENDIF
@ 3.38 , 5.40 k0d k42 0 , 0 , 255 , , , , SAY " Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 5.15 , 5.60 k0d k42 0 , 0 , 255 , , , , SAY "   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.00 , 6.00 k0d k42 0 , 0 , 255 , , , , SAY "Por Ordem Orçamento " k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.00 , 5.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 2.00 , 31.20 k41 "1" k43 2 , 8
@ 3.38 , 18.00 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 9.500 GETS "@K XXXXX" k2a <MARK> ; F:_2770LNKSP
@ 5.31 , 18.00 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 9.500 GETS "@K XXXXX" k2a <MARK> ; F:_2770LNKT0
@ 7.85 , 1.40 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNKTB
@ 7.85 , 14.80 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNKUC
@ 7.85 , 28.20 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNKVB
IF !WVISIBLE("prorca")
  ACTIVATE k2c PRORCA
ENDIF
READ kcb
RELEASE k2c PRORCA
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNKSP   && @775
SELECT 1
USE
USE "FICHAORC" GET "FICHAORC"
SET TO TO "Orc"
CH1 = Faf(M1)
IF VAL(M1) <> 0
  SELECT 1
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

PROCEDURE _2770LNKT0   && @8d7
SELECT 1
SET TO TO "Orc"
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

PROCEDURE _2770LNKTB   && @a01
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
CH1 = M1
SEEK CH1
DW = " "
DO WHILE DW <> "s" 1305
  IF EOF()
    DW = "s"
    LOOP
  ENDIF
  IF A02 > M2
    DW = "s"
    LOOP
  ENDIF
  IF A02 >= M1 .AND. A02 <= M2
    SELECT 1
    XSN = 1
    SELECT 1
    XCH = A02
    SELECT 46
    SET TO TO "nrorc"
    &&MACRO: f i n d   & x c h
    MDESC1 = DESC1
    MDESC2 = DESC2
    MDESC3 = DESC3
    MDESC4 = DESC4
    MPC1 = PRIPORC1
    MPC2 = PRIPORC2
    MPC3 = PRIPORC3
    MPC4 = PRIPORC4
    MDF = DESFIPRIPO
    MLUCRO = LUCPRIPOR
    MTOTAL = TOTPRIPOR
    MD30 = DESFI30DD
    MCP1 = CONDPAG1
    MCP2 = CONDPAG2
    MCP3 = CONDPAG3
    MCP4 = CONDPAG4
    MNCP1 = COND1
    MNCP2 = COND2
    MNCP3 = COND3
    MNCP4 = COND4
    MFATOR = FAPRIPOR
    SELECT 1
    FOL = A09
    FR1 = A11A / 100
    FR2 = A11B / 100
    GR1 = A12 / 1000
    XPESO = FOL * ((FR1 * FR2) * GR1)
    MPESO = STR(XPESO, 8, 1)
    MAPV1 = SPACE(10)
    MAPV2 = SPACE(10)
    IF Faf(APV) = "P"
      SELECT 1
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 1
    IF Faf(APV) = "V"
      SELECT 1
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 1
    IF Faf(APV) = "*"
      SELECT 1
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
      SELECT 1
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 1
    CHAVE = A02
    SET k0a k1f
    CHAVE = A02
    SET k0a k1f
    SELECT 50
    GO k29
    IF T_AC1 <> SENHA
      SELECT 1
      CMD3f k14 "orcame1" TO k21 k13 A02 = CHAVE
    ELSE
      SELECT 1
      CMD3f k14 "orcame" TO k21 k13 A02 = CHAVE
    ENDIF
    SELECT 1
    SET k0a k20
    SET k0a k20
  ENDIF
  SELECT 1
  SEEK CHAVE
  CMD48
ENDDO
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
CH1 = M1
SEEK CH1

PROCEDURE _2770LNKUC   && @125b
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
CH1 = M1
SEEK CH1
DW = " "
DO WHILE DW <> "s" 1278
  IF EOF()
    DW = "s"
    LOOP
  ENDIF
  IF A02 > M2
    DW = "s"
    LOOP
  ENDIF
  IF A02 >= M1 .AND. A02 <= M2
    SELECT 1
    XSN = 1
    SELECT 1
    XCH = A02
    SELECT 46
    SET TO TO "nrorc"
    &&MACRO: f i n d   & x c h
    MDESC1 = DESC1
    MDESC2 = DESC2
    MDESC3 = DESC3
    MDESC4 = DESC4
    MPC1 = PRIPORC1
    MPC2 = PRIPORC2
    MPC3 = PRIPORC3
    MPC4 = PRIPORC4
    MDF = DESFIPRIPO
    MLUCRO = LUCPRIPOR
    MTOTAL = TOTPRIPOR
    MD30 = DESFI30DD
    MCP1 = CONDPAG1
    MCP2 = CONDPAG2
    MCP3 = CONDPAG3
    MCP4 = CONDPAG4
    MNCP1 = COND1
    MNCP2 = COND2
    MNCP3 = COND3
    MNCP4 = COND4
    MFATOR = FAPRIPOR
    SELECT 1
    FOL = A09
    FR1 = A11A / 100
    FR2 = A11B / 100
    GR1 = A12 / 1000
    XPESO = FOL * ((FR1 * FR2) * GR1)
    MPESO = STR(XPESO, 8, 1)
    MAPV1 = SPACE(10)
    MAPV2 = SPACE(10)
    IF Faf(APV) = "P"
      SELECT 1
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 1
    IF Faf(APV) = "V"
      SELECT 1
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 1
    IF Faf(APV) = "*"
      SELECT 1
      CH = TIPO
      SELECT 6
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV1 = Faf(DESC)
      ENDIF
      SELECT 1
      CH = TIPO1
      SELECT 5
      SET TO TO "Cod"
      SEEK CH
      IF !EOF()
        MAPV2 = Faf(DESC)
      ENDIF
    ENDIF
    SELECT 1
    CHAVE = A02
    SET k0a k1f
    SELECT 50
    GO k29
    IF T_AC1 <> SENHA
      SELECT 1
      CMD3f k14 "orcame1" GET k13 A02 = CHAVE
    ELSE
      SELECT 1
      CMD3f k14 "orcame" GET k13 A02 = CHAVE
    ENDIF
    SELECT 1
    SET k0a k20
  ENDIF
  SELECT 1
  SEEK CHAVE
  CMD48
ENDDO
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
CH1 = M1
SEEK CH1

PROCEDURE _2770LNKVB   && @1a9a
SELECT 1
GO k36
CLEAR kd5
RETURN
