
PROCEDURE MAIN   && @1e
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
CMD09 GETS k24 k13 FLAG = "S" k11 C_REDUZIDO kcc = "Reduzido" , C_COD kcc = "Cod." , C_NOME kcc = " Nome" , C_CGC kcc = "C. G. C. " , C_CIDADE kcc = " Municipio" GET kd2 SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 1
SHOW GETS

PROCEDURE _RD   && @1c9
ked k21 = 1
SHOW GETS
RETURN
