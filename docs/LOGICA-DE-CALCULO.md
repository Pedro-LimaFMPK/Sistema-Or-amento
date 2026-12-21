# Lógica de cálculo do orçamento

Esta lógica foi reconstruída a partir do programa original `CUSTO.EXE` (FoxPro 2.6 para Windows, 2007).
O executável foi aberto e o código compilado de cada tela foi decompilado (a pasta `fonte-decompilada/` traz o resultado).
A implementação nova está em [`public/calc.js`](../public/calc.js). Os outros módulos do programa antigo estão em [SISTEMA-COMPLETO.md](SISTEMA-COMPLETO.md).

Os nomes dos campos são os mesmos do arquivo `FICHAORC.DBF` (A01, A04, A13…), para manter a rastreabilidade.
Os preços vêm do cadastro de **Materiais / Mão de obra** (`MATER.DBF`, campo `PCOME`). Os códigos iniciados por `*` são parâmetros de mão de obra.

## Quantidades

| Campo | Significado | Fórmula |
|---|---|---|
| A04 | Quantidade | digitado |
| A05 | Nº de cores | digitado |
| A06 | Quebra (%) | digitado |
| LAMI | Lâmina | digitado |
| A07 | Quantidade por folha | digitado |
| A07A | Quantidade de pedaços | digitado |
| **R4** | qtd. com quebra | `A04 × LAMI × (A06/100 + 1)` |
| **A08** | Folhas impressas | `R4 / A07` (arredondado para inteiro) |
| **A09** | Folhas inteiras | `INT(R4 / (A07 × A07A)) + 1` |

Produtividade da máquina (P1…P4), fixa no programa, conforme a máquina (MB) e as folhas impressas (A08).
Desde dez/2026 a máquina 1 é a **KBA Rapida 105** (Koenig & Bauer, 4 baterias de cor + 1 de verniz), no lugar da monocolor: P1 = 10.000 folhas/hora (13.000 até 21/12/2026) e hora de impressão (`*02`) = R$ 301,00. P2…P4 (hot stamping, corte vinco, relevo) continuam como no sistema antigo.

| MB | A08 | P1 | P2 | P3 | P4 |
|---|---|---|---|---|---|
| 1 (KBA Rapida 105) | até 3.000 | 10000 | 1000 | 800 | 750 |
| 1 | 3.001–6.000 | 10000 | 1200 | 900 | 850 |
| 1 | 6.001–10.000 | 10000 | 1250 | 930 | 870 |
| 1 | 10.001–20.000 | 10000 | 1350 | 1000 | 930 |
| 1 | acima de 20.000 | 10000 | 1420 | 1080 | 1000 |
| 2 (bi) | até 5.000 | 6000 | 1000 | 800 | 750 |
| 2 | 5.001–10.000 | 7000 | 1200 | 900 | 850 |
| 2 | 10.001–30.000 | 7500 | 1250 | 930 | 870 |
| 2 | acima de 30.000 | 8000 | 1420 | 1080 | 1000 |

## Itens de custo

| Campo | Item | Fórmula |
|---|---|---|
| A13 | Papel | `preço(A10) × (A11A/100) × (A11B/100) × (A12/1000) × A09` (kg × R$/kg) |
| A14, A15, A16, A18 | Acerto de máquina (era "Arte final"), composição, fotolito, montagem | digitados |
| A17 | Contato | `A17A × A17B × A17C × preço(*21)` |
| A35 | Corte guilhotina | `A04 × (A06/100+1) × preço(*05)` |
| A19 | Copiagem | KBA: `A05 × LAMI × preço(*01)`; bi: `A05 × LAMI × preço(*01B) × ⌈A08/30000⌉` |
| A20 | Impressão | KBA: `(preço(*02) × A08/P1 + preço(*16)) × ⌈A05×LAMI/4⌉`; bi: `(preço(*02B) × A08/P1 + preço(*16B)) × ⌈A05×LAMI/2⌉` |
| A22…A32B | Tintas (8 linhas) | `R × %/100 × preço(tinta)`, com `R = A11A × A11B / 10000 × A09 / 450` |
| A33 | Plástico (PV = 1 ou 3) | `FC1 × FC2 / 10000 × A08 × preço m²(plástico)` |
| A34 | Verniz (PV = 2 ou 3) | `unit = A11A × A11B / 10000 / A07A × preço m²(verniz)`, mínimo = preço mínimo; `A34 = unit × A08 / 1000` |
| A40A | Colagem | 2 = Manual: `A04 × (A06/100+1) × preço(*08)`; 3 = Automática: idem com `*08A` |
| A36 | Chapa corte vinco | digitado |
| A37A | Corte vinco | `preço(*06) × A08/P3 + preço(*17)` |
| A38A | Relevo | `preço(*07) × A08/P4 + preço(*18)` |
| A39 | Clichê | digitado |
| A41A | Dobragem | `A04 × (A06/100+1) × preço(*09)` |
| A42A | Empacotamento | `A04 × (A06/100+1) × preço(código do pacote)` |
| A43 | Carreto | `preço(*12)` |
| A44 | Clichê do hot stamping | digitado |
| A46A | Hot stamping, matéria-prima | `A04 / (6000 / Σ formatos) × preço(*13 nacional / *15 importado)` |
| A47 | Hot stamping, mão de obra | `A08 / P2 × vezes × preço(*14) + preço(*19)` |
| GOFR1 | Gofragem | `A08 × preço(*GF) / 1000`. **Entra no custo total** (no sistema original era calculada mas ficava de fora). |

## Totais

```
A49 Custo total     = soma de A13 A14 A15 A16 A17 A18 A19 A20, tintas, A33 A34 A35 A36
                      A37A A38A A39 A40A A41A A42A A43 A44 A46A A47 GOFR1
A48 Fator           = fator do mark-up do orçamento
A51 Total de venda  = A49 × A48
A50 Preço unitário  = A51 / A04
```

## Mark-up ("fator sobre preço de venda", TABORC)

```
Desp. financeira % = (média dos prazos de pagamento informados) × (desp. financeira p/ 30 dias %) / 30
Total %            = ICMS + COFINS + PIS + Comissão (4 linhas) + desp. financeira + lucro
Fator              = 100 / (100 − Total %)       (arredondado a 2 casas)
```

Cada orçamento tem o seu mark-up. Quando ainda não tem, ele é criado a partir do **Mark-up padrão** (antigo `TABFIX.DBF`).
Para cliente de fora de SP aparece o aviso para verificar o ICMS do estado, e um ICMS zerado não é aceito.
Alterar os percentuais exige a senha (antigo `TABELA.DBF`, campo `T_AC1`).

## Arredondamentos

Os valores são arredondados como o FoxPro faz ao gravar no campo: A08/A09 inteiros, valores em R$ com 2 casas, preço unitário com 4 casas, fator com 2 casas.
Isso importa porque o cálculo seguinte usa o valor já arredondado (por exemplo, a impressão usa A08 inteiro).

## Diferenças conhecidas do sistema antigo

No sistema antigo, a tela e o botão **Ajuste** calculavam algumas coisas de jeitos diferentes. O aplicativo novo segue o que está gravado nos orçamentos reais:

* **Impressão bicolor.** O Ajuste do sistema antigo usava `⌈cores/2 + 0,5⌉` passadas (4 cores = 3) e a tela usava `⌈cores/2⌉`. Desde dez/2026 o site usa `⌈cores/2⌉` (4 cores = 2 passadas), conforme a gráfica.
* **Corte vinco, relevo e empacotamento.** O custo segue o indicador S/N gravado (A37, A38, A42).
* **Corte guilhotina.** É recalculado sempre que a quantidade muda, como no Recálculo (RECALC) antigo. Só o Recálculo geral (RECALGER) mantinha o valor gravado.

Na conferência com os 60 orçamentos mais recentes, 55 deram resultado **idêntico em todos os campos**. Os 5 restantes têm valores que foram calculados pela tela antiga com regras diferentes das do Ajuste, como descrito acima.
Para repetir a conferência: `node test/verifica.js "C:\caminho\do\sistema\antigo" 60`.

## Comparação com os orçamentos reais (dez/2026)

Recalculei os últimos 300 orçamentos do FICHAORC.DBF com o cálculo do site.
197 deram exatamente o valor gravado. Nenhuma das 103 diferenças é erro do
cálculo do site:

| Causa | Orçamentos | Explicação |
|---|---|---|
| Preço do papel mudou no cadastro | 90 | Papéis 240 g (240IA, 240IB) estavam a R$ 9,00/kg e hoje estão a R$ 8,50; papéis 280 g (280IA, 280IB) estavam a R$ 8,50 e hoje a R$ 9,00. Confirmado em 21/12/2026: os preços atuais do cadastro estão certos. Um orçamento (260N1) usou R$ 9,317/kg. |
| Valor velho no sistema antigo depois de mudar a quantidade | 10 | O corte guilhotina (A35) e as tintas 7 e 8 (A32A, A32B) não eram recalculados quando a quantidade ou a quebra mudava, e a impressão e o corte e vinco às vezes usavam a faixa de produtividade da quantidade anterior. O site recalcula certo. |
| Bicolor gravado sem o "Ajuste" | 4 | No sistema antigo, a tela e o Recálculo usam passadas = cores ÷ 2 (4 cores = 2 passadas); só o botão Ajuste soma 0,5 (4 cores = 3 passadas). Em 2026, 596 orçamentos bicolor usaram a regra do Ajuste e 6 não. Desde dez/2026 o site usa cores ÷ 2 (4 cores = 2 passadas). |
| Opção de colagem inválida (X40 = 5) | 1 | O sistema antigo mantinha o valor digitado; o site zera. |
| Hot stamping sem a mão de obra preenchida | 1 | Orçamento incompleto no sistema antigo. |

Alguns orçamentos têm mais de uma causa. Os casos que batem viraram os testes
automáticos (`test/`).
