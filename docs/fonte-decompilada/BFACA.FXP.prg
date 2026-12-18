
PROCEDURE MAIN   && @1e
SET k0f k20
DO "impospme.spr"
IF LAP = 1
  XX = 0
  LP4 = " "
  DO WHILE LP4 <> "s" 180
    STORE 0.00 TO m.COD
    DO "impospla.spr"
    IF EMPTY(m.COD) .OR. XX = 1
      LP4 = "s"
      LOOP
    ENDIF
  ENDDO
  DO "estola.prg"
ENDIF
IF LAP = 2
  XX = 0
  LP4 = " "
  DO WHILE LP4 <> "s" 360
    STORE 0.00 TO m.COD
    DO "impospal.spr"
    IF EMPTY(m.COD) .OR. XX = 1
      LP4 = "s"
      LOOP
    ENDIF
  ENDDO
  DO "estoal.prg"
ENDIF
IF LAP = 3
  XX = 0
  LP4 = " "
  DO WHILE LP4 <> "s" 540
    STORE 0.00 TO m.COD
    DO "impospro.spr"
    IF EMPTY(m.COD) .OR. XX = 1
      LP4 = "s"
      LOOP
    ENDIF
  ENDDO
  DO "estopro.prg"
ENDIF
SHOW GETS
RETURN
