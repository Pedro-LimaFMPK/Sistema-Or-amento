# Revisão da lógica — o que levar (e corrigir) na migração para o SaaS

Revisão feita em 22/12/2026 sobre o motor de cálculo (`public/calc.js`), as telas e os dados reais do banco (21.936 orçamentos).
Para cada ponto, o documento diz o que acontece hoje, por que é um problema e o que fazer no sistema novo.

Prioridade:
- **Alta:** pode dar preço errado hoje.
- **Média:** distorce o preço em alguns casos.
- **Baixa:** organização e clareza.

---

## 1. Confirmar já (dados do cadastro)

| # | Ponto | Situação no banco hoje | O que confirmar |
|---|---|---|---|
| 1.1 | **Hora e acerto da KBA** | `*02` Impressão KBA = **R$ 500,00/h**; `*16` Acerto KBA = **R$ 500,00**; `*01` Copiagem = R$ 80,00 por chapa | Combinamos R$ 301,00/h. Alguém alterou para 500. Confirme qual vale. |
| 1.2 | **Colagem com nome trocado** | Na tela: 2) Manual e 3) Automática. No cálculo: a opção 2 usa `*08` "COLAGEM AUTOMÁTICA ESPECIAL" (R$ 0,04/un) e a opção 3 usa `*08A` "COLAGEM AUTOMÁTICA" (R$ 0,02/un). | Quem escolhe "Manual" paga a colagem automática especial. Diga qual é o certo: renomear a tela ou o cadastro. São 580 orçamentos com a opção 2 e 17.444 com a 3. |
| 1.3 | **Unidade do verniz** | O campo diz "Preço por m²" (ex.: base d'água = 120), mas o cálculo trata como **R$ por 1.000 folhas de 1 m²** (R$ 0,12 por m²). | Só o nome do campo está enganoso, a conta bate. No SaaS, guardar como R$/m² (0,12) para ninguém errar. |
| 1.4 | **Plástico sem preço mínimo** | A tabela de plástico tem a coluna "preço mínimo" (todos estão em 0), mas o cálculo ignora essa coluna. O verniz usa a dele. | Decidir se plástico tem mínimo por folha. |
| 1.5 | **PIS e COFINS com nomes trocados** | No mark-up dos orçamentos (ex.: 21941) aparece "COFINS 0,65%" e "PIS 3,00%". No regime cumulativo é o contrário: PIS 0,65% e COFINS 3%. O SaaS usa PIS 1,65% e COFINS 7,6% (regime não cumulativo). | O total não muda, só os nomes. Mas confirme o regime da empresa: se for o não cumulativo, os percentuais deste sistema estão baixos (3,65% contra 9,25%). |
| 1.6 | `*20 VERNIZ BLISTER` | Preço 0, não usado no cálculo. | Pode ser apagado. |

## 2. Lógica de cálculo: o que mudar no sistema novo

### Alta

**2.1 Corte vinco, relevo e hot stamping dependem da impressora (P2, P3, P4)**
A produtividade dessas etapas vem de uma tabela ligada à máquina de impressão: KBA tem uma faixa, bicolor outra.
Só que o corte vinco não roda na KBA, roda na máquina de corte e vinco. Hoje, imprimir o mesmo cartucho na KBA ou na bicolor muda o custo do corte vinco, e isso não faz sentido.
→ **No SaaS:** cada etapa usa o seu próprio equipamento, com velocidade, custo-hora e acerto próprios. A tabela `equipamentos` do SaaS já existe; falta ligar cada processo ao equipamento dele.

**2.2 Parâmetros de máquina "chumbados" no código**
Os parâmetros abaixo estão escritos dentro do programa e não aparecem em nenhuma tela:
- velocidade da KBA (10.000 fl/h);
- número de baterias (4);
- faixas da bicolor (6.000 a 8.000 fl/h);
- faixas de P2 a P4;
- vida útil da chapa na bicolor (30.000 folhas);
- rendimento da tinta (450 m²/kg);
- fator do hot stamping (6.000).

Para mudar qualquer um deles hoje é preciso um programador.
→ **No SaaS:** tudo isso vira cadastro de equipamento ou parâmetro, com data de validade ("vale a partir de"), para os orçamentos antigos continuarem explicáveis.

**2.3 O orçamento não guarda o preço que usou**
O orçamento grava os valores calculados, mas não os preços unitários de papel, hora e tinta. Depois que alguém aperta "Ajuste" ou edita um campo, não dá mais para saber de onde saiu o preço antigo.
É por isso que, na investigação, 90 orçamentos "mudaram" só por causa da troca do preço do papel 240 g/280 g.
→ **No SaaS:** cada orçamento guarda uma "foto" dos preços usados (papel, hora-máquina, acertos, tintas, mark-up). O recálculo com preço atual vira uma ação explícita, com registro de antes e depois.

**2.4 Custos zerados sem aviso**
Hoje, vários casos dão custo zero sem nenhuma mensagem:
- papel não cadastrado;
- tinta sem percentual;
- plástico sem formato de corte (1 caso no banco);
- hot stamping sem o formato 1;
- quantidade por folha vazia (61 orçamentos têm folhas impressas = 0).

O orçamento sai mais barato sem ninguém perceber.
→ **Já feito neste sistema:** caixa "Confira antes de enviar" no painel de preço. **No SaaS:** bloquear o envio ao cliente enquanto houver aviso, ou exigir justificativa.

### Média

**2.5 Quebra (perda) única para tudo**
Um único percentual (A06) aumenta igualmente o papel, a impressão, a colagem, a dobragem, o corte e o empacotamento. Isso causa duas distorções:
- **Pós-impressão:** colagem, dobragem, guilhotina e empacotamento são cobrados por unidade *com* a quebra (`quantidade × (1 + quebra)`), mas a peça perdida na impressão não chega a ser colada nem empacotada.
- **Tiragens pequenas:** a perda de acerto é fixa (folhas para acertar cor e registro), não proporcional. 2% de 1.000 folhas são 20 folhas, o que não dá para acertar uma KBA.

→ **No SaaS:** separar a perda em duas partes: folhas de acerto por cor ou processo (fixas) e perda de rodagem (%). O SaaS já usa "10% com mínimo de 120 folhas", que é melhor que hoje; o ideal é ter as duas partes. Nas etapas de acabamento, usar a quantidade que de fato chega a cada etapa.

**2.6 Folhas inteiras sempre +1**
`A09 = INT(folhas / pedaços) + 1` soma uma folha a mais mesmo quando a divisão é exata (ex.: 2.000 ÷ 2 = 1.000 → cobra 1.001). O impacto é pequeno: uma folha por orçamento.
→ **No SaaS:** arredondar para cima só quando houver resto.

**2.7 Corte guilhotina por unidade**
A guilhotina é cobrada por cartucho (R$ 0,001 × quantidade com quebra), mas o trabalho real é por pilha e por número de cortes.
→ **No SaaS:** cobrar por número de cortes × pilhas (folhas ÷ altura da pilha), ou por hora da guilhotina.

**2.8 Carreto fixo**
O carreto (`*12`, R$ 300) é o mesmo para 1.000 ou 500.000 cartuchos.
→ **No SaaS:** calcular por peso, que o sistema já sabe (o kg de papel sai da conta do papel), ou por faixa de peso e volume.

**2.9 Hot stamping usa quantidade sem quebra**
A matéria-prima do hot stamping usa a quantidade final (A04), enquanto a mão de obra usa as folhas impressas. Também não aparece em lugar nenhum de onde vem o divisor 6.000.
→ **No SaaS:** documentar a fórmula (metros de fita por peça × peças) e usar a mesma base de quantidade nas duas partes.

**2.10 Gofragem sem acerto**
Relevo, corte vinco e hot stamping cobram acerto; a gofragem não cobra.
→ Confirmar se ela também precisa de acerto.

**2.11 Chapa da KBA sem vida útil**
Na bicolor, a copiagem multiplica as chapas pelas tiragens acima de 30.000 folhas. Na KBA, não: uma tiragem de 300.000 folhas usa o mesmo jogo de chapas.
→ Confirmar a vida útil da chapa na KBA.

### Baixa

**2.12 Preço negociado não mostra a margem.** Quando o vendedor dá desconto (há preço negociado em 21.000 orçamentos), o sistema não mostra quanto sobrou de lucro.
→ **No SaaS:** mostrar o lucro real em % e em R$ no preço negociado e avisar quando ficar abaixo de um mínimo.

**2.13 Status do orçamento não é usado.** O campo APROVA existe, mas nenhum orçamento está aprovado: não há controle de enviado, aprovado ou perdido.
→ **No SaaS:** criar o funil (rascunho → enviado → aprovado ou perdido, com motivo), essencial para medir conversão.

**2.14 Mark-up: só a 1ª linha é usada.** As linhas 2 e 3 do mark-up (SEG/TER), herdadas do sistema antigo, são calculadas mas não aparecem nem entram no preço.
→ No SaaS, migrar só a 1ª linha.

**2.15 Despesa financeira por média simples.** A média dos prazos é simples (30/60/90 = 60 dias) e não pondera o valor de cada parcela. Funciona para parcelas iguais.
→ No SaaS, ponderar se houver entrada ou parcelas diferentes.

---

## 3. Estrutura dos dados para migrar

- **Campos com código antigo** (A01, A04, A13…). O mapa de cada campo está em `docs/LOGICA-DE-CALCULO.md`. Na migração, converter para nomes claros (`quantidade`, `custo_papel`…) e guardar o código antigo só como referência.
- **Tintas em 8 posições fixas e hot stamping em 4 formatos fixos.** No SaaS, cada um vira uma lista de itens, sem limite de quantidade.
- **Itens de custo como lista.** Cada linha do custo deve virar um item com tipo, quantidade, unidade, preço unitário, origem (cadastro ou digitado) e total. Isso resolve o item 2.3 e deixa a ficha de custo explicável.
- **Várias quantidades** hoje são uma lista dentro do orçamento (`QTDS`). No SaaS, cada quantidade deve guardar o próprio resultado.
- **Clientes:** a chave é o CNPJ. Ficaram para trás 4 pares duplicados, 2 sem CNPJ e 4 com CNPJ de tamanho errado (decisão de 21/12: "deixar como está"). Limpar antes de importar no SaaS.
- **Histórico:** desde 21/12 todas as alterações ficam na tabela `historico`. Levar junto se quiser auditoria.

## 4. Diferenças já encontradas entre este sistema e o SaaS

| Tema | Este sistema | SaaS hoje | Recomendação |
|---|---|---|---|
| Papel | área da folha inteira ÷ pedaços (correto) | usa a folha inteira 66×96 por meia folha impressa (**cobra o dobro**) | corrigir o SaaS (ver conversa de 21/12) |
| Velocidade da KBA | 10.000 fl/h | 13.000 fl/h | alinhar |
| Hora-máquina | cadastro `*02` (500 hoje) | 120 por padrão; equipamentos com custo-hora 0 | preencher o custo-hora dos equipamentos |
| Acerto | por passada (`*16`) | R$ 75–150 por cor | decidir o modelo (por cor é o mais usado) |
| Quebra | % único | 10% com mínimo de 120 folhas | ver 2.5 |
| Mark-up | ICMS, PIS, COFINS, comissão, desp. financeira e lucro "por dentro" | mesma ideia (ICMS 18, PIS 1,65, COFINS 7,6, prazo 1, lucro 30) | manter um mark-up próprio por orçamento (pedido de 21/12) |

## 5. Já feito neste sistema (22/12/2026)

- Visual novo e versão para celular (menu recolhível, preço fixo embaixo, listas em cartões, telas cheias nos diálogos).
- Avisos de orçamento incompleto no painel de preço (item 2.4).
- Preço por milheiro no painel de preço.
- Nenhuma regra de preço foi alterada: as mudanças da seção 2 ficam para o SaaS ou para quando você aprovar.
