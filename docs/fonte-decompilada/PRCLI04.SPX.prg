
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
IF !WEXIST("prcli04") .OR. UPPER(FX20("PRCLI04")) == "PRCLI04.PJX" .OR. UPPER(FX20("PRCLI04")) == "PRCLI04.SCX" .OR. UPPER(FX20("PRCLI04")) == "PRCLI04.MNX" .OR. UPPER(FX20("PRCLI04")) == "PRCLI04.PRG" .OR. UPPER(FX20("PRCLI04")) == "PRCLI04.FRX" .OR. UPPER(FX20("PRCLI04")) == "PRCLI04.QPR"
  DEFINE k2c PRCLI04 k05 0.00 , 0.00 ke0 10.69 , 36.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Relatório de Cliente" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRCLI04 kca
ENDIF
IF WVISIBLE("prcli04")
  ACTIVATE k2c kdc PRCLI04
ELSE
  ACTIVATE k2c kdb PRCLI04
ENDIF
@ 3.08 , 7.40 k0d k42 0 , 0 , 255 , , , , SAY " Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 4.85 , 7.60 k0d k42 0 , 0 , 255 , , , , SAY "   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.00 , 6.00 k0d k42 0 , 0 , 255 , , , , SAY "Por Ordem Vendedor " k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.00 , 5.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 2.00 , 31.20 k41 "1" k43 2 , 8
@ 3.08 , 18.20 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 4.333 GETS "@K XXX" k2a <MARK> ; F:_2770LNJZC
@ 5.00 , 18.20 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 4.333 GETS "@K XXX" k2a <MARK> ; F:_2770LNJZM
@ 7.85 , 1.40 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNJZU
@ 7.85 , 13.60 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 8.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNK02
@ 7.85 , 26.40 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNK0A
IF !WVISIBLE("prcli04")
  ACTIVATE k2c PRCLI04
ENDIF
READ kcb kdf <MARK> ; F:_2770LNK0I
RELEASE k2c PRCLI04
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNJZC   && @796
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Vende"
CH1 = M1
IF !EMPTY(M1)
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

PROCEDURE _2770LNJZM   && @87f
SELECT 4
SET TO TO "Vende"
CH2 = M2
IF !EMPTY(M2)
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

PROCEDURE _2770LNJZU   && @92f
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Vende"
CH1 = M1
SEEK CH1
SET k0a k1f
CMD3f k14 "rcliven" TO k21 k13 C_VENDE >= M1 .AND. C_VENDE <= M2
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNK02   && @a05
SELECT 4
USE
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Vende"
CH1 = M1
SEEK CH1
SET k0a k1f
CMD3f k14 "rcliven" GET k13 C_VENDE >= M1 .AND. C_VENDE <= M2
SET k0a k20
CLEAR kd5
RETURN

PROCEDURE _2770LNK0A   && @ada
CLEAR kd5
RETURN

PROCEDURE _2770LNK0I   && @aea
STORE SPACE(3) TO M1 , M2
SHOW GETS
