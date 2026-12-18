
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
IF !WEXIST("prmat") .OR. UPPER(FX20("PRMAT")) == "PRMAT.PJX" .OR. UPPER(FX20("PRMAT")) == "PRMAT.SCX" .OR. UPPER(FX20("PRMAT")) == "PRMAT.MNX" .OR. UPPER(FX20("PRMAT")) == "PRMAT.PRG" .OR. UPPER(FX20("PRMAT")) == "PRMAT.FRX" .OR. UPPER(FX20("PRMAT")) == "PRMAT.QPR"
  DEFINE k2c PRMAT k05 0.00 , 0.00 ke0 10.69 , 32.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 0 , 255 kcc kcb k27 "Relatório de Materiais" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRMAT kca
ENDIF
IF WVISIBLE("prmat")
  ACTIVATE k2c kdc PRMAT
ELSE
  ACTIVATE k2c kdb PRMAT
ENDIF
@ 3.38 , 2.00 k0d k42 0 , 0 , 0 , , , , SAY " Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 4.85 , 2.00 k0d k42 0 , 0 , 0 , , , , SAY "   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 1.00 , 5.60 k0d k42 0 , 0 , 0 , , , , SAY "Por Ordem Código " k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.00 , 5.40 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 2.00 , 26.00 k41 "1" k43 2 , 8
@ 3.38 , 13.60 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 7.667 GETS "@K XXXXX" k2a <MARK> ; F:_2770LNL8R
@ 5.00 , 13.40 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 7.667 GETS "@K XXXXX" k2a <MARK> ; F:_2770LNL91
@ 7.85 , 0.60 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNL99
@ 7.85 , 12.60 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.692 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNL9H
@ 7.85 , 24.80 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNL9P
IF !WVISIBLE("prmat")
  ACTIVATE k2c PRMAT
ENDIF
READ kcb
RELEASE k2c PRMAT
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNL8R   && @76b
SELECT 2
USE
USE "Mater" GET "Mater"
SET TO TO "Cod"
CH1 = Faf(M1)
IF !EMPTY(CH1)
  SELECT 2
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

PROCEDURE _2770LNL91   && @84a
SELECT 2
SET TO TO "Cod"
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

PROCEDURE _2770LNL99   && @8fa
SELECT 2
USE
USE "Mater" GET "Mater"
SET TO TO "Cod"
CH1 = Faf(M1)
CH2 = Faf(M2)
SEEK CH1
SET k0a k1f
CMD3f k14 "mt" TO k21 k13 Faf(COD) >= CH1 .AND. Faf(COD) <= CH2
SET k0a k20

PROCEDURE _2770LNL9H   && @9cb
SELECT 2
USE
USE "Mater" GET "Mater"
SET TO TO "Cod"
CH1 = Faf(M1)
CH2 = Faf(M2)
SEEK CH1
SET k0a k1f
CMD3f k14 "mt" GET k13 Faf(COD) >= CH1 .AND. Faf(COD) <= CH2
SET k0a k20

PROCEDURE _2770LNL9P   && @a9b
CLEAR kd5
RETURN
