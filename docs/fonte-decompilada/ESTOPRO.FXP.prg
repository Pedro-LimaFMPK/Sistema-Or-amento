
PROCEDURE MAIN   && @1e
ked k21 = 1
SELECT 8
IF EOF()
  GO k29
ENDIF
m.RECHOLD = RECNO()
DEFINE k2c BWIN k05 22 , 14.50 ke0 12 , 71
CMD09 k11 COD kcc = "Cod." , LARG kcc = "Largura" , ALT kcc = "Altura" , PROF kcc = "Profundidade" , PRODUTO kcc = "Produto" GET kd2 SAY k2c BWIN ke3 k27 "Cadastro de Itens (por Profundidade)" kdf <MARK> ; "W" ; F:UPDTREC k2a kd3 <MARK> ; "V" ; F:UPDTREC
SHOW GETS
ACTIVATE k2c BWIN
RELEASE k2c BWIN
RETURN

PROCEDURE UPDTREC   && @18c
CMD34 CALLFROM
SHOW GETS
IF UPPER(Fd3()) = "FACA"
  IF CALLFROM = "W"
    m.RECHOLD = RECNO()
    ked k21 = 10
    SHOW GETS
  ELSE
    m.RECHOLD = 0
    ked k21 = 10
    SHOW GETS
  ENDIF
ENDIF
RETURN
