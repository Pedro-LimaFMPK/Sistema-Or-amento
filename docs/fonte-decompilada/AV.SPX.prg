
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
IF !WEXIST("div111") .OR. UPPER(FX20("DIV111")) == "DIV111.PJX" .OR. UPPER(FX20("DIV111")) == "DIV111.SCX" .OR. UPPER(FX20("DIV111")) == "DIV111.MNX" .OR. UPPER(FX20("DIV111")) == "DIV111.PRG" .OR. UPPER(FX20("DIV111")) == "DIV111.FRX" .OR. UPPER(FX20("DIV111")) == "DIV111.QPR"
  DEFINE k2c DIV111 k05 0.00 , 0.00 ke0 15.69 , 59.80 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 0 , 0 kcc kd0 k27 "....Senha Inválida" kca ke1
  RELEASE k2c DIV111 kca
ENDIF
IF WVISIBLE("div111")
  ACTIVATE k2c kdc DIV111
ELSE
  ACTIVATE k2c kdb DIV111
ENDIF
@ 11.54 , 23.80 k0d k42 , , , 255 , 255 , 255 TO 14.46 , 36.00 k41 "16" k44 1 k43 1 , 8
@ 5.23 , 8.00 k0d k42 , , , 255 , 255 , 0 TO 9.31 , 51.80 k44 1 k43 1 , 8
@ 6.85 , 10.40 SAY "Senha impostada não cadastrada." + F20(13) + "" + F20(13) + "" k40 "MS Sans Serif" , 6 k41 "BT" ke0 2.000 , 32.333 , 0.000
@ 2.08 , 6.00 k0d k42 255 , 255 , 255 , , , , SAY "Acesso não permitido............." k40 "MS Sans Serif" , 12 k41 "BT"
@ 12.15 , 25.60 GET SD k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.615 , 7.333 , 0.500 GETS "@*HN \<Saida" k2a <MARK> ; F:_2770LNXKH
IF !WVISIBLE("div111")
  ACTIVATE k2c DIV111
ENDIF
READ kcb
RELEASE k2c DIV111
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNXKH   && @524
CLEAR kd5
RETURN
