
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
IF !WEXIST("prcli01") .OR. UPPER(FX20("PRCLI01")) == "PRCLI01.PJX" .OR. UPPER(FX20("PRCLI01")) == "PRCLI01.SCX" .OR. UPPER(FX20("PRCLI01")) == "PRCLI01.MNX" .OR. UPPER(FX20("PRCLI01")) == "PRCLI01.PRG" .OR. UPPER(FX20("PRCLI01")) == "PRCLI01.FRX" .OR. UPPER(FX20("PRCLI01")) == "PRCLI01.QPR"
  DEFINE k2c PRCLI01 k05 0.00 , 0.00 ke0 10.85 , 53.40 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Relatório de Cliente" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRCLI01 kca
ENDIF
IF WVISIBLE("prcli01")
  ACTIVATE k2c kdc PRCLI01
ELSE
  ACTIVATE k2c kdb PRCLI01
ENDIF
@ 3.38 , 1.20 k0d k42 0 , 0 , 255 , , , , SAY " Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 4.85 , 1.40 k0d k42 0 , 0 , 255 , , , , SAY "   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.00 , 16.60 k0d k42 0 , 0 , 255 , , , , SAY "Por Ordem Nome " k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.00 , 16.60 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 2.00 , 36.80 k41 "1" k43 2 , 8
@ 3.38 , 11.60 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 33.167 GETS "@K!" k2a <MARK> ; F:_2770LNJE7
@ 5.00 , 11.60 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 33.167 GETS "@K!" k2a <MARK> ; F:_2770LNJEH
@ 7.77 , 8.40 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNJEP
@ 7.77 , 21.20 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNJEY
@ 7.77 , 37.00 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNJF8
IF !WVISIBLE("prcli01")
  ACTIVATE k2c PRCLI01
ENDIF
READ kcb kdf <MARK> ; F:_2770LNJFE
RELEASE k2c PRCLI01
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNJE7   && @78c
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Nome"
CH1 = Faf(M1)
IF !EMPTY(CH1)
  SELECT 4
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

PROCEDURE _2770LNJEH   && @876
SELECT 4
SET TO TO "Nome"
CH2 = Faf(M2)
IF !EMPTY(CH2)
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

PROCEDURE _2770LNJEP   && @927
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Nome"
CH1 = Faf(M1)
CH2 = Faf(M2)
SEEK CH1
Y = LEN(CH1)
Z = LEN(CH2)
SET k0a k1f
CMD3f k14 "rclirzso" TO k21 k13 (SUBSTR(C_NOME, 1, Y) >= CH1 .AND. SUBSTR(C_NOME, 1, Z) <= CH2)
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNJEY   && @a5b
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Nome"
CH1 = Faf(M1)
CH2 = Faf(M2)
SEEK CH1
Y = LEN(CH1)
Z = LEN(CH2)
SET k0a k1f
CMD3f k14 "rclirzso" GET k13 (SUBSTR(C_NOME, 1, Y) >= CH1 .AND. SUBSTR(C_NOME, 1, Z) <= CH2)
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNJF8   && @b8e
CLEAR kd5
RETURN

PROCEDURE _2770LNJFE   && @b9e
STORE SPACE(40) TO M1 , M2
SHOW GETS
