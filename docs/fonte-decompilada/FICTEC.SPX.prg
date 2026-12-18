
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
IF !WEXIST("fictec") .OR. UPPER(FX20("FICTEC")) == "FICTEC.PJX" .OR. UPPER(FX20("FICTEC")) == "FICTEC.SCX" .OR. UPPER(FX20("FICTEC")) == "FICTEC.MNX" .OR. UPPER(FX20("FICTEC")) == "FICTEC.PRG" .OR. UPPER(FX20("FICTEC")) == "FICTEC.FRX" .OR. UPPER(FX20("FICTEC")) == "FICTEC.QPR"
  DEFINE k2c FICTEC k05 0.42 , 4.75 ke0 36.31 , 144.60 k40 "MS Sans Serif" , 8 k0d k42 , , , 0 , 0 , 255 kcc kcb k27 "Ficha Técnica do Produto" kca ke1
  RELEASE k2c FICTEC kca
ENDIF
IF WVISIBLE("fictec")
  ACTIVATE k2c kdc FICTEC
ELSE
  ACTIVATE k2c kdb FICTEC
ENDIF
@ 17.23 , 71.20 k0d k42 , , , 255 , 255 , 255 TO 24.62 , 124.20 k41 "16" k44 1 k43 1 , 8
@ 31.00 , 2.80 k0d k42 , , , 255 , 255 , 255 TO 35.77 , 124.00 k41 "16" k44 1 k43 1 , 8
@ 4.61 , 131.60 k0d k42 , , , 255 , 255 , 255 TO 29.31 , 142.60 k41 "16" k44 1 k43 1 , 8
@ 0.77 , 2.80 k0d k42 , , , 255 , 255 , 255 TO 2.77 , 124.00 k41 "16" k44 1 k43 1 , 8
@ 2.69 , 2.80 k0d k42 , , , 255 , 255 , 255 TO 9.31 , 107.00 k41 "16" k44 1 k43 1 , 8
@ 9.23 , 2.80 k0d k42 , , , 255 , 255 , 255 TO 16.08 , 124.00 k41 "16" k44 1 k43 1 , 8
@ 16.00 , 2.80 k0d k42 , , , 255 , 255 , 255 TO 25.61 , 59.00 k41 "16" k44 1 k43 1 , 8
@ 25.54 , 2.80 k0d k42 , , , 255 , 255 , 255 TO 29.15 , 124.00 k41 "16" k44 1 k43 1 , 8
@ 1.15 , 6.60 k0d k42 0 , 0 , 255 , , , , SAY "Código:" k40 "Arial" , 10 k41 "BT"
@ 1.15 , 39.00 k0d k42 0 , 0 , 255 , , , , SAY "Descrição.:" k40 "Arial" , 10 k41 "BT"
@ 4.61 , 4.40 k0d k42 0 , 0 , 255 , , , , SAY "Cores.................................................:" k40 "Arial" , 10 k41 "BT"
@ 6.15 , 4.60 k0d k42 0 , 0 , 255 , , , , SAY "Quebra..............................................:" k40 "Arial" , 10 k41 "BT"
@ 9.61 , 4.00 k0d k42 0 , 0 , 255 , , , , SAY "Código do Papel................................:" k40 "Arial" , 10 k41 "BT"
@ 11.31 , 4.20 k0d k42 0 , 0 , 255 , , , , SAY "Formato.............................................:" k40 "Arial" , 10 k41 "BT"
@ 11.31 , 61.20 k0d k42 0 , 0 , 255 , , , , SAY "X" k40 "Arial" , 10 k41 "BT"
@ 11.31 , 77.80 k0d k42 0 , 0 , 255 , , , , SAY "Gramatura :" k40 "Arial" , 10 k41 "BT"
@ 12.77 , 4.20 k0d k42 0 , 0 , 255 , , , , SAY "Contato..............................................:" k40 "Arial" , 10 k41 "BT"
@ 12.77 , 67.80 k0d k42 0 , 0 , 255 , , , , SAY "Formato :" k40 "Arial" , 10 k41 "BT"
@ 12.92 , 88.40 k0d k42 0 , 0 , 255 , , , , SAY "X" k40 "Arial" , 10 k41 "BT"
@ 16.38 , 4.60 k0d k42 0 , 0 , 255 , , , , SAY "Colagem  1=Não   2=Man   3=Autom :" k40 "Arial" , 10 k41 "BT"
@ 17.92 , 4.80 k0d k42 0 , 0 , 255 , , , , SAY "Hot Stamping...............1=sim  2=não:" k40 "Arial" , 10 k41 "BT"
@ 3.08 , 4.00 k0d k42 0 , 0 , 255 , , , , SAY "1= Mono Color    2= Bi Color..............:" k40 "Arial" , 10 k41 "BT"
@ 14.46 , 5.40 k0d k42 0 , 0 , 255 , , , , SAY "1= Plástico / 2= Verniz / 3=Ambos....:" k40 "Arial" , 10 k41 "BT"
@ 19.38 , 4.80 k0d k42 0 , 0 , 255 , , , , SAY "Corte Vinco..................1=sim  2=não:" k40 "Arial" , 10 k41 "BT"
@ 20.92 , 5.20 k0d k42 0 , 0 , 255 , , , , SAY "Relevo.........................1=sim  2=não:" k40 "Arial" , 10 k41 "BT"
@ 22.38 , 4.80 k0d k42 0 , 0 , 255 , , , , SAY "Dobragem....................1=sim  2=não:" k40 "Arial" , 10 k41 "BT"
@ 25.92 , 5.20 k0d k42 0 , 0 , 255 , , , , SAY "Empacotar...................1=sim  2=não:" k40 "Arial" , 10 k41 "BT"
@ 23.92 , 5.40 k0d k42 0 , 0 , 255 , , , , SAY "Gofragem....................1=sim  2=não:" k40 "Arial" , 10 k41 "BT"
@ 7.77 , 3.80 k0d k42 0 , 0 , 255 , , , , SAY "Formato do Corte...............................:" k40 "Arial" , 10 k41 "BT"
@ 7.77 , 61.20 k0d k42 0 , 0 , 255 , , , , SAY "X" k40 "Arial" , 10 k41 "BT"
@ 27.38 , 5.00 k0d k42 0 , 0 , 255 , , , , SAY "Código do Pacote.............................:" k40 "Arial" , 10 k41 "BT"
@ 29.08 , 2.80 k0d k42 , , , 255 , 255 , 255 TO 31.08 , 124.00 k41 "16" k44 1 k43 1 , 8
@ 29.46 , 5.20 k0d k42 0 , 0 , 255 , , , , SAY "Código do Fotolito............................:" k40 "Arial" , 10 k41 "BT"
@ 31.31 , 5.20 k0d k42 0 , 0 , 255 , , , , SAY "Código da Faca...:" k40 "Arial" , 10 k41 "BT"
@ 32.92 , 30.60 k0d k42 0 , 0 , 255 , , , , SAY "Nº de Facas na Folha..:" k40 "Arial" , 8 k41 "BT"
@ 32.92 , 69.20 k0d k42 0 , 0 , 255 , , , , SAY "Formato da Folha.........:" k40 "Arial" , 8 k41 "BT"
@ 32.92 , 100.60 k0d k42 0 , 0 , 255 , , , , SAY "X" k40 "Arial" , 8 k41 "BT"
@ 34.23 , 30.60 k0d k42 0 , 0 , 255 , , , , SAY "Medidas da Faca :" k40 "Arial" , 8 k41 "BT"
@ 34.31 , 52.60 k0d k42 0 , 0 , 255 , , , , SAY "Largura...:" k40 "Arial" , 8 k41 "BT"
@ 34.31 , 75.60 k0d k42 0 , 0 , 255 , , , , SAY "Altura...:" k40 "Arial" , 8 k41 "BT"
@ 34.31 , 96.40 k0d k42 0 , 0 , 255 , , , , SAY "Profundidade...:" k40 "Arial" , 8 k41 "BT"
@ 6.15 , 74.80 k0d k42 0 , 0 , 255 , , , , SAY "Qt.p/Folha..: " k40 "Arial" , 10 k41 "BT"
@ 4.46 , 80.20 k0d k42 0 , 0 , 255 , , , , SAY "Lamina:" k40 "Arial" , 10 k41 "BT"
@ 1.15 , 17.60 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A03A k0e " " k40 "Arial" , 10 k41 "B" ke0 1.000 , 7.333 GETS "@K"
@ 1.15 , 54.20 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A03 k0e " " k40 "Arial" , 10 k41 "B" ke0 1.000 , 54.333 GETS "@K"
@ 3.08 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.MB k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9"
@ 4.61 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A05 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 7.333 GETS "@K" k2a <MARK> ; F:_2770LNYXS
@ 4.46 , 91.60 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.LAMI k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 3.500 GETS "@K"
@ 6.15 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A06 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 5.833 GETS "@K"
@ 6.15 , 91.60 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.A07 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 3.500 GETS "@K"
@ 6.15 , 99.40 k0d , k42 , , , 255 , 255 , 255 GET FICTEC.A07A k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 3.500 GETS "@K"
@ 7.69 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.FC1 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 5.333 GETS "@K 999"
@ 7.77 , 64.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.FC2 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 5.333 GETS "@K 999"
@ 9.61 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A10 k0e " " k40 "Arial" , 10 k41 "B" ke0 1.000 , 7.167 GETS "@K" k2a <MARK> ; F:_2770LNYY8
@ 9.61 , 63.80 k0d k42 , , , 255 , 255 , 0 SAY FICTEC.PDS1 k40 "Arial" , 10 k41 "B" ke0 1.000 , 48.500
@ 11.23 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A11A k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 5.333 GETS "@K 999"
@ 11.23 , 64.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A11B k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 5.333 GETS "@K 999"
@ 11.23 , 94.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A12 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 3.833 GETS "@K 999" k2a <MARK> ; F:_2770LNYYS
@ 12.85 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A17A k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 8.667 GETS "@K"
@ 12.85 , 81.80 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A17B k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 4.500 GETS "@K"
@ 12.85 , 91.20 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.A17C k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 4.667 GETS "@K" k2a <MARK> ; F:_2770LNZ00
@ 14.46 , 53.20 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.PV k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.167 GETS "@K 9" k2a <MARK> ; F:_2770LNZ06
@ 16.38 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.X40 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LNZ0J
@ 17.92 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.HS k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LNZ0S
@ 19.46 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.X37 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LNZ10
@ 21.00 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.X38 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LNZ19
@ 22.54 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.X41 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LNZ1H
@ 24.08 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.GOFR k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LNZ1P
@ 25.92 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.X42 k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 1.333 GETS "@K 9" k2a <MARK> ; F:_2770LNZ1Y
@ 27.46 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.CODP k0e " " k40 "Arial" , 10 k41 "B" ke0 1.000 , 5.000 GETS "@K" k2a <MARK> ; F:_2770LNZ29
@ 27.46 , 61.60 k0d k42 , , , 255 , 255 , 0 SAY FICTEC.PDS2 k40 "Arial" , 10 k41 "B" ke0 1.000 , 49.833
@ 29.46 , 53.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.FOTOL k0e 0 k40 "Arial" , 10 k41 "B" ke0 1.000 , 20.000 GETS "@K"
@ 31.38 , 31.00 k0d , k42 0 , 0 , 0 , 255 , 255 , 255 GET FICTEC.CODF k0e " " k40 "Arial" , 10 k41 "B" ke0 1.000 , 6.833 GETS "@K" k2a <MARK> ; F:_2770LNZ2N
@ 31.38 , 41.60 k0d k42 , , , 255 , 255 , 0 SAY FICTEC.DESCF k40 "Arial" , 10 k41 "B" ke0 1.000 , 65.500
@ 5.77 , 134.40 GET X k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.400 , 0.769 GETS "@*BVN " + (FX16("\bmp\wztop.bmp", "BMP|ICO|PCT|ICN", "Where is wztop?")) + ";" + (FX16("\bmp\wzback.bmp", "BMP|ICO|PCT|ICN", "Where is wzback?")) + ";" + (FX16("\bmp\wznext.bmp", "BMP|ICO|PCT|ICN", "Where is wznext?")) + ";" + (FX16("\bmp\wzend.bmp", "BMP|ICO|PCT|ICN", "Where is wzend?")) + ";" + (FX16("\bmp\wznew.bmp", "BMP|ICO|PCT|ICN", "Where is wznew?")) + ";" + (FX16("\bmp\wzdelete.bmp", "BMP|ICO|PCT|ICN", "Where is wzdelete?")) k2a <MARK> ; F:_2770LNZ36
@ 22.61 , 134.60 GET L1 k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzlocate.bmp", "BMP|ICO|PCT|ICN", "Where is wzlocate?")) k2a <MARK> ; F:_2770LNZ3R
@ 26.23 , 134.60 GET CL k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNZ41
@ 18.08 , 74.00 GET DSS k0e 1 k40 "Arial" , 14 k41 "B" ke0 1.478 , 13.111 , 0.444 GETS "@*HN \<Desenho" k2a <MARK> ; F:_2770LNZ47
@ 32.92 , 55.20 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.NFACAS k40 "Arial" , 8 k41 "B" ke0 1.000 , 3.600 GETS "99"
@ 32.92 , 94.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FFORM1 k40 "Arial" , 8 k41 "B" ke0 1.000 , 4.000 GETS "999"
@ 32.92 , 103.40 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FFORM2 k40 "Arial" , 8 k41 "B" ke0 1.000 , 4.000 GETS "999"
@ 34.31 , 64.40 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FLARG k40 "Arial" , 8 k41 "B" ke0 1.000 , 6.600
@ 34.31 , 85.40 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FALT k40 "Arial" , 8 k41 "B" ke0 1.000 , 7.200
@ 34.31 , 114.60 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FPROF k40 "Arial" , 8 k41 "B" ke0 1.000 , 6.600
@ 21.31 , 84.20 GET OBS k0e 1 k40 "Arial" , 14 k41 "B" ke0 1.478 , 16.444 , 0.444 GETS "@*HN \<Observação" k2a <MARK> ; F:_2770LNZ4L
@ 18.08 , 99.40 GET DH k0e 1 k40 "Arial" , 14 k41 "B" ke0 1.478 , 13.111 , 0.444 GETS "@*HN \<Horas" k2a <MARK> ; F:_2770LNZ4Q
IF !WVISIBLE("fictec")
  ACTIVATE k2c FICTEC
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNZ4Y kdf <MARK> ; F:_2770LNZ4X
RELEASE k2c FICTEC
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNYXS   && @2be3
SELECT 7
IF !EMPTY(A05)
  REPLACE SN WITH 1
  IF SN = 1
    DO "tintaf.spr"
  ENDIF
ELSE
  REPLACE SN WITH 2
ENDIF

PROCEDURE _2770LNYY8   && @2c75
SELECT 7
MPAP = A10
MPCO = 0.00
MDES = " "
MFORMA1 = 0
MFORMA2 = 0
MGRAMA = 0
IF !EMPTY(A10)
  SELECT 2
  SET TO TO "Cod"
  SEEK MPAP
  IF EOF()
    WAIT k2c "!!! Não  Existe  !!!"
    SHOW GETS
    DO "bmater.prg"
    SELECT 2
    MCODIGO = COD
    SELECT 7
    REPLACE A10 WITH MCODIGO
    ked k21 = 11
  ELSE
    SELECT 2
    MPCO = PCOME
    MDES = DESC
    MFORMA1 = FORMA1
    MFORMA2 = FORMA2
    MGRAMA = GRAMA
    SELECT 7
    REPLACE PDS1 WITH MDES
    REPLACE A11A WITH MFORMA1
    REPLACE A11B WITH MFORMA2
    REPLACE A12 WITH MGRAMA
  ENDIF
ENDIF
SELECT 7
SHOW GETS

PROCEDURE _2770LNYYS   && @2ee1
PUBLIC MPCO , MDS
SELECT 7
IF !EMPTY(A05)
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A21)
    CH = A21
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A22 WITH 0.00
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A23)
    CH = A23
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A24 WITH 0.00
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A25)
    CH = A25
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A26 WITH 0.00
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A27)
    CH = A27
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A28 WITH 0.00
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A29)
    CH = A29
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A30 WITH 0.00
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A31)
    CH = A31
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A32 WITH 0.00
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A31B)
    CH = A31B
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A32A WITH 0.00
  MPCO = 0.00
  MDS = " "
  SELECT 7
  SET TO TO "Cod"
  IF !EMPTY(A31D)
    CH = A31D
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 7
  REPLACE A32B WITH 0.00
ENDIF
SHOW GETS
SELECT 7
MPAP = A10
MPCO = 0.00
MDES = " "
IF !EMPTY(A10)
  SELECT 2
  SET TO TO "Cod"
  SEEK MPAP
  MPCO = PCOME
  MDES = DESC
ENDIF
SELECT 7
REPLACE PDS1 WITH MDES
REPLACE A13 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZ00   && @368a
SELECT 7
REPLACE A17 WITH 0.00
REPLACE A35 WITH 0.00
SHOW GETS

PROCEDURE _2770LNZ06   && @36db
PUBLIC MCOD
IF PV = 1
  SELECT 7
  MCOD = Faf(TIPO)
  DO "plastf.spr"
  SELECT 7
  REPLACE A34 WITH 0.00 , APV WITH "P"
ENDIF
IF PV = 2
  SELECT 7
  MCOD = Faf(TIPO1)
  DO "verzitf.spr"
  SELECT 7
  REPLACE A33 WITH 0.00 , APV WITH "V"
ENDIF
IF PV = 3
  SELECT 7
  MCOD = Faf(TIPO)
  DO "plastf.spr"
  SELECT 7
  MCOD = Faf(TIPO1)
  DO "verzitf.spr"
  SELECT 7
  REPLACE APV WITH "*"
ENDIF
SHOW GETS

PROCEDURE _2770LNZ0J   && @3892
SELECT 7
SET TO TO "Cod"
REPLACE A40A WITH 0.00
SHOW GETS

PROCEDURE _2770LNZ0S   && @38da
SELECT 7
IF HS = 1
  DO "hotf.spr"
ELSE
  REPLACE HT1 WITH 0
  REPLACE A46 WITH SPACE(20)
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
  REPLACE A46A WITH 0.00 , A47 WITH 0.00 , DESCH WITH SPACE(40) , A44 WITH 0 , VEZ WITH 0
ENDIF
SHOW GETS

PROCEDURE _2770LNZ10   && @3a83
SELECT 7
SET TO TO "Cod"
IF X37 = 1
  REPLACE A37 WITH "S"
ENDIF
SELECT 7
IF X37 = 2
  REPLACE A37 WITH "N"
ENDIF
SELECT 7
REPLACE A37A WITH 0.00
SHOW GETS

PROCEDURE _2770LNZ19   && @3b33
SELECT 7
SET TO TO "Cod"
IF X38 = 1
  REPLACE A38 WITH "S"
ENDIF
IF X38 = 2
  REPLACE A38 WITH "N"
ENDIF
SELECT 7
REPLACE A38A WITH 0.00
SHOW GETS

PROCEDURE _2770LNZ1H   && @3bdc
SELECT 7
SET TO TO "Cod"
IF X41 = 2
  REPLACE A41A WITH 0.00
  REPLACE A41 WITH "N"
ENDIF
IF X41 = 1
  SELECT 7
  REPLACE A41 WITH "S"
ENDIF
SHOW GETS

PROCEDURE _2770LNZ1P   && @3c85
SELECT 7
SET TO TO "Cod"
IF GOFR = 2
  REPLACE GOFR1 WITH 0.00
ENDIF
IF GOFR = 1
  SELECT 2
  SET TO TO "Cod"
  CH = "*GF"
  SEEK CH
  MPCO = PCOME
  SELECT 7
  REPLACE GOFR1 WITH 0.00
ENDIF
SHOW GETS

PROCEDURE _2770LNZ1Y   && @3d74
SELECT 7
SET TO TO "Cod"
IF X42 = 2
  REPLACE CODP WITH SPACE(5)
  REPLACE PDS2 WITH SPACE(40)
  REPLACE A42A WITH 0.00
  REPLACE A42 WITH "N"
  ked k21 = 27
ENDIF
IF X42 = 1
  SELECT 2
  SET TO TO "Cod"
  SELECT 7
  REPLACE A42 WITH "S"
  REPLACE A42A WITH 0.00
  ked k21 = 26
ENDIF
SHOW GETS

PROCEDURE _2770LNZ29   && @3e8f
SELECT 7
MPAP = CODP
IF !EMPTY(CODP)
  SELECT 2
  SET TO TO "Cod"
  SEEK MPAP
  IF EOF()
    WAIT k2c "!!! Não  Existe  !!!"
    SHOW GETS
    DO "bmater.prg"
    SELECT 2
    MCODIGO = COD
    SELECT 7
    REPLACE CODP WITH MCODIGO
    ked k21 = 24
  ELSE
    SELECT 2
    MDESC = DESC
    MPCO = PCOME
    SELECT 7
    REPLACE PDS2 WITH MDESC
    REPLACE A42 WITH "S"
  ENDIF
ENDIF
SELECT 7
SHOW GETS

PROCEDURE _2770LNZ2N   && @4021
SELECT 7
MPAP = CODF
IF !EMPTY(CODF)
  SELECT 8
  SET TO TO "Cod"
  SEEK MPAP
  IF EOF()
    WAIT k2c "!!! Não  Existe  !!!"
    SHOW GETS
    DO "bfaca.prg"
    SELECT 8
    MCODIGO = COD
    SELECT 7
    REPLACE CODF WITH MCODIGO
    ked k21 = 28
  ELSE
    SELECT 8
    MDESC = PRODUTO
    MNFACAS = NFACA
    MFFORM1 = FORMA1
    MFFORM2 = FORMA2
    MFLARG = LARG
    MFALT = ALT
    MFPROF = PROF
    SELECT 7
    REPLACE DESCF WITH MDESC
    REPLACE NFACAS WITH MNFACAS
    REPLACE FFORM1 WITH MFFORM1
    REPLACE FFORM2 WITH MFFORM2
    REPLACE FLARG WITH MFLARG
    REPLACE FALT WITH MFALT
    REPLACE FPROF WITH MFPROF
  ENDIF
ENDIF
SELECT 7
SHOW GETS

PROCEDURE _2770LNZ36   && @42c9
SELECT 7
SET TO TO "Cod"
PUBLIC m.COD , MS
m.COD = SPACE(5)
DO kc9 62 615
CMD0c X = 1
GO k29
ked k21 = 2
CMD0c X = 2
CMD48 -1
IF F1e()
  WAIT k2c "Inicio do Arquivo"
ENDIF
ked k21 = 2
CMD0c X = 3
CMD48
IF EOF()
  WAIT k2c "Fim do Arquivo"
  CMD48 -1
ENDIF
ked k21 = 2
CMD0c X = 4
GO k36
ked k21 = 2
CMD0c X = 5
m.COD = SPACE(5)
MCOD = SPACE(5)
SELECT 7
IF VAL(NUME) = 0
  SELECT 7
  SET TO TO "Cod"
  GO k36
  m.COD = RIGHT(STR((VAL(A03A) + 100001), 6), 5)
  CMD06 k08
  REPLACE A03A WITH m.COD , PV WITH 2 , HS WITH 2 , X40 WITH 1 , X38 WITH 2 , X42 WITH 2 , X37 WITH 2
  REPLACE X39 WITH 2 , X41 WITH 2 , GOFR WITH 2 , APROVA WITH 2
ENDIF
ked k21 = 2
CMD0c X = 6
DO "deletaf.spr"
ked k21 = 2
CMD1c
SET TO TO "Cod"
SHOW GETS

PROCEDURE _2770LNZ3R   && @4600
PUBLIC m.R
SELECT 7
SET TO TO "Cod"
MCOD = SPACE(5)
DO "imporcf.spr"
m.R = RECNO()
CMD09 GETS k24 k11 A03A kcc = "Cód." , A03 kcc = " Descrição " GET kd2 SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 2
SHOW GETS

PROCEDURE _RD   && @46ea
ked k21 = 2
SHOW GETS
RETURN

PROCEDURE _2770LNZ41   && @4706
CLEAR kd5
RETURN

PROCEDURE _2770LNZ47   && @4716
SELECT 7
IF EMPTY(DES)
  CMD06 ke2 DES k15 "DESENHO.BMP"
ENDIF
DO "telaf.spr"
ked k21 = 2
SHOW GETS

PROCEDURE _2770LNZ4L   && @478f
DO "ficobs.spr"

PROCEDURE _2770LNZ4Q   && @47bb
SELECT 7
DO "ficapo.spr"
ked k21 = 2
SHOW GETS

PROCEDURE _2770LNZ4X   && @47ff
SELECT 7
GO k36
ked k21 = 2
SHOW GETS

PROCEDURE _2770LNZ4Y   && @4823
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "FICTEC" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc FICTEC
  @ 9.61 , 63.80 k0d k42 , , , 255 , 255 , 0 SAY FICTEC.PDS1 k40 "Arial" , 10 k41 "B" ke0 1.000 , 48.500 , 0.000
  @ 27.46 , 61.60 k0d k42 , , , 255 , 255 , 0 SAY FICTEC.PDS2 k40 "Arial" , 10 k41 "B" ke0 1.000 , 49.833 , 0.000
  @ 31.38 , 41.60 k0d k42 , , , 255 , 255 , 0 SAY FICTEC.DESCF k40 "Arial" , 10 k41 "B" ke0 1.000 , 65.500 , 0.000
  @ 32.92 , 55.20 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.NFACAS k40 "Arial" , 8 k41 "B" ke0 1.000 , 3.600 , 0.000 GETS "99"
  @ 32.92 , 94.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FFORM1 k40 "Arial" , 8 k41 "B" ke0 1.000 , 4.000 , 0.000 GETS "999"
  @ 32.92 , 103.40 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FFORM2 k40 "Arial" , 8 k41 "B" ke0 1.000 , 4.000 , 0.000 GETS "999"
  @ 34.31 , 64.40 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FLARG k40 "Arial" , 8 k41 "B" ke0 1.000 , 6.600 , 0.000
  @ 34.31 , 85.40 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FALT k40 "Arial" , 8 k41 "B" ke0 1.000 , 7.200 , 0.000
  @ 34.31 , 114.60 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICTEC.FPROF k40 "Arial" , 8 k41 "B" ke0 1.000 , 6.600 , 0.000
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
