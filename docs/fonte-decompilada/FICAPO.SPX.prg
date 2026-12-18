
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
IF !WEXIST("horas") .OR. UPPER(FX20("HORAS")) == "HORAS.PJX" .OR. UPPER(FX20("HORAS")) == "HORAS.SCX" .OR. UPPER(FX20("HORAS")) == "HORAS.MNX" .OR. UPPER(FX20("HORAS")) == "HORAS.PRG" .OR. UPPER(FX20("HORAS")) == "HORAS.FRX" .OR. UPPER(FX20("HORAS")) == "HORAS.QPR"
  DEFINE k2c HORAS k05 0.00 , 0.00 ke0 27.85 , 98.40 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kd0 k27 "Horas para Fabricação" kca ke1
  RELEASE k2c HORAS kca
ENDIF
IF WVISIBLE("horas")
  ACTIVATE k2c kdc HORAS
ELSE
  ACTIVATE k2c kdb HORAS
ENDIF
@ 23.31 , 41.00 k0d k42 , , , 255 , 255 , 0 TO 26.69 , 57.40 k41 "16" k44 1 k43 1 , 8
@ 1.23 , 1.80 k0d k42 0 , 0 , 0 , 255 , 255 , 255 TO 2.85 , 96.40 k41 "16" k44 1 k43 1 , 8
@ 4.23 , 2.00 k0d k42 , , , 255 , 255 , 255 TO 19.54 , 94.20 k44 1 k43 2 , 8
@ 6.15 , 2.20 TO 6.15 , 94.20 k41 "1" k43 2 , 8
@ 4.69 , 18.60 SAY "Setor" k40 "Arial" , 8 k41 "BT"
@ 4.69 , 46.00 k0d k42 0 , 0 , 255 , , , , SAY "Qtde.Horas" k40 "Arial" , 8 k41 "BT"
@ 1.46 , 3.40 k0d k42 128 , 0 , 0 , , , , SAY "Informações para fabricação do produto por setor baseado em                unidades" k40 "Arial" , 9 k41 "BT"
@ 6.54 , 3.60 SAY "Guilhotina________________________:" k40 "Arial" , 8 k41 "T"
@ 4.23 , 43.60 TO 19.46 , 43.60 k43 2 , 8
@ 8.00 , 3.40 SAY "Off-Set__________________________:" k40 "Arial" , 8 k41 "T"
@ 7.69 , 2.20 TO 7.69 , 94.00 k41 "1" k43 1 , 8
@ 9.46 , 3.60 SAY "Verniz __________________________:" k40 "Arial" , 8 k41 "T"
@ 10.61 , 2.20 TO 10.61 , 94.00 k41 "1" k43 1 , 8
@ 9.15 , 2.20 TO 9.15 , 94.00 k41 "1" k43 1 , 8
@ 12.08 , 2.20 TO 12.08 , 94.00 k41 "1" k43 1 , 8
@ 15.00 , 2.20 TO 15.00 , 94.00 k41 "1" k43 1 , 8
@ 13.54 , 2.20 TO 13.54 , 94.00 k41 "1" k43 1 , 8
@ 16.46 , 2.20 TO 16.46 , 94.00 k41 "1" k43 1 , 8
@ 17.92 , 2.20 TO 17.92 , 94.00 k41 "1" k43 1 , 8
@ 10.92 , 3.80 SAY "Plástico _________________________:" k40 "Arial" , 8 k41 "T"
@ 12.38 , 4.00 SAY "Gofragem _______________________:" k40 "Arial" , 8 k41 "T"
@ 13.85 , 4.00 SAY "Hot Stamping_____________________:" k40 "Arial" , 8 k41 "T"
@ 15.31 , 4.00 SAY "Corte / Vinco_____________________:" k40 "Arial" , 8 k41 "T"
@ 16.77 , 3.60 SAY "Colagem_________________________:" k40 "Arial" , 8 k41 "T"
@ 18.23 , 4.00 SAY "Revisão / Empacotar_______________:" k40 "Arial" , 8 k41 "T"
@ 19.69 , 43.60 k0d k42 , , , 255 , 255 , 255 TO 22.00 , 94.20 k44 1 k43 2 , 8
@ 19.69 , 77.40 TO 22.00 , 77.40 k43 2 , 8
@ 20.31 , 45.40 k0d k42 255 , 0 , 0 , , , , SAY "Total Geral  ____________:" k40 "Arial" , 9 k41 "BT"
@ 4.69 , 62.20 k0d k42 0 , 128 , 0 , , , , SAY "Horas Acerto" k40 "Arial" , 8 k41 "BT"
@ 4.23 , 60.00 TO 19.46 , 60.00 k43 2 , 8
@ 6.46 , 63.20 k0d k42 0 , 128 , 0 , , , , SAY "////////////////////" k40 "Arial" , 8 k41 "T"
@ 18.15 , 63.20 k0d k42 0 , 128 , 0 , , , , SAY "////////////////////" k40 "Arial" , 8 k41 "T"
@ 4.69 , 79.80 k0d k42 255 , 0 , 0 , , , , SAY "Total Horas" k40 "Arial" , 8 k41 "BT"
@ 4.23 , 77.40 TO 19.46 , 77.40 k43 2 , 8
@ 12.31 , 63.20 k0d k42 0 , 128 , 0 , , , , SAY "////////////////////" k40 "Arial" , 8 k41 "T"
@ 23.92 , 43.40 GET SD k0e 1 k40 "Arial" , 9 k41 "B" ke0 1.867 , 9.667 , 0.667 GETS "@*HN \<Saída" k2a <MARK> ; F:_2770LO6F1
@ 1.46 , 76.00 k0d , k42 255 , 0 , 0 , 255 , 255 , 0 GET FICTEC.QTDE k0e " " k40 "Arial" , 9 k41 "B" ke0 1.000 , 6.167 GETS "@K 99999"
@ 6.54 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HGUI k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6I9
@ 8.00 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HOFF k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6IV
@ 8.00 , 65.00 k0d , k42 0 , 128 , 0 , 255 , 255 , 255 GET FICTEC.AOFF k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6KP
@ 9.46 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HVER k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6KV
@ 9.46 , 65.00 k0d , k42 0 , 128 , 0 , 255 , 255 , 255 GET FICTEC.AVER k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6L1
@ 10.92 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HPLA k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6M2
@ 10.92 , 65.00 k0d , k42 0 , 128 , 0 , 255 , 255 , 255 GET FICTEC.APLA k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6M9
@ 12.38 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HGO k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6MF
@ 13.85 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HHOT k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6NG
@ 13.85 , 65.00 k0d , k42 0 , 128 , 0 , 255 , 255 , 255 GET FICTEC.AHOT k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6NN
@ 15.31 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HCOR k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6NT
@ 15.31 , 65.00 k0d , k42 0 , 128 , 0 , 255 , 255 , 255 GET FICTEC.ACOR k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6RA
@ 16.77 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HCOL k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6RH
@ 16.77 , 65.00 k0d , k42 0 , 128 , 0 , 255 , 255 , 255 GET FICTEC.ACOL k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6RN
@ 18.23 , 48.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICTEC.HREV k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "@K 99:99" k2a <MARK> ; F:_2770LO6RU
@ 20.23 , 81.20 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.HTOT k40 "Arial" , 9 k41 "B" ke0 1.000 , 7.667
@ 6.54 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GGUI k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 8.00 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GOFF k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 9.46 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GVER k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 10.92 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GPLA k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 12.38 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GGO k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 13.85 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GHOT k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 15.31 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GCOR k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 16.77 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GCOL k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
@ 18.23 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GREV k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 GETS "99:99"
IF !WVISIBLE("horas")
  ACTIVATE k2c HORAS
ENDIF
READ kcb kd7 <MARK> ; F:_2770LO6SX
RELEASE k2c HORAS
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LO6F1   && @1c24
CLEAR kd5
RETURN

PROCEDURE _2770LO6I9   && @1c34
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6IV   && @1c70
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6KP   && @1cac
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6KV   && @1ce8
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6L1   && @1d24
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6M2   && @1d60
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6M9   && @1d9c
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6MF   && @1dd8
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6NG   && @1e14
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6NN   && @1e50
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6NT   && @1e8c
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6RA   && @1ec8
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6RH   && @1f04
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6RN   && @1f40
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6RU   && @1f7c
SELECT 7
DO "smh.prg"
SELECT 7
SHOW GETS

PROCEDURE _2770LO6SX   && @1fb8
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "HORAS" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc HORAS
  @ 20.23 , 81.20 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.HTOT k40 "Arial" , 9 k41 "B" ke0 1.000 , 7.667 , 0.000
  @ 6.54 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GGUI k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 8.00 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GOFF k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 9.46 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GVER k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 10.92 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GPLA k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 12.38 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GGO k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 13.85 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GHOT k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 15.31 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GCOR k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 16.77 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GCOL k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
  @ 18.23 , 82.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICTEC.GREV k40 "MS Sans Serif" , 8 ke0 1.000 , 6.600 , 0.000 GETS "99:99"
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
