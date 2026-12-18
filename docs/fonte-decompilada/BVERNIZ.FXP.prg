
PROCEDURE MAIN   && @1e
PUBLIC m.R
SELECT 5
SET TO TO "Cod"
m.R = RECNO()
CMD09 GETS k24 k11 COD kcc = "Código" , DESC kcc = "Descrição" GET SAY k25 ke3 kdf <MARK> ; F:_RD
SELECT 5
SET TO TO "Cod"
ked k21 = 1
SHOW GETS

PROCEDURE _RD   && @d1
MCOD = COD
ked k21 = 1
SHOW GETS
RETURN
