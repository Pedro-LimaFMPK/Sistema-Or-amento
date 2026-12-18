
PROCEDURE MAIN   && @1e

PROCEDURE ESTO   && @25
SET k0d TO 2
PUBLIC m.V1 , m.V2
STORE 0.00 TO m.V1 , m.V2
SELECT 4
SET TO TO "estoque4"
IF EOF()
  GO k29
ENDIF
CMD09 k24 k11 CODFAB kcc = "Cod. Fabric" GETS = "xxxxxxxxxxxxxxx" , DESC kcc = "Descr" GETS = "xxxxxxxxxx" , APLIC kcc = "Aplic" GETS = "xxxxxxxxxxxx" , SLDAT = INT(SLDAT) kcc = "Saldo" GETS = "999999" , VNDA kcc = "Pc. Venda" GETS = "99,999.99" , V1 = (INT((VNDA * 0.97) * 100) + 1) / 100 kcc = "P.Venda 3%" GETS = "99,999.99" , V2 = (INT((VNDA * 0.94) * 100) + 1) / 100 kcc = "P.Venda 6%" GETS = "99,999.99" , V3 = (INT((VNDA * 0.925) * 100) + 1) / 100 kcc = "P.Venda 7.5%" GETS = "99,999.99" , V4 = (INT((VNDA * 0.91) * 100) + 1) / 100 kcc = "P.Venda 9%" GETS = "99,999.99" , FABRIC kcc = "Fab" , CODR kcc = "Cd.Reduz" GET kd2 SAY k25 ke3 k27 "Consulta de Estoque"
RETURN

PROCEDURE EDR   && @327
SELECT 4
m.V1 = VNDA * 0.97
m.V2 = VNDA * 0.94
RETURN

PROCEDURE UPDTREC   && @38d
CMD34 CALLFROM
IF UPPER(Fd3()) = "ESTOQUE"
  IF CALLFROM = "W"
    m.RECHOLD = RECNO()
  ELSE
    m.RECHOLD = 0
  ENDIF
ENDIF
RETURN

PROCEDURE CLICOD   && @40b
SET k0d TO 2
PUBLIC m.V1 , m.V2
STORE 0.00 TO m.V1 , m.V2
SELECT 3
IF EOF()
  GO k29
ENDIF
CMD09 k24 k11 C_COD kcc = "Cod." , C_NOME kcc = " Razão Social" , C_CGC kcc = "C. G. C. " , C_ENDE kcc = " Endereþo Fiscal " , C_CIDADE kcc = " Municipio" GET kd2 SAY k25 ke3 k27 "Consulta de Cliente" kdf <MARK> ; F:_RD
ked k21 = 2
SHOW GETS
RETURN

PROCEDURE _RD   && @560
ked k21 = 2
SHOW GETS
RETURN

PROCEDURE CLIFOR   && @57c
SET k0d TO 2
PUBLIC m.V1 , m.V2
STORE 0.00 TO m.V1 , m.V2
SELECT 4
IF EOF()
  GO k29
ENDIF
CMD09 k24 k11 C_COD kcc = "Cod." , C_NOME kcc = " Razão Social" , C_CGC kcc = "C. G. C. " , C_ENDE kcc = " Endereþo Fiscal " , C_CIDADE kcc = " Municipio" GET kd2 SAY k25 ke3 k27 "Consulta de Fornecedor" kdf <MARK> ; F:_RD
ked k21 = 2
SHOW GETS
RETURN

PROCEDURE RECEB   && @6d4
SET k0d TO 2
PUBLIC m.V1 , m.V2
STORE 0.00 TO m.V1 , m.V2
SELECT 1
IF EOF()
  GO k29
ENDIF
CMD09 k24 k11 NDCTO kcc = "Documento" , CDCLI kcc = "Cod.Cli" , NOME kcc = " Razão Social" , DTEMIS kcc = " Emissão " , DTVCTO kcc = " Vencimento " , VALOR kcc = " Valor $ " , TITULO kcc = " Titulo Bco " , BANCO kcc = " Banco Oper. " , DTBAIXA kcc = " Data Receb. " , VLBAIXA kcc = " Valor Rec.$ " GET kd2 SAY k25 ke3 k27 "Consulta de Contas a Receber" kdf <MARK> ; F:_RD
ked k21 = 1
SHOW GETS
RETURN

PROCEDURE _RD   && @8d4
ked k21 = 1
SHOW GETS
RETURN

PROCEDURE PAGAR   && @8f0
SET k0d TO 2
PUBLIC m.V1 , m.V2
STORE 0.00 TO m.V1 , m.V2
SELECT 2
IF EOF()
  GO k29
ENDIF
CMD09 k24 k11 NDCTO kcc = "Documento" , CDFOR kcc = "Cod.Forn." , NOME kcc = " Razão Social" , DTEMIS kcc = " Emissão " , DTVCTO kcc = " Vencimento " , VALOR kcc = " Valor $ " , DTBAIXA kcc = " Data Pagto. " , VLBAIXA kcc = " Valor Pago $ " GET kd2 SAY k25 ke3 k27 "Consulta de Contas à Pagar " kdf <MARK> ; F:_RD
ked k21 = 1
SHOW GETS
RETURN

PROCEDURE _RD   && @aaf
ked k21 = 1
SHOW GETS
RETURN
