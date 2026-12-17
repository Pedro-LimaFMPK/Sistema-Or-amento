
PROCEDURE MAIN   && @1e
SET k59 TO
SET k59 kc9
DEFINE kc9 _2770LNGOM kd0 kec k02 k22 "\<Senha" k0d kd9 3
DEFINE kc9 _2770LNGON kd0 kec k02 k22 "\<Mark-Up" k0d kd9 3
DEFINE kc9 _2770LNGOO kd0 kec k02 k22 "\<Ficha Técnica" k0d kd9 3
DEFINE kc9 _2770LNGOP kd0 kec k02 k22 "\<Orçamento" k0d kd9 3
DEFINE kc9 _2770LNGOQ kd0 kec k02 k22 "\<Mater/M.Obra" k0d kd9 3
DEFINE kc9 _2770LNGOR kd0 kec k02 k22 "\<Verniz" k0d kd9 3
DEFINE kc9 _2770LNGOS kd0 kec k02 k22 "\<Plástico" k0d kd9 3
DEFINE kc9 _2770LNGOT kd0 kec k02 k22 "\<Cliente" k0d kd9 3
DEFINE kc9 _2770LNGOU kd0 kec k02 k22 "\<Guia Produção" k0d kd9 3
DEFINE kc9 _2770LNGOV kd0 kec k02 k22 "\<Necessidades" k0d kd9 3
DEFINE kc9 _2770LNGOW kd0 kec k02 k22 "c\<Arta" k0d kd9 3
DEFINE kc9 _2770LNGOX kd0 kec k02 k22 "o\<Rganiza" k0d kd9 3
DEFINE kc9 _2770LNGOY kd0 kec k02 k22 "\<Saída" k0d kd9 3
CMD31 kdd kc9 _2770LNGOM kd0 kec k02 'DO _2770lngoz  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 kdd kc9 _2770LNGON kd0 kec k02 'DO _2770lngp0  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 kc9 _2770LNGOO kd0 kec k02 kc9 kd3 FICHATÉCNI
CMD31 kc9 _2770LNGOP kd0 kec k02 kc9 kd3 ORÇAMENTO
CMD31 kc9 _2770LNGOQ kd0 kec k02 kc9 kd3 MATERMOBRA
CMD31 kc9 _2770LNGOR kd0 kec k02 kc9 kd3 VERNIZ
CMD31 kc9 _2770LNGOS kd0 kec k02 kc9 kd3 PLÁSTICO
CMD31 kc9 _2770LNGOT kd0 kec k02 kc9 kd3 CLIENTE
CMD31 kc9 _2770LNGOU kd0 kec k02 kc9 kd3 GUIAPRODUÇ
CMD31 kc9 _2770LNGOV kd0 kec k02 kc9 kd3 NECESSIDAD
CMD31 kdd kc9 _2770LNGOW kd0 kec k02 'DO _2770lngp2  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 kc9 _2770LNGOX kd0 kec k02 kc9 kd3 ORGANIZA
CMD31 kdd kc9 _2770LNGOY kd0 kec k02 "quit"
DEFINE kd3 FICHATÉCNI k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 FICHATÉCNI k22 "\<Manutenção"
DEFINE k06 2 kd0 FICHATÉCNI k22 "\<Impressão Ficha Técnica"
CMD31 kdd k06 1 kd0 FICHATÉCNI "do fictec.spr"
CMD31 kdd k06 2 kd0 FICHATÉCNI 'DO _2770lngpa  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
DEFINE kd3 ORÇAMENTO k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 ORÇAMENTO k22 "\<Manutenção"
DEFINE k06 2 kd0 ORÇAMENTO k22 "\<Recálculo"
DEFINE k06 3 kd0 ORÇAMENTO k22 "\<Ficha de Custo"
DEFINE k06 4 kd0 ORÇAMENTO k22 "\<Lista Preço"
DEFINE k06 5 kd0 ORÇAMENTO k22 "\<Posição das Entregas"
DEFINE k06 6 kd0 ORÇAMENTO k22 "\<Encerramento das Entregas"
CMD31 kdd k06 1 kd0 ORÇAMENTO "DO ORCAME.SPR"
CMD31 kdd k06 2 kd0 ORÇAMENTO 'DO _2770lngpf  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 kdd k06 3 kd0 ORÇAMENTO 'DO _2770lngpg  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 k06 4 kd0 ORÇAMENTO kc9 kd3 LISTAPREÇO
CMD31 kdd k06 5 kd0 ORÇAMENTO "do guias.spr"
CMD31 kdd k06 6 kd0 ORÇAMENTO "do encerra.spr"
DEFINE kd3 LISTAPREÇO k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 LISTAPREÇO k22 "\<Cliente"
DEFINE k06 2 kd0 LISTAPREÇO k22 "\<Geral"
CMD31 kdd k06 1 kd0 LISTAPREÇO 'DO _2770lngpj  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 kdd k06 2 kd0 LISTAPREÇO 'DO _2770lngpk  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
DEFINE kd3 MATERMOBRA k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 MATERMOBRA k22 "\<Manutenção"
DEFINE k06 2 kd0 MATERMOBRA k22 "\<Listagem"
CMD31 kdd k06 1 kd0 MATERMOBRA "do material.spr"
CMD31 kdd k06 2 kd0 MATERMOBRA 'DO _2770lngpn  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
DEFINE kd3 VERNIZ k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 VERNIZ k22 "\<Manutenção"
CMD31 kdd k06 1 kd0 VERNIZ 'DO _2770lngpo  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
DEFINE kd3 PLÁSTICO k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 PLÁSTICO k22 "\<Manutenção"
CMD31 kdd k06 1 kd0 PLÁSTICO 'DO _2770lngpq  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
DEFINE kd3 CLIENTE k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 CLIENTE k22 "\<Manutenção"
DEFINE k06 2 kd0 CLIENTE k22 "\<Listagem"
CMD31 kdd k06 1 kd0 CLIENTE "DO CLIENTE.SPR"
CMD31 k06 2 kd0 CLIENTE kc9 kd3 _R8N0NCZIX
DEFINE kd3 _R8N0NCZIX k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 _R8N0NCZIX k22 "\<Nome"
DEFINE k06 2 kd0 _R8N0NCZIX k22 "\<Municipio"
DEFINE k06 3 kd0 _R8N0NCZIX k22 "\<Estado"
DEFINE k06 4 kd0 _R8N0NCZIX k22 "\<Vendedor"
CMD31 kdd k06 1 kd0 _R8N0NCZIX "DO PRCLI01.SPR"
CMD31 kdd k06 2 kd0 _R8N0NCZIX "DO PRCLI02.SPR"
CMD31 kdd k06 3 kd0 _R8N0NCZIX "DO PRCLI03.SPR"
CMD31 kdd k06 4 kd0 _R8N0NCZIX "DO PRCLI04.SPR"
DEFINE kd3 GUIAPRODUÇ k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 GUIAPRODUÇ k22 "\<Emissão da Guia"
DEFINE k06 2 kd0 GUIAPRODUÇ k22 "\<Remissão da Guia"
CMD31 kdd k06 1 kd0 GUIAPRODUÇ 'DO _2770lngpw  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 kdd k06 2 kd0 GUIAPRODUÇ 'DO _2770lngpy  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
DEFINE kd3 NECESSIDAD k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 NECESSIDAD k22 "\<Processamento"
DEFINE k06 2 kd0 NECESSIDAD k22 "\<Relatórios"
CMD31 kdd k06 1 kd0 NECESSIDAD 'DO _2770lngq0  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'
CMD31 kdd k06 2 kd0 NECESSIDAD "do relnec.spr"
DEFINE kd3 ORGANIZA k0d kd9 4 kdc kd5 kd9
DEFINE k06 1 kd0 ORGANIZA k22 "\<Organiza Arquivos"
CMD31 kdd k06 1 kd0 ORGANIZA 'DO _2770lngq2  IN LOCFILE("ORCA\CUSTO" ,"MPX;MPR|FXP;PRG" ,"Where is CUSTO?")'

PROCEDURE _2770LNGOZ   && @e9a
SENHA = SPACE(4)
DO "senha.spr"
SELECT 50
GO k29
IF T_AC2 <> SENHA
  SELECT 1
  DO "av.spr"
  RETURN
ELSE
  DO "senhap.spr"
ENDIF
SELECT 1

PROCEDURE _2770LNGP0   && @f4b
SENHA = SPACE(4)
DO "senha.spr"
SELECT 50
GO k29
IF T_AC1 <> SENHA
  SELECT 1
  DO "av.spr"
  RETURN
ELSE
  DO "tabfix.spr"
ENDIF
SELECT 1

PROCEDURE _2770LNGP2   && @ffc
PUBLIC M1 , M2 , M3 , MFERR , MFOTO , MOBS1 , MOBS2 , QT1 , QT2 , QT3 , MDE , MPARA , MATT
STORE SPACE(5) TO M1 , M2 , M3
STORE SPACE(20) TO MFOTO , MFERR , MOBS1 , MOBS2 , MCOND , MPRAZO
STORE 0 TO QT1 , QT2 , QT3 , VL1 , VL2 , VL3
MDE = "Goffredo            "
MPARA = SPACE(20)
MATT = SPACE(20)
DO "prcarta.spr"

PROCEDURE _2770LNGPA   && @11ae
PUBLIC M1 , M2
STORE SPACE(5) TO M1 , M2
SELECT 7
DO "prorcaf.spr"
SELECT 7

PROCEDURE _2770LNGPF   && @121b
CMD0f GETS
SET k17 k1f
SELECT 1
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
SELECT 2
USE "mater" GET "mater"
SET TO TO "Cod"
SELECT 3
USE "norca" GET "norca"
SET TO TO "Orca"
SELECT 4
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Cod"
SELECT 5
USE "verniz" GET "verniz"
SET TO TO "Cod"
SELECT 6
USE "plastico" GET "plastico"
SET TO TO "Cod"
SELECT 7
USE "fictec" GET "fictec"
SET TO TO "Cod"
SELECT 8
USE "faca" GET "faca"
SET TO TO "Cod"
SELECT 9
USE "guiapro" GET "guiapro"
SET TO TO "Orc"
SELECT 36
USE "entregas" GET "entregas"
SET TO TO "Orc"
SELECT 45
USE "tabfix"
SELECT 46
USE "taborc" GET "taborc"
SET TO TO "nrorc"
SELECT 50
USE "tabela"
GO k29
SELECT 1
DO "RECALGER.SPR"
CMD0f GETS
SET k17 k1f
SELECT 1
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
SELECT 2
USE "mater" GET "mater"
SET TO TO "Cod"
SELECT 3
USE "norca" GET "norca"
SET TO TO "Orca"
SELECT 4
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Cod"
SELECT 5
USE "verniz" GET "verniz"
SET TO TO "Cod"
SELECT 6
USE "plastico" GET "plastico"
SET TO TO "Cod"
SELECT 7
USE "fictec" GET "fictec"
SET TO TO "Cod"
SELECT 8
USE "faca" GET "faca"
SET TO TO "Cod"
SELECT 9
USE "guiapro" GET "guiapro"
SET TO TO "Orc"
SELECT 36
USE "entregas" GET "entregas"
SET TO TO "Orc"
SELECT 45
USE "tabfix"
SELECT 46
USE "taborc" GET "taborc"
SET TO TO "nrorc"
SELECT 50
USE "tabela"
GO k29
SELECT 1

PROCEDURE _2770LNGPG   && @1739
PUBLIC M1 , M2
SENHA = SPACE(4)
DO "senha.spr"
STORE SPACE(5) TO M1 , M2
SELECT 1
DO "prorca.spr"
SELECT 1

PROCEDURE _2770LNGPJ   && @17ce
PUBLIC M1 , M2
STORE SPACE(6) TO M1 , M2
DO "prlist.spr"

PROCEDURE _2770LNGPK   && @182c
PUBLIC M1 , M2
STORE SPACE(5) TO M1 , M2
DO "prlist1.spr"

PROCEDURE _2770LNGPN   && @188b
PUBLIC M1 , M2
STORE SPACE(5) TO M1 , M2
SELECT 2
USE
USE "Mater" GET "Mater"
SET TO TO "Cod"
GO k29
M1 = COD
GO k36
M2 = COD
DO "prmat.spr"

PROCEDURE _2770LNGPO   && @194c
PUBLIC MCOD , X
MCOD = SPACE(2)
X = 0
DO "verniz.spr"

PROCEDURE _2770LNGPQ   && @19b3
PUBLIC MCOD , X
MCOD = SPACE(2)
X = 0
DO "plastico.spr"

PROCEDURE _2770LNGPW   && @1a1c
PUBLIC M1 , M2 , MFERR , MFOTO , MOBS1 , MOBS2 , MCOND1 , MCOND2 , MCOND3 , MCOND4 , MNCOND1 , MNCOND2 , MNCOND3 , MNCOND4 , MPESO
MCH = "//"
SELECT 36
USE
USE "entregas" GET "entregas"
SET TO TO "Orc"
SEEK MCH
SHOW GETS
STORE SPACE(5) TO M1 , M2
STORE SPACE(40) TO MFOTO , MFERR , MOBS1 , MOBS2
STORE SPACE(3) TO MCOND1 , MCOND2 , MCOND3 , MCOND4
STORE SPACE(3) TO MNCOND1 , MNCOND2 , MNCOND3 , MNCOND4
MPESO = 0.000
DO "prguiap.spr"

PROCEDURE _2770LNGPY   && @1c04
PUBLIC M1 , M2 , MFERR , MFOTO , MOBS1 , MOBS2 , MCOND1 , MCOND2 , MCOND3 , MCOND4 , MNCOND1 , MNCOND2 , MNCOND3 , MNCOND4 , MPESO
MCH = "//"
SELECT 36
USE
USE "entregas" GET "entregas"
SET TO TO "Orc"
SEEK MCH
SHOW GETS
STORE SPACE(5) TO M1 , M2
STORE SPACE(40) TO MFOTO , MFERR , MOBS1 , MOBS2
STORE SPACE(3) TO MCOND1 , MCOND2 , MCOND3 , MCOND4
STORE SPACE(3) TO MNCOND1 , MNCOND2 , MNCOND3 , MNCOND4
MPESO = 0.000
DO "reguiap.spr"

PROCEDURE _2770LNGQ0   && @1dec
PUBLIC OP , MDT1 , MDT2
OP = 1
STORE SPACE(8) TO MDT1 , MDT2
DO "procnec.spr"

PROCEDURE _2770LNGQ2   && @1e66
CMD0f GETS
SET k17 k20
SELECT 1
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
SELECT 2
USE "mater" GET "mater"
SET TO TO "Cod"
SELECT 3
USE "norca" GET "norca"
SET TO TO "Orca"
SELECT 4
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Cod"
SELECT 5
USE "verniz" GET "verniz"
SET TO TO "Cod"
SELECT 6
USE "plastico" GET "plastico"
SET TO TO "Cod"
SELECT 7
USE "fictec" GET "fictec"
SET TO TO "Cod"
SELECT 8
USE "faca" GET "faca"
SET TO TO "Cod"
SELECT 9
USE "guiapro" GET "guiapro"
SET TO TO "Orc"
SELECT 36
USE "entregas" GET "entregas"
SET TO TO "Orc"
SELECT 45
USE "tabfix"
SELECT 46
USE "taborc" GET "taborc"
SET TO TO "nrorc"
SELECT 50
USE "tabela"
GO k29
DO "ORG.SPR"
CMD0f GETS
SET k17 k1f
SELECT 1
USE "fichaorc" GET "fichaorc"
SET TO TO "Orc"
SELECT 2
USE "mater" GET "mater"
SET TO TO "Cod"
SELECT 3
USE "norca" GET "norca"
SET TO TO "Orca"
SELECT 4
USE "\softway\cliorc" GET "\softway\cliorc"
SET TO TO "Cod"
SELECT 5
USE "verniz" GET "verniz"
SET TO TO "Cod"
SELECT 6
USE "plastico" GET "plastico"
SET TO TO "Cod"
SELECT 7
USE "fictec" GET "fictec"
SET TO TO "Cod"
SELECT 8
USE "faca" GET "faca"
SET TO TO "Cod"
SELECT 9
USE "guiapro" GET "guiapro"
SET TO TO "Orc"
SELECT 36
USE "entregas" GET "entregas"
SET TO TO "Orc"
SELECT 45
USE "tabfix"
SELECT 46
USE "taborc" GET "taborc"
SET TO TO "nrorc"
SELECT 50
USE "tabela"
GO k29
SELECT 1
