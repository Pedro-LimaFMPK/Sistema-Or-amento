// Importa os .DBF do sistema antigo direto para o Supabase (uso do administrador).
// Uso: node scripts/importar-dbf.mjs <pasta-do-sistema-antigo>
// Precisa das variáveis SUPABASE_URL e SUPABASE_SECRET_KEY (chave secreta: nunca vai para o site).
import { readFileSync, readdirSync } from 'node:fs';
import { join } from 'node:path';
import { createClient } from '@supabase/supabase-js';
import { lerDBF } from '../src/dbf.js';

const pasta = process.argv[2];
const { SUPABASE_URL, SUPABASE_SECRET_KEY } = process.env;
if (!pasta || !SUPABASE_URL || !SUPABASE_SECRET_KEY) {
  console.error('Uso: SUPABASE_URL=... SUPABASE_SECRET_KEY=... node scripts/importar-dbf.mjs <pasta>');
  process.exit(1);
}
const sb = createClient(SUPABASE_URL, SUPABASE_SECRET_KEY, { auth: { persistSession: false } });
const ok = ({ data, error }) => { if (error) throw new Error(error.message); return data; };
const arquivos = Object.fromEntries(readdirSync(pasta).map((f) => [f.toUpperCase(), join(pasta, f)]));
const ler = (nome) => {
  if (!arquivos[nome]) return null;
  const b = readFileSync(arquivos[nome]);
  return lerDBF(b.buffer.slice(b.byteOffset, b.byteOffset + b.length)).regs;
};
const unicos = (linhas, k) => [...new Map(linhas.map((l) => [l[k], l])).values()];

async function substituir(tabela, chave, linhas) {
  ok(await sb.from(tabela).delete().not(chave, 'is', null));
  for (let i = 0; i < linhas.length; i += 500) {
    ok(await sb.from(tabela).upsert(linhas.slice(i, i + 500)));
    process.stdout.write(`\r  ${tabela}: ${Math.min(i + 500, linhas.length)} de ${linhas.length}`);
  }
  console.log();
  return linhas.length;
}

const res = {};
for (const [arq, tab] of [['MATER.DBF', 'materiais'], ['VERNIZ.DBF', 'vernizes'], ['PLASTICO.DBF', 'plasticos']]) {
  const regs = ler(arq);
  if (regs) res[arq] = await substituir(tab, 'cod', unicos(regs.map((r) => ({ cod: (r.COD || '').trim(), dados: r })).filter((l) => l.cod), 'cod'));
}
const cli = ler('CLIORC.DBF');
if (cli) res['CLIORC.DBF'] = await substituir('clientes', 'cod', unicos(cli.map((r) => ({ cod: (r.C_COD || '').trim(), nome: r.C_NOME || '', dados: r })).filter((l) => l.cod), 'cod'));
const fichas = ler('FICHAORC.DBF');
if (fichas) {
  const linhas = fichas.map((o) => ({
    numero: String(o.A02 || '').trim(), cliente_cod: o.A01 || '', cliente: o.CLI || '', referencia: o.A03A || '', descricao: o.A03 || '',
    data: o.ADT || '', quantidade: +o.A04 || 0, preco_unit: +o.A50 || 0, total: +o.A51 || 0, dados: o,
  })).filter((l) => l.numero);
  res['FICHAORC.DBF'] = await substituir('orcamentos', 'numero', unicos(linhas, 'numero'));
}
const tab = ler('TABORC.DBF');
if (tab) res['TABORC.DBF'] = await substituir('markup', 'numero', unicos(tab.map((m) => ({ numero: (m.NRORC || '').trim(), dados: m })).filter((l) => l.numero), 'numero'));
const fix = ler('TABFIX.DBF');
if (fix && fix[0]) { ok(await sb.from('config').upsert({ chave: 'markup_padrao', valor: fix[0] })); res['TABFIX.DBF'] = 1; }
const tabela = ler('TABELA.DBF');
if (tabela && tabela[0] && tabela[0].T_AC1) { ok(await sb.from('config').upsert({ chave: 'senha_markup', valor: tabela[0].T_AC1.trim() })); res['TABELA.DBF'] = 1; }
ok(await sb.from('config').upsert({ chave: 'importado_em', valor: { em: new Date().toISOString(), por: 'script', res } }));
console.log('Concluído:', res);
