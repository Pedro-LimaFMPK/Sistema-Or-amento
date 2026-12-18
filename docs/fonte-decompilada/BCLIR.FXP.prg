
PROCEDURE MAIN   && @1e
PUBLIC m.R , m.COD , m.XCOD
SELECT 9
SET TO TO "Orc"
MCOD = SPACE(20)
m.COD = SPACE(20)
DO "clinomr.spr"
m.R = RECNO()
CMD09 GETS k24 k13 FLAG = "S" k11 A02 kcc = "Orçto." , ADT kcc = "Dt.Emissão" , A03A kcc = "Refer." , A03 kcc = " Descrição " , CLI kcc = " Cliente " , A04 kcc = " Qtde." GET kd2 SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 2
SHOW GETS

PROCEDURE _RD   && @1c3
ked k21 = 2
SHOW GETS
RETURN
