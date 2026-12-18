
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
IF !WEXIST("prcli02") .OR. UPPER(FX20("PRCLI02")) == "PRCLI02.PJX" .OR. UPPER(FX20("PRCLI02")) == "PRCLI02.SCX" .OR. UPPER(FX20("PRCLI02")) == "PRCLI02.MNX" .OR. UPPER(FX20("PRCLI02")) == "PRCLI02.PRG" .OR. UPPER(FX20("PRCLI02")) == "PRCLI02.FRX" .OR. UPPER(FX20("PRCLI02")) == "PRCLI02.QPR"
  DEFINE k2c PRCLI02 k05 0.00 , 0.00 ke0 11.08 , 44.00 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Relatório de Cliente" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRCLI02 kca
ENDIF
IF WVISIBLE("prcli02")
  ACTIVATE k2c kdc PRCLI02
ELSE
  ACTIVATE k2c kdb PRCLI02
ENDIF
@ 3.38 , 0.80 k0d k42 0 , 0 , 255 , , , , SAY "Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 4.85 , 0.80 k0d k42 0 , 0 , 255 , , , , SAY "  Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.00 , 11.20 k0d k42 0 , 0 , 255 , , , , SAY "Por Ordem Cidade " k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.00 , 10.60 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 2.00 , 33.40 k41 "1" k43 2 , 8
@ 3.38 , 11.20 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 25.667 GETS "@K XXXXXXXXXXXXXXXXXXXX" k2a <MARK> ; F:_2770LNJLD
@ 5.00 , 11.20 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 25.667 GETS "@K XXXXXXXXXXXXXXXXXXXX" k2a <MARK> ; F:_2770LNJLN
@ 8.08 , 2.40 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNJLX
@ 8.08 , 15.40 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNJM5
@ 8.08 , 30.40 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNJME
IF !WVISIBLE("prcli02")
  ACTIVATE k2c PRCLI02
ENDIF
READ kcb kdf <MARK> ; F:_2770LNJMK
RELEASE k2c PRCLI02
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNJLD   && @7b4
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Cidade"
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

PROCEDURE _2770LNJLN   && @8a0
SELECT 4
SET TO TO "Cidade"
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

PROCEDURE _2770LNJLX   && @953
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "cidade"
CH1 = Faf(M1)
CH2 = Faf(M2)
SEEK CH1
Y = LEN(CH1)
Z = LEN(CH2)
SET k0a k1f
CMD3f k14 "rclimuni" TO k21 k13 SUBSTR(C_CIDADE, 1, Y) >= CH1 .AND. SUBSTR(C_CIDADE, 1, Z) <= CH2
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNJM5   && @a88
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "cidade"
CH1 = Faf(M1)
CH2 = Faf(M2)
SEEK CH1
Y = LEN(CH1)
Z = LEN(CH2)
SET k0a k1f
CMD3f k14 "rclimuni" GET k13 SUBSTR(C_CIDADE, 1, Y) >= CH1 .AND. SUBSTR(C_CIDADE, 1, Z) <= CH2
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNJME   && @bbc
CLEAR kd5
RETURN

PROCEDURE _2770LNJMK   && @bcc
STORE SPACE(20) TO M1 , M2
SHOW GETS
