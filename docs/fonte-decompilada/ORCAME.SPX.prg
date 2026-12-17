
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
IF !WEXIST("orcamen") .OR. UPPER(FX20("ORCAMEN")) == "ORCAMEN.PJX" .OR. UPPER(FX20("ORCAMEN")) == "ORCAMEN.SCX" .OR. UPPER(FX20("ORCAMEN")) == "ORCAMEN.MNX" .OR. UPPER(FX20("ORCAMEN")) == "ORCAMEN.PRG" .OR. UPPER(FX20("ORCAMEN")) == "ORCAMEN.FRX" .OR. UPPER(FX20("ORCAMEN")) == "ORCAMEN.QPR"
  DEFINE k2c ORCAMEN k05 0.42 , 4.75 ke0 36.38 , 140.80 k40 "MS Sans Serif" , 8 k0d k42 , , , 192 , 192 , 192 kcc kcb k27 "Orçamento de Produto" kca ke1
  RELEASE k2c ORCAMEN kca
ENDIF
IF WVISIBLE("orcamen")
  ACTIVATE k2c kdc ORCAMEN
ELSE
  ACTIVATE k2c kdb ORCAMEN
ENDIF
@ 26.69 , 128.80 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 29.69 , 140.00 k41 "16" k44 1 k43 1 , 8
@ 20.38 , 128.80 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 26.23 , 140.00 k41 "16" k44 1 k43 1 , 8
@ 31.31 , 121.40 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 35.46 , 140.40 k41 "16" k44 1 k43 1 , 8
@ 29.54 , 102.40 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 32.15 , 118.40 k41 "16" k44 1 k43 1 , 8
@ 1.92 , 128.80 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 19.61 , 140.00 k41 "16" k44 1 k43 1 , 8
@ 28.69 , 77.00 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 32.92 , 99.80 k41 "16" k44 1 k43 1 , 8
@ 20.31 , 75.80 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 24.08 , 118.60 k44 1 k43 2 , 8
@ 19.92 , 1.00 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 21.92 , 68.20 k44 1 k43 2 , 8
@ 22.00 , 6.80 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 24.08 , 57.60 k41 "16" k44 1 k43 2 , 8
@ 9.77 , 11.20 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 12.77 , 116.40 k41 "16" k44 1 k43 2 , 8
@ 13.00 , 8.40 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 16.61 , 118.40 k41 "16" k44 1 k43 2 , 8
@ 4.38 , 1.00 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 9.62 , 126.40 k44 1 k43 2 , 8
@ 0.08 , 1.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 4.23 , 125.40 k41 "16" k44 1 k43 2 , 8
@ 16.69 , 0.60 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 19.77 , 49.80 k44 1 k43 2 , 8
@ 0.69 , 29.60 k0d k42 0 , 0 , 255 , , , , SAY "Cliente :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 0.69 , 104.40 k0d k42 0 , 0 , 255 , , , , SAY "Data:" + F20(13) + "" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.46 , 3.00 k0d k42 0 , 0 , 255 , , , , SAY "Referencia.:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 2.46 , 45.80 k0d k42 0 , 0 , 255 , , , , SAY "Descrição.:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 0.69 , 3.00 k0d k42 0 , 0 , 128 , , , , SAY "Orçamento.:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 5.00 , 26.40 k0d k42 0 , 0 , 255 , , , , SAY "Quantidade :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 5.00 , 58.40 k0d k42 0 , 0 , 255 , , , , SAY "Côres :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 5.00 , 82.00 k0d k42 0 , 0 , 255 , , , , SAY "Quebra :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.38 , 26.40 k0d k42 0 , 0 , 255 , , , , SAY "Qt.p/Folha..: " k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.38 , 63.20 k0d k42 0 , 0 , 255 , , , , SAY "Qt.Pedaços :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.38 , 95.60 k0d k42 0 , 0 , 255 , , , , SAY "Qt.Fl.Inteira :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 10.08 , 12.80 k0d k42 0 , 0 , 255 , , , , SAY "Cod.Papel :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 11.46 , 12.80 k0d k42 0 , 0 , 255 , , , , SAY "Formato .. :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 11.46 , 35.00 k0d k42 0 , 0 , 255 , , , , SAY "X" k40 "MS Sans Serif" , 8 k41 "BT"
@ 11.46 , 49.80 k0d k42 0 , 0 , 255 , , , , SAY "Gramatura :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 11.46 , 81.60 k0d k42 0 , 0 , 255 , , , , SAY "Valor $ :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 13.46 , 10.40 k0d k42 0 , 0 , 255 , , , , SAY "Arte Final  ..:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 13.46 , 47.00 k0d k42 0 , 0 , 255 , , , , SAY "Composição :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 13.46 , 83.60 k0d k42 0 , 0 , 255 , , , , SAY "Fotolito..... :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 16.77 , 2.00 k0d k42 0 , 0 , 255 , , , , SAY "Contato :" k40 "Times New Roman" , 12 k41 "BT"
@ 14.92 , 10.40 k0d k42 0 , 0 , 255 , , , , SAY "Montagem...:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 14.92 , 47.00 k0d k42 0 , 0 , 255 , , , , SAY "Copiagem ...:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 14.92 , 83.20 k0d k42 0 , 0 , 255 , , , , SAY "Impressão...:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.92 , 48.20 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 6.92 , 51.40 k41 "1" k43 4 , 8
@ 18.31 , 3.20 k0d k42 0 , 0 , 255 , , , , SAY "Formato :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 18.46 , 21.40 k0d k42 0 , 0 , 255 , , , , SAY "X" k40 "MS Sans Serif" , 8 k41 "BT"
@ 20.85 , 78.40 k0d k42 0 , 0 , 255 , , , , SAY "Corte Guilhotina ....:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 16.69 , 59.20 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 19.85 , 124.80 k44 1 k43 2 , 8
@ 20.31 , 1.80 k0d k42 0 , 0 , 255 , , , , SAY "Colagem  1=Não   2=Man   3=Autom :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 22.46 , 78.40 k0d k42 0 , 0 , 255 , , , , SAY "Carreto :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 22.38 , 10.40 k0d k42 0 , 0 , 255 , , , , SAY "Hot Stamping  1=sim   2=não:" k40 "MS Sans Serif" , 10 k41 "BT"
@ 1.08 , 127.20 k0d k42 0 , 0 , 128 , 0 , 0 , 128 TO 30.38 , 127.20 k43 4 , 8
@ 4.69 , 4.20 SAY "1) Mono Color " k40 "MS Sans Serif" , 8 k41 "BT"
@ 6.15 , 4.20 SAY "2) Bi Color" k40 "MS Sans Serif" , 8 k41 "BT"
@ 4.38 , 23.80 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 9.54 , 23.80 k43 2 , 8
@ 16.92 , 61.20 k0d k42 0 , 0 , 255 , , , , SAY "0=Não / 1=Plástico / 2=Verniz / 3=Ambos :" k40 "MS Sans Serif" , 10 k41 "BT"
@ 30.08 , 127.40 k0d k42 0 , 0 , 128 , 0 , 0 , 128 TO 30.08 , 140.80 k41 "1" k43 4 , 8
@ 24.23 , 1.20 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 36.08 , 75.00 k41 "16" k44 1 k43 2 , 8
@ 26.15 , 16.80 k0d k42 0 , 0 , 255 , , , , SAY "Chapa Corte Vinco $:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 24.77 , 11.20 k0d k42 0 , 0 , 255 , , , , SAY "Corte Vinco 1=sim  2=não:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 27.38 , 15.60 k0d k42 0 , 0 , 255 , , , , SAY "Relevo  1=sim  2=não:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 28.69 , 31.00 k0d k42 0 , 0 , 255 , , , , SAY "Cliche $:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 30.00 , 12.20 k0d k42 0 , 0 , 255 , , , , SAY "Dobragem  1=sim  2=não:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 33.08 , 12.40 k0d k42 0 , 0 , 255 , , , , SAY "Empacotar 1=sim  2=não:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 31.31 , 13.60 k0d k42 0 , 0 , 255 , , , , SAY "Gofragem 1=sim  2=não:" k40 "MS Sans Serif" , 8 k41 "BT"
@ 1.08 , 127.40 k0d k42 0 , 0 , 128 , 0 , 0 , 128 TO 1.08 , 140.80 k41 "1" k43 4 , 8
@ 26.08 , 82.40 k0d k42 255 , 0 , 0 , 255 , 255 , 255 TO 28.15 , 124.80 k41 "16" k44 1 k43 2 , 8
@ 26.46 , 85.40 k0d k42 0 , 0 , 128 , , , , SAY "Data de Entrega  :" k40 "MS Sans Serif" , 10 k41 "BT"
@ 8.15 , 26.60 k0d k42 0 , 0 , 255 , , , , SAY "Formato do Corte :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 8.15 , 57.00 k0d k42 0 , 0 , 255 , , , , SAY "X" k40 "MS Sans Serif" , 8 k41 "BT"
@ 34.46 , 2.80 k0d k42 0 , 0 , 255 , , , , SAY "Cod.Pacote :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 32.69 , 1.20 k0d k42 255 , 0 , 0 , 255 , 0 , 0 TO 32.69 , 74.60 k41 "1" k43 2 , 8
@ 33.23 , 80.80 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 35.85 , 96.80 k41 "16" k44 1 k43 1 , 8
@ 33.31 , 102.40 k0d k42 255 , 255 , 255 , 255 , 255 , 255 TO 35.92 , 118.40 k41 "16" k44 1 k43 1 , 8
@ 31.92 , 123.00 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY "Pré-Orçto Nº" k40 "Arial" , 10 k41 "BT"
@ 18.31 , 70.60 k0d k42 0 , 0 , 255 , , , , SAY "1=" k40 "MS Sans Serif" , 10 k41 "BT"
@ 18.38 , 96.60 k0d k42 0 , 0 , 255 , , , , SAY "2=" k40 "MS Sans Serif" , 10 k41 "BT"
@ 5.00 , 107.40 k0d k42 0 , 0 , 255 , , , , SAY "Lamina :" k40 "MS Sans Serif" , 8 k41 "BT"
@ 0.77 , 18.00 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A02 k40 "MS Sans Serif" , 8 ke0 1.000 , 8.800 GETS "99999"
@ 0.77 , 39.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.A01 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 7.400 GETS "@K XXXXXX" k2a <MARK> ; F:_2770LNHAD
@ 0.77 , 49.20 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.CLI k40 "MS Sans Serif" , 8 ke0 1.000 , 51.400
@ 0.77 , 111.20 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.ADT k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 10.200 GETS "@K 99/99/99"
@ 2.46 , 20.20 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.A03A k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 8.800 GETS "@K"
@ 2.46 , 60.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.A03 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 55.000 GETS "@K"
@ 7.85 , 10.00 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.MB k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 4.000 GETS "@K 9"
@ 5.00 , 42.60 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A04 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 10.200 GETS "@K" k2a <MARK> ; F:_2770LNHBQ
@ 5.00 , 67.60 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A05 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 8.800 GETS "@K" k2a <MARK> ; F:_2770LNHCO
@ 5.00 , 92.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A06 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 7.000 GETS "@K"
@ 5.00 , 117.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.LAMI k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 3.800 GETS "@K 999"
@ 6.54 , 42.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A07 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 4.200 GETS "@K"
@ 6.54 , 52.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A07A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 4.200 GETS "@K" k2a <MARK> ; F:_2770LNHDB
@ 6.54 , 79.40 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A08 k40 "MS Sans Serif" , 8 ke0 1.000 , 9.600
@ 6.54 , 112.00 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A09 k40 "MS Sans Serif" , 8 ke0 1.000 , 10.200
@ 8.08 , 48.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.FC1 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.400 GETS "@K 999"
@ 8.15 , 60.60 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.FC2 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.400 GETS "@K 999"
@ 10.08 , 26.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A10 k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 6.000 GETS "@K" k2a <MARK> ; F:_2770LNHEQ
@ 10.08 , 35.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.PDS1 k40 "MS Sans Serif" , 8 ke0 1.000 , 63.200
@ 11.38 , 26.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A11A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.400 GETS "@K 999"
@ 11.46 , 38.60 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A11B k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 6.400 GETS "@K 999"
@ 11.46 , 65.20 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A12 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 4.600 GETS "@K 999" k2a <MARK> ; F:_2770LNHFM
@ 11.46 , 92.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A13 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200
@ 13.54 , 26.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A14 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "@K"
@ 13.54 , 63.20 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A15 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "@K"
@ 13.54 , 98.60 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A16 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "@K"
@ 15.08 , 26.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A18 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "@K" k2a <MARK> ; F:_2770LNHHN
@ 15.08 , 63.20 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A19 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "999,999.99"
@ 15.08 , 98.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A20 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 GETS "999,999.99"
@ 17.08 , 15.20 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A17A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 10.400 GETS "@K"
@ 18.38 , 14.80 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A17B k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 5.400 GETS "@K"
@ 18.38 , 24.20 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A17C k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 5.600 GETS "@K" k2a <MARK> ; F:_2770LNHJ6
@ 18.38 , 32.60 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A17 k40 "MS Sans Serif" , 8 ke0 1.000 , 14.800 GETS "999,999.99"
@ 17.15 , 119.60 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.PV k0e 0 k40 "MS Sans Serif" , 8 ke0 0.923 , 2.600 GETS "@K 9" k2a <MARK> ; F:_2770LNHJO
@ 18.46 , 74.60 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A33 k40 "MS Sans Serif" , 8 ke0 1.000 , 16.000 GETS "99,999,999.99"
@ 18.46 , 100.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A34 k40 "MS Sans Serif" , 8 ke0 1.000 , 16.400 GETS "99,999,999.99"
@ 20.46 , 46.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.X40 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 1.600 GETS "@K 9" k2a <MARK> ; F:_2770LNHKG
@ 20.46 , 53.20 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A40A k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 13.000 GETS "@K"
@ 22.54 , 51.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.HS k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 1.600 GETS "@K 9" k2a <MARK> ; F:_2770LNHL0
@ 20.85 , 102.60 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A35 k40 "MS Sans Serif" , 8 ke0 1.000 , 13.000 GETS "999,999.99"
@ 22.54 , 89.00 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A43 k40 "MS Sans Serif" , 8 ke0 1.000 , 14.400 GETS "999,999.99"
@ 24.85 , 42.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.X37 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 2.000 GETS "@K 9" k2a <MARK> ; F:_2770LNHLM
@ 24.85 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A37A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 GETS "999,999.99"
@ 26.15 , 42.60 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A36 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 16.400 GETS "@K 999,999.99" k2a <MARK> ; F:_2770LNHM6
@ 27.46 , 42.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.X38 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 2.000 GETS "@K 9" k2a <MARK> ; F:_2770LNHMG
@ 27.46 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A38A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 GETS "999,999.99"
@ 28.77 , 42.60 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.A39 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 16.400 GETS "@K" k2a <MARK> ; F:_2770LNHMZ
@ 30.15 , 42.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.X41 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 2.000 GETS "@K 9" k2a <MARK> ; F:_2770LNHN9
@ 30.15 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A41A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 GETS "999,999.99"
@ 31.46 , 42.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.GOFR k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 2.000 GETS "@K 9" k2a <MARK> ; F:_2770LNHNQ
@ 31.46 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.GOFR1 k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 GETS "999,999.99"
@ 33.23 , 42.40 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.X42 k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 2.000 GETS "@K 9" k2a <MARK> ; F:_2770LNHO7
@ 33.23 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A42A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 GETS "999,999.99"
@ 34.54 , 19.00 k0d , k42 , , , 255 , 255 , 255 GET FICHAORC.CODP k0e " " k40 "MS Sans Serif" , 8 ke0 1.000 , 4.600 GETS "@K" k2a <MARK> ; F:_2770LNHOP
@ 34.54 , 25.60 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.PDS2 k40 "MS Sans Serif" , 8 ke0 1.000 , 47.000
@ 26.69 , 111.80 k0d , k42 0 , 0 , 255 , 255 , 255 , 255 GET FICHAORC.ENTREGA k0e 0 k40 "MS Sans Serif" , 8 ke0 1.000 , 10.200 GETS "@K 99/99/99"
@ 29.31 , 78.80 GET CF k0e 1 k40 "Times New Roman" , 12 k41 "B" ke0 1.900 , 13.714 , 0.571 GETS "@*HN \<Custo Final" k2a <MARK> ; F:_2770LNHPD
@ 29.92 , 103.60 GET REC k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.769 , 11.667 , 0.667 GETS "@*HN \<Recálculo" k2a <MARK> ; F:_2770LNHQK
@ 2.69 , 131.80 GET X k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.400 , 0.769 GETS "@*BVN " + (FX16("\bmp\wztop.bmp", "BMP|ICO|PCT|ICN", "Where is wztop?")) + ";" + (FX16("\bmp\wzback.bmp", "BMP|ICO|PCT|ICN", "Where is wzback?")) + ";" + (FX16("\bmp\wznext.bmp", "BMP|ICO|PCT|ICN", "Where is wznext?")) + ";" + (FX16("\bmp\wzend.bmp", "BMP|ICO|PCT|ICN", "Where is wzend?")) + ";" + (FX16("\bmp\wznew.bmp", "BMP|ICO|PCT|ICN", "Where is wznew?")) + ";" + (FX16("\bmp\wzdelete.bmp", "BMP|ICO|PCT|ICN", "Where is wzdelete?")) k2a <MARK> ; F:_2770LNIB6
@ 22.08 , 129.60 GET L1 k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.538 , 8.167 , 0.667 GETS "@*HN \<Cliente" k2a <MARK> ; F:_2770LNIEZ
@ 27.23 , 131.80 GET CL k0e 1 k40 "MS Sans Serif" , 8 ke0 2.000 , 5.200 , 0.800 GETS "@*BHN " + (FX16("\bmp\wzclose.bmp", "BMP|ICO|PCT|ICN", "Where is wzclose?")) k2a <MARK> ; F:_2770LNIG3
@ 33.61 , 82.00 GET DSS k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.769 , 11.667 , 0.667 GETS "@*HN \<Desenho" k2a <MARK> ; F:_2770LNIG8
@ 33.69 , 103.60 GET AJU k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.769 , 11.667 , 0.667 GETS "@*HN \<Ajuste" k2a <MARK> ; F:_2770LNIGH
@ 33.54 , 126.80 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.NUME k40 "Arial" , 10 k41 "B" ke0 1.000 , 7.333 GETS "99999"
@ 24.08 , 129.60 GET L11 k0e 1 k40 "MS Sans Serif" , 8 k41 "B" ke0 1.538 , 8.167 , 0.667 GETS "@*HN \<Nº Orc." k2a <MARK> ; F:_2770LNINW
@ 20.69 , 130.20 SAY "BUSCAS" k40 "Arial" , 8 k41 "BT"
IF !WVISIBLE("orcamen")
  ACTIVATE k2c ORCAMEN
ENDIF
READ kcb kd7 <MARK> ; F:_2770LNIOE kdf <MARK> ; F:_2770LNIOD
RELEASE k2c ORCAMEN
&&MACRO: S E T   R E A D B O R D E R   & r b o r d e r
IF m.TALKSTAT = "ON"
  SET k32 k20
ENDIF
IF m.COMPSTAT = "ON"
  SET k41 k20
ENDIF

PROCEDURE _2770LNHAD   && @402e
PUBLIC P1 , P2 , P3 , P4 , P1 , P2 , P3 , P4
STORE 0 TO P1 , P2 , P3 , P4 , P1 , P2 , P3 , P4
SELECT 1
MCLI = A01
MDT = DTOC(DATE())
IF !EMPTY(A01)
  IF SUBSTR(MCLI, 1, 1) = "9"
    DO "clientes.spr"
    IF VAL(ADT) = 0
      REPLACE ADT WITH MDT
    ENDIF
    SHOW GETS
  ELSE
    SELECT 4
    SET TO TO "cod"
    SEEK MCLI
    IF EOF()
      WAIT k2c kdb 2 "Codigo Não Existe "
      DO "bcliente.prg"
      SELECT 4
      MCOD = C_COD
      SELECT 1
      REPLACE A01 WITH MCOD
      ked k21 = 1
      SHOW GETS
    ELSE
      SELECT 4
      MNOME = C_NOME
      SELECT 1
      REPLACE CLI WITH MNOME
      IF VAL(ADT) = 0
        REPLACE ADT WITH MDT
      ENDIF
    ENDIF
  ENDIF
ELSE
  MNOME = SPACE(40)
  SELECT 1
  REPLACE CLI WITH MNOME
  IF VAL(ADT) = 0
    REPLACE ADT WITH MDT
  ENDIF
ENDIF
SELECT 1
SHOW GETS

PROCEDURE _2770LNHBQ   && @4316
PUBLIC P1 , P2 , P3 , P4 , P1 , P2 , P3 , P4
STORE 0 TO P1 , P2 , P3 , P4 , P1 , P2 , P3 , P4
IF MB = 1
  IF A08 < 3001
    P1 = 2800
    P2 = 1000
    P3 = 800
    P4 = 750
  ENDIF
  IF A08 < 6001 .AND. A08 > 3000
    P1 = 3000
    P2 = 1200
    P3 = 900
    P4 = 850
  ENDIF
  IF A08 < 10001 .AND. A08 > 6000
    P1 = 3100
    P2 = 1250
    P3 = 930
    P4 = 870
  ENDIF
  IF A08 < 20001 .AND. A08 > 10000
    P1 = 3300
    P2 = 1350
    P3 = 1000
    P4 = 930
  ENDIF
  IF A08 > 20000
    P1 = 3500
    P2 = 1420
    P3 = 1080
    P4 = 1000
  ENDIF
ENDIF
IF MB = 2
  IF A08 < 5001
    P1 = 6000
    P2 = 1000
    P3 = 800
    P4 = 750
  ENDIF
  IF A08 < 10001 .AND. A08 > 5000
    P1 = 7000
    P2 = 1200
    P3 = 900
    P4 = 850
  ENDIF
  IF A08 < 30001 .AND. A08 > 10000
    P1 = 7500
    P2 = 1250
    P3 = 930
    P4 = 870
  ENDIF
  IF A08 > 30000
    P1 = 8000
    P2 = 1420
    P3 = 1080
    P4 = 1000
  ENDIF
ENDIF
P1 = P1
P2 = P2
P3 = P3
P4 = P4

PROCEDURE _2770LNHCO   && @46fd
SELECT 1
IF !EMPTY(A05)
  REPLACE SN WITH 1
  IF SN = 1
    DO "tinta.spr"
  ENDIF
ELSE
  REPLACE SN WITH 2
ENDIF

PROCEDURE _2770LNHDB   && @478e
PUBLIC MB
SELECT 1
LA04 = A04 * LAMI
R4 = LA04 * ((A06 / 100) + 1)
D8 = A07 * A07A
IF !EMPTY(A07)
  REPLACE A08 WITH R4 / A07
ELSE
  REPLACE A08 WITH 0
ENDIF
IF !EMPTY(D8)
  REPLACE A09 WITH INT(R4 / D8) + 1
ELSE
  REPLACE A09 WITH 0
ENDIF
SHOW GETS

PROCEDURE _2770LNHEQ   && @48cd
SELECT 1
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
    WAIT k2c kdb 2 "!!! Não  Existe  !!!"
    SHOW GETS
    DO "bmater.prg"
    SELECT 2
    MCODIGO = COD
    SELECT 1
    REPLACE A10 WITH MCODIGO
    ked k21 = 14
  ELSE
    SELECT 2
    MPCO = PCOME
    MDES = DESC
    MFORMA1 = FORMA1
    MFORMA2 = FORMA2
    MGRAMA = GRAMA
    SELECT 1
    REPLACE PDS1 WITH MDES
    REPLACE A11A WITH MFORMA1
    REPLACE A11B WITH MFORMA2
    REPLACE A12 WITH MGRAMA
  ENDIF
ENDIF
SELECT 1
SHOW GETS

PROCEDURE _2770LNHFM   && @4b3f
PUBLIC MPCO , MDS
SELECT 1
IF !EMPTY(A05)
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A21)
    CH = A21
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A21A / 100
  MR = R * M1
  REPLACE A22 WITH MR * MPCO
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A23)
    CH = A23
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A23A / 100
  MR = R * M1
  REPLACE A24 WITH MR * MPCO
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A25)
    CH = A25
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A25A / 100
  MR = R * M1
  REPLACE A26 WITH MR * MPCO
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A27)
    CH = A27
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A27A / 100
  MR = R * M1
  REPLACE A28 WITH MR * MPCO
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A29)
    CH = A29
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A29A / 100
  MR = R * M1
  REPLACE A30 WITH MR * MPCO
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A31)
    CH = A31
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A31A / 100
  MR = R * M1
  REPLACE A32 WITH MR * MPCO
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A31B)
    CH = A31B
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A31C / 100
  MR = R * M1
  REPLACE A32A WITH MR * MPCO
  MPCO = 0.00
  MDS = " "
  SELECT 1
  SET TO TO "Orc"
  IF !EMPTY(A31D)
    CH = A31D
    SELECT 2
    SET TO TO "Cod"
    CH = CH
    SEEK CH
    MPCO = PCOME
    MDS = DESC
  ENDIF
  SELECT 1
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  M1 = A31E / 100
  MR = R * M1
  REPLACE A32B WITH MR * MPCO
  DO "tinta1.spr"
ENDIF
SHOW GETS
SELECT 1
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
SELECT 1
FM1 = A11A / 100
FM2 = A11B / 100
GR = A12 / 1000
KG = ((FM1 * FM2) * GR) * A09
REPLACE PDS1 WITH MDES , A13 WITH MPCO * KG
SHOW GETS

PROCEDURE _2770LNHHN   && @567d
PUBLIC R
SELECT 1
IF MB = 1
  CH = "*01"
  SELECT 2
  SET TO TO "Cod"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  SET TO TO "Orc"
  REPLACE A19 WITH (A05 * LAMI) * MPCO
  CH = "*02"
  SELECT 2
  SET TO TO "Cod"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  SET TO TO "Orc"
  M20 = MPCO * (A08 / P1)
  M20 = M20 * (A05 * LAMI)
  CH = "*16"
  SELECT 2
  SET TO TO "Cod"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  SET TO TO "Orc"
  M20 = M20 + (MPCO * (A05 * LAMI))
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  REPLACE A20 WITH M20
ELSE
  CH = "*01B"
  SELECT 2
  SET TO TO "Cod"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  SET TO TO "Orc"
  XP5 = (A08 / 30000)
  XP = XP5 - INT(XP5)
  IF XP > 0
    XP5 = INT(XP5) + 1
  ELSE
    XP5 = INT(XP5)
  ENDIF
  REPLACE A19 WITH ((A05 * LAMI) * MPCO) * XP5
  CH = "*02B"
  SELECT 2
  SET TO TO "Cod"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  SET TO TO "Orc"
  M20 = MPCO * (A08 / P1)
  XX5 = (A05 * LAMI) / 2
  XX = XX5 - INT(XX5)
  IF XX > 0
    XX5 = INT(XX5) + 1
  ELSE
    XX5 = INT(XX5)
  ENDIF
  M20 = M20 * XX5
  CH = "*16B"
  SELECT 2
  SET TO TO "Cod"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  SET TO TO "Orc"
  M20 = M20 + (MPCO * XX5)
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  REPLACE A20 WITH M20
ENDIF
SHOW GETS

PROCEDURE _2770LNHJ6   && @5b49
SELECT 1
R4 = A04 * ((A06 / 100) + 1)
CM = (A17B * A17C) * A17A
SELECT 2
SET TO TO "Cod"
CH = "*21"
SEEK CH
MPCO = PCOME
CH = "*05"
SEEK CH
MPC = PCOME
SELECT 1
REPLACE A17 WITH CM * MPCO , A35 WITH R4 * MPC
SHOW GETS

PROCEDURE _2770LNHJO   && @5c9e
PUBLIC MCOD
IF PV = 1
  SELECT 1
  MCOD = Faf(TIPO)
  DO "plast.spr"
  SELECT 1
  REPLACE A34 WITH 0.00 , APV WITH "P"
ENDIF
IF PV = 2
  SELECT 1
  MCOD = Faf(TIPO1)
  DO "verzit.spr"
  SELECT 1
  REPLACE A33 WITH 0.00 , APV WITH "V"
ENDIF
IF PV = 3
  SELECT 1
  MCOD = Faf(TIPO)
  DO "plast.spr"
  SELECT 1
  MCOD = Faf(TIPO1)
  DO "verzit.spr"
  SELECT 1
  REPLACE APV WITH "*"
ENDIF
IF PV = 0
  SELECT 1
  REPLACE A34 WITH 0.00 , APV WITH " "
  REPLACE A33 WITH 0.00 , APV WITH " "
ENDIF
SHOW GETS

PROCEDURE _2770LNHKG   && @5ead
SELECT 1
SET TO TO "Orc"
IF X40 = 1
  REPLACE A40A WITH 0.00
ENDIF
IF X40 = 2
  SELECT 2
  SET TO TO "Cod"
  CH = "*08"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  R4 = A04 * ((A06 / 100) + 1)
  REPLACE A40A WITH R4 * MPCO
ENDIF
IF X40 = 3
  SELECT 2
  SET TO TO "Cod"
  CH = "*08A"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  R4 = A04 * ((A06 / 100) + 1)
  REPLACE A40A WITH R4 * MPCO
ENDIF
SELECT 1
SHOW GETS

PROCEDURE _2770LNHL0   && @6064
SELECT 1
IF HS = 1
  DO "hot.spr"
ELSE
  REPLACE HT1 WITH 0
  REPLACE A46 WITH SPACE(20)
  REPLACE H1A WITH 0 , H1B WITH 0 , H2A WITH 0 , H2B WITH 0 , H3A WITH 0 , H3B WITH 0 , H4A WITH 0 , H4B WITH 0
  REPLACE A46A WITH 0.00 , A47 WITH 0.00 , DESCH WITH SPACE(40) , A44 WITH 0 , VEZ WITH 0
ENDIF
SHOW GETS

PROCEDURE _2770LNHLM   && @620c
SELECT 1
SET TO TO "Orc"
IF X37 = 1
  SELECT 2
  SET TO TO "Cod"
  CH = "*06"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  M37 = MPCO * (A08 / P3)
  SELECT 2
  CH = "*17"
  SEEK CH
  MPCO = PCOME
  M37 = M37 + MPCO
  SELECT 1
  REPLACE A37 WITH "S"
ENDIF
SELECT 1
IF X37 = 2
  M37 = 0.00
  REPLACE A37 WITH "N"
ENDIF
SELECT 1
REPLACE A37A WITH M37
SHOW GETS
IF X37 = 2
  ked k21 = 30
  SHOW GETS
ENDIF

PROCEDURE _2770LNHM6   && @63d0
SELECT 2
SET TO TO "Cod"
CH = "*12"
SEEK CH
MPCO = PCOME
SELECT 1
REPLACE A43 WITH MPCO
SHOW GETS

PROCEDURE _2770LNHMG   && @645b
SELECT 1
SET TO TO "Orc"
IF X38 = 1
  SELECT 2
  SET TO TO "Cod"
  CH = "*07"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  M38 = MPCO * (A08 / P4)
  SELECT 2
  CH = "*18"
  SEEK CH
  MPCO = PCOME
  M38 = M38 + MPCO
  SELECT 1
  REPLACE A38 WITH "S"
ENDIF
SELECT 1
IF X38 = 2
  M38 = 0.00
  REPLACE A38 WITH "N"
ENDIF
SELECT 1
REPLACE A38A WITH M38
SHOW GETS

PROCEDURE _2770LNHMZ   && @65f9
SELECT 1
IF A39 <> 0.00
  REPLACE X39 WITH 1
ELSE
  REPLACE X39 WITH 2
ENDIF
SHOW GETS

PROCEDURE _2770LNHN9   && @665f
SELECT 1
SET TO TO "Orc"
IF X41 = 2
  REPLACE A41A WITH 0.00
  REPLACE A41 WITH "N"
ENDIF
IF X41 = 1
  SELECT 2
  SET TO TO "Cod"
  CH = "*09"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  R4 = A04 * ((A06 / 100) + 1)
  REPLACE A41A WITH R4 * MPCO
  REPLACE A41 WITH "S"
ENDIF
SHOW GETS

PROCEDURE _2770LNHNQ   && @67b3
SELECT 1
SET TO TO "Orc"
IF GOFR = 2
  REPLACE GOFR1 WITH 0.00
ENDIF
IF GOFR = 1
  SELECT 2
  SET TO TO "Cod"
  CH = "*GF"
  SEEK CH
  MPCO = PCOME
  SELECT 1
  REPLACE GOFR1 WITH (A08 * MPCO) / 1000
ENDIF
SHOW GETS

PROCEDURE _2770LNHO7   && @68b8
SELECT 1
SET TO TO "Orc"
IF X42 = 2
  REPLACE CODP WITH SPACE(5)
  REPLACE PDS2 WITH SPACE(40)
  REPLACE A42A WITH 0.00
  REPLACE A42 WITH "N"
ENDIF
IF X42 = 1
  SELECT 2
  SET TO TO "Cod"
  SELECT 1
  REPLACE A42 WITH "S"
  REPLACE A42A WITH 0.00
ENDIF
SHOW GETS

PROCEDURE _2770LNHOP   && @69c5
SELECT 1
MPAP = CODP
IF !EMPTY(CODP)
  SELECT 2
  SET TO TO "Cod"
  SEEK MPAP
  IF EOF()
    WAIT k2c kdb 2 "!!! Não  Existe  !!!"
    SHOW GETS
    DO "bmater.prg"
    SELECT 2
    MCODIGO = COD
    SELECT 1
    REPLACE CODP WITH MCODIGO
    ked k21 = 36
  ELSE
    SELECT 2
    MDESC = DESC
    MPCO = PCOME
    SELECT 1
    R4 = A04 * ((A06 / 100) + 1)
    REPLACE PDS2 WITH MDESC
    REPLACE A42A WITH R4 * MPCO
    REPLACE A42 WITH "S"
  ENDIF
ENDIF
SELECT 1
SHOW GETS

PROCEDURE _2770LNHPD   && @6bb1
SELECT 1
YCH = A01
SELECT 4
MESTADO = SPACE(2)
SET TO TO "COD"
SEEK YCH
IF !EOF()
  IF Faf(C_ESTADO) <> "sp" .AND. Faf(C_ESTADO) <> "SP"
    MESTADO = Faf(C_ESTADO)
  ENDIF
ENDIF
SENHA = SPACE(4)
DO "senha.spr"
SELECT 50
GO k29
IF T_AC1 <> SENHA
  SELECT 1
  XSN = 1
  SELECT 1
  XCH = A02
  SELECT 46
  SET TO TO "nrorc"
  &&MACRO: f i n d   & x c h
  IF EOF()
    CMD06 k08
    CMD06 k15 "tabfix.dbf"
    REPLACE NRORC WITH XCH
  ENDIF
  SET TO TO "nrorc"
  &&MACRO: f i n d   & x c h
  REPLACE NRORC WITH XCH
  DO "taborc1.spr"
  SELECT 1
  SHOW GETS
ELSE
  SELECT 1
  XSN = 1
  SELECT 1
  XCH = A02
  SELECT 46
  SET TO TO "nrorc"
  &&MACRO: f i n d   & x c h
  IF EOF()
    CMD06 k08
    CMD06 k15 "tabfix.dbf"
    REPLACE NRORC WITH XCH
  ENDIF
  SET TO TO "nrorc"
  &&MACRO: f i n d   & x c h
  REPLACE NRORC WITH XCH
  IF EMPTY(MESTADO)
    DO "taborc.spr"
  ELSE
    DO "xtaborc.spr"
    DW = " "
    DO WHILE DW <> "s" 1016
      DW = " "
      IF SUBSTR(DESC1, 1, 4) = "ICMS"
        IF PRIPORC1 = 0.00
          DO "tabicm.spr"
          LOOP
        ENDIF
      ENDIF
      IF SUBSTR(DESC2, 1, 4) = "ICMS"
        IF PRIPORC2 = 0.00
          DO "tabicm.spr"
          LOOP
        ENDIF
      ENDIF
      IF SUBSTR(DESC3, 1, 4) = "ICMS"
        IF PRIPORC3 = 0.00
          DO "tabicm.spr"
          LOOP
        ENDIF
      ENDIF
      IF SUBSTR(DESC4, 1, 4) = "ICMS"
        IF PRIPORC4 = 0.00
          DO "tabicm.spr"
          LOOP
        ENDIF
      ENDIF
      DW = "s"
    ENDDO
  ENDIF
  SELECT 1
  SHOW GETS
ENDIF
SELECT 1
XCH = A02
SELECT 46
SET TO TO "nrorc"
&&MACRO: f i n d   & x c h
IF !EOF()
  MFATOR = FAPRIPOR
ELSE
  MFATOR = 0.00
ENDIF
SELECT 1
XCH = A02
SELECT 46
SET TO TO "nrorc"
&&MACRO: f i n d   & x c h
IF !EOF()
  MFATOR = FAPRIPOR
ELSE
  MFATOR = 0.00
ENDIF
SELECT 1
REPLACE A48 WITH MFATOR
M49 = A13 + A14 + A15 + A16 + A17 + A18 + A19 + A20 + A22 + A24 + A26 + A28 + A30 + A32 + A32A + A32B
M49 = M49 + A33 + A34 + A35 + A36 + A37A + A38A + A39 + A40A + A41A + A42A + A43 + A44 + A46A + A47
M51 = M49 * A48
M50 = (M51 / A04)
M52 = (M51 / A04)
REPLACE A49 WITH M49 , A50 WITH M50 , A51 WITH M51 , A52 WITH M52
SELECT 1
SHOW GETS

PROCEDURE _2770LNHQK   && @746a
SELECT 1
SET TO TO "Orc"
PUBLIC XA04 , XA02 , XCOD , P1 , P2 , P3 , P4 , P1 , P2 , P3 , P4
XA04 = 0
XA02 = A02
GO k36
XCOD = RIGHT(STR((VAL(A02) + 100001), 6), 5)
GO k29
SEEK XA02
DO "recalc.spr"
LPG = " "
DO WHILE LPG <> "S" 9303
  SELECT 1
  IF EOF()
    LPG = "S"
    LOOP
  ENDIF
  IF A04 = 0
    LPG = "S"
    LOOP
  ENDIF
  SHOW GETS
  SET , TO
  LP0 = " "
  DO WHILE LP0 <> "S" 413
    SELECT 1
    CLEAR GETS
    IF EMPTY(A01)
      LP0 = "S"
      LOOP
    ENDIF
    CH = A01
    SELECT 4
    &&MACRO: F I N D   & C H
    LP0 = "S"
  ENDDO
  SELECT 1
  STORE 0 TO P1 , P2 , P3 , P4
  IF MB = 1
    IF A08 < 3001
      P1 = 2800
      P2 = 1000
      P3 = 800
      P4 = 750
    ENDIF
    IF A08 < 6001 .AND. A08 > 3000
      P1 = 3000
      P2 = 1200
      P3 = 900
      P4 = 850
    ENDIF
    IF A08 < 10001 .AND. A08 > 6000
      P1 = 3100
      P2 = 1250
      P3 = 930
      P4 = 870
    ENDIF
    IF A08 < 20001 .AND. A08 > 10000
      P1 = 3300
      P2 = 1350
      P3 = 1000
      P4 = 930
    ENDIF
    IF A08 > 20000
      P1 = 3500
      P2 = 1420
      P3 = 1080
      P4 = 1000
    ENDIF
  ENDIF
  IF MB = 2
    IF A08 < 5001
      P1 = 6000
      P2 = 1000
      P3 = 800
      P4 = 750
    ENDIF
    IF A08 < 10001 .AND. A08 > 5000
      P1 = 7000
      P2 = 1200
      P3 = 900
      P4 = 850
    ENDIF
    IF A08 < 30001 .AND. A08 > 10000
      P1 = 7500
      P2 = 1250
      P3 = 930
      P4 = 870
    ENDIF
    IF A08 > 30000
      P1 = 8000
      P2 = 1420
      P3 = 1080
      P4 = 1000
    ENDIF
  ENDIF
  P1 = P1
  P2 = P2
  P3 = P3
  P4 = P4
  LA04 = A04 * LAMI
  R4 = LA04 * ((A06 / 100) + 1)
  D8 = A07 * A07A
  IF !EMPTY(A07)
    REPLACE A08 WITH R4 / A07
  ELSE
    REPLACE A08 WITH 0
  ENDIF
  IF !EMPTY(D8)
    REPLACE A09 WITH INT(R4 / D8) + 1
  ELSE
    REPLACE A09 WITH 0
  ENDIF
  SELECT 1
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
  SELECT 1
  FM1 = A11A / 100
  FM2 = A11B / 100
  GR = A12 / 1000
  KG = ((FM1 * FM2) * GR) * A09
  REPLACE PDS1 WITH MDES , A13 WITH MPCO * KG
  SELECT 1
  CLEAR GETS
  CM = (A17B * A17C) * A17A
  SELECT 2
  CH = "*21"
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A17 WITH CM * MPCO
  IF MB = 1
    CH = "*01"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    REPLACE A19 WITH (A05 * LAMI) * MPCO
    CH = "*02"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = MPCO * (A08 / P1)
    M20 = M20 * (A05 * LAMI)
    CH = "*16"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = M20 + (MPCO * (A05 * LAMI))
    R = ((A11A * A11B) / 10000) * A09
    R = R / 450
    REPLACE A20 WITH M20
  ELSE
    CH = "*01B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    XP5 = (A08 / 30000)
    XP = XP5 - INT(XP5)
    IF XP > 0
      XP5 = INT(XP5) + 1
    ELSE
      XP5 = INT(XP5)
    ENDIF
    REPLACE A19 WITH ((A05 * LAMI) * MPCO) * XP5
    CH = "*02B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = MPCO * (A08 / P1)
    XX5 = (A05 * LAMI) / 2
    XX = XX5 - INT(XX5)
    IF XX > 0
      XX5 = INT(XX5) + 1
    ELSE
      XX5 = INT(XX5)
    ENDIF
    M20 = M20 * XX5
    CH = "*16B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = M20 + (MPCO * XX5)
    R = ((A11A * A11B) / 10000) * A09
    R = R / 450
    REPLACE A20 WITH M20
  ENDIF
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  LPG = " "
  DO WHILE LPG <> "S" 5633
    LP0 = " "
    DO WHILE LP0 <> "S" 3082
      SELECT 1
      IF EMPTY(A21)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A21
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A21A / 100
      MR = R * M1
      REPLACE A22 WITH MPCO * MR
    ENDDO
    IF EMPTY(A21)
      REPLACE A21A WITH 0.00 , A22 WITH 0.00 , A23 WITH " " , A23A WITH 0.00 , A24 WITH 0.00
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 3656
      SELECT 1
      CLEAR GETS
      IF EMPTY(A23)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A23
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      M1 = A23A / 100
      MR = R * M1
      REPLACE A24 WITH MPCO * MR
    ENDDO
    IF EMPTY(A23)
      REPLACE A23 WITH " " , A23A WITH 0.00 , A24 WITH 0.00
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 4199
      SELECT 1
      CLEAR GETS
      IF EMPTY(A25)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A25
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A25A / 100
      MR = R * M1
      REPLACE A26 WITH MPCO * MR
    ENDDO
    IF EMPTY(A25)
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 4692
      SELECT 1
      CLEAR GETS
      IF EMPTY(A27)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A27
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A27A / 100
      MR = R * M1
      REPLACE A28 WITH MPCO * MR
    ENDDO
    IF EMPTY(A27)
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 5135
      SELECT 1
      CLEAR GETS
      IF EMPTY(A29)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A29
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A29A / 100
      MR = R * M1
      REPLACE A30 WITH MPCO * MR
    ENDDO
    IF EMPTY(A29)
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 5528
      SELECT 1
      CLEAR GETS
      IF EMPTY(A31)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A31
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A31A / 100
      MR = R * M1
      REPLACE A32 WITH MPCO * MR
    ENDDO
    IF EMPTY(A31)
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LPG = "S"
  ENDDO
  SET , TO
  SELECT 1
  CLEAR GETS
  REPLACE A33 WITH 0 , A34 WITH 0
  IF PV = 0
    SELECT 1
    REPLACE A34 WITH 0.00 , APV WITH " "
    REPLACE A33 WITH 0.00 , APV WITH " "
  ENDIF
  IF PV = 1
    REPLACE APV WITH "P"
  ENDIF
  IF PV = 2
    REPLACE APV WITH "V"
  ENDIF
  IF PV = 3
    REPLACE APV WITH "*"
  ENDIF
  IF APV = "P"
    SELECT 1
    MCOD = TIPO
    SELECT 6
    MCH = MCOD
    SEEK MCH
    MPCO = 0.00
    IF !EOF()
      SELECT 6
      MPCO = PCOM2
    ENDIF
    SELECT 1
    XA1 = (FC1 * FC2) / 10000
    XA2 = XA1 * A08
    XA3 = XA2 * MPCO
    REPLACE A33 WITH XA3 , A34 WITH 0.00 , APV WITH "P"
  ENDIF
  IF APV = "V"
    SELECT 1
    MCOD = TIPO1
    SELECT 5
    MCH = MCOD
    SEEK MCH
    MPM2 = 0.00
    MPCOMIN = 0.00
    IF !EOF()
      MPM2 = PCOM2
      MPCOMIN = PCOMIN
    ENDIF
    SELECT 1
    MUNIT = ((((A11A * A11B) / 10000) / A07A) * MPM2)
    IF MUNIT > MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ELSE
      MUNIT = MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ENDIF
  ENDIF
  IF APV = "*"
    SELECT 1
    MCOD = TIPO
    SELECT 6
    MCH = MCOD
    SEEK MCH
    MPCO = 0.00
    IF !EOF()
      SELECT 6
      MPCO = PCOM2
    ENDIF
    SELECT 1
    XA1 = (FC1 * FC2) / 10000
    XA2 = XA1 * A08
    XA3 = XA2 * MPCO
    REPLACE A33 WITH XA3
    SELECT 1
    MCOD = TIPO1
    SELECT 5
    MCH = MCOD
    SEEK MCH
    MPM2 = 0.00
    MPCOMIN = 0.00
    IF !EOF()
      MPM2 = PCOM2
      MPCOMIN = PCOMIN
    ENDIF
    SELECT 1
    MUNIT = ((((A11A * A11B) / 10000) / A07A) * MPM2)
    IF MUNIT > MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ELSE
      MUNIT = MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ENDIF
  ENDIF
  SELECT 1
  CLEAR GETS
  IF A37 = "S"
    CH = "*06"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M37 = MPCO * (A08 / P3)
    CH = "*17"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    M37 = M37 + MPCO
    SELECT 1
    REPLACE A37A WITH M37
  ELSE
    REPLACE A37A WITH 0
  ENDIF
  CLEAR GETS
  IF A38 = "S"
    CH = "*07"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M38 = MPCO * (A08 / P4)
    CH = "*18"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    M38 = M38 + MPCO
    SELECT 1
    REPLACE A38A WITH M38
  ELSE
    REPLACE A38A WITH 0
  ENDIF
  CLEAR GETS
  IF X40 = 1
    REPLACE A40A WITH 0.00
  ENDIF
  IF X40 = 2
    SELECT 2
    SET TO TO "Cod"
    CH = "*08"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    R4 = A04 * ((A06 / 100) + 1)
    REPLACE A40A WITH R4 * MPCO
  ENDIF
  IF X40 = 3
    SELECT 2
    SET TO TO "Cod"
    CH = "*08A"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    R4 = A04 * ((A06 / 100) + 1)
    REPLACE A40A WITH R4 * MPCO
  ENDIF
  IF X41 = 2
    REPLACE A41A WITH 0.00
    REPLACE A41 WITH "N"
  ENDIF
  IF X41 = 1
    SELECT 2
    SET TO TO "Cod"
    CH = "*09"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    R4 = A04 * ((A06 / 100) + 1)
    REPLACE A41A WITH R4 * MPCO
    REPLACE A41 WITH "S"
  ENDIF
  SELECT 1
  SHOW GETS
  IF GOFR = 2
    REPLACE GOFR1 WITH 0.00
  ENDIF
  IF GOFR = 1
    SELECT 2
    SET TO TO "Cod"
    CH = "*GF"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    REPLACE GOFR1 WITH (A08 * MPCO) / 1000
  ENDIF
  IF A42 = "S"
    CH = CODP
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M42 = MPCO * R4
    REPLACE A42A WITH M42
  ELSE
    REPLACE A42A WITH 0
  ENDIF
  SELECT 2
  CMD22 "*12"
  MPCO = PCOME
  SELECT 1
  REPLACE A43 WITH MPCO
  IF !EMPTY(H1A)
    X2 = H1A * H1B
    IF !EMPTY(H2A)
      X3 = H2A * H2B
    ELSE
      X3 = 0
    ENDIF
    IF !EMPTY(H3A)
      X4 = H3A * H3B
    ELSE
      X4 = 0
    ENDIF
    IF !EMPTY(H4A)
      X5 = H4A * H4B
    ELSE
      X5 = 0
    ENDIF
    HTA = A04 / (6000 / (X2 + X3 + X4 + X5))
    IF A46 = "N"
      CH = "*13"
    ELSE
      CH = "*15"
    ENDIF
    SELECT 2
    &&MACRO: F I N D   & C H
    IF !EOF()
      MHOT = HTA * PCOME
    ELSE
      MHOT = 0.00
    ENDIF
    SELECT 1
    REPLACE A46A WITH MHOT
    IF VEZ = 0
      MVZ = 1
    ELSE
      MVZ = VEZ
    ENDIF
    PED = (A08 / P2) * MVZ
    SELECT 2
    CH = "*14"
    &&MACRO: F I N D   & C H
    IF !EOF()
      MPCO = PCOME
    ELSE
      MPCO = 0.00
    ENDIF
    M47 = PED * MPCO
    SELECT 2
    CH = "*19"
    &&MACRO: F I N D   & C H
    IF !EOF()
      MPCO = PCOME
    ELSE
      MPCO = 0.00
    ENDIF
    M47 = M47 + MPCO
    SELECT 1
    REPLACE A47 WITH M47
  ENDIF
  SET , TO
  S = " "
  SELECT 1
  XCH = A02
  SELECT 46
  SET TO TO "nrorc"
  &&MACRO: f i n d   & x c h
  IF !EOF()
    MFATOR = FAPRIPOR
  ELSE
    MFATOR = 0.00
  ENDIF
  SELECT 1
  REPLACE A48 WITH MFATOR
  M49 = A13 + A14 + A15 + A16 + A17 + A18 + A19 + A20 + A22 + A24 + A26 + A28 + A30 + A32 + A32A + A32B
  M49 = M49 + A33 + A34 + A35 + A36 + A37A + A38A + A39 + A40A + A41A + A42A + A43 + A44 + A46A + A47
  M51 = M49 * A48
  M50 = (M51 / A04)
  M52 = (M51 / A04)
  REPLACE A49 WITH M49 , A50 WITH M50 , A51 WITH M51 , A52 WITH M52
  SELECT 1
  LPG = "S"
ENDDO
SELECT 1
ked k21 = 2
SHOW GETS

PROCEDURE _2770LNIB6   && @9f10
SELECT 1
SET TO TO "Orc"
PUBLIC m.COD , MS
m.COD = SPACE(5)
DO kc9 62 1083
CMD0c X = 1
GO k29
ked k21 = 2
CMD0c X = 2
CMD48 -1
IF F1e()
  WAIT k2c kdb 2 "Inicio do Arquivo" + F20(13) + "NÃO EXISTE FICHA 0"
ENDIF
ked k21 = 2
CMD0c X = 3
CMD48
IF EOF()
  WAIT k2c kdb 2 "Fim do Arquivo" + F20(13) + "Não EXISTE FICHA" + " posterior"
  CMD48 -1
ENDIF
ked k21 = 2
CMD0c X = 4
GO k36
ked k21 = 2
CMD0c X = 5
m.COD = SPACE(5)
MCOD = SPACE(5)
PRC = 1
DO "prcger.spr"
SELECT 1
IF VAL(NUME) = 0
  IF PRC <> 3
    SELECT 1
    IF PRC = 1
      ked k21 = 2
    ELSE
      IF EMPTY(A01)
        ked k21 = 1
      ELSE
        ked k21 = 2
      ENDIF
    ENDIF
  ELSE
    SELECT 1
    SET TO TO "Orc"
    GO k36
    m.COD = RIGHT(STR((VAL(A02) + 100001), 6), 5)
    CMD06 k08
    REPLACE A02 WITH m.COD , PV WITH 2 , HS WITH 2 , X40 WITH 1 , X38 WITH 2 , X42 WITH 2 , X37 WITH 2
    REPLACE X39 WITH 2 , X41 WITH 2 , GOFR WITH 2 , APROVA WITH 2
    IF PV = 1
      REPLACE APV WITH "P"
    ENDIF
    IF PV = 2
      REPLACE APV WITH "V"
    ENDIF
    IF PV = 3
      REPLACE APV WITH "*"
    ENDIF
    ked k21 = 1
  ENDIF
ELSE
  IF PV = 1
    REPLACE APV WITH "P"
  ENDIF
  IF PV = 2
    REPLACE APV WITH "V"
  ENDIF
  IF PV = 3
    REPLACE APV WITH "*"
  ENDIF
  ked k21 = 2
ENDIF
CMD0c X = 6
DO "deletao.spr"
ked k21 = 2
CMD1c
SET TO TO "Orc"
SHOW GETS

PROCEDURE _2770LNIEZ   && @a44d
PUBLIC m.R , m.COD , m.XCOD
SELECT 1
SET TO TO "Orc"
MCOD = SPACE(20)
m.COD = SPACE(20)
DO "clinomo.spr"
m.R = RECNO()
CMD09 GETS k24 k13 FLAG = "S" k11 A02 kcc = "Orçto." , ADT kcc = "Dt.Emissão" , A03A kcc = "Refer." , A03 kcc = " Descrição " , CLI kcc = " Cliente " , A04 kcc = " Qtde." GET kd2 SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 2
SHOW GETS

PROCEDURE _RD   && @a5f2
ked k21 = 2
SHOW GETS
RETURN

PROCEDURE _2770LNIG3   && @a60e
CLEAR kd5
RETURN

PROCEDURE _2770LNIG8   && @a61e
SELECT 1
IF EMPTY(DES)
  CMD06 ke2 DES k15 "DESENHO.BMP"
ENDIF
DO "tela.spr"
ked k21 = 2
SHOW GETS

PROCEDURE _2770LNIGH   && @a696
SELECT 1
PUBLIC XA04 , XA02 , XCOD , P1 , P2 , P3 , P4 , P1 , P2 , P3 , P4
STORE 0 TO P1 , P2 , P3 , P4
STORE 0 TO P1 , P2 , P3 , P4
XA04 = 0
XA02 = A02
GO k36
XCOD = RIGHT(STR((VAL(A02) + 100001), 6), 5)
GO k29
SEEK XA02
LPG = " "
DO WHILE LPG <> "S" 9355
  SELECT 1
  IF EOF()
    LPG = "S"
    LOOP
  ENDIF
  IF A04 = 0
    LPG = "S"
    LOOP
  ENDIF
  SHOW GETS
  SET , TO
  LP0 = " "
  DO WHILE LP0 <> "S" 434
    SELECT 1
    CLEAR GETS
    IF EMPTY(A01)
      LP0 = "S"
      LOOP
    ENDIF
    CH = A01
    SELECT 4
    &&MACRO: F I N D   & C H
    LP0 = "S"
  ENDDO
  SELECT 1
  STORE 0 TO P1 , P2 , P3 , P4
  STORE 0 TO P1 , P2 , P3 , P4
  IF MB = 1
    IF A08 < 3001
      P1 = 2800
      P2 = 1000
      P3 = 800
      P4 = 750
    ENDIF
    IF A08 < 6001 .AND. A08 > 3000
      P1 = 3000
      P2 = 1200
      P3 = 900
      P4 = 850
    ENDIF
    IF A08 < 10001 .AND. A08 > 6000
      P1 = 3100
      P2 = 1250
      P3 = 930
      P4 = 870
    ENDIF
    IF A08 < 20001 .AND. A08 > 10000
      P1 = 3300
      P2 = 1350
      P3 = 1000
      P4 = 930
    ENDIF
    IF A08 > 20000
      P1 = 3500
      P2 = 1420
      P3 = 1080
      P4 = 1000
    ENDIF
  ENDIF
  IF MB = 2
    IF A08 < 5001
      P1 = 6000
      P2 = 1000
      P3 = 800
      P4 = 750
    ENDIF
    IF A08 < 10001 .AND. A08 > 5000
      P1 = 7000
      P2 = 1200
      P3 = 900
      P4 = 850
    ENDIF
    IF A08 < 30001 .AND. A08 > 10000
      P1 = 7500
      P2 = 1250
      P3 = 930
      P4 = 870
    ENDIF
    IF A08 > 30000
      P1 = 8000
      P2 = 1420
      P3 = 1080
      P4 = 1000
    ENDIF
  ENDIF
  P1 = P1
  P2 = P2
  P3 = P3
  P4 = P4
  LA04 = A04 * LAMI
  R4 = LA04 * ((A06 / 100) + 1)
  D8 = A07 * A07A
  IF !EMPTY(A07)
    REPLACE A08 WITH R4 / A07
  ELSE
    REPLACE A08 WITH 0
  ENDIF
  IF !EMPTY(D8)
    REPLACE A09 WITH INT(R4 / D8) + 1
  ELSE
    REPLACE A09 WITH 0
  ENDIF
  SELECT 1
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
  SELECT 1
  FM1 = A11A / 100
  FM2 = A11B / 100
  GR = A12 / 1000
  KG = ((FM1 * FM2) * GR) * A09
  REPLACE PDS1 WITH MDES , A13 WITH MPCO * KG
  SELECT 1
  CLEAR GETS
  CM = (A17B * A17C) * A17A
  SELECT 2
  CH = "*21"
  &&MACRO: F I N D   & C H
  MPCO = PCOME
  SELECT 1
  REPLACE A17 WITH CM * MPCO
  IF MB = 1
    CH = "*01"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    REPLACE A19 WITH (A05 * LAMI) * MPCO
    CH = "*02"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = MPCO * (A08 / P1)
    M20 = M20 * (A05 * LAMI)
    CH = "*16"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = M20 + (MPCO * (A05 * LAMI))
    R = ((A11A * A11B) / 10000) * A09
    R = R / 450
    REPLACE A20 WITH M20
  ELSE
    CH = "*01B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    XP5 = (A08 / 30000)
    XP = XP5 - INT(XP5)
    IF XP > 0
      XP5 = INT(XP5) + 1
    ELSE
      XP5 = INT(XP5)
    ENDIF
    REPLACE A19 WITH ((A05 * LAMI) * MPCO) * XP5
    CH = "*02B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = MPCO * (A08 / P1)
    XX5 = ((A05 * LAMI) / 2) + 0.5
    XX = XX5 - INT(XX5)
    IF XX > 0
      XX5 = INT(XX5) + 1
    ELSE
      XX5 = INT(XX5)
    ENDIF
    M20 = M20 * XX5
    CH = "*16B"
    SELECT 2
    SET TO TO "Cod"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    M20 = M20 + (MPCO * XX5)
    R = ((A11A * A11B) / 10000) * A09
    R = R / 450
    REPLACE A20 WITH M20
  ENDIF
  R = ((A11A * A11B) / 10000) * A09
  R = R / 450
  LPG = " "
  DO WHILE LPG <> "S" 5692
    LP0 = " "
    DO WHILE LP0 <> "S" 3141
      SELECT 1
      IF EMPTY(A21)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A21
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A21A / 100
      MR = R * M1
      REPLACE A22 WITH MPCO * MR
    ENDDO
    IF EMPTY(A21)
      REPLACE A21A WITH 0.00 , A22 WITH 0.00 , A23 WITH " " , A23A WITH 0.00 , A24 WITH 0.00
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 3715
      SELECT 1
      CLEAR GETS
      IF EMPTY(A23)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A23
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      M1 = A23A / 100
      MR = R * M1
      REPLACE A24 WITH MPCO * MR
    ENDDO
    IF EMPTY(A23)
      REPLACE A23 WITH " " , A23A WITH 0.00 , A24 WITH 0.00
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 4258
      SELECT 1
      CLEAR GETS
      IF EMPTY(A25)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A25
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A25A / 100
      MR = R * M1
      REPLACE A26 WITH MPCO * MR
    ENDDO
    IF EMPTY(A25)
      REPLACE A25 WITH " " , A25A WITH 0.00 , A26 WITH 0.00
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 4751
      SELECT 1
      CLEAR GETS
      IF EMPTY(A27)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A27
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A27A / 100
      MR = R * M1
      REPLACE A28 WITH MPCO * MR
    ENDDO
    IF EMPTY(A27)
      REPLACE A27 WITH " " , A27A WITH 0.00 , A28 WITH 0.00
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 5194
      SELECT 1
      CLEAR GETS
      IF EMPTY(A29)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A29
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A29A / 100
      MR = R * M1
      REPLACE A30 WITH MPCO * MR
    ENDDO
    IF EMPTY(A29)
      REPLACE A29 WITH " " , A29A WITH 0.00 , A30 WITH 0.00
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LP0 = " "
    DO WHILE LP0 <> "S" 5587
      SELECT 1
      CLEAR GETS
      IF EMPTY(A31)
        MDESC = " "
        MPCO = 0.00
        LP0 = "S"
        LOOP
      ENDIF
      CH = A31
      SELECT 2
      &&MACRO: F I N D   & C H
      MDESC = DESC
      MPCO = PCOME
      LP0 = "S"
      SELECT 1
      CLEAR GETS
      M1 = A31A / 100
      MR = R * M1
      REPLACE A32 WITH MPCO * MR
    ENDDO
    IF EMPTY(A31)
      REPLACE A31 WITH " " , A31A WITH 0.00 , A32 WITH 0.00
      LPG = "S"
      LOOP
    ENDIF
    LPG = "S"
  ENDDO
  SET , TO
  SELECT 1
  CLEAR GETS
  REPLACE A33 WITH 0 , A34 WITH 0
  IF PV = 0
    SELECT 1
    REPLACE A34 WITH 0.00 , APV WITH " "
    REPLACE A33 WITH 0.00 , APV WITH " "
  ENDIF
  IF PV = 1
    REPLACE APV WITH "P"
  ENDIF
  IF PV = 2
    REPLACE APV WITH "V"
  ENDIF
  IF PV = 3
    REPLACE APV WITH "*"
  ENDIF
  IF APV = "P"
    SELECT 1
    MCOD = TIPO
    SELECT 6
    MCH = MCOD
    SEEK MCH
    MPCO = 0.00
    IF !EOF()
      SELECT 6
      MPCO = PCOM2
    ENDIF
    SELECT 1
    XA1 = (FC1 * FC2) / 10000
    XA2 = XA1 * A08
    XA3 = XA2 * MPCO
    REPLACE A33 WITH XA3 , A34 WITH 0.00 , APV WITH "P"
  ENDIF
  IF APV = "V"
    SELECT 1
    MCOD = TIPO1
    SELECT 5
    MCH = MCOD
    SEEK MCH
    MPM2 = 0.00
    MPCOMIN = 0.00
    IF !EOF()
      MPM2 = PCOM2
      MPCOMIN = PCOMIN
    ENDIF
    SELECT 1
    MUNIT = ((((A11A * A11B) / 10000) / A07A) * MPM2)
    IF MUNIT > MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ELSE
      MUNIT = MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ENDIF
  ENDIF
  IF APV = "*"
    SELECT 1
    MCOD = TIPO
    SELECT 6
    MCH = MCOD
    SEEK MCH
    MPCO = 0.00
    IF !EOF()
      SELECT 6
      MPCO = PCOM2
    ENDIF
    SELECT 1
    XA1 = (FC1 * FC2) / 10000
    XA2 = XA1 * A08
    XA3 = XA2 * MPCO
    REPLACE A33 WITH XA3
    MCOD = TIPO1
    SELECT 5
    MCH = MCOD
    SEEK MCH
    MPM2 = 0.00
    MPCOMIN = 0.00
    IF !EOF()
      MPM2 = PCOM2
      MPCOMIN = PCOMIN
    ENDIF
    SELECT 1
    MUNIT = ((((A11A * A11B) / 10000) / A07A) * MPM2)
    IF MUNIT > MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ELSE
      MUNIT = MPCOMIN
      SELECT 1
      REPLACE A34 WITH MUNIT * (A08 / 1000)
    ENDIF
  ENDIF
  SELECT 1
  CLEAR GETS
  IF A37 = "S"
    CH = "*06"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M37 = MPCO * (A08 / P3)
    CH = "*17"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    M37 = M37 + MPCO
    SELECT 1
    REPLACE A37A WITH M37
  ELSE
    REPLACE A37A WITH 0
  ENDIF
  CLEAR GETS
  IF A38 = "S"
    CH = "*07"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M38 = MPCO * (A08 / P4)
    CH = "*18"
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    M38 = M38 + MPCO
    SELECT 1
    REPLACE A38A WITH M38
  ELSE
    REPLACE A38A WITH 0
  ENDIF
  CLEAR GETS
  IF X40 = 1
    REPLACE A40A WITH 0.00
  ENDIF
  IF X40 = 2
    SELECT 2
    SET TO TO "Cod"
    CH = "*08"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    R4 = A04 * ((A06 / 100) + 1)
    REPLACE A40A WITH R4 * MPCO
  ENDIF
  IF X40 = 3
    SELECT 2
    SET TO TO "Cod"
    CH = "*08A"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    R4 = A04 * ((A06 / 100) + 1)
    REPLACE A40A WITH R4 * MPCO
  ENDIF
  IF X41 = 2
    REPLACE A41A WITH 0.00
    REPLACE A41 WITH "N"
  ENDIF
  IF X41 = 1
    SELECT 2
    SET TO TO "Cod"
    CH = "*09"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    R4 = A04 * ((A06 / 100) + 1)
    REPLACE A41A WITH R4 * MPCO
    REPLACE A41 WITH "S"
  ENDIF
  SELECT 1
  SHOW GETS
  IF GOFR = 2
    REPLACE GOFR1 WITH 0.00
  ENDIF
  IF GOFR = 1
    SELECT 2
    SET TO TO "Cod"
    CH = "*GF"
    SEEK CH
    MPCO = PCOME
    SELECT 1
    REPLACE GOFR1 WITH (A08 * MPCO) / 1000
  ENDIF
  IF A42 = "S"
    CH = CODP
    SELECT 2
    &&MACRO: F I N D   & C H
    MPCO = PCOME
    SELECT 1
    M42 = MPCO * R4
    REPLACE A42A WITH M42
  ELSE
    REPLACE A42A WITH 0
  ENDIF
  SELECT 2
  CMD22 "*12"
  MPCO = PCOME
  SELECT 1
  REPLACE A43 WITH MPCO
  IF !EMPTY(H1A)
    X2 = H1A * H1B
    IF !EMPTY(H2A)
      X3 = H2A * H2B
    ELSE
      X3 = 0
    ENDIF
    IF !EMPTY(H3A)
      X4 = H3A * H3B
    ELSE
      X4 = 0
    ENDIF
    IF !EMPTY(H4A)
      X5 = H4A * H4B
    ELSE
      X5 = 0
    ENDIF
    HTA = A04 / (6000 / (X2 + X3 + X4 + X5))
    IF A46 = "N"
      CH = "*13"
    ELSE
      CH = "*15"
    ENDIF
    SELECT 2
    &&MACRO: F I N D   & C H
    IF !EOF()
      MHOT = HTA * PCOME
    ELSE
      MHOT = 0.00
    ENDIF
    SELECT 1
    REPLACE A46A WITH MHOT
    IF VEZ = 0
      MVZ = 1
    ELSE
      MVZ = VEZ
    ENDIF
    PED = (A08 / P2) * MVZ
    SELECT 2
    CH = "*14"
    &&MACRO: F I N D   & C H
    IF !EOF()
      MPCO = PCOME
    ELSE
      MPCO = 0.00
    ENDIF
    M47 = PED * MPCO
    SELECT 2
    CH = "*19"
    &&MACRO: F I N D   & C H
    IF !EOF()
      MPCO = PCOME
    ELSE
      MPCO = 0.00
    ENDIF
    M47 = M47 + MPCO
    SELECT 1
    REPLACE A47 WITH M47
  ENDIF
  SET , TO
  S = " "
  SELECT 1
  XCH = A02
  SELECT 46
  SET TO TO "nrorc"
  &&MACRO: f i n d   & x c h
  IF !EOF()
    MFATOR = FAPRIPOR
  ELSE
    MFATOR = 0.00
  ENDIF
  SELECT 1
  REPLACE A48 WITH MFATOR
  M49 = A13 + A14 + A15 + A16 + A17 + A18 + A19 + A20 + A22 + A24 + A26 + A28 + A30 + A32 + A32A + A32B
  M49 = M49 + A33 + A34 + A35 + A36 + A37A + A38A + A39 + A40A + A41A + A42A + A43 + A44 + A46A + A47
  M51 = M49 * A48
  M50 = (M51 / A04)
  M52 = (M51 / A04)
  REPLACE A49 WITH M49 , A50 WITH M50 , A51 WITH M51 , A52 WITH M52
  SELECT 1
  LPG = "S"
ENDDO
SELECT 1
ked k21 = 2
SHOW GETS

PROCEDURE _2770LNINW   && @d152
PUBLIC m.R , m.COD , m.XCOD
SELECT 1
SET TO TO "Orc"
SELECT 1
SET TO TO "Orc"
MCOD = SPACE(5)
DO "imporc.spr"
m.R = RECNO()
CMD09 GETS k24 k11 A02 kcc = "Orçto." , ADT kcc = "Dt.Emissão" , A03A kcc = "Refer." , A03 kcc = " Descrição " , CLI kcc = " Cliente " , A04 kcc = " Qtde." GET kd2 SAY k25 ke3 kdf <MARK> ; F:_RD
ked k21 = 2
SHOW GETS

PROCEDURE _RD   && @d2e3
ked k21 = 2
SHOW GETS
RETURN

PROCEDURE _2770LNIOD   && @d2ff
SELECT 1
GO k36
ked k21 = 2
SHOW GETS

PROCEDURE _2770LNIOE   && @d323
PRIVATE CURRWIND
STORE Fd4() TO CURRWIND
IF SYS(2016) = "ORCAMEN" .OR. SYS(2016) = "*"
  ACTIVATE k2c kdc ORCAMEN
  @ 0.77 , 18.00 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A02 k40 "MS Sans Serif" , 8 ke0 1.000 , 8.800 , 0.000 GETS "99999"
  @ 0.77 , 49.20 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.CLI k40 "MS Sans Serif" , 8 ke0 1.000 , 51.400 , 0.000
  @ 6.54 , 79.40 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A08 k40 "MS Sans Serif" , 8 ke0 1.000 , 9.600 , 0.000
  @ 6.54 , 112.00 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A09 k40 "MS Sans Serif" , 8 ke0 1.000 , 10.200 , 0.000
  @ 10.08 , 35.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.PDS1 k40 "MS Sans Serif" , 8 ke0 1.000 , 63.200 , 0.000
  @ 11.46 , 92.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A13 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 , 0.000
  @ 15.08 , 63.20 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A19 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 , 0.000 GETS "999,999.99"
  @ 15.08 , 98.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A20 k40 "MS Sans Serif" , 8 ke0 1.000 , 17.200 , 0.000 GETS "999,999.99"
  @ 18.38 , 32.60 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A17 k40 "MS Sans Serif" , 8 ke0 1.000 , 14.800 , 0.000 GETS "999,999.99"
  @ 18.46 , 74.60 k0d k42 0 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.A33 k40 "MS Sans Serif" , 8 ke0 1.000 , 16.000 , 0.000 GETS "99,999,999.99"
  @ 18.46 , 100.80 k0d k42 0 , 0 , 0 , 255 , 255 , 0 SAY FICHAORC.A34 k40 "MS Sans Serif" , 8 ke0 1.000 , 16.400 , 0.000 GETS "99,999,999.99"
  @ 20.85 , 102.60 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A35 k40 "MS Sans Serif" , 8 ke0 1.000 , 13.000 , 0.000 GETS "999,999.99"
  @ 22.54 , 89.00 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A43 k40 "MS Sans Serif" , 8 ke0 1.000 , 14.400 , 0.000 GETS "999,999.99"
  @ 24.85 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A37A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 , 0.000 GETS "999,999.99"
  @ 27.46 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A38A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 , 0.000 GETS "999,999.99"
  @ 30.15 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A41A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 , 0.000 GETS "999,999.99"
  @ 31.46 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.GOFR1 k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 , 0.000 GETS "999,999.99"
  @ 33.23 , 46.80 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.A42A k40 "MS Sans Serif" , 8 ke0 1.000 , 15.200 , 0.000 GETS "999,999.99"
  @ 34.54 , 25.60 k0d k42 , , , 255 , 255 , 0 SAY FICHAORC.PDS2 k40 "MS Sans Serif" , 8 ke0 1.000 , 47.000 , 0.000
  @ 33.54 , 126.80 k0d k42 255 , 0 , 0 , 255 , 255 , 255 SAY FICHAORC.NUME k40 "Arial" , 10 k41 "B" ke0 1.000 , 7.333 , 0.000 GETS "99999"
ENDIF
IF !EMPTY(CURRWIND)
  ACTIVATE k2c kdc (CURRWIND)
ENDIF
