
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
IF !WEXIST("ficobs") .OR. UPPER(FX20("FICOBS")) == "FICOBS.PJX" .OR. UPPER(FX20("FICOBS")) == "FICOBS.SCX" .OR. UPPER(FX20("FICOBS")) == "FICOBS.MNX" .OR. UPPER(FX20("FICOBS")) == "FICOBS.PRG" .OR. UPPER(FX20("FICOBS")) == "FICOBS.FRX" .OR. UPPER(FX20("FICOBS")) == "FICOBS.QPR"
  DEFINE k2c FICOBS k05 0.00 , 0.00 ke0 18.15 , 98.00 k40 "MS Sans Serif" , 8 k0d k42 , , , 255 , 255 , 0 kcc kd0 k27 "Observação - Ficha Técnica" kca ke1
  RELEASE k2c FICOBS kca
ENDIF
IF WVISIBLE("ficobs")
  ACTIVATE k2c kdc FICOBS
ELSE
  ACTIVATE k2c kdb FICOBS
ENDIF
@ 13.54 , 37.00 k0d k42 , , , 255 , 0 , 0 TO 17.23 , 61.00 k41 "16" k44 1 k43 1 , 8
@ 14.61 , 48.20 k0d k42 255 , 255 , 255 , , , , SAY "Saída" k40 "Arial" , 12 k41 "BT"
@ 14.31 , 41.20 GET SD k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LO4R9
@ 1.46 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS1 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 2.54 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS2 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 3.61 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS3 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 4.69 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS4 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 5.77 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS5 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 6.85 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS6 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 7.92 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS7 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 9.00 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS8 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 10.08 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS9 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
@ 11.15 , 2.80 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.OBS10 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 90.400 GETS "@K"
IF !WVISIBLE("ficobs")
  ACTIVATE k2c FICOBS
ENDIF
READ kcb
RELEASE k2c FICOBS
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LO4R9   && @93b
CLEAR kd5
RETURN
