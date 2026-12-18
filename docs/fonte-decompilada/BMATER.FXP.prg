
PROCEDURE MAIN   && @1e
PUBLIC m.R
SELECT 2
SET TO TO "Cod"
MCOD = SPACE(5)
DO "imposp.spr"
m.R = RECNO()
CMD09 GETS k24 k11 COD kcc = "Código" , GRAMA kcc = "Gramatura" , DESC kcc = "Descrição" , FORMA1 kcc = "Fm-1" , FORMA2 kcc = "Fm-2" , UNID kcc = "Unid." , PCOME kcc = " Preço  $ " GET SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 1
SHOW GETS

PROCEDURE _RD   && @185
ked k21 = 1
SHOW GETS
RETURN
