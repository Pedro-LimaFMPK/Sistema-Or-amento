// Leitura de números e CNPJ digitados na tela. Sem dependência de tela, para poder ser testado.

// Aceita "1.234,56", "1234,56" ou "1234.56".
export function parseNum(t) {
  t = String(t ?? '').trim();
  if (!t) return 0;
  if (t.includes(',')) t = t.replace(/\./g, '').replace(',', '.');
  const v = parseFloat(t);
  return isFinite(v) ? v : 0;
}

// Quantidades inteiras: "10.000" é dez mil (ponto de milhar), não dez.
export function parseInteiro(t) {
  t = String(t ?? '').trim();
  if (/^\d{1,3}(\.\d{3})+(,\d*)?$/.test(t)) t = t.replace(/\./g, '');
  return parseNum(t);
}

export const soDigitos = (v) => String(v ?? '').replace(/\D/g, '');

// 14 dígitos -> CNPJ formatado; 11 dígitos -> CPF formatado; senão devolve como veio.
export function formatarCnpj(v) {
  const d = soDigitos(v);
  if (d.length === 14) return d.replace(/^(\d{2})(\d{3})(\d{3})(\d{4})(\d{2})$/, '$1.$2.$3/$4-$5');
  if (d.length === 11) return d.replace(/^(\d{3})(\d{3})(\d{3})(\d{2})$/, '$1.$2.$3-$4');
  return String(v ?? '').trim();
}
