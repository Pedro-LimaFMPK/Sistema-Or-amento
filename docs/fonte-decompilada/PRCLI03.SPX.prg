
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
IF !WEXIST("prcli03") .OR. UPPER(FX20("PRCLI03")) == "PRCLI03.PJX" .OR. UPPER(FX20("PRCLI03")) == "PRCLI03.SCX" .OR. UPPER(FX20("PRCLI03")) == "PRCLI03.MNX" .OR. UPPER(FX20("PRCLI03")) == "PRCLI03.PRG" .OR. UPPER(FX20("PRCLI03")) == "PRCLI03.FRX" .OR. UPPER(FX20("PRCLI03")) == "PRCLI03.QPR"
  DEFINE k2c PRCLI03 k05 0.00 , 0.00 ke0 10.69 , 32.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Relatório de Cliente" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRCLI03 kca
ENDIF
IF WVISIBLE("prcli03")
  ACTIVATE k2c kdc PRCLI03
ELSE
  ACTIVATE k2c kdb PRCLI03
ENDIF
@ 3.38 , 6.40 k0d k42 0 , 0 , 255 , , , , SAY " Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 4.85 , 6.40 k0d k42 0 , 0 , 255 , , , , SAY "   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.00 , 5.60 k0d k42 0 , 0 , 255 , , , , SAY "Por Ordem Estado " k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.00 , 6.00 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 2.00 , 26.60 k41 "1" k43 2 , 8
@ 3.38 , 17.00 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 3.333 GETS "@K XX" k2a <MARK> ; F:_2770LNJSL
@ 5.00 , 16.80 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 3.333 GETS "@K XX" k2a <MARK> ; F:_2770LNJSX
@ 7.85 , 0.80 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNJT6
@ 7.85 , 13.20 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 7.000 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNJTF
@ 7.85 , 24.20 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNJTN
IF !WVISIBLE("prcli03")
  ACTIVATE k2c PRCLI03
ENDIF
READ kcb kdf <MARK> ; F:_2770LNJTT
RELEASE k2c PRCLI03
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNJSL   && @792
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Estado"
CH1 = M1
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

PROCEDURE _2770LNJSX   && @87c
SELECT 4
SET TO TO "Estado"
CH2 = M2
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

PROCEDURE _2770LNJT6   && @92d
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Estado"
CH1 = M1
CH2 = M2
SEEK CH1
SET k0a k1f
CMD3f k14 "rcliuf" TO k21 k13 C_ESTADO >= CH1 .AND. C_ESTADO <= CH2
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNJTF   && @a1a
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Estado"
CH1 = M1
CH2 = M2
SEEK CH1
SET k0a k1f
CMD3f k14 "rcliuf" GET k13 C_ESTADO >= CH1 .AND. C_ESTADO <= CH2
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNJTN   && @b06
CLEAR kd5
RETURN

PROCEDURE _2770LNJTT   && @b16
STORE SPACE(2) TO M1 , M2
SHOW GETS
