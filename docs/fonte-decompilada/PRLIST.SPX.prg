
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
IF !WEXIST("prlista") .OR. UPPER(FX20("PRLISTA")) == "PRLISTA.PJX" .OR. UPPER(FX20("PRLISTA")) == "PRLISTA.SCX" .OR. UPPER(FX20("PRLISTA")) == "PRLISTA.MNX" .OR. UPPER(FX20("PRLISTA")) == "PRLISTA.PRG" .OR. UPPER(FX20("PRLISTA")) == "PRLISTA.FRX" .OR. UPPER(FX20("PRLISTA")) == "PRLISTA.QPR"
  DEFINE k2c PRLISTA k05 0.00 , 0.00 ke0 10.69 , 58.00 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Lista de Preço (Cliente)" kca SAY k12 FX16("\BMP\PRINT.ICO", "ICO", "Where is print?") ke1
  RELEASE k2c PRLISTA kca
ENDIF
IF WVISIBLE("prlista")
  ACTIVATE k2c kdc PRLISTA
ELSE
  ACTIVATE k2c kdb PRLISTA
ENDIF
@ 3.31 , 11.00 k0d k42 0 , 0 , 255 , , , , SAY " Cliente Inicial :" k40 "Times New Roman" , 10 k41 "BT"
@ 5.08 , 10.00 k0d k42 0 , 0 , 255 , , , , SAY "   Cliente   Final :" k40 "Times New Roman" , 10 k41 "BT"
@ 0.92 , 19.00 k0d k42 0 , 0 , 255 , , , , SAY "Emissão da Lista " k40 "MS Sans Serif" , 8 k41 "BT"
@ 1.92 , 18.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 1.92 , 39.60 k41 "1" k43 2 , 8
@ 3.31 , 29.80 k0d , k42 , , , 255 , 255 , 255 GET M1 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 9.500 GETS "@K XXXXXX" k2a <MARK> ; F:_2770LNL0Z
@ 5.23 , 29.80 k0d , k42 , , , 255 , 255 , 255 GET M2 k0e " " k40 "MS Sans Serif" , 8 k41 "B" ke0 1.000 , 9.500 GETS "@K XXXXXX" k2a <MARK> ; F:_2770LNL1C
@ 7.85 , 6.40 GET Y k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Imprimir" k2a <MARK> ; F:_2770LNL1M
@ 7.85 , 24.40 GET YV k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 9.333 , 0.667 GETS "@*HN \<Visor" k2a <MARK> ; F:_2770LNL1U
@ 7.85 , 43.00 GET T k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 5.833 , 0.667 GETS "@*HN \<Sair" k2a <MARK> ; F:_2770LNL21
IF !WVISIBLE("prlista")
  ACTIVATE k2c PRLISTA
ENDIF
READ kcb
RELEASE k2c PRLISTA
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNL0Z   && @79f
SELECT 1
USE
USE "FICHAORC" GET "FICHAORC"
SET TO TO "Cli"
CH1 = Faf(M1)
IF VAL(M1) <> 0
  SELECT 1
  A = VAL(M1) + 1000000
  B = STR(A, 7)
  C = SUBSTR(B, 2, 6)
  M1 = C
  SHOW GETS
  CH1 = M1
ELSE
  CLEAR kd5
  RETURN
ENDIF
SHOW GETS

PROCEDURE _2770LNL1C   && @8bd
SELECT 1
SET TO TO "Cli"
CH2 = Faf(M2)
IF !EMPTY(M2)
  A = VAL(M2) + 1000000
  B = STR(A, 7)
  C = SUBSTR(B, 2, 6)
  M2 = C
  SHOW GETS
  CH2 = M2
ELSE
  CLEAR kd5
  RETURN
ENDIF

PROCEDURE _2770LNL1M   && @9a3
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Cli"
SET k0a k1f
CMD3f k14 "listap" TO k21 k13 Faf(A01) >= Faf(M1) .AND. Faf(A01) <= Faf(M2)
SET k0a k20

PROCEDURE _2770LNL1U   && @a51
SELECT 1
USE
USE "fichaorc" GET "fichaorc"
SET TO TO "Cli"
SET k0a k1f
CMD3f k14 "listap" GET k13 Faf(A01) >= Faf(M1) .AND. Faf(A01) <= Faf(M2)
SET k0a k20

PROCEDURE _2770LNL21   && @afe
CLEAR kd5
RETURN
