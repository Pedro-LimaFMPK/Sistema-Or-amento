
PROCEDURE MAIN   && @1e
PUBLIC m.R
SELECT 20
m.R = RECNO()
CMD09 GETS k24 k11 A02 kcc = "Pré-Orçto." , ADT kcc = "Dt.Emissão" , A03A kcc = "Refer." , A03 kcc = " Descrição " , CLI kcc = " Cliente " , A04 kcc = " Qtde." GET kd2 SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 2
SHOW GETS

PROCEDURE _RD   && @12c
ked k21 = 2
SHOW GETS
RETURN
