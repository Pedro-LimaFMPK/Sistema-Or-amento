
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
IF !WEXIST("prlista1") .OR. UPPER(FX20("PRLISTA1")) == "PRLISTA1.PJX" .OR. UPPER(FX20("PRLISTA1")) == "PRLISTA1.SCX" .OR. UPPER(FX20("PRLISTA1")) == "PRLISTA1.MNX" .OR. UPPER(FX20("PRLISTA1")) == "PRLISTA1.PRG" .OR. UPPER(FX20("PRLISTA1")) == "PRLISTA1.FRX" .OR. UPPER(FX20("PRLISTA1")) == "PRLISTA1.QPR"
  DEFINE k2c PRLISTA1 k05 0.00 , 0.00 ke0 10.69 , 58.00 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kcb k27 "Lista de Preço (Geral)" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRLISTA1 kca
ENDIF
IF WVISIBLE("prlista1")
  ACTIVATE k2c kdc PRLISTA1
ELSE
  ACTIVATE k2c kdb PRLISTA1
ENDIF
@ 3.31 , 11.40 k0d k42 0 , 0 , 255 , , , , SAY "Orçamento Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 5.08 , 9.80 k0d k42 0 , 0 , 255 , , , , SAY "   Orçamento   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 0.92 , 19.00 k0d k42 0 , 0 , 255 , , , , SAY "Emissão da Lista " k40 "MS Sans Serif" , 8 k41 "BT"
@ 1.92 , 18.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 1.92 , 39.60 k41 "1" k43 2 , 8
@ 3.31 , 33.60 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 7.500 GETS "@K XXXXX" k2a <MARK> ; F:_2770LNWCS
@ 5.23 , 33.60 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 7.500 GETS "@K XXXXX" k2a <MARK> ; F:_2770LNWD3
@ 7.85 , 6.40 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNWDC
@ 7.85 , 24.40 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNWDK
@ 7.85 , 43.00 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNWDR
IF !WVISIBLE("prlista1")
  ACTIVATE k2c PRLISTA1
ENDIF
READ kcb
RELEASE k2c PRLISTA1
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNWCS   && @7ad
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
ELSE
  CLEAR kd5
  RETURN
ENDIF
SHOW GETS

PROCEDURE _2770LNWD3   && @8cb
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
ELSE
  CLEAR kd5
  RETURN
ENDIF

PROCEDURE _2770LNWDC   && @9b1
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
SET k0a k1f
CMD3f k14 "listap1" TO k21 k13 Faf(A02) >= Faf(M1) .AND. Faf(A02) <= Faf(M2)
SET k0a k20

PROCEDURE _2770LNWDK   && @a60
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
SET k0a k1f
CMD3f k14 "listap1" GET k13 Faf(A02) >= Faf(M1) .AND. Faf(A02) <= Faf(M2)
SET k0a k20

PROCEDURE _2770LNWDR   && @b0e
CLEAR kd5
RETURN
