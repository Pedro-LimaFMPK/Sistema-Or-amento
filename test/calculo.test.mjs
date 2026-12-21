// Testes do cálculo do orçamento.
// Rode com: npm test
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { carregarCalc, carregarCasos, contextoDePrecos } from './carregar-calc.mjs';

const Calc = carregarCalc();
const { precos, casos } = carregarCasos();
const ctx = contextoDePrecos(precos);
const copia = (o) => JSON.parse(JSON.stringify(o));
const tolerancia = (campo) => (campo === 'A50' ? 0.0002 : 0.011);

function confere(obtido, esperado, nome) {
  const erros = [];
  for (const [campo, valor] of Object.entries(esperado)) {
    const v = obtido[campo] || 0;
    if (Math.abs(v - (valor || 0)) > tolerancia(campo)) erros.push(`${campo}: esperado ${valor}, calculado ${v}`);
  }
  assert.deepEqual(erros, [], `${nome}\n  ${erros.join('\n  ')}`);
}

// 1) Orçamentos reais: o cálculo tem que dar exatamente o que o sistema antigo gravou.
//    Exceção (dez/2026): a impressão da máquina 1 (agora KBA Rapida 105) e da bicolor
//    com nº par de cores mudou de regra. Nesses casos o resto tem que bater igual e o
//    custo muda só pela diferença da impressão.
const mudouImpressao = (e) => +e.MB === 1 || (+e.MB === 2 && (+e.A05 * (+e.LAMI || 0)) % 2 === 0 && +e.A05 > 0);
const DEPENDE_DA_IMPRESSAO = ['A20', 'A49', 'A51', 'A50'];
for (const caso of casos) {
  test(`orçamento real ${caso.orcamento} (${caso.data}) dá o mesmo valor do sistema antigo`, () => {
    const o = Calc.recalcular(copia(caso.entrada), ctx, null, { FAPRIPOR: caso.entrada.A48 });
    if (!mudouImpressao(caso.entrada)) return confere(o, caso.esperado, `orçamento ${caso.orcamento}`);
    const resto = Object.fromEntries(Object.entries(caso.esperado).filter(([k]) => !DEPENDE_DA_IMPRESSAO.includes(k)));
    confere(o, resto, `orçamento ${caso.orcamento}`);
    const custoEsperado = caso.esperado.A49 - caso.esperado.A20 + o.A20;
    assert.ok(Math.abs(o.A49 - custoEsperado) <= 0.011, `custo do orçamento ${caso.orcamento}: esperado ${custoEsperado}, calculado ${o.A49}`);
  });
}

// 2) Mudar a quantidade na tela tem que dar o mesmo que recalcular tudo.
//    (No sistema antigo, o corte guilhotina e a faixa de produtividade às vezes
//    ficavam com o valor da quantidade anterior.)
test('mudar a quantidade recalcula tudo o que depende dela', () => {
  for (const caso of casos) {
    for (const fator of [0.5, 2, 7]) {
      const novaQtd = Math.round(caso.entrada.A04 * fator);
      const base = Calc.recalcular(copia(caso.entrada), ctx, null, { FAPRIPOR: caso.entrada.A48 });
      const editado = Calc.recalcular({ ...copia(base), A04: novaQtd }, ctx, ['A04'], { FAPRIPOR: caso.entrada.A48 });
      const completo = Calc.recalcular({ ...copia(caso.entrada), A04: novaQtd }, ctx, null, { FAPRIPOR: caso.entrada.A48 });
      const campos = Object.fromEntries(Object.keys(caso.esperado).map((k) => [k, completo[k]]));
      confere(editado, campos, `orçamento ${caso.orcamento} com ${novaQtd} unidades`);
    }
  }
});

// 3) Totais: custo = soma dos itens; venda = custo × fator; unitário = venda ÷ quantidade.
test('totais seguem custo × fator e venda ÷ quantidade', () => {
  for (const caso of casos) {
    const o = Calc.recalcular(copia(caso.entrada), ctx, null, { FAPRIPOR: caso.entrada.A48 });
    const soma = Calc.ITENS_CUSTO.reduce((a, k) => a + (+o[k] || 0), 0);
    assert.ok(Math.abs(o.A49 - soma) <= 0.011, `custo ${caso.orcamento}`);
    assert.ok(Math.abs(o.A51 - o.A49 * o.A48) <= 0.011 + o.A48 * 0.005, `venda ${caso.orcamento}`);
    assert.ok(Math.abs(o.A50 - o.A51 / o.A04) <= 0.0002, `unitário ${caso.orcamento}`);
  }
});

// 4) Gofragem entra no preço (mudança pedida em dez/2026).
test('gofragem soma no custo e no preço final', () => {
  const caso = casos.find((c) => c.entrada.A08 || c.esperado.A08);
  const sem = Calc.recalcular({ ...copia(caso.entrada), GOFR: 2 }, ctx, null, { FAPRIPOR: caso.entrada.A48 });
  const com = Calc.recalcular({ ...copia(caso.entrada), GOFR: 1 }, ctx, null, { FAPRIPOR: caso.entrada.A48 });
  const esperado = Calc.rnd((sem.A08 * precos.materiais['*GF'].PCOME) / 1000, 2);
  assert.equal(sem.GOFR1, 0);
  assert.equal(com.GOFR1, esperado);
  assert.ok(esperado > 0);
  assert.ok(Math.abs(com.A49 - (sem.A49 + esperado)) <= 0.011);
  assert.ok(com.A50 > sem.A50, 'o preço do cartucho tem que subir com gofragem');
});

// 5) Passadas na máquina: cores ÷ baterias, arredondado para cima.
const impressao = (MB, cores, folhas = 10000) =>
  Calc.recalcular({ MB, A05: cores, LAMI: 1, A04: folhas, A07: 1, A07A: 1, A06: 0 }, ctx, null, { FAPRIPOR: 1 });
test('bicolor: 2 cores por passada (4 cores = 2 passadas)', () => {
  const passadas = (cores) => {
    const o = impressao(2, cores);
    const { P1 } = Calc.produtividade(2, o.A08);
    const porPassada = precos.materiais['*02B'].PCOME * (o.A08 / P1) + precos.materiais['*16B'].PCOME;
    return Math.round(o.A20 / porPassada);
  };
  assert.deepEqual([1, 2, 3, 4, 5, 6].map(passadas), [1, 1, 2, 2, 3, 3]);
});

test('KBA Rapida 105: até 4 cores numa passada, 13.000 folhas por hora', () => {
  assert.deepEqual([1, 2, 3, 4, 5, 8, 9].map((c) => Calc.passadasNaMaquina(c, 4)), [1, 1, 1, 1, 2, 2, 3]);
  for (const folhas of [500, 5000, 26000, 100000]) assert.equal(Calc.produtividade(1, folhas).P1, 13000);
  // 26.000 folhas, 4 cores, hora a R$ 301 e acerto a R$ 50: 2 horas + 1 acerto.
  const ctxKba = contextoDePrecos({ ...precos, materiais: { ...precos.materiais, '*02': { PCOME: 301 } } });
  const o = Calc.recalcular({ MB: 1, A05: 4, LAMI: 1, A04: 26000, A07: 1, A07A: 1, A06: 0 }, ctxKba, null, { FAPRIPOR: 1 });
  assert.equal(o.A08, 26000);
  assert.equal(o.A20, Calc.rnd(301 * 2 + precos.materiais['*16'].PCOME, 2));
  // copiagem continua uma chapa por cor
  assert.equal(o.A19, Calc.rnd(4 * precos.materiais['*01'].PCOME, 2));
  // 5 cores: duas passadas
  const o5 = Calc.recalcular({ MB: 1, A05: 5, LAMI: 1, A04: 26000, A07: 1, A07A: 1, A06: 0 }, ctxKba, null, { FAPRIPOR: 1 });
  assert.equal(o5.A20, Calc.rnd((301 * 2 + precos.materiais['*16'].PCOME) * 2, 2));
});

// 6) Mark-up: fator = 100 ÷ (100 − soma dos percentuais).
test('mark-up: fator sobre o preço de venda', () => {
  const m = Calc.calcularMarkup({
    PRIPORC1: 10, PRIPORC2: 5, PRIPORC3: 3, PRIPORC4: 2, LUCPRIPOR: 20,
    CONDPAG1: 30, CONDPAG2: 60, CONDPAG3: 0, CONDPAG4: 0, DESFI30DD: 2,
  });
  // despesa financeira: média dos prazos (45 dias) × 2% a cada 30 dias = 3%
  assert.equal(m.DESFIPRIPO, 3);
  assert.equal(m.TOTPRIPOR, 43);
  assert.equal(m.FAPRIPOR, Calc.rnd(100 / 57, 2));
  assert.equal(Calc.calcularMarkup({ LUCPRIPOR: 100 }).FAPRIPOR, 0, '100% não pode dividir por zero');
});

// 7) Orçamento novo já tem que sair com preço (antes saía com fator 0 e venda R$ 0,00).
test('orçamento novo com mark-up padrão não fica com preço zero', () => {
  const caso = casos[0];
  const o = { ...Calc.novoOrcamento('99999', '21/12/26'), ...copia(caso.entrada) };
  delete o.A48;
  const markup = Calc.calcularMarkup({ PRIPORC1: 10, LUCPRIPOR: 20 });
  Calc.recalcular(o, ctx, null, markup);
  assert.ok(o.A48 > 1, 'fator');
  assert.ok(o.A51 > o.A49, 'venda maior que o custo');
  assert.ok(o.A50 > 0, 'preço unitário');
});
