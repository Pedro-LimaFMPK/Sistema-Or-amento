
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
IF !WEXIST("des") .OR. UPPER(FX20("DES")) == "DES.PJX" .OR. UPPER(FX20("DES")) == "DES.SCX" .OR. UPPER(FX20("DES")) == "DES.MNX" .OR. UPPER(FX20("DES")) == "DES.PRG" .OR. UPPER(FX20("DES")) == "DES.FRX" .OR. UPPER(FX20("DES")) == "DES.QPR"
  DEFINE k2c DES k05 0.00 , 0.00 ke0 25.31 , 75.20 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kd0 k27 "Desenho" kca ke1
  RELEASE k2c DES kca
ENDIF
IF WVISIBLE("des")
  ACTIVATE k2c kdc DES
ELSE
  ACTIVATE k2c kdb DES
ENDIF
@ 17.85 , 25.60 k0d k42 0 , 255 , 255 , 0 , 255 , 255 TO 22.92 , 49.60 k41 "16" k44 1 k43 1 , 8
@ 3.77 , 4.20 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 16.46 , 71.00 k41 "16" k44 1 k43 1 , 8
@ 4.92 , 8.20 SAY "Para Alterar o Desenho" k40 "MS Sans Serif" , 18 k41 "BT"
@ 7.77 , 8.20 SAY "Clique 2 vezes aqui ---> " k40 "MS Sans Serif" , 18 k41 "BT"
@ 18.77 , 28.60 GET SD k0e 1 k40 "MS Sans Serif" , 18 k41 "B" ke0 1.345 , 6.923 , 0.308 GETS "@*HN \<Saída" k2a <MARK> ; F:_2770LNU38
@ 8.15 , 65.00 k0d , k42 0 , 0 , 0 , 0 , 0 , 0 GET FICHAORC.DES k0e " " k40 "MS Sans Serif" , 18 ke0 1.000 , 1.250 GETS "@K" k2a <MARK> ; F:_2770LNU3E
@ 10.77 , 8.20 SAY "e Clique 2 vezes sobre" + F20(13) + "o Desenho." k40 "MS Sans Serif" , 18 k41 "BT" ke0 2.000 , 20.615 , 0.000
IF !WVISIBLE("des")
  ACTIVATE k2c DES
ENDIF
READ kcb
RELEASE k2c DES
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNU38   && @5d1
CLEAR kd5
RETURN

PROCEDURE _2770LNU3E   && @5e1
SELECT 1
ked k21 = 1
SHOW GETS
