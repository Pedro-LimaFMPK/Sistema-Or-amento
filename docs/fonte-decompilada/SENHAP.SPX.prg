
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
IF !WEXIST("senhas") .OR. UPPER(FX20("SENHAS")) == "SENHAS.PJX" .OR. UPPER(FX20("SENHAS")) == "SENHAS.SCX" .OR. UPPER(FX20("SENHAS")) == "SENHAS.MNX" .OR. UPPER(FX20("SENHAS")) == "SENHAS.PRG" .OR. UPPER(FX20("SENHAS")) == "SENHAS.FRX" .OR. UPPER(FX20("SENHAS")) == "SENHAS.QPR"
  DEFINE k2c SENHAS k05 0.00 , 0.00 ke0 14.77 , 67.20 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kcb k27 "Cadastro de Senhas" kca ke1
  RELEASE k2c SENHAS kca
ENDIF
IF WVISIBLE("senhas")
  ACTIVATE k2c kdc SENHAS
ELSE
  ACTIVATE k2c kdb SENHAS
ENDIF
@ 9.31 , 27.80 k0d k42 , , , 255 , 255 , 255 TO 13.15 , 39.40 k44 1 k43 1 , 8
@ 9.77 , 29.40 GET WL k0e 1 k40 "MS Sans Serif" , 8 ke0 2.846 , 8.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNXOT
@ 1.61 , 4.80 SAY "Senha de Acesso..................:" k40 "Arial" , 12 k41 "BT"
@ 4.38 , 5.00 SAY "Senha p/alterar Senha.........:" k40 "Arial" , 12 k41 "BT"
@ 1.46 , 48.40 k0d , k42 , , , 255 , 255 , 255 GET TABELA.T_AC1 k0e " " k40 "Arial" , 12 k41 "B" ke0 0.950 , 4.625 GETS "@K"
@ 4.38 , 48.40 k0d , k42 , , , 255 , 255 , 255 GET TABELA.T_AC2 k0e " " k40 "Arial" , 12 k41 "B" ke0 0.950 , 4.625 GETS "@K"
@ 7.92 , 0.40 TO 7.92 , 66.80 k41 "1" k43 1 , 8
IF !WVISIBLE("senhas")
  ACTIVATE k2c SENHAS
ENDIF
READ kdf <MARK> ; F:_2770LNXP5
RELEASE k2c SENHAS
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNXOT   && @5e2
CLEAR kd5
RETURN

PROCEDURE _2770LNXP5   && @5f2
SELECT 50
GO k29
SHOW GETS
ked k21 = 1
