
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
IF !WEXIST("cliorc") .OR. UPPER(FX20("CLIORC")) == "CLIORC.PJX" .OR. UPPER(FX20("CLIORC")) == "CLIORC.SCX" .OR. UPPER(FX20("CLIORC")) == "CLIORC.MNX" .OR. UPPER(FX20("CLIORC")) == "CLIORC.PRG" .OR. UPPER(FX20("CLIORC")) == "CLIORC.FRX" .OR. UPPER(FX20("CLIORC")) == "CLIORC.QPR"
  DEFINE k2c CLIORC k05 0.00 , 0.00 ke0 29.00 , 103.20 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kd0 k27 "Cadastro de Cliente" kca ke1
  RELEASE k2c CLIORC kca
ENDIF
IF WVISIBLE("cliorc")
  ACTIVATE k2c kdc CLIORC
ELSE
  ACTIVATE k2c kdb CLIORC
ENDIF
@ 26.54 , 63.40 k0d k42 , , , 255 , 255 , 255 TO 28.46 , 73.20 k44 1 k43 1 , 8
@ 26.61 , 11.20 k0d k42 , , , 255 , 255 , 255 TO 28.54 , 60.00 k44 1 k43 1 , 8
@ 1.46 , 2.80 k0d k42 0 , 0 , 255 , , , , SAY "Código" k40 "Times New Roman" , 10 k41 "BT"
@ 1.38 , 31.00 k0d k42 0 , 0 , 255 , , , , SAY "Nome" k40 "Times New Roman" , 10 k41 "BT"
@ 3.15 , 0.80 k0d k42 0 , 0 , 255 , , , , SAY "Endereço" k40 "Times New Roman" , 10 k41 "BT"
@ 3.08 , 82.20 k0d k42 0 , 0 , 255 , , , , SAY "Cep" k40 "Times New Roman" , 10 k41 "BT"
@ 4.92 , 3.00 k0d k42 0 , 0 , 255 , , , , SAY "Bairro" k40 "Times New Roman" , 10 k41 "BT"
@ 6.69 , 3.20 k0d k42 0 , 0 , 255 , , , , SAY "Cidade" k40 "Times New Roman" , 10 k41 "BT"
@ 6.77 , 68.40 k0d k42 0 , 0 , 255 , , , , SAY "Estado" k40 "Times New Roman" , 10 k41 "BT"
@ 10.61 , 5.00 k0d k42 0 , 0 , 255 , , , , SAY "Fone" k40 "Times New Roman" , 10 k41 "BT"
@ 12.61 , 2.00 k0d k42 0 , 0 , 255 , , , , SAY "Contato" k40 "Times New Roman" , 10 k41 "BT"
@ 12.61 , 41.80 k0d k42 0 , 0 , 255 , , , , SAY "Funcao" k40 "Times New Roman" , 10 k41 "BT"
@ 14.46 , 0.80 k0d k42 0 , 0 , 255 , , , , SAY "Reduzido" k40 "Times New Roman" , 10 k41 "BT"
@ 10.61 , 54.40 k0d k42 0 , 0 , 255 , , , , SAY "Fax" k40 "Times New Roman" , 10 k41 "BT"
@ 12.61 , 79.80 k0d k42 0 , 0 , 255 , , , , SAY "Vendedor" k40 "Times New Roman" , 10 k41 "BT"
@ 8.61 , 5.80 k0d k42 0 , 0 , 255 , , , , SAY "Cgc" k40 "Times New Roman" , 10 k41 "BT"
@ 8.61 , 53.40 k0d k42 0 , 0 , 255 , , , , SAY "Insc" k40 "Times New Roman" , 10 k41 "BT"
@ 14.38 , 65.20 k0d k42 0 , 0 , 255 , , , , SAY "Cond.Pgto." k40 "Times New Roman" , 10 k41 "BT"
@ 18.38 , 0.20 k0d k42 0 , 0 , 255 , , , , SAY "Cobrança" k40 "Times New Roman" , 10 k41 "BT"
@ 26.92 , 11.40 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY " Inicio    Anterior  Próximo    Fim       Inclui     Exclui" k40 "MS Sans Serif" , 8 k41 "T"
@ 26.92 , 65.40 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY "Saida" k40 "MS Sans Serif" , 8 k41 "T"
@ 26.46 , 78.20 k0d k42 , , , 255 , 255 , 255 TO 28.38 , 88.00 k44 1 k43 1 , 8
@ 26.85 , 79.00 k0d k42 255 , 0 , 0 , , , , SAY "Procura" k40 "MS Sans Serif" , 8 k41 "T"
@ 23.15 , 0.80 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 23.15 , 102.00 k41 "1" k43 2 , 8
@ 16.46 , 1.80 k0d k42 0 , 0 , 255 , , , , SAY "Entrega" k40 "Times New Roman" , 10 k41 "BT"
@ 20.54 , 0.00 k0d k42 0 , 0 , 255 , , , , SAY "Remessa p/" k40 "Times New Roman" , 10 k41 "BT"
@ 1.38 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_COD k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 5.750 GETS "@K"
@ 1.38 , 38.40 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_NOME k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 39.750 GETS "@K!"
@ 3.08 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_ENDE k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 39.750 GETS "@K"
@ 3.00 , 88.20 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_CEP k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 8.750 GETS "@K"
@ 4.85 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_BAIRRO k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 39.750 GETS "@K"
@ 6.61 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_CIDADE k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 19.750 GETS "@K"
@ 6.69 , 77.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_ESTADO k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 2.625 GETS "@K"
@ 8.54 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_CGC k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 18.750 GETS "@K XXX.XXX.XXX/XXXX-XX"
@ 8.54 , 59.80 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_INSC k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 14.750 GETS "@K"
@ 10.54 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_FONE k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 19.750 GETS "@K  "
@ 10.54 , 59.60 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_TELEX k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 16.375 GETS "@K"
@ 12.54 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_CONTATO k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 14.750 GETS "@K"
@ 12.54 , 50.40 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_FUNCAO k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 14.750 GETS "@K"
@ 12.54 , 91.40 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_VENDE k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 2.750 GETS "@K"
@ 14.38 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_REDUZIDO k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 21.750 GETS "@K!"
@ 14.31 , 78.40 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_PGTO k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 14.750 GETS "@K"
@ 16.38 , 12.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_LOCAL k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 39.750 GETS "@K"
@ 18.38 , 11.40 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_COBRA k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 39.750 GETS "@K"
@ 20.46 , 14.00 k0d , k42 , , , 255 , 255 , 255 GET CLIORC.C_REME k0e " " k40 "MS Sans Serif" , 10 k41 "B" ke0 1.000 , 39.750 GETS "@K"
@ 23.85 , 11.60 GET X k0e 1 k40 "MS Sans Serif" , 8 ke0 2.769 , 6.800 , 1.400 GETS "@*BHN " + (FX16("\bmp\wztop.bmp", "BMP|ICO|PCT|ICN", "Where is wztop?")) + ";" + (FX16("\bmp\wzback.bmp", "BMP|ICO|PCT|ICN", "Where is wzback?")) + ";" + (FX16("\bmp\wznext.bmp", "BMP|ICO|PCT|ICN", "Where is wznext?")) + ";" + (FX16("\bmp\wzend.bmp", "BMP|ICO|PCT|ICN", "Where is wzend?")) + ";" + (FX16("\bmp\wznew.bmp", "BMP|ICO|PCT|ICN", "Where is wznew?")) + ";" + (FX16("\bmp\wzdelete.bmp", "BMP|ICO|PCT|ICN", "Where is wzdelete?")) k2a <MARK> ; F:_2770LNJ8H
@ 24.00 , 63.40 GET X k0e 1 k40 "MS Sans Serif" , 8 ke0 2.538 , 9.800 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNJ8U
@ 23.92 , 78.20 GET Y k0e 1 k40 "MS Sans Serif" , 8 ke0 2.538 , 9.800 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzlocate.bmp", "BMP|ICO|PCT|ICN", "Where is wzlocate?")) k2a <MARK> ; F:_2770LNJ91
IF !WVISIBLE("cliorc")
  ACTIVATE k2c CLIORC
ENDIF
READ kcb
RELEASE k2c CLIORC
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNJ8H   && @18f5
SELECT 4
SET TO TO "cod"
PUBLIC m.COD , m.CGC
m.COD = SPACE(5)
m.CGC = SPACE(19)
DO kc9 81 415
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
DO "inclcli.spr"
CMD0c X = 6
DO "deleta.spr"
CMD1c
SET TO TO "cod"
ked k21 = 1
SHOW GETS

PROCEDURE _2770LNJ8U   && @1af8
CLEAR kd5
RETURN

PROCEDURE _2770LNJ91   && @1b08
SELECT 4
PUBLIC m.R , m.COD , m.XCOD
MCOD = SPACE(20)
m.COD = SPACE(20)
DO "clinom.spr"
SELECT 4
SET TO TO "NOME"
GO k29
CH = Faf(m.XCOD)
m.R = RECNO()
CMD09 GETS k24 k13 FLAG = "S" k11 C_REDUZIDO kcc = "Reduzido" , C_NOME kcc = " Nome" , C_COD kcc = "Cod." , C_CGC kcc = "C. G. C. " , C_ENDE kcc = " Endereþo Fiscal " , C_CIDADE kcc = " Municipio" GET kd2 SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 1
SHOW GETS

PROCEDURE _RD   && @1cd9
ked k21 = 1
SHOW GETS
RETURN
