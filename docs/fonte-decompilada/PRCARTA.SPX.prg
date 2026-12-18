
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
IF !WEXIST("carta") .OR. UPPER(FX20("CARTA")) == "CARTA.PJX" .OR. UPPER(FX20("CARTA")) == "CARTA.SCX" .OR. UPPER(FX20("CARTA")) == "CARTA.MNX" .OR. UPPER(FX20("CARTA")) == "CARTA.PRG" .OR. UPPER(FX20("CARTA")) == "CARTA.FRX" .OR. UPPER(FX20("CARTA")) == "CARTA.QPR"
  DEFINE k2c CARTA k05 0.00 , 0.00 ke0 21.38 , 63.00 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kcb k27 "Carta" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c CARTA kca
ENDIF
IF WVISIBLE("carta")
  ACTIVATE k2c kdc CARTA
ELSE
  ACTIVATE k2c kdb CARTA
ENDIF
@ 17.77 , 12.40 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 20.46 , 50.60 k41 "16" k44 1 k43 1 , 8
@ 0.31 , 1.00 k0d k42 0 , 0 , 255 , , , , SAY "Orçamento(s) No(s). :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.85 , 1.60 k0d k42 0 , 0 , 255 , , , , SAY "Data .... :" k40 "Times New Roman" , 10 k41 "BT"
@ 4.15 , 2.20 k0d k42 0 , 0 , 255 , , , , SAY "De/From : " k40 "Times New Roman" , 10 k41 "BT"
@ 5.54 , 2.40 k0d k42 0 , 0 , 255 , , , , SAY "Para/To  : " k40 "Times New Roman" , 10 k41 "BT"
@ 7.08 , 2.40 k0d k42 0 , 0 , 255 , , , , SAY "Att.:" k40 "Times New Roman" , 10 k41 "BT"
@ 9.46 , 2.40 k0d k42 0 , 0 , 255 , , , , SAY "Obs :" k40 "Times New Roman" , 10 k41 "BT"
@ 12.23 , 2.60 k0d k42 0 , 0 , 255 , , , , SAY "Ferramental :" k40 "Times New Roman" , 10 k41 "BT"
@ 13.69 , 2.60 k0d k42 0 , 0 , 255 , , , , SAY "Cond. de Pagto. :" k40 "Times New Roman" , 10 k41 "BT"
@ 15.15 , 2.60 k0d k42 0 , 0 , 255 , , , , SAY "Prazo de Entrega :" k40 "Times New Roman" , 10 k41 "BT"
@ 17.00 , 0.00 TO 17.00 , 62.60 k41 "1" k43 1 , 8
@ 8.77 , 0.00 TO 8.77 , 62.60 k41 "1" k43 1 , 8
@ 3.61 , 0.00 TO 3.61 , 62.60 k41 "1" k43 1 , 8
@ 0.46 , 25.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 8.167 GETS "@K XXXXXX" k2a <MARK> ; F:_2770LNK5B
@ 0.46 , 37.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 8.167 GETS "@K XXXXXX" k2a <MARK> ; F:_2770LNK5P
@ 0.46 , 49.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET M3 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 8.167 GETS "@K XXXXXX" k2a <MARK> ; F:_2770LNK5Z
@ 2.08 , 11.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET XMES k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 10.000 GETS "@K 99/99/99" k2a <MARK> ; F:_2770LNK6A
@ 4.23 , 14.60 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MDE k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 36.600 GETS "@KX"
@ 5.61 , 14.60 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MPARA k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 36.600 GETS "@KX"
@ 7.15 , 8.20 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MATT k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 35.200 GETS "@KX"
@ 9.54 , 9.40 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MOBS1 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 46.600 GETS "@KX"
@ 10.85 , 9.40 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MOBS2 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 46.600 GETS "@KX"
@ 12.31 , 19.00 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MFERR k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 34.600 GETS "@KX"
@ 13.77 , 21.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MCOND k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 35.000 GETS "@KX"
@ 15.23 , 23.80 k0d , k42 255 , 0 , 0 , 255 , 255 , 255 GET MPRAZO k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 36.000 GETS "@KX"
@ 18.31 , 14.40 GET YZ k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNK6Z
@ 18.31 , 27.20 GET YZV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNK7D
@ 18.31 , 41.40 GET TZ k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNK7R
IF !WVISIBLE("carta")
  ACTIVATE k2c CARTA
ENDIF
READ kcb kdf <MARK> ; F:_2770LNK7X
RELEASE k2c CARTA
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNK5B   && @fc9
SELECT 1
XMES = DTOC(DATE())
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
  ELSE
    MPARA = CLI + " - " + A01
    QT1 = A04
    VL1 = A52
    CHV = Faf(A01)
    SELECT 4
    SET TO TO "Cod"
    SEEK CHV
    IF !EOF()
      MATT = C_CONTATO
    ENDIF
  ENDIF
ELSE
  CLEAR kd5
  RETURN
ENDIF
SHOW GETS

PROCEDURE _2770LNK5P   && @1234
SELECT 1
XMES = DTOC(DATE())
USE
USE "FICHAORC" GET "FICHAORC"
SET TO TO "Orc"
CH1 = Faf(M2)
IF VAL(M2) <> 0
  SELECT 1
  A = VAL(M2) + 100000
  B = STR(A, 6)
  C = SUBSTR(B, 2, 5)
  M2 = C
  SHOW GETS
  CH1 = M2
  SEEK CH1
  IF EOF()
    WAIT k2c kdb 2 "Não Existe"
    ked k21 = 2
    SHOW GETS
  ELSE
    QT2 = A04
    VL2 = A52
  ENDIF
ENDIF
SHOW GETS

PROCEDURE _2770LNK5Z   && @13e7
SELECT 1
XMES = DTOC(DATE())
USE
USE "FICHAORC" GET "FICHAORC"
SET TO TO "Orc"
CH1 = Faf(M3)
IF VAL(M3) <> 0
  SELECT 1
  A = VAL(M3) + 100000
  B = STR(A, 6)
  C = SUBSTR(B, 2, 5)
  M3 = C
  SHOW GETS
  CH1 = M3
  SEEK CH1
  IF EOF()
    WAIT k2c kdb 2 "Não Existe"
    ked k21 = 3
    SHOW GETS
  ELSE
    QT3 = A04
    VL3 = A52
  ENDIF
ENDIF
SHOW GETS

PROCEDURE _2770LNK6A   && @159a
MESX = SUBSTR(XMES, 4, 2)
IF MESX = "01"
  ZME = "Janeiro"
ENDIF
IF MESX = "02"
  ZME = "Fevereiro"
ENDIF
IF MESX = "03"
  ZME = "Março"
ENDIF
IF MESX = "04"
  ZME = "Abril"
ENDIF
IF MESX = "05"
  ZME = "Maio"
ENDIF
IF MESX = "06"
  ZME = "Junho"
ENDIF
IF MESX = "07"
  ZME = "Julho"
ENDIF
IF MESX = "08"
  ZME = "Agosto"
ENDIF
IF MESX = "09"
  ZME = "Setembro"
ENDIF
IF MESX = "10"
  ZME = "Outubro"
ENDIF
IF MESX = "11"
  ZME = "Novembro"
ENDIF
IF MESX = "12"
  ZME = "Dezembro"
ENDIF
YMES = "São Paulo, " + SUBSTR(XMES, 1, 2) + " de " + ZME + " de 20" + SUBSTR(XMES, 7, 2)

PROCEDURE _2770LNK6Z   && @1821
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
CH1 = Faf(M1)
SEEK CH1
CHV = A01
SELECT 4
SET TO TO "Cod"
SEEK CHV
SELECT 1
SELECT 4
SET TO TO "Cod"
SEEK CHV
IF !EOF()
  MATT = C_CONTATO
ENDIF
SELECT 1
MVP = " "
IF APV = "P"
  MVP = "plastificado,"
ENDIF
IF APV = "V"
  MVP = "envernizado,"
ENDIF
IF APV = "*"
  MVP = "plastificado e envernizado,"
ENDIF
MCOR = STR(A05, 2) + " cor(es)."
MDESCRI = "Conforme sua solicitação, segue abaixo nossos preços para " + Faf(A03) + ", em papel " + STR(A12, 3) + " grs, " + Faf(MVP) + " impresso em " + MCOR
SET k0a k1f
CMD3f k14 "carta" TO k21 k13 Faf(A02) = Faf(M1)
SET k0a k20

PROCEDURE _2770LNK7D   && @1b14
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
CH1 = Faf(M1)
SEEK CH1
CHV = A01
SELECT 4
SET TO TO "Cod"
SEEK CHV
SELECT 1
SELECT 4
SET TO TO "Cod"
SEEK CHV
IF !EOF()
  MATT = C_CONTATO
ENDIF
SELECT 1
MVP = " "
IF APV = "P"
  MVP = "plastificado,"
ENDIF
IF APV = "V"
  MVP = "envernizado,"
ENDIF
IF APV = "*"
  MVP = "plastificado e envernizado,"
ENDIF
MCOR = STR(A05, 2) + " cor(es)."
MDESCRI = "Conforme sua solicitação, segue abaixo nossos preços para " + Faf(A03) + ", em papel " + STR(A12, 3) + " grs, " + Faf(MVP) + " impresso em " + MCOR
SET k0a k1f
CMD3f k14 "carta" GET k13 Faf(A02) = Faf(M1)
SET k0a k20

PROCEDURE _2770LNK7R   && @1e06
CLEAR kd5
RETURN

PROCEDURE _2770LNK7X   && @1e16
MOBS1 = "- ICMS Incluso"
MOBS2 = "- 8% de IPI"
Y = LEN(Faf(MOBS1))
M = Faf(MOBS1) + SPACE(20 - Y)
MOBS1 = M
Y = LEN(Faf(MOBS2))
M = Faf(MOBS2) + SPACE(20 - Y)
MOBS2 = M
MFERR = "Incluso"
Y = LEN(Faf(MFERR))
M = Faf(MFERR) + SPACE(20 - Y)
MFERR = M
MCOND = "28 ddl"
Y = LEN(Faf(MCOND))
M = Faf(MCOND) + SPACE(20 - Y)
MCOND = M
MPRAZO = "À Combinar"
Y = LEN(Faf(MPRAZO))
M = Faf(MPRAZO) + SPACE(20 - Y)
MPRAZO = M
SHOW GETS
