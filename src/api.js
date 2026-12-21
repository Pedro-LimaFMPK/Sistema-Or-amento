// Acesso aos dados no Supabase. Mesma interface (window.api) que a versão desktop usava.
import { createClient } from '@supabase/supabase-js';
import { lerDBF } from './dbf.js';

const SB_URL = import.meta.env.VITE_SUPABASE_URL;
const CHAVE = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY || import.meta.env.VITE_SUPABASE_ANON_KEY;

// Tipo do link de e-mail (convite ou troca de senha), lido antes do Supabase limpar o endereço.
export const tipoLink = new URLSearchParams(location.hash.slice(1)).get('type') || '';
export const configurado = Boolean(SB_URL && CHAVE);
export const sb = configurado ? createClient(SB_URL, CHAVE) : null;

const ok = ({ data, error }) => {
  if (error) throw new Error(error.message);
  return data;
};
const agora = () => new Date().toISOString();
let emailAtual = '';
export const definirUsuario = (email) => (emailAtual = email || '');
// Usuário logado (nome, e-mail e se é administrador), preenchido no login.
export const usuario = { email: '', nome: '', admin: false };

function linhaOrc(o) {
  return {
    numero: String(o.A02 || '').trim(),
    cliente_cod: o.A01 || '', cliente: o.CLI || '', referencia: o.A03A || '', descricao: o.A03 || '',
    data: o.ADT || '', quantidade: +o.A04 || 0, preco_unit: +o.A50 || 0, total: +o.A51 || 0, dados: o,
  };
}

// ---------- Orçamentos ----------
async function obter(numero) {
  const r = ok(await sb.from('orcamentos').select('dados').eq('numero', String(numero).trim()).maybeSingle());
  return r ? r.dados : null;
}
async function salvar(o) {
  const l = linhaOrc(o);
  if (!l.numero) throw new Error('Orçamento sem número');
  ok(await sb.from('orcamentos').upsert({ ...l, atualizado_em: agora(), atualizado_por: emailAtual }));
  return l.numero;
}
async function excluir(numero) {
  ok(await sb.from('markup').delete().eq('numero', numero));
  ok(await sb.from('orcamentos').delete().eq('numero', numero));
}
async function navegar(numero, direcao) {
  let q = sb.from('orcamentos').select('dados');
  if (direcao === 'primeiro') q = q.order('numero', { ascending: true });
  else if (direcao === 'ultimo') q = q.order('numero', { ascending: false });
  else if (direcao === 'anterior') q = q.lt('numero', numero || '').order('numero', { ascending: false });
  else q = q.gt('numero', numero || '').order('numero', { ascending: true });
  const r = ok(await q.limit(1));
  return r[0] ? r[0].dados : null;
}
const proximoNumero = async () => ok(await sb.rpc('proximo_numero'));
const buscar = async (texto) => ok(await sb.rpc('buscar_orcamentos', { texto: (texto || '').trim(), limite: 300 }));

// ---------- Mark-up ----------
async function obterMarkup(numero) {
  const r = ok(await sb.from('markup').select('dados').eq('numero', numero).maybeSingle());
  return r ? r.dados : null;
}
async function salvarMarkup(numero, m) {
  ok(await sb.from('markup').upsert({ numero, dados: { ...m, NRORC: numero } }));
}

// ---------- Cadastros ----------
const TABELAS = ['materiais', 'vernizes', 'plasticos', 'clientes'];
async function listarTudo(tabela, colunas, ordem) {
  const todos = [];
  for (let de = 0; ; de += 1000) {
    const r = ok(await sb.from(tabela).select(colunas).order(ordem).range(de, de + 999));
    todos.push(...r);
    if (r.length < 1000) return todos;
  }
}
async function listar(tabela) {
  if (!TABELAS.includes(tabela)) throw new Error('Tabela inválida');
  return (await listarTudo(tabela, 'dados', 'cod')).map((r) => r.dados);
}
async function salvarItem(tabela, item, codAntigo) {
  if (!TABELAS.includes(tabela)) throw new Error('Tabela inválida');
  const cod = String(tabela === 'clientes' ? item.C_COD : item.COD || '').trim();
  if (!cod) throw new Error('Informe o código');
  const linha = tabela === 'clientes' ? { cod, nome: item.C_NOME || '', dados: item } : { cod, dados: item };
  ok(await sb.from(tabela).upsert(linha));
  if (codAntigo && codAntigo !== cod) ok(await sb.from(tabela).delete().eq('cod', codAntigo));
}
async function excluirItem(tabela, cod) {
  if (!TABELAS.includes(tabela)) throw new Error('Tabela inválida');
  ok(await sb.from(tabela).delete().eq('cod', cod));
}

// ---------- Configuração ----------
async function cfgGet(chave, padrao = null) {
  const r = ok(await sb.from('config').select('valor').eq('chave', chave).maybeSingle());
  return r ? r.valor : padrao;
}
async function cfgSet(chave, valor) {
  ok(await sb.from('config').upsert({ chave, valor }));
}

// ---------- Sistema ----------
async function contar(tabela) {
  const { count, error } = await sb.from(tabela).select('*', { count: 'exact', head: true });
  if (error) throw new Error(error.message);
  return count || 0;
}
async function estatisticas() {
  const [orcamentos, materiais, clientes, vernizes, plasticos] = await Promise.all(
    ['orcamentos', 'materiais', 'clientes', 'vernizes', 'plasticos'].map(contar));
  return { orcamentos, materiais, clientes, vernizes, plasticos, arquivo: SB_URL };
}

// Grava em lotes; apaga antes o conteúdo da tabela.
async function substituir(tabela, chave, linhas, progresso, rotulo) {
  ok(await sb.from(tabela).delete().not(chave, 'is', null));
  const LOTE = 500;
  for (let i = 0; i < linhas.length; i += LOTE) {
    ok(await sb.from(tabela).upsert(linhas.slice(i, i + LOTE)));
    if (linhas.length > LOTE) progresso(`  ${rotulo}: ${Math.min(i + LOTE, linhas.length)} de ${linhas.length}`);
  }
  return linhas.length;
}

// Importa os .DBF escolhidos pelo usuário (lista de File do navegador).
async function importar(arquivos, progresso = () => {}) {
  const porNome = {};
  for (const f of arquivos) porNome[f.name.toUpperCase()] = f;
  const ler = async (nome) => (porNome[nome] ? lerDBF(await porNome[nome].arrayBuffer()).regs : null);
  const unicos = (linhas, k) => [...new Map(linhas.map((l) => [l[k], l])).values()];
  const res = {};
  if (!porNome['FICHAORC.DBF'] && !porNome['MATER.DBF']) throw new Error('Nenhum arquivo do sistema antigo encontrado (FICHAORC.DBF, MATER.DBF...).');

  for (const [arq, tab] of [['MATER.DBF', 'materiais'], ['VERNIZ.DBF', 'vernizes'], ['PLASTICO.DBF', 'plasticos']]) {
    const regs = await ler(arq);
    if (!regs) continue;
    progresso(`Importando ${arq}...`);
    const linhas = unicos(regs.map((r) => ({ cod: (r.COD || '').trim(), dados: r })).filter((l) => l.cod), 'cod');
    res[arq] = await substituir(tab, 'cod', linhas, progresso, arq);
  }
  const cli = await ler('CLIORC.DBF');
  if (cli) {
    progresso('Importando clientes...');
    const linhas = unicos(cli.map((r) => ({ cod: (r.C_COD || '').trim(), nome: r.C_NOME || '', dados: r })).filter((l) => l.cod), 'cod');
    res['CLIORC.DBF'] = await substituir('clientes', 'cod', linhas, progresso, 'clientes');
  }
  const fichas = await ler('FICHAORC.DBF');
  if (fichas) {
    progresso(`Importando ${fichas.length} orçamentos...`);
    const linhas = unicos(fichas.map(linhaOrc).filter((l) => l.numero), 'numero');
    res['FICHAORC.DBF'] = await substituir('orcamentos', 'numero', linhas, progresso, 'orçamentos');
  }
  const tab = await ler('TABORC.DBF');
  if (tab) {
    progresso('Importando mark-up dos orçamentos...');
    const linhas = unicos(tab.map((m) => ({ numero: (m.NRORC || '').trim(), dados: m })).filter((l) => l.numero), 'numero');
    res['TABORC.DBF'] = await substituir('markup', 'numero', linhas, progresso, 'mark-ups');
  }
  const fix = await ler('TABFIX.DBF');
  if (fix && fix[0]) { await cfgSet('markup_padrao', fix[0]); res['TABFIX.DBF'] = 1; }
  const tabela = await ler('TABELA.DBF');
  if (tabela && tabela[0] && tabela[0].T_AC1) { await cfgSet('senha_markup', tabela[0].T_AC1.trim()); res['TABELA.DBF'] = 1; }
  await cfgSet('importado_em', { em: agora(), por: emailAtual, res });
  return res;
}

// Cópia de segurança: baixa todas as tabelas num arquivo JSON.
async function backup(progresso = () => {}) {
  const copia = { gerado_em: agora(), tabelas: {} };
  for (const [t, ordem] of [['orcamentos', 'numero'], ['markup', 'numero'], ['materiais', 'cod'], ['vernizes', 'cod'], ['plasticos', 'cod'], ['clientes', 'cod'], ['config', 'chave']]) {
    progresso(`Copiando ${t}...`);
    copia.tabelas[t] = await listarTudo(t, '*', ordem);
  }
  const blob = new Blob([JSON.stringify(copia)], { type: 'application/json' });
  const nome = `orcamentos-backup-${agora().slice(0, 10)}.json`;
  const a = Object.assign(document.createElement('a'), { href: URL.createObjectURL(blob), download: nome });
  document.body.appendChild(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(a.href), 5000);
  return nome;
}

function imprimir() {
  window.print();
  return true;
}

export const api = {
  orc: { obter, salvar, excluir, navegar, proximoNumero, buscar },
  markup: { obter: obterMarkup, salvar: salvarMarkup },
  cad: { listar, salvar: salvarItem, excluir: excluirItem },
  cfg: { get: cfgGet, set: cfgSet },
  sis: {
    estatisticas, importar, backup,
    pdf: async () => imprimir(), imprimir: async () => imprimir(),
    versao: async () => __VERSAO__,
  },
};

// ---------- Usuários (função do servidor em /api/usuarios) ----------
export async function servUsuarios(acao, dados = {}) {
  const { data } = await sb.auth.getSession();
  const token = data.session && data.session.access_token;
  if (!token) throw new Error('Sessão expirada. Faça login novamente.');
  let r;
  try {
    r = await fetch('/api/usuarios', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', Authorization: 'Bearer ' + token },
      body: JSON.stringify({ ...dados, acao }),
    });
  } catch {
    throw new Error('Sem conexão com o servidor.');
  }
  const j = await r.json().catch(() => ({ ok: false, erro: 'Resposta inválida do servidor (' + r.status + ').' }));
  if (!j.ok) throw new Error(j.erro || 'Erro ' + r.status);
  return j.dados;
}
