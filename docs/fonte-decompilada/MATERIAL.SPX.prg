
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
IF !WEXIST("mater") .OR. UPPER(FX20("MATER")) == "MATER.PJX" .OR. UPPER(FX20("MATER")) == "MATER.SCX" .OR. UPPER(FX20("MATER")) == "MATER.MNX" .OR. UPPER(FX20("MATER")) == "MATER.PRG" .OR. UPPER(FX20("MATER")) == "MATER.FRX" .OR. UPPER(FX20("MATER")) == "MATER.QPR"
  DEFINE k2c MATER k05 0.00 , 0.00 ke0 13.15 , 103.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kcb k27 "Cadastro de Material e Mão de Obra" kca ke1
  RELEASE k2c MATER kca
ENDIF
IF WVISIBLE("mater")
  ACTIVATE k2c kdc MATER
ELSE
  ACTIVATE k2c kdb MATER
ENDIF
@ 9.00 , 6.20 k0d k42 0 , 128 , 0 , 255 , 255 , 255 TO 12.00 , 95.60 k41 "16" k44 1 k43 2 , 8
@ 1.46 , 9.20 SAY "Código :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 1.46 , 36.00 k0d k42 , , , 255 , 255 , 255 SAY "Descrição :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.23 , 9.20 SAY "Unidade :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.23 , 47.60 k0d k42 , , , 255 , 255 , 255 SAY "Preço $  :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 3.85 , 9.20 k0d k42 0 , 0 , 0 , , , , SAY "Formato .. :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 3.85 , 29.20 k0d k42 0 , 0 , 0 , , , , SAY "X" k40 "MS Sans Serif" , 8 k41 "BT"
@ 3.85 , 48.20 k0d k42 0 , 0 , 0 , , , , SAY "Gramatura :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 9.54 , 11.00 GET X k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.400 , 2.000 GETS "@*BHN " + (FX16("\bmp\wztop.bmp", "BMP|ICO|PCT|ICN", "Where is wztop?")) + ";" + (FX16("\bmp\wzback.bmp", "BMP|ICO|PCT|ICN", "Where is wzback?")) + ";" + (FX16("\bmp\wznext.bmp", "BMP|ICO|PCT|ICN", "Where is wznext?")) + ";" + (FX16("\bmp\wzend.bmp", "BMP|ICO|PCT|ICN", "Where is wzend?")) + ";" + (FX16("\bmp\wznew.bmp", "BMP|ICO|PCT|ICN", "Where is wznew?")) + ";" + (FX16("\bmp\wzdelete.bmp", "BMP|ICO|PCT|ICN", "Where is wzdelete?")) k2a <MARK> ; F:_2770LNJ1E
@ 1.46 , 19.60 k0d , k42 , , , 255 , 255 , 255 GET MATER.COD k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 8.800 GETS "@K XXXXX"
@ 1.46 , 50.40 k0d , k42 , , , 255 , 255 , 255 GET MATER.DESC k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 49.400 GETS "@K!"
@ 3.77 , 23.20 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET MATER.FORMA1 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 4.000 GETS "@K 999"
@ 3.77 , 32.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET MATER.FORMA2 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 4.000 GETS "@K 999"
@ 3.77 , 63.60 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET MATER.GRAMA k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 4.600 GETS "@K 999"
@ 6.23 , 21.20 k0d , k42 , , , 255 , 255 , 255 GET MATER.UNID k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.400 GETS "@K"
@ 6.23 , 60.20 k0d , k42 , , , 255 , 255 , 255 GET MATER.PCOME k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "@K"
@ 9.54 , 84.80 GET L1 k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzlocate.bmp", "BMP|ICO|PCT|ICN", "Where is wzlocate?")) k2a <MARK> ; F:_2770LNJ1Z
@ 9.54 , 66.20 GET Y k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNJ2B
IF !WVISIBLE("mater")
  ACTIVATE k2c MATER
ENDIF
READ kcb
RELEASE k2c MATER
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNJ1E   && @ca8
SELECT 2
SET TO TO "Cod"
PUBLIC m.COD , MS
m.COD = SPACE(5)
DO kc9 62 412
CMD0c X = 1
GO k29
CMD0c X = 2
CMD48 -1
IF F1e()
  WAIT k2c kdb 2 "Inicio do Arquivo" + F20(13) + "NÃO EXISTE FICHA 0"
ENDIF
CMD0c X = 3
CMD48
IF EOF()
  WAIT k2c kdb 2 "Fim do Arquivo" + F20(13) + "Não EXISTE FICHA" + " posterior"
  CMD48 -1
ENDIF
CMD0c X = 4
GO k36
CMD0c X = 5
m.COD = SPACE(5)
SET TO TO "Cod"
CMD06 k08
CMD0c X = 6
DO "deleta.spr"
CMD1c
SET TO TO "Cod"
ked k21 = 7
SHOW GETS

PROCEDURE _2770LNJ1Z   && @e9e
PUBLIC m.R
SELECT 2
SET TO TO "Cod"
MCOD = SPACE(5)
DO "imposp.spr"
m.R = RECNO()
CMD09 GETS k24 k11 COD kcc = "Código" , GRAMA kcc = "Gramatura" , DESC kcc = "Descrição" , FORMA1 kcc = "Fm-1" , FORMA2 kcc = "Fm-2" , UNID kcc = "Unid." , PCOME kcc = " Preço  $ " GET SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 1
SHOW GETS

PROCEDURE _RD   && @1005
ked k21 = 1
SHOW GETS
RETURN

PROCEDURE _2770LNJ2B   && @1021
CLEAR kd5
RETURN
