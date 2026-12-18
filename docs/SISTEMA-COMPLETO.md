# O sistema antigo inteiro (CUSTO.EXE): o que cada parte faz e como calcula

Complementa o [LOGICA-DE-CALCULO.md](LOGICA-DE-CALCULO.md), que descreve o cálculo do orçamento em si.
Aqui estão **todos os outros módulos** do programa antigo, lidos a partir do código decompilado de cada tela
(`fonte-decompilada/`). Os nomes de campo são os dos arquivos `.DBF`.

Legenda: ✅ já existe na versão web · ⬜ ainda não existe na versão web.

## Mapa do menu antigo

| Menu | Opção | Tela | Web |
|---|---|---|---|
| Senha | Troca das senhas | SENHAP | ✅ (substituído por login individual + senha do mark-up em Configurações) |
| Mark-Up | Mark-up padrão | TABFIX | ✅ |
| Ficha Técnica | Manutenção / Impressão | FICTEC, PRORCAF | ⬜ |
| Orçamento | Manutenção | ORCAME | ✅ |
| | Recálculo (geral) | RECALGER | ⬜ (de propósito, ver abaixo) |
| | Ficha de Custo | PRORCA | ✅ parcial (botão Imprimir/PDF do orçamento) |
| | Lista Preço (por cliente / geral) | PRLIST, PRLIST1 | ⬜ |
| | Posição das Entregas | GUIAS | ⬜ |
| | Encerramento das Entregas | ENCERRA, ENCEG | ⬜ |
| Mater/M.Obra, Verniz, Plástico, Cliente | Cadastros e listagens | MATERIAL, VERNIZ, PLASTICO, CLIENTE, PR* | ✅ cadastros · ⬜ listagens impressas |
| Guia Produção | Emissão / Reemissão | PRGUIAP, REGUIAP | ⬜ |
| Necessidades | Processamento / Relatórios | PROCNEC, RELNEC | ⬜ |
| cArta | Carta proposta | PRCARTA | ⬜ |
| oRganiza | Compactar e reindexar arquivos | ORG | não se aplica (o banco novo faz isso sozinho) |

---

## 1. Mark-up (TABORC, TABORC1, XTABORC, TABICM, TABFIX)

Fórmula (igual em todas as telas):

```
Desp. financeira %  = média dos prazos CONDPAG1..4 preenchidos × DESFI30DD / 30
Total %             = PRIPORC1..4 (ICMS, COFINS, PIS, comissão) + desp. financeira + LUCPRIPOR
Fator (FAPRIPOR)    = 100 / (100 − Total %)
Prazos negociados COND1..4 = prazos de tabela CONDPAG1..4 quando estão em branco
```

* Só o **fator da 1ª linha (FAPRIPOR)** forma o preço. Existem a 2ª e a 3ª linha (SEG e TER, com lucro de 15% e 10% no padrão),
  mas nenhuma tela permite digitá-las e nada as usa. Foram deixadas de fora.
* **Senha errada** abre a tela só de leitura (TABORC1). Falha do original: nela ainda dá para mudar os prazos, o que muda o fator e o preço.
  Na web, com a senha errada nada muda.
* **Cliente de fora de SP** (XTABORC e TABICM, que são cópias uma da outra): aparece o aviso "verificar o ICMS do estado" e a tela não sai enquanto o ICMS estiver zerado.
  **Não existe tabela de ICMS por estado**: a alíquota é digitada à mão.
* **Mark-up padrão (TABFIX):** de onde nasce o mark-up de cada orçamento novo. Não tem prazos, então a despesa financeira só aparece no orçamento.
  Falha do original: com total de exatamente 100% ele grava num campo que não existe e o programa dá erro.

## 2. Recálculo geral (RECALGER) e Recálculo com outra quantidade (RECALC)

**RECALGER**: menu Orçamento › Recálculo.
* Recalcula **todos** os orçamentos gravados com os preços atuais dos cadastros e grava por cima, sem senha e sem volta.
* Não refaz o mark-up: só relê o fator gravado. Orçamento sem mark-up fica com preço zero.
* Usa **regras mais antigas e com erros** em relação à tela do orçamento:
  * ignora a lâmina (LAMI) nas folhas, na copiagem e na impressão, o que afeta 221 orçamentos;
  * na bicolor arredonda as passadas sem o "+0,5", ou seja, 4 cores dão 2 passadas em vez de 3;
  * recalcula só 6 das 8 linhas de tinta;
  * no verniz procura o código do **plástico** (TIPO) em vez do verniz (TIPO1);
  * em "plástico + verniz" zera os dois custos, o que afeta 189 orçamentos;
  * não recalcula o corte guilhotina.
* **Na web não existe de propósito.** O botão **Ajuste** recalcula um orçamento por vez com as regras certas.
  Se precisarem do recálculo em massa, dá para fazer um com as regras certas e com cópia de segurança antes.

**RECALC**: botão "Recálculo" no orçamento.
* Copia o orçamento e o mark-up dele com o próximo número e a quantidade nova.
* Recalcula o corte guilhotina com a quantidade nova. O resto é recalculado pela tela.
* ✅ A web faz o mesmo.

## 3. Ficha técnica do produto (FICTEC, FICOBS, FICAPO, TELAF e telas "F")

* É uma "cópia sem preços" do orçamento, por **referência do produto** (A03A, numeração automática).
* Guarda papel, formato, gramatura, cores e tintas com %, plástico e verniz, hot stamping, corte vinco, relevo, dobragem, pacote, desenho (imagem) e 10 linhas de observação.
* **Faca:** o código busca no cadastro de facas (FACA.DBF) e traz produto, nº da faca, formato e largura × altura × profundidade.
  A busca aceita "a faca mais próxima não menor que" uma largura, altura ou profundidade.
* **Horas de fabricação (FICAPO):** para cada etapa (offset, verniz, plástico, hot stamping, corte, colagem) soma tempo de máquina + acerto, em hh:mm.
  Guilhotina e revisão não têm acerto. O total geral fica em HTOT.
  Falha do original: o acerto de uma etapa (AGO) entra no total geral mas não no total da etapa.
* Um orçamento pode ser **criado a partir de uma ficha técnica** (PRCREF) ou de um **pré-orçamento** de outro sistema, `\precusto` (PRCPRE).
* Falha do original: a ficha calcula o verniz dividindo por "pedaços" (A07A), que a ficha nem pede.

## 4. Guia de produção (PRGUIAP, REGUIAP)

**Emissão:** digita-se o nº do orçamento.
* O sistema copia o orçamento para uma **guia** com número próprio e a data de hoje.
* Abre ou atualiza o **controle de entregas** do orçamento.
* Ajustar a quantidade recalcula só as folhas, **sem a lâmina**:
  `folhas impressas = qtd × (1 + quebra%) / qtd p/ folha` e `folhas inteiras = INT(qtd com quebra / (qtd p/ folha × pedaços)) + 1`.
* **Peso do papel:** `folhas inteiras × (largura/100 × altura/100) × gramatura/1000` = kg.
* Traz do mark-up: o **ICMS** (a linha cuja descrição começa com "ICMS") e os **prazos de tabela e negociados**.
* Traz da ficha técnica: fotolito, faca e observações.
* Imprime 3 folhas:
  * **técnica:** papel, cores, tintas, formatos, folhas, entrega;
  * **acabamento:** hot stamping, pacote, verniz/plástico, faca;
  * **comercial:** endereço do cliente, preço orçado × preço negociado, prazos, peso, ICMS.

**Reemissão:** reimprime uma guia pelo número dela.

Falhas do original:
* digitar o mesmo orçamento cria outra guia, sem aviso;
* mudar a quantidade duas vezes cria entregas repetidas;
* uma 2ª guia do mesmo orçamento sobrescreve o total a fabricar, e o saldo fica errado;
* preço e prazos negociados editados na guia não chegam à folha comercial;
* a reemissão sobrescreve os prazos negociados com os do mark-up;
* a folha de acabamento pode sair com o código de uma faca qualquer.

## 5. Entregas (ENTREGAS: posição e encerramento)

Cada orçamento tem um controle com:
* **total a fabricar** (`TOTAL`);
* **preço unitário** (`VLUNIT`, o negociado);
* **valor total** = `TOTAL × VLUNIT`;
* até **6 entregas**, cada uma com data, quantidade, nota fiscal e guia;
* **saldo** = `TOTAL − soma das quantidades` (o original só conta a partir da 1ª nota fiscal digitada);
* **valor do saldo** = `saldo × VLUNIT` ("total a receber").

**Posição das entregas** é um relatório por orçamento, só os em aberto ou geral. Mostra o saldo inicial, cada entrega com o valor e o saldo final.

**Encerramento geral** apaga os controles com saldo ≤ 0. Falhas graves do original:
* como o saldo só passa a contar com a 1ª nota fiscal, **pedidos em aberto sem nota nenhuma também são apagados**;
* o "encerramento individual" chama uma tela que não existe (`encei.spr`) e dá erro.

## 6. Necessidades de material (PROCNEC, RELNEC)

Para um período de datas de **emissão das guias de produção**, calcula quanto material vai ser preciso. Cada processamento apaga o anterior.

| Material | Quantidade | Consumo |
|---|---|---|
| Papel | folhas inteiras (A09) por código de papel, com formato e gramatura | — (o relatório trabalha com as folhas) |
| Tinta (até 8 por guia) | folhas inteiras | `largura × altura / 10000 × folhas / 450 × % da tinta / 100` (mesma conta do custo da tinta) |
| Plástico | folhas impressas (A08) | `FC1 × FC2 / 10000 × folhas impressas` = m² |
| Verniz | folhas inteiras e impressas | `largura × altura / 10000 / pedaços × folhas impressas / 1000` (mesma área do custo do verniz) |
| Pacote | quantidade (A04) e quebra | — |
| Hot stamping | peças e folhas | `peças / (6000 / soma das áreas)` (mesma conta do custo da matéria-prima do hot) |

Relatórios agrupados por material: papel, tinta, plástico, verniz, hot, pacote e "geral" com todos.

Falhas do original:
* se o 1º mês do período não tiver guia, **nada é processado**;
* plástico e verniz entram sempre que o código está preenchido, mesmo que a opção (PV) diga que não tem;
* o hot stamping não multiplica pelo nº de passadas (VEZ);
* datas com ano de 2 dígitos.

## 7. Carta proposta (PRCARTA)

* Junta **até 3 orçamentos** (por exemplo, 3 quantidades do mesmo produto): para cada um, quantidade (A04) e preço (A52).
* Do 1º orçamento tira o cliente, o contato (cadastro de clientes) e a frase
  "preços para *descrição*, em papel *gramatura* grs, [plastificado / envernizado / plastificado e envernizado,] impresso em *N* cor(es)".
* Textos padrão:
  * ICMS incluso;
  * 8% de IPI;
  * ferramental incluso;
  * condição 28 ddl;
  * prazo a combinar;
  * remetente fixo "Goffredo".
* Falha do original: o preço sai com o título "R$ o milheiro", mas o valor é o preço **por unidade** (A52). A lista de preços tem o mesmo problema.

## 8. Lista de preços (PRLIST, PRLIST1)

* **Por cliente:** orçamentos de um intervalo de códigos de cliente, agrupados por cliente.
* **Geral:** orçamentos de um intervalo de números.
* Colunas: nº, quantidade, referência, descrição, preço unitário. Sem filtro por data nem "só o mais recente".

## 9. Ficha de custo (PRORCA)

Impressão de um intervalo de orçamentos com o mark-up.
* **Com a senha:** sai completa.
* **Sem a senha:** esconde impostos, despesa financeira e lucro, mas mostra a comissão (`total de venda × % comissão`).

✅ A web imprime um orçamento por vez, completo.

## 10. Cadastros e senhas

* **Materiais / mão de obra:** código, descrição, unidade, fornecedor, preço (PCOME), formato e gramatura.
  Os códigos com `*` são os preços de mão de obra usados no cálculo (ver LOGICA-DE-CALCULO.md).
  Observação: no cadastro, `*08` se chama "Colagem automática especial", mas a tela do orçamento usa o `*08` na opção **2 = Manual**.
  Vale conferir se o nome ou o preço estão certos.
* **Verniz / Plástico:** preço por m² (e preço mínimo no verniz). Falha do original: o código automático volta para "00" depois do 99.
* **Clientes:** novo cliente pelo CNPJ, que não pode repetir. O código é o último + 1. Cliente com código começando em "9" é avulso, com nome digitado no orçamento.
* **Senhas:** uma senha única e compartilhada, gravada em texto puro.
  `T_AC1` libera o mark-up e a ficha de custo completa. `T_AC2` libera a troca das senhas.
  **Na web:** login individual por e-mail e senha guardada com criptografia, mais a senha do mark-up.
* **Exclusões:** marcavam o registro como apagado. O "Organiza" removia de vez e reindexava.
  Falha do original: excluir um orçamento apagava o mark-up pelo nº do pré-orçamento, e podia apagar o mark-up errado.

## 11. Código morto encontrado (não fazia nada)

* **PROCEORC:** rotina antiga de cálculo em modo texto, com regras velhas, como um percentual extra A48A. Nunca é chamada.
  244 orçamentos antigos ainda têm A48A preenchido, mas o programa atual ignora.
* **CFINAL** (tela "Custo final" antiga), **TINTA1F** e **PROBROW** (rotinas de estoque e contas de outro sistema): nunca são chamadas.
* **VTX:** tinha uma "data de validade" que fechava o programa; estava desligada.
* **Gofragem (GOFR1):** é calculada, mas não entra no custo total. A web mantém igual ao original.
