// Carrega o motor de cálculo (public/calc.js, o mesmo arquivo que o site usa)
// e monta o contexto de preços a partir do arquivo de casos reais.
import { readFileSync } from 'node:fs';
import vm from 'node:vm';

const raiz = new URL('..', import.meta.url);

export function carregarCalc() {
  const codigo = readFileSync(new URL('public/calc.js', raiz), 'utf8');
  const sandbox = { self: {} };
  vm.runInNewContext(codigo, sandbox);
  return sandbox.self.Calc;
}

export function carregarCasos() {
  return JSON.parse(readFileSync(new URL('test/casos-reais.json', raiz), 'utf8'));
}

export function contextoDePrecos(precos) {
  const pega = (tab) => (c) => {
    const r = tab[String(c ?? '').trim()];
    return r ? { ...r } : undefined;
  };
  return {
    mat: pega(precos.materiais),
    verniz: pega(precos.vernizes),
    plastico: pega(precos.plasticos),
  };
}
