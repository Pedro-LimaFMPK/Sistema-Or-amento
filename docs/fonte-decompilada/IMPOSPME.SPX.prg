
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
IF !WEXIST("procpro2") .OR. UPPER(FX20("PROCPRO2")) == "PROCPRO2.PJX" .OR. UPPER(FX20("PROCPRO2")) == "PROCPRO2.SCX" .OR. UPPER(FX20("PROCPRO2")) == "PROCPRO2.MNX" .OR. UPPER(FX20("PROCPRO2")) == "PROCPRO2.PRG" .OR. UPPER(FX20("PROCPRO2")) == "PROCPRO2.FRX" .OR. UPPER(FX20("PROCPRO2")) == "PROCPRO2.QPR"
  DEFINE k2c PROCPRO2 k05 1.08 , 1.00 ke0 14.31 , 129.20 k40 "MS Sans Serif" , 8 k0d k42 , , , 0 , 255 , 255 kcc kcb k27 "Procura da Medida" kd7 ke1
  RELEASE k2c PROCPRO2 kca
ENDIF
IF WVISIBLE("procpro2")
  ACTIVATE k2c kdc PROCPRO2
ELSE
  ACTIVATE k2c kdb PROCPRO2
ENDIF
@ 1.85 , 47.60 k0d k42 0 , 0 , 0 , , , , SAY "Busca por Medida" k40 "Arial" , 14 k41 "BT"
@ 6.31 , 3.60 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 10.00 , 125.40 k44 1 k43 1 , 8
@ 7.08 , 6.60 GET LAP k0e 1 k40 "Arial" , 12 k41 "B" ke0 1.350 , 16.625 , 2.000 GETS "@*HN \<Largura;\<Altura;\<Profundidade;\<Saída" k2a <MARK> ; F:_2770LO35T
IF !WVISIBLE("procpro2")
  ACTIVATE k2c PROCPRO2
ENDIF
READ kcb
RELEASE k2c PROCPRO2
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LO35T   && @473
SET k0f k20
CLEAR kd5
RETURN
IF LAP = 4
  RETURN
ENDIF
IF LAP = 1
  XX = 0
  LP4 = " "
  DO WHILE LP4 <> "s" 189
    STORE SPACE(3) TO m.COD
    DO "impospla.spr"
    IF EMPTY(m.COD) .OR. XX = 1
      LP4 = "s"
      LOOP
    ENDIF
  ENDDO
  DO "estola.prg"
ENDIF
IF LAP = 2
  XX = 0
  LP4 = " "
  DO WHILE LP4 <> "s" 363
    STORE SPACE(3) TO m.COD
    DO "impospal.spr"
    IF EMPTY(m.COD) .OR. XX = 1
      LP4 = "s"
      LOOP
    ENDIF
  ENDDO
  DO "estoal.prg"
ENDIF
IF LAP = 3
  XX = 0
  LP4 = " "
  DO WHILE LP4 <> "s" 537
    STORE SPACE(3) TO m.COD
    DO "impospro.spr"
    IF EMPTY(m.COD) .OR. XX = 1
      LP4 = "s"
      LOOP
    ENDIF
  ENDDO
  DO "estopro.prg"
ENDIF
ked k21 = 19
SHOW GETS
