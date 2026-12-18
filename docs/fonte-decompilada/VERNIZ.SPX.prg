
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
IF !WEXIST("verniz") .OR. UPPER(FX20("VERNIZ")) == "VERNIZ.PJX" .OR. UPPER(FX20("VERNIZ")) == "VERNIZ.SCX" .OR. UPPER(FX20("VERNIZ")) == "VERNIZ.MNX" .OR. UPPER(FX20("VERNIZ")) == "VERNIZ.PRG" .OR. UPPER(FX20("VERNIZ")) == "VERNIZ.FRX" .OR. UPPER(FX20("VERNIZ")) == "VERNIZ.QPR"
  DEFINE k2c VERNIZ k05 0.00 , 0.00 ke0 12.61 , 75.80 k40 "MS Sans Serif" , 8 k0d k42 , , , 128 , 128 , 0 kcc kcb k27 "Cadastro de Verniz" kca ke1
  RELEASE k2c VERNIZ kca
ENDIF
IF WVISIBLE("verniz")
  ACTIVATE k2c kdc VERNIZ
ELSE
  ACTIVATE k2c kdb VERNIZ
ENDIF
@ 0.85 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Código .............:" k40 "MS Sans Serif" , 10 k41 "BT"
@ 2.69 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Descrição ........:" k40 "MS Sans Serif" , 10 k41 "BT"
@ 4.54 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Preço m2  $ .....:" k40 "MS Sans Serif" , 10 k41 "BT"
@ 6.38 , 4.40 k0d k42 255 , 255 , 255 , , , , SAY "Preço Minimo $ :" k40 "MS Sans Serif" , 10 k41 "BT"
@ 8.85 , 0.40 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 8.85 , 63.40 k41 "1" k43 2 , 8
@ 4.77 , 63.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 8.92 , 63.20 k43 2 , 8
@ 4.77 , 63.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 4.77 , 75.20 k41 "1" k43 2 , 8
@ 0.92 , 29.20 GET MCOD k0e " " k40 "Times New Roman" , 9 k41 "B" ke0 1.000 , 2.800 GETS "@K XX" k2a <MARK> ; F:_2770LNLOJ
@ 2.85 , 28.60 GET VERNIZ.DESC k0e " " k40 "Times New Roman" , 8 k41 "B" ke0 1.000 , 45.200 GETS "@K"
@ 4.61 , 28.60 GET VERNIZ.PCOM2 k0e 0 k40 "Times New Roman" , 9 k41 "B" ke0 1.000 , 13.000 GETS "@K"
@ 6.46 , 28.60 GET VERNIZ.PCOMIN k0e 0 k40 "Times New Roman" , 9 k41 "B" ke0 1.000 , 13.000 GETS "@K"
@ 9.85 , 2.60 GET X k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 8.000 , 0.800 GETS "@*BHN " + (FX16("\bmp\wztop.bmp", "BMP|ICO|PCT|ICN", "Where is wztop?")) + ";" + (FX16("\bmp\wzback.bmp", "BMP|ICO|PCT|ICN", "Where is wzback?")) + ";" + (FX16("\bmp\wznext.bmp", "BMP|ICO|PCT|ICN", "Where is wznext?")) + ";" + (FX16("\bmp\wzend.bmp", "BMP|ICO|PCT|ICN", "Where is wzend?")) + ";" + (FX16("\bmp\wznew.bmp", "BMP|ICO|PCT|ICN", "Where is wznew?")) + ";" + (FX16("\bmp\wzdelete.bmp", "BMP|ICO|PCT|ICN", "Where is wzdelete?")) k2a <MARK> ; F:_2770LNLPC
@ 9.85 , 57.20 GET Y k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 7.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzlocate.bmp", "BMP|ICO|PCT|ICN", "Where is wzlocate?")) k2a <MARK> ; F:_2770LNLS1
@ 9.85 , 66.40 GET XS k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 7.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNLTP
@ 5.69 , 66.00 GET NF k0e 1 k40 "MS Sans Serif" , 8 ke0 2.923 , 7.600 , 0.800 GETS "@*BHN " + (FX16("\bmp\print.ico", "BMP|ICO|PCT|ICN", "Where is print?")) k2a <MARK> ; F:_2770LNLTV
IF !WVISIBLE("verniz")
  ACTIVATE k2c VERNIZ
ENDIF
READ kcb kdf <MARK> ; F:_2770LNLUH
RELEASE k2c VERNIZ
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNLOJ   && @b8c
IF EMPTY(MCOD)
  ked k21 = 5
  SHOW GETS
ENDIF
X = 0

PROCEDURE _2770LNLPC   && @bd8
SELECT 5
SET TO TO "Cod"
PUBLIC MCOD , MS , X
MCOD = COD
DO kc9 60 480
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
SELECT 5
SET TO TO "Cod"
GO k36
MR = VAL(COD) + 101
NR = STR(MR, 3)
SELECT 5
MCOD = RIGHT(NR, 2)
CMD06 k08
REPLACE COD WITH MCOD
CMD0c X = 6
DO "deleta.spr"
CMD1c
SELECT 5
SET TO TO "Cod"
MCOD = COD
ked k21 = 1
SHOW GETS

PROCEDURE _2770LNLS1   && @e44
PUBLIC m.R
SELECT 5
SET TO TO "Cod"
m.R = RECNO()
CMD09 GETS k24 k11 COD kcc = "Código" , DESC kcc = "Descrição" GET SAY k25 ke3 kdf <MARK> ; F:_RD
SELECT 5
SET TO TO "Cod"
ked k21 = 1
SHOW GETS

PROCEDURE _RD   && @ef7
MCOD = COD
ked k21 = 1
SHOW GETS
RETURN

PROCEDURE _2770LNLTP   && @f34
CLEAR kd5
RETURN

PROCEDURE _2770LNLTV   && @f44
DO "prverniz.spr"
ked k21 = 5
SHOW GETS

PROCEDURE _2770LNLUH   && @f83
SELECT 5
GO k29
MCOD = COD
ked k21 = 1
SHOW GETS
