/* global Calc */
import { api } from './api.js';

// ======================================================================
// Utilidades
// ======================================================================
const $ = (s, el = document) => el.querySelector(s);
const $$ = (s, el = document) => [...el.querySelectorAll(s)];
const nf = {};
const fmt = (v, casas) => {
  const c = casas ?? 2;
  nf[c] = nf[c] || new Intl.NumberFormat('pt-BR', { minimumFractionDigits: c, maximumFractionDigits: c });
  return nf[c].format(+v || 0);
};
// Aceita "1.234,56", "1234,56" ou "1234.56".
function parseNum(t) {
  t = String(t ?? '').trim();
  if (!t) return 0;
  if (t.includes(',')) t = t.replace(/\./g, '').replace(',', '.');
  const v = parseFloat(t);
  return isFinite(v) ? v : 0;
}
const casasDe = (t) => (t === 'n0' || t === 'i' ? 0 : t === 'n4' ? 4 : 2);
function lerCampo(el) {
  const t = el.dataset.t;
  if (t === 's') return el.value;
  if (t === 'i') return parseInt(el.value, 10) || 0;
  return parseNum(el.value);
}
function mostrar(el, v) {
  const t = el.dataset.t;
  let txt;
  if (!t || t === 's') txt = v ?? '';
  else if (t === 'i') txt = String(v ?? '');
  else txt = (v === undefined || v === null || v === '') && el.tagName === 'INPUT' ? '' : fmt(v, casasDe(t));
  if (el.tagName === 'OUTPUT') el.textContent = txt;
  else if (el.tagName === 'SELECT') el.value = String(v ?? '');
  else if (el !== document.activeElement) el.value = txt;
}
function toast(msg, erro = false) {
  const t = $('#toast');
  t.textContent = msg;
  t.className = 'toast ver' + (erro ? ' erro' : '');
  clearTimeout(toast.h);
  toast.h = setTimeout(() => (t.className = 'toast'), erro ? 5000 : 2500);
}
function hoje() {
  const d = new Date();
  const p = (n) => String(n).padStart(2, '0');
  return `${p(d.getDate())}/${p(d.getMonth() + 1)}/${String(d.getFullYear()).slice(2)}`;
}
const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

function perguntar(titulo, texto, valor = '', tipo = 'text') {
  const dlg = $('#dlg-entrada');
  $('#ent-titulo').textContent = titulo;
  $('#ent-texto').textContent = texto;
  const inp = $('#ent-valor');
  inp.type = tipo;
  inp.value = valor;
  return new Promise((ok) => {
    dlg.onclose = () => ok(dlg.returnValue === 'ok' ? inp.value : null);
    dlg.returnValue = '';
    dlg.showModal();
    inp.select();
  });
}

// ======================================================================
// Cadastros em memória (para o cálculo)
// ======================================================================
const cache = { materiais: new Map(), vernizes: new Map(), plasticos: new Map(), clientes: new Map() };
const chaveDe = (tab) => (tab === 'clientes' ? 'C_COD' : 'COD');
async function carregarCadastros() {
  for (const tab of Object.keys(cache)) {
    const lista = await api.cad.listar(tab);
    cache[tab] = new Map(lista.map((r) => [String(r[chaveDe(tab)]).trim(), r]));
  }
  const ops = (arr) => arr.map(([v, l]) => `<option value="${esc(v)}">${esc(l)}</option>`).join('');
  const mats = [...cache.materiais.values()];
  $('#dl-papeis').innerHTML = ops(mats.filter((m) => m.GRAMA > 0 || (m.FORMA1 > 0 && !m.COD.startsWith('*'))).map((m) => [m.COD, `${m.DESC} — ${m.FORMA1}×${m.FORMA2} ${m.GRAMA}g`]));
  $('#dl-tintas').innerHTML = ops(mats.filter((m) => /^T/i.test(m.COD)).map((m) => [m.COD, m.DESC]));
  $('#dl-materiais').innerHTML = ops(mats.map((m) => [m.COD, m.DESC]));
  $('#dl-clientes').innerHTML = ops([...cache.clientes.values()].map((c) => [c.C_COD, `${c.C_NOME} (${c.C_ESTADO || ''})`]));
  const sel = (tab) => '<option value="">—</option>' + ops([...cache[tab].values()].map((v) => [v.COD, `${v.COD} — ${v.DESC} (${fmt(v.PCOM2, 3)}/m²)`]));
  $('#sel-plastico').innerHTML = sel('plasticos');
  $('#sel-verniz').innerHTML = sel('vernizes');
}
const ctxCalc = {
  mat: (c) => cache.materiais.get(String(c || '').trim()),
  verniz: (c) => cache.vernizes.get(String(c || '').trim()),
  plastico: (c) => cache.plasticos.get(String(c || '').trim()),
};

// ======================================================================
// Tela de orçamento
// ======================================================================
let orc = null;      // orçamento aberto
let markup = null;   // mark-up do orçamento aberto
let sujo = false;    // alterações não salvas

function montarTintas() {
  $('#tb-tintas').innerHTML = Calc.TINTAS.map(([cod, pct, val, ds]) => `
    <tr><td><input data-f="${cod}" data-t="s" maxlength="5" list="dl-tintas"></td>
        <td><input data-f="${ds}" data-t="s" maxlength="80"></td>
        <td><input data-f="${pct}" data-t="n2"></td>
        <td><output data-f="${val}" data-t="n2"></output></td></tr>`).join('');
}

const ROTULOS = {
  A13: 'Papel', A14: 'Arte final', A15: 'Composição', A16: 'Fotolito', A17: 'Contato', A18: 'Montagem',
  A19: 'Copiagem', A20: 'Impressão', TINTAS: 'Tintas', A33: 'Plástico', A34: 'Verniz', A35: 'Corte guilhotina',
  A36: 'Chapa corte vinco', A37A: 'Corte vinco', A38A: 'Relevo', A39: 'Clichê', A40A: 'Colagem', A41A: 'Dobragem',
  A42A: 'Empacotamento', A43: 'Carreto', A44: 'Clichê hot stamping', A46A: 'Hot stamping (m.p.)', A47: 'Hot stamping (m.o.)',
};
function linhasResumo(o) {
  const tintas = Calc.TINTAS.reduce((a, t) => a + (+o[t[2]] || 0), 0);
  return Object.keys(ROTULOS).map((k) => [ROTULOS[k], k === 'TINTAS' ? tintas : +o[k] || 0]);
}

function renderOrc() {
  if (!orc) return;
  $$('#pag-orcamento [data-f]').forEach((el) => mostrar(el, orc[el.dataset.f]));
  $('#tb-resumo').innerHTML = linhasResumo(orc).map(([r, v]) => `<tr class="${v ? '' : 'zero'}"><td>${r}</td><td>${fmt(v)}</td></tr>`).join('');
  const pv = +orc.PV;
  $$('.so-plastico').forEach((e) => (e.style.display = pv === 1 || pv === 3 ? '' : 'none'));
  $$('.so-verniz').forEach((e) => (e.style.display = pv === 2 || pv === 3 ? '' : 'none'));
  $$('.so-empacotar').forEach((e) => (e.style.visibility = +orc.X42 === 1 ? '' : 'hidden'));
  $$('.so-hot').forEach((e) => (e.style.display = +orc.HS === 1 ? '' : 'none'));
  const cli = cache.clientes.get(String(orc.A01 || '').trim());
  $('#uf-cliente').textContent = cli ? cli.C_ESTADO || '' : '';
  marcarSujo(sujo);
}
function marcarSujo(v) {
  sujo = v;
  const s = $('#status-salvo');
  s.textContent = !orc ? '' : v ? '● Alterações não salvas' : orc._salvoEm ? `Salvo ${orc._salvoEm}` : '';
  s.className = 'status' + (v ? ' sujo' : '');
}

async function abrirOrc(o) {
  if (!o) return false;
  // No sistema antigo o custo de corte vinco, relevo e empacotamento segue o
  // indicador S/N gravado; a opção Sim/Não da tela é alinhada a ele.
  for (const [sn, op] of [['A37', 'X37'], ['A38', 'X38'], ['A42', 'X42']]) {
    if (o[sn] === 'S') o[op] = 1; else if (o[sn] === 'N') o[op] = 2;
  }
  orc = o;
  markup = await api.markup.obter(String(o.A02).trim());
  marcarSujo(false);
  renderOrc();
  $('#ir-numero').value = '';
  return true;
}
async function podeSair() {
  if (!sujo) return true;
  return confirm('Há alterações não salvas neste orçamento. Descartar as alterações?');
}

// Edição de um campo: atualiza, aplica regras de preenchimento e recalcula.
function aoEditar(campo, valor) {
  orc[campo] = valor;
  const alterados = [campo];
  if (campo === 'A10') { // código do papel -> descrição, formato e gramatura
    const m = ctxCalc.mat(valor);
    if (m) { orc.PDS1 = m.DESC; orc.A11A = m.FORMA1; orc.A11B = m.FORMA2; orc.A12 = m.GRAMA; alterados.push('A11A', 'A11B', 'A12'); }
    else if (String(valor).trim()) toast(`Papel "${valor}" não existe no cadastro`, true);
  }
  if (campo === 'A01') { // cliente
    const c = cache.clientes.get(String(valor).trim());
    if (c) orc.CLI = c.C_NOME;
    if (!String(orc.ADT || '').trim()) orc.ADT = hoje();
  }
  const t = Calc.TINTAS.find((x) => x[0] === campo);
  if (t) {
    const m = ctxCalc.mat(valor);
    if (String(valor).trim() && !/^T/i.test(String(valor).trim())) toast('Código não é de tinta', true);
    if (m && !String(orc[t[3]] || '').trim()) orc[t[3]] = m.DESC;
    if (!String(valor).trim()) { orc[t[3]] = ''; orc[t[1]] = 0; }
  }
  if (campo === 'HS' && +valor !== 1) {
    Object.assign(orc, { H1A: 0, H1B: 0, H2A: 0, H2B: 0, H3A: 0, H3B: 0, H4A: 0, H4B: 0, VEZ: 0, DESCH: '' });
  }
  if (campo === 'HS' && +valor === 1 && !+orc.HT1) orc.HT1 = 1;
  Calc.recalcular(orc, ctxCalc, alterados, markup);
  marcarSujo(true);
  renderOrc();
}

function ligarFormulario() {
  $('#pag-orcamento').addEventListener('change', (e) => {
    const el = e.target.closest('[data-f]');
    if (!el || !orc || el.tagName === 'OUTPUT') return;
    aoEditar(el.dataset.f, lerCampo(el));
    if (el.tagName === 'INPUT') mostrar(el, orc[el.dataset.f]);
  });
  $('#pag-orcamento').addEventListener('focusout', (e) => {
    const el = e.target;
    if (el.dataset && el.dataset.f && el.tagName === 'INPUT' && orc) setTimeout(() => mostrar(el, orc[el.dataset.f]));
  });
  // Enter avança para o próximo campo, como no sistema antigo.
  $('#form-orc').addEventListener('keydown', (e) => {
    if (e.key !== 'Enter' || e.target.tagName === 'BUTTON') return;
    e.preventDefault();
    const campos = $$('#form-orc input, #form-orc select').filter((x) => x.offsetParent && !x.disabled);
    const i = campos.indexOf(e.target);
    e.target.dispatchEvent(new Event('change', { bubbles: true }));
    if (campos[i + 1]) campos[i + 1].focus();
  });
}

async function salvar() {
  if (!orc) return;
  try {
    await api.orc.salvar(orc);
    if (markup) await api.markup.salvar(String(orc.A02).trim(), markup);
    orc._salvoEm = new Date().toLocaleTimeString('pt-BR', { hour: '2-digit', minute: '2-digit' });
    marcarSujo(false);
    toast(`Orçamento ${orc.A02} salvo`);
  } catch (e) { toast('Erro ao salvar: ' + e.message, true); }
}

async function novo() {
  if (!(await podeSair())) return;
  const num = await api.orc.proximoNumero();
  orc = Calc.novoOrcamento(num, hoje());
  markup = null;
  Calc.recalcular(orc, ctxCalc, null, null);
  marcarSujo(true);
  renderOrc();
  $('[data-f="A01"]').focus();
}

async function navegar(dir) {
  if (!(await podeSair())) return;
  const o = await api.orc.navegar(orc ? String(orc.A02).trim() : '', dir);
  if (!(await abrirOrc(o))) toast(dir === 'proximo' ? 'Fim do arquivo' : dir === 'anterior' ? 'Início do arquivo' : 'Nenhum orçamento cadastrado');
}

async function irPara(num) {
  num = String(num).trim();
  if (!num) return;
  if (/^\d+$/.test(num)) num = num.padStart(5, '0');
  if (!(await podeSair())) return;
  const o = await api.orc.obter(num);
  if (!(await abrirOrc(o))) toast(`Orçamento ${num} não encontrado`, true);
}

function ajuste() {
  if (!orc) return;
  Calc.recalcular(orc, ctxCalc, null, markup);
  marcarSujo(true);
  renderOrc();
  toast('Orçamento recalculado com os preços atuais');
}

// Recálculo: copia o orçamento com outra quantidade e novo número.
async function recalculo() {
  if (!orc) return;
  if (sujo && !confirm('Salvar as alterações do orçamento atual antes do recálculo?')) return;
  if (sujo) await salvar();
  const q = await perguntar('Recálculo', `Orçamento anterior: ${orc.A02}. Informe a nova quantidade:`, String(orc.A04 || ''));
  if (q === null) return;
  const qtd = parseNum(q);
  if (!qtd) return toast('Quantidade inválida', true);
  const num = await api.orc.proximoNumero();
  const novoOrc = { ...JSON.parse(JSON.stringify(orc)), A02: num, A04: qtd, A13: 0, ADT: hoje() };
  delete novoOrc._salvoEm;
  const novoMk = markup ? { ...markup, NRORC: num } : null;
  Calc.recalcular(novoOrc, ctxCalc, null, novoMk);
  orc = novoOrc; markup = novoMk;
  await salvar();
  renderOrc();
  toast(`Criado o orçamento ${num} com quantidade ${fmt(qtd, 0)}`);
}

async function excluir() {
  if (!orc) return;
  if (!confirm(`Excluir definitivamente o orçamento ${orc.A02}? Esta ação não pode ser desfeita.`)) return;
  const num = String(orc.A02).trim();
  await api.orc.excluir(num);
  sujo = false;
  toast(`Orçamento ${num} excluído`);
  const o = (await api.orc.navegar(num, 'anterior')) || (await api.orc.navegar(num, 'proximo'));
  if (!(await abrirOrc(o))) { orc = null; $$('#pag-orcamento [data-f]').forEach((el) => mostrar(el, '')); }
}

// ======================================================================
// Custo final / Mark-up
// ======================================================================
let mkEdit = null;
let mkDestravado = false;
async function abrirMarkup() {
  if (!orc) return;
  const num = String(orc.A02).trim();
  mkEdit = markup ? { ...markup } : { ...(await api.cfg.get('markup_padrao', {})), NRORC: num };
  if (!(+orc.NA52)) orc.NA52 = orc.A50;
  const senha = await api.cfg.get('senha_markup', '');
  mkDestravado = !senha;
  $('#mk-num').textContent = `Orçamento ${num}`;
  // Cliente de fora de SP: verificar ICMS (XTABORC/TABICM do sistema original).
  const cli = cache.clientes.get(String(orc.A01 || '').trim());
  const uf = cli ? String(cli.C_ESTADO || '').trim().toUpperCase() : '';
  const aviso = $('#mk-aviso-icms');
  aviso.hidden = !uf || uf === 'SP';
  aviso.textContent = `Cliente de fora de SP (${uf}): verifique o ICMS referente ao estado.`;
  calcMarkupDlg();
  $('#dlg-markup').showModal();
}
function travarMarkup() {
  $$('#form-markup .trava').forEach((e) => (e.disabled = !mkDestravado));
  $('#mk-destravar').style.display = mkDestravado ? 'none' : '';
}
function calcMarkupDlg() {
  Calc.calcularMarkup(mkEdit);
  const tmp = Calc.totais({ ...orc }, mkEdit);
  $$('#form-markup [data-m]').forEach((el) => mostrar(el, mkEdit[el.dataset.m]));
  for (const k of ['A49', 'A51']) $('#mk-' + k).textContent = fmt(tmp[k]);
  for (const k of ['A50', 'A52']) $('#mk-' + k).textContent = fmt(tmp[k], 4);
  mostrar($('#mk-NA52'), orc.NA52);
  travarMarkup();
}
function ligarMarkup() {
  $('#form-markup').addEventListener('change', (e) => {
    const el = e.target;
    if (el.dataset.m) { mkEdit[el.dataset.m] = lerCampo(el); calcMarkupDlg(); }
  });
  $('#mk-destravar').onclick = async () => {
    const s = await perguntar('Senha de acesso', 'Informe a senha para alterar os percentuais:', '', 'password');
    if (s === null) return;
    if (s === (await api.cfg.get('senha_markup', ''))) { mkDestravado = true; travarMarkup(); }
    else toast('Senha incorreta', true);
  };
  $('#mk-cancelar').onclick = () => $('#dlg-markup').close();
  $('#mk-ok').onclick = () => {
    // Exige o percentual de ICMS quando há uma linha "ICMS" zerada (regra do original).
    for (const i of [1, 2, 3, 4]) {
      if (/^ICMS/i.test(String(mkEdit['DESC' + i] || '').trim()) && !+mkEdit['PRIPORC' + i]) {
        return toast('Informe o percentual de ICMS', true);
      }
    }
    markup = mkEdit;
    orc.NA52 = parseNum($('#mk-NA52').value);
    Calc.totais(orc, markup);
    $('#dlg-markup').close();
    marcarSujo(true);
    renderOrc();
  };
}

// ======================================================================
// Impressão da ficha de custo
// ======================================================================
async function imprimir(comoPdf) {
  if (!orc) return;
  const o = orc;
  const cli = cache.clientes.get(String(o.A01 || '').trim()) || {};
  const linha = (r, v, c = 2) => `<tr><td>${esc(r)}</td><td class="num">${fmt(v, c)}</td></tr>`;
  const tintas = Calc.TINTAS.filter((t) => String(o[t[0]] || '').trim())
    .map((t) => `<tr><td>${esc(o[t[0]])}</td><td>${esc(o[t[3]])}</td><td class="num">${fmt(o[t[1]])}%</td><td class="num">${fmt(o[t[2]])}</td></tr>`).join('');
  $('#impressao').innerHTML = `
    <div class="cab"><div><h1>Ficha de custo — Orçamento ${esc(o.A02)}</h1>
      <div>${esc(o.CLI)} ${cli.C_CIDADE ? '— ' + esc(cli.C_CIDADE) + '/' + esc(cli.C_ESTADO) : ''}</div></div>
      <div style="text-align:right">Data: ${esc(o.ADT)}<br>Entrega: ${esc(o.ENTREGA || '')}</div></div>
    <table><tr><th>Referência</th><td>${esc(o.A03A)}</td><th>Descrição</th><td colspan="3">${esc(o.A03)}</td></tr>
      <tr><th>Quantidade</th><td>${fmt(o.A04, 0)}</td><th>Cores</th><td>${fmt(o.A05, 0)}</td><th>Máquina</th><td>${+o.MB === 2 ? 'Bi color' : 'Mono color'}</td></tr>
      <tr><th>Quebra</th><td>${fmt(o.A06)}%</td><th>Qt. p/ folha</th><td>${fmt(o.A07, 0)}</td><th>Qt. pedaços</th><td>${fmt(o.A07A, 0)}</td></tr>
      <tr><th>Folhas impressas</th><td>${fmt(o.A08, 0)}</td><th>Folhas inteiras</th><td>${fmt(o.A09, 0)}</td><th>Formato corte</th><td>${fmt(o.FC1, 0)} × ${fmt(o.FC2, 0)}</td></tr>
      <tr><th>Papel</th><td>${esc(o.A10)}</td><td colspan="2">${esc(o.PDS1)}</td><th>Formato / gram.</th><td>${fmt(o.A11A, 0)} × ${fmt(o.A11B, 0)} / ${fmt(o.A12, 0)}g</td></tr></table>
    ${tintas ? `<table><tr><th>Tinta</th><th>Descrição</th><th class="num">%</th><th class="num">Valor</th></tr>${tintas}</table>` : ''}
    <div class="dupla"><table><tr><th>Item de custo</th><th class="num">Valor</th></tr>
      ${linhasResumo(o).filter(([, v]) => v).map(([r, v]) => linha(r, v)).join('')}</table>
    <table class="tot">${linha('Custo total', o.A49)}${linha('Fator', o.A48)}${linha('Total de venda', o.A51)}${linha('Preço unitário', o.A50, 4)}${+o.NA52 ? linha('Preço negociado', o.NA52, 4) : ''}</table></div>`;
  if (comoPdf) await api.sis.pdf(`orcamento-${String(o.A02).trim()}`);
  else await api.sis.imprimir();
}

// ======================================================================
// Busca
// ======================================================================
async function buscar() {
  const lista = await api.orc.buscar($('#busca-texto').value);
  $('#tb-busca tbody').innerHTML = lista.map((r) => `<tr data-num="${esc(r.numero)}">
    <td>${esc(r.numero)}</td><td>${esc(r.data)}</td><td>${esc(r.cliente)}</td><td>${esc(r.referencia)}</td><td>${esc(r.descricao)}</td>
    <td class="num">${fmt(r.quantidade, 0)}</td><td class="num">${fmt(r.preco_unit, 4)}</td><td class="num">${fmt(r.total)}</td></tr>`).join('');
}

// ======================================================================
// Cadastros (tela genérica)
// ======================================================================
const CADASTROS = {
  materiais: {
    titulo: 'Materiais e mão de obra',
    campos: [['COD', 'Código', 's', 5], ['DESC', 'Descrição', 's', 80], ['UNID', 'Unidade', 's', 3], ['FORN', 'Fornecedor', 's', 6], ['PCOME', 'Preço', 'n4'], ['FORMA1', 'Formato 1 (cm)', 'n0'], ['FORMA2', 'Formato 2 (cm)', 'n0'], ['GRAMA', 'Gramatura', 'n0']],
    colunas: ['COD', 'DESC', 'UNID', 'PCOME', 'FORMA1', 'FORMA2', 'GRAMA'],
    dica: 'Os códigos iniciados por * são os parâmetros de mão de obra usados no cálculo (ex.: *01 copiagem, *02 impressão, *05 corte guilhotina...). Tintas começam com T.',
  },
  vernizes: { titulo: 'Verniz', campos: [['COD', 'Código', 's', 2], ['DESC', 'Descrição', 's', 40], ['PCOM2', 'Preço por m²', 'n4'], ['PCOMIN', 'Preço mínimo', 'n2']], colunas: ['COD', 'DESC', 'PCOM2', 'PCOMIN'] },
  plasticos: { titulo: 'Plástico', campos: [['COD', 'Código', 's', 2], ['DESC', 'Descrição', 's', 40], ['PCOM2', 'Preço por m²', 'n4'], ['PCOMIN', 'Preço mínimo', 'n2']], colunas: ['COD', 'DESC', 'PCOM2'] },
  clientes: {
    titulo: 'Clientes',
    campos: [['C_COD', 'Código', 's', 6], ['C_NOME', 'Nome', 's', 40], ['C_REDUZIDO', 'Nome reduzido', 's', 20], ['C_CGC', 'CNPJ', 's', 19], ['C_INSC', 'Inscrição estadual', 's', 15],
      ['C_ENDE', 'Endereço', 's', 40], ['C_BAIRRO', 'Bairro', 's', 40], ['C_CIDADE', 'Cidade', 's', 20], ['C_ESTADO', 'UF', 's', 2], ['C_CEP', 'CEP', 's', 9],
      ['C_FONE', 'Telefone', 's', 20], ['C_CONTATO', 'Contato', 's', 15], ['C_FUNCAO', 'Função', 's', 15], ['C_VENDE', 'Vendedor', 's', 3], ['C_PGTO', 'Cond. pagamento', 's', 15],
      ['C_LOCAL', 'Local de entrega', 's', 40], ['C_COBRA', 'Endereço de cobrança', 's', 40]],
    colunas: ['C_COD', 'C_NOME', 'C_CIDADE', 'C_ESTADO', 'C_FONE', 'C_CONTATO'],
  },
};
let cadAtual = null;
let cadSel = null;
function abrirCadastro(tab) {
  cadAtual = tab;
  const def = CADASTROS[tab];
  $('#cad-titulo').textContent = def.titulo;
  $('#cad-busca').value = '';
  $('#cad-tabela thead').innerHTML = '<tr>' + def.colunas.map((c) => {
    const f = def.campos.find((x) => x[0] === c);
    return `<th class="${f[2] !== 's' ? 'num' : ''}">${f[1]}</th>`;
  }).join('') + '</tr>';
  listarCadastro();
  editarItem(null);
}
function listarCadastro() {
  const def = CADASTROS[cadAtual];
  const filtro = $('#cad-busca').value.toLowerCase();
  const itens = [...cache[cadAtual].values()].filter((r) => !filtro || def.colunas.some((c) => String(r[c] ?? '').toLowerCase().includes(filtro)));
  $('#cad-tabela tbody').innerHTML = itens.map((r) => {
    const k = r[chaveDe(cadAtual)];
    return `<tr data-cod="${esc(k)}" class="${k === cadSel ? 'sel' : ''}">` + def.colunas.map((c) => {
      const f = def.campos.find((x) => x[0] === c);
      return f[2] === 's' ? `<td>${esc(r[c])}</td>` : `<td class="num">${fmt(r[c], casasDe(f[2]))}</td>`;
    }).join('') + '</tr>';
  }).join('');
}
function editarItem(cod) {
  cadSel = cod;
  const def = CADASTROS[cadAtual];
  const item = cod != null ? cache[cadAtual].get(cod) || {} : {};
  $('#cad-form').innerHTML = `<h3>${cod != null ? 'Editar' : 'Novo'}</h3>` +
    (def.dica ? `<p class="dica">${def.dica}</p>` : '') +
    def.campos.map(([k, r, t, max]) => `<label>${r}<input data-c="${k}" data-t="${t}" ${max ? `maxlength="${max}"` : ''}></label>`).join('') +
    `<footer><button class="primario" id="cad-salvar">Salvar</button>${cod != null ? '<button class="perigo" id="cad-excluir">Excluir</button>' : ''}</footer>`;
  $$('#cad-form [data-c]').forEach((el) => { el.value = el.dataset.t === 's' ? item[el.dataset.c] ?? '' : item[el.dataset.c] != null ? fmt(item[el.dataset.c], casasDe(el.dataset.t)) : ''; });
  $('#cad-salvar').onclick = async () => {
    const novo = { ...item };
    $$('#cad-form [data-c]').forEach((el) => { novo[el.dataset.c] = el.dataset.t === 's' ? el.value.trim() : parseNum(el.value); });
    try {
      await api.cad.salvar(cadAtual, novo, cod);
      await carregarCadastros();
      cadSel = String(novo[chaveDe(cadAtual)]).trim();
      listarCadastro();
      toast('Salvo');
    } catch (e) { toast(e.message, true); }
  };
  const bx = $('#cad-excluir');
  if (bx) bx.onclick = async () => {
    if (!confirm(`Excluir "${cod}"? Esta ação não pode ser desfeita.`)) return;
    await api.cad.excluir(cadAtual, cod);
    await carregarCadastros();
    listarCadastro();
    editarItem(null);
  };
  listarCadastro();
}

// ---------- Mark-up padrão ----------
async function abrirMarkupPadrao() {
  const m = await api.cfg.get('markup_padrao', {});
  const ln = (i) => `<tr><td><input data-p="DESC${i}" data-t="s" maxlength="30"></td><td><input data-p="PRIPORC${i}" data-t="n2"></td></tr>`;
  $('#markup-padrao').innerHTML = `
    <table class="mk-tabela"><thead><tr><th>Descrição</th><th>%</th></tr></thead><tbody>${[1, 2, 3, 4].map(ln).join('')}
      <tr><td>Lucro %</td><td><input data-p="LUCPRIPOR" data-t="n2"></td></tr>
      <tr><td>Desp. financeira p/ 30 dias %</td><td><input data-p="DESFI30DD" data-t="n2"></td></tr></tbody></table>
    <div class="linha"><label class="w4">Condições de pagamento padrão (dias)
      <span class="par"><input data-p="CONDPAG1" data-t="n0"><input data-p="CONDPAG2" data-t="n0"><input data-p="CONDPAG3" data-t="n0"><input data-p="CONDPAG4" data-t="n0"></span></label></div>
    <p>Fator resultante: <b id="mp-fator"></b></p>
    <button class="primario" id="mp-salvar">Salvar</button>`;
  const ler = () => { $$('#markup-padrao [data-p]').forEach((el) => (m[el.dataset.p] = lerCampo(el))); Calc.calcularMarkup(m); $('#mp-fator').textContent = fmt(m.FAPRIPOR); };
  $$('#markup-padrao [data-p]').forEach((el) => { el.value = el.dataset.t === 's' ? m[el.dataset.p] ?? '' : fmt(m[el.dataset.p] || 0, casasDe(el.dataset.t)); });
  ler();
  $('#markup-padrao').onchange = ler;
  $('#mp-salvar').onclick = async () => {
    if (!(await conferirSenha())) return;
    ler(); await api.cfg.set('markup_padrao', m); toast('Mark-up padrão salvo');
  };
}
async function conferirSenha() {
  const senha = await api.cfg.get('senha_markup', '');
  if (!senha) return true;
  const s = await perguntar('Senha de acesso', 'Informe a senha:', '', 'password');
  if (s === senha) return true;
  if (s !== null) toast('Senha incorreta', true);
  return false;
}

// ---------- Configurações ----------
async function abrirConfig() {
  const e = await api.sis.estatisticas();
  $('#info-banco').innerHTML = `Banco de dados: <code>${esc(e.arquivo)}</code><br>${fmt(e.orcamentos, 0)} orçamentos · ${fmt(e.materiais, 0)} materiais · ${fmt(e.clientes, 0)} clientes · ${e.vernizes} vernizes · ${e.plasticos} plásticos`;
}
function ligarConfig() {
  const entrada = $('#arquivos-dbf');
  $('#bt-importar').onclick = () => entrada.click();
  entrada.onchange = async () => {
    const arquivos = [...entrada.files];
    entrada.value = '';
    if (!arquivos.length) return;
    if (!confirm('A importação substitui todos os dados do sistema (para todos os usuários) pelos dados dos arquivos escolhidos. Continuar?')) return;
    const log = $('#import-log');
    log.textContent = `${arquivos.length} arquivo(s) selecionado(s).\n`;
    const bt = $('#bt-importar');
    bt.disabled = true;
    try {
      const r = await api.sis.importar(arquivos, (m) => { log.textContent += m + '\n'; log.scrollTop = log.scrollHeight; });
      log.textContent += '\nConcluído:\n' + Object.entries(r).map(([k, v]) => `  ${k}: ${v} registro(s)`).join('\n');
      await carregarCadastros();
      abrirConfig();
      orc = null; sujo = false;
      toast('Dados importados');
    } catch (e) { log.textContent += '\nERRO: ' + e.message; }
    finally { bt.disabled = false; }
  };
  $('#bt-backup').onclick = async () => {
    const bt = $('#bt-backup');
    bt.disabled = true;
    try { const f = await api.sis.backup((m) => (bt.textContent = m)); toast('Cópia baixada: ' + f); }
    catch (e) { toast('Erro na cópia: ' + e.message, true); }
    finally { bt.disabled = false; bt.textContent = 'Baixar cópia de segurança'; }
  };
  $('#bt-senha').onclick = async () => {
    if (!(await conferirSenha())) return;
    await api.cfg.set('senha_markup', $('#nova-senha').value);
    $('#nova-senha').value = '';
    toast('Senha alterada');
  };
}

// ======================================================================
// Navegação entre páginas e inicialização
// ======================================================================
const aoAbrir = {};
export const registrarPagina = (p, fn) => (aoAbrir[p] = fn);
export async function irPagina(p) {
  if (p !== 'orcamento' && $('#pag-orcamento').classList.contains('ativa') && sujo && !(await podeSair())) return;
  if (p !== 'orcamento' && sujo) { sujo = false; if (orc) orc = await api.orc.obter(String(orc.A02).trim()); }
  $$('.nav button').forEach((b) => b.classList.toggle('ativo', b.dataset.pag === p));
  const id = CADASTROS[p] ? 'cadastro' : p;
  $$('.pagina').forEach((s) => s.classList.toggle('ativa', s.id === 'pag-' + id));
  if (CADASTROS[p]) abrirCadastro(p);
  if (p === 'busca') { buscar(); $('#busca-texto').focus(); }
  if (p === 'markuppadrao') abrirMarkupPadrao();
  if (p === 'config') abrirConfig();
  if (p === 'orcamento') renderOrc();
  if (aoAbrir[p]) await aoAbrir[p]();
}

export async function iniciar() {
  montarTintas();
  ligarFormulario();
  ligarMarkup();
  ligarConfig();
  $$('.nav button').forEach((b) => (b.onclick = () => irPagina(b.dataset.pag)));
  $$('[data-nav]').forEach((b) => (b.onclick = () => navegar(b.dataset.nav)));
  $('#ir-numero').addEventListener('keydown', (e) => { if (e.key === 'Enter') irPara(e.target.value); });
  $('#bt-novo').onclick = novo;
  $('#bt-salvar').onclick = salvar;
  $('#bt-ajuste').onclick = ajuste;
  $('#bt-recalculo').onclick = recalculo;
  $('#bt-markup').onclick = abrirMarkup;
  $('#bt-imprimir').onclick = () => imprimir(false);
  $('#bt-pdf').onclick = () => imprimir(true);
  $('#bt-excluir').onclick = excluir;
  let tBusca;
  $('#busca-texto').addEventListener('input', () => { clearTimeout(tBusca); tBusca = setTimeout(buscar, 250); });
  $('#tb-busca tbody').addEventListener('click', async (e) => {
    const tr = e.target.closest('tr');
    if (tr) { await irPagina('orcamento'); irPara(tr.dataset.num); }
  });
  $('#cad-busca').addEventListener('input', listarCadastro);
  $('#cad-novo').onclick = () => editarItem(null);
  $('#cad-tabela tbody').addEventListener('click', (e) => { const tr = e.target.closest('tr'); if (tr) editarItem(tr.dataset.cod); });
  // Formulários comuns nunca recarregam a página (só os de diálogo fecham o diálogo).
  document.addEventListener('submit', (e) => { if (e.target.method !== 'dialog') e.preventDefault(); });
  document.addEventListener('keydown', (e) => {
    if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 's') { e.preventDefault(); salvar(); }
  });
  window.addEventListener('beforeunload', (e) => { if (sujo) { e.preventDefault(); e.returnValue = ''; } });

  await carregarCadastros();
  $('#rodape').textContent = 'Versão ' + (await api.sis.versao());
  const st = await api.sis.estatisticas();
  if (!st.orcamentos) {
    await irPagina('config');
    toast('Banco vazio: importe os dados do sistema antigo ou crie um orçamento novo.');
  } else {
    await navegar('ultimo');
  }
}
export { toast };
