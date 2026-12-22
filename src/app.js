/* global Calc */
import { api, usuario, servUsuarios } from './api.js';
import { parseNum, parseInteiro, soDigitos, formatarCnpj } from './numeros.js';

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
const casasDe = (t) => (t === 'n0' || t === 'i' ? 0 : t === 'n4' ? 4 : 2);
function lerCampo(el) {
  const t = el.dataset.t;
  if (t === 's') return el.value;
  if (t === 'i') return parseInt(el.value, 10) || 0;
  if (t === 'n0') return parseInteiro(el.value);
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
    dlg.onclose = () => { inp.onkeydown = null; ok(dlg.returnValue === 'ok' ? inp.value : null); };
    // Enter confirma (antes o Enter acionava o botão Cancelar, que vem primeiro no formulário).
    inp.onkeydown = (e) => { if (e.key === 'Enter') { e.preventDefault(); dlg.close('ok'); } };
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
// ---------- CNPJ: o cliente é identificado pelo CNPJ, com ou sem pontuação ----------
let porCnpj = new Map();
// Acha o cliente pelo CNPJ (qualquer formatação) ou pelo código antigo (orçamentos antigos).
function clienteDe(v) {
  const t = String(v ?? '').trim();
  if (!t) return null;
  const d = soDigitos(t);
  return (d.length >= 11 && porCnpj.get(d)) || cache.clientes.get(t) || (d && porCnpj.get(d)) || null;
}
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
  porCnpj = new Map();
  for (const c of cache.clientes.values()) { const d = soDigitos(c.C_CGC); if (d.length >= 11 && !porCnpj.has(d)) porCnpj.set(d, c); }
  $('#dl-clientes').innerHTML = ops([...cache.clientes.values()].map((c) => [soDigitos(c.C_CGC).length >= 11 ? formatarCnpj(c.C_CGC) : c.C_COD, `${c.C_NOME} (${c.C_ESTADO || ''})`]));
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
    <tr><td><input data-f="${cod}" data-t="s" maxlength="5" list="dl-tintas" placeholder="Código" aria-label="Código da tinta"></td>
        <td><input data-f="${ds}" data-t="s" maxlength="80" placeholder="Descrição" aria-label="Descrição da tinta"></td>
        <td><input data-f="${pct}" data-t="n2" placeholder="%" aria-label="Percentual da tinta"></td>
        <td><output data-f="${val}" data-t="n2"></output></td></tr>`).join('');
}

const ROTULOS = {
  A13: 'Papel', A14: 'Acerto de máquina', A15: 'Composição', A16: 'Fotolito', A17: 'Contato', A18: 'Montagem',
  A19: 'Copiagem', A20: 'Impressão', TINTAS: 'Tintas', A33: 'Plástico', A34: 'Verniz', A35: 'Corte guilhotina',
  A36: 'Chapa corte vinco', A37A: 'Corte vinco', A38A: 'Relevo', A39: 'Clichê', A40A: 'Colagem', A41A: 'Dobragem',
  A42A: 'Empacotamento', A43: 'Carreto', A44: 'Clichê hot stamping', A46A: 'Hot stamping (m.p.)', A47: 'Hot stamping (m.o.)', GOFR1: 'Gofragem',
};
function linhasResumo(o) {
  const tintas = Calc.TINTAS.reduce((a, t) => a + (+o[t[2]] || 0), 0);
  return Object.keys(ROTULOS).map((k) => [ROTULOS[k], k === 'TINTAS' ? tintas : +o[k] || 0]);
}

// Avisos de orçamento incompleto: situações em que um item sai com custo zero sem o usuário perceber.
function avisosDe(o) {
  const av = [];
  const tem = (v) => String(v ?? '').trim() !== '';
  if (!(+o.A04)) av.push('Informe a quantidade.');
  if (+o.A04 && !(+o.A07)) av.push('Informe a quantidade por folha: sem ela não há folhas impressas e quase tudo fica zerado.');
  if (+o.A07 && !(+o.A07A)) av.push('Informe a quantidade de pedaços por folha inteira: sem ela o papel fica zerado.');
  if (tem(o.A10) && !ctxCalc.mat(o.A10)) av.push(`O papel ${o.A10} não está no cadastro: o papel ficou com custo zero.`);
  if (+o.A08 && !tem(o.A10)) av.push('Nenhum papel informado.');
  if (+o.A05 && !Calc.TINTAS.some((t) => tem(o[t[0]]))) av.push('Há cores, mas nenhuma tinta informada.');
  for (const t of Calc.TINTAS) {
    if (tem(o[t[0]]) && !ctxCalc.mat(o[t[0]])) av.push(`A tinta ${o[t[0]]} não está no cadastro: custo zero.`);
    else if (tem(o[t[0]]) && !(+o[t[1]])) av.push(`A tinta ${o[t[0]]} está sem percentual: custo zero.`);
  }
  const pv = +o.PV;
  if ((pv === 1 || pv === 3) && !tem(o.TIPO)) av.push('Escolha o plástico.');
  if ((pv === 1 || pv === 3) && !(+o.FC1 && +o.FC2)) av.push('Plástico sem formato do corte: o plástico ficou com custo zero.');
  if ((pv === 2 || pv === 3) && !tem(o.TIPO1)) av.push('Escolha o verniz.');
  if (+o.X42 === 1 && !tem(o.CODP)) av.push('Empacotar está como Sim, mas falta o código do pacote.');
  if (+o.HS === 1 && !(+o.H1A && +o.H1B)) av.push('Hot stamping sem o formato 1: o hot stamping ficou com custo zero.');
  if (+o.X37 === 1 && !(+o.A36)) av.push('Corte vinco sem valor da chapa (faca). Se o cliente já tem a faca, ignore.');
  if (+o.A49 && !(+o.A48)) av.push('Fator de mark-up zerado: abra o Custo final.');
  return av;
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
  const cli = clienteDe(orc.A01);
  $('#uf-cliente').textContent = cli ? cli.C_ESTADO || '' : '';
  $('#titulo-num').textContent = String(orc.A02 ?? '').trim();
  $('#titulo-cli').textContent = [orc.CLI, orc.A03].map((x) => String(x || '').trim()).filter(Boolean).join(' – ');
  $('#rb-unit').textContent = fmt(orc.A50, 4);
  $('#rb-total').textContent = fmt(orc.A51);
  $('#ficha-milheiro').textContent = fmt((+orc.A50 || 0) * 1000);
  const av = avisosDe(orc);
  $('#avisos').hidden = !av.length;
  $('#bt-resumo').classList.toggle('tem-aviso', av.length > 0);
  $('#avisos ul').innerHTML = av.map((a) => `<li>${esc(a)}</li>`).join('');
  desenharQuantidades();
  marcarSujo(sujo);
}

// ---------- Várias quantidades finais (ex.: 10.000 e 20.000 cartuchos) ----------
// O mesmo produto é recalculado em cada quantidade, com o mesmo mark-up.
function calcularQuantidade(q) {
  const c = JSON.parse(JSON.stringify(orc));
  delete c.QTDS;
  c.A04 = q;
  return Calc.recalcular(c, ctxCalc, ['A04'], markup);
}
function quantidadesExtras() {
  return [...new Set((orc.QTDS || []).map(Number).filter((q) => q > 0 && q !== +orc.A04))].sort((a, b) => a - b);
}
function tabelaQuantidades(o = orc) {
  const lista = [{ ...o, _principal: true }, ...quantidadesExtras().map(calcularQuantidade)].sort((a, b) => a.A04 - b.A04);
  return lista.map((c) => ({ qtd: +c.A04, custo: +c.A49, total: +c.A51, unit: +c.A50, principal: !!c._principal }));
}
function desenharQuantidades() {
  const tb = $('#tb-mq tbody');
  if (!orc || !+orc.A04) { tb.innerHTML = ''; return; }
  tb.innerHTML = tabelaQuantidades().map((r) => `<tr class="${r.principal ? 'principal' : ''}">
      <td>${fmt(r.qtd, 0)}${r.principal ? ' <span class="dica">(atual)</span>' : ''}</td>
      <td class="num">${fmt(r.total)}</td><td class="num">${fmt(r.unit, 4)}</td>
      <td>${r.principal ? '' : `<button type="button" class="mini" data-mq-usar="${r.qtd}" title="Usar esta quantidade como principal">usar</button><button type="button" class="mini perigo" data-mq-tirar="${r.qtd}" title="Remover esta quantidade" aria-label="Remover ${fmt(r.qtd, 0)}">×</button>`}</td>
    </tr>`).join('');
}
function ligarQuantidades() {
  const add = () => {
    if (!orc) return;
    const qs = $('#mq-nova').value.split(/[;\s/]+/).map(parseInteiro).filter((q) => q > 0);
    if (!qs.length) return toast('Digite uma quantidade, por exemplo 20.000', true);
    orc.QTDS = [...new Set([...(orc.QTDS || []), ...qs])];
    $('#mq-nova').value = '';
    marcarSujo(true);
    desenharQuantidades();
  };
  $('#mq-add').onclick = add;
  $('#mq-nova').addEventListener('keydown', (e) => { if (e.key === 'Enter') { e.preventDefault(); e.stopPropagation(); add(); } });
  $('#tb-mq').addEventListener('click', (e) => {
    const b = e.target.closest('button');
    if (!b || !orc) return;
    if (b.dataset.mqTirar) orc.QTDS = (orc.QTDS || []).filter((q) => +q !== +b.dataset.mqTirar);
    if (b.dataset.mqUsar) {
      // troca: a quantidade escolhida vira a principal e a atual vai para a lista
      orc.QTDS = [...(orc.QTDS || []).filter((q) => +q !== +b.dataset.mqUsar), +orc.A04];
      aoEditar('A04', +b.dataset.mqUsar);
      return;
    }
    marcarSujo(true);
    desenharQuantidades();
  });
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
  // Orçamento sem mark-up e com fator zerado: usa o mark-up padrão, senão o preço de venda fica zero.
  let ajustado = false;
  if (!markup && !(+orc.A48)) { markup = await markupPadrao(String(o.A02).trim()); Calc.totais(orc, markup); ajustado = true; }
  marcarSujo(ajustado);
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
  if (campo === 'A01') { // cliente, pelo CNPJ (com ou sem pontuação) ou código antigo
    const c = clienteDe(valor);
    if (c) {
      orc.CLI = c.C_NOME;
      if (soDigitos(c.C_CGC).length >= 11) orc.A01 = formatarCnpj(c.C_CGC);
    } else if (String(valor).trim()) toast(`Cliente "${valor}" não encontrado no cadastro`, true);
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
    await api.orc.salvar(orc, markup);
    orc._salvoEm = new Date().toLocaleTimeString('pt-BR', { hour: '2-digit', minute: '2-digit' });
    marcarSujo(false);
    toast(`Orçamento ${orc.A02} salvo`);
  } catch (e) { toast('Erro ao salvar: ' + e.message, true); }
}

// Mark-up de um orçamento novo: cópia do mark-up padrão (antigo TABFIX), já calculado.
async function markupPadrao(num) {
  const m = { ...(await api.cfg.get('markup_padrao', {})), NRORC: num };
  return Calc.calcularMarkup(m);
}
async function novo() {
  if (!(await podeSair())) return;
  const num = await api.orc.proximoNumero();
  orc = Calc.novoOrcamento(num, hoje());
  markup = await markupPadrao(num);
  Calc.recalcular(orc, ctxCalc, null, markup);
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
  const qtd = parseInteiro(q);
  if (!qtd) return toast('Quantidade inválida', true);
  const num = await api.orc.proximoNumero();
  const novoOrc = { ...JSON.parse(JSON.stringify(orc)), A02: num, A04: qtd, A13: 0, ADT: hoje() };
  delete novoOrc._salvoEm;
  delete novoOrc._versao; // é um orçamento novo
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
  mkEdit = markup ? { ...markup } : await markupPadrao(num);
  if (!(+orc.NA52)) orc.NA52 = orc.A50;
  mkDestravado = !(await api.cfg.senhaMarkupDefinida());
  $('#mk-senha-msg').textContent = '';
  $('#mk-num').textContent = `Orçamento ${num}`;
  // Cliente de fora de SP: verificar ICMS (XTABORC/TABICM do sistema original).
  const cli = clienteDe(orc.A01);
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
    const texto = usuario.admin
      ? 'Digite a sua senha de login (administrador) ou a senha do mark-up para alterar os percentuais:'
      : 'Digite a senha do mark-up para alterar os percentuais (administradores podem usar a própria senha de login):';
    const s = await perguntar('Liberar percentuais', texto, '', 'password');
    if (s === null) return;
    const msg = $('#mk-senha-msg');
    msg.className = 'mk-senha-msg';
    msg.textContent = 'Conferindo a senha…';
    let certa = false;
    try {
      certa = (await api.cfg.conferirSenhaMarkup(s)) || (usuario.admin && s && (await servUsuarios('conferir-senha', { senha: s })).ok);
    } catch (e) {
      msg.className = 'mk-senha-msg erro';
      msg.textContent = 'Não foi possível conferir a senha: ' + e.message;
      return;
    }
    if (certa) {
      mkDestravado = true;
      travarMarkup();
      msg.className = 'mk-senha-msg ok';
      msg.textContent = '🔓 Senha correta: percentuais liberados para alteração.';
      toast('Senha correta: percentuais liberados');
    } else {
      msg.className = 'mk-senha-msg erro';
      msg.textContent = '✖ Senha incorreta. Os percentuais continuam bloqueados.';
      toast('Senha incorreta', true);
    }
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
  const cli = clienteDe(o.A01) || {};
  const linha = (r, v, c = 2) => `<tr><td>${esc(r)}</td><td class="num">${fmt(v, c)}</td></tr>`;
  const tintas = Calc.TINTAS.filter((t) => String(o[t[0]] || '').trim())
    .map((t) => `<tr><td>${esc(o[t[0]])}</td><td>${esc(o[t[3]])}</td><td class="num">${fmt(o[t[1]])}%</td><td class="num">${fmt(o[t[2]])}</td></tr>`).join('');
  $('#impressao').innerHTML = `
    <div class="cab"><div><h1>Ficha de custo — Orçamento ${esc(o.A02)}</h1>
      <div>${esc(o.CLI)} ${cli.C_CIDADE ? '— ' + esc(cli.C_CIDADE) + '/' + esc(cli.C_ESTADO) : ''}</div></div>
      <div style="text-align:right">Data: ${esc(o.ADT)}<br>Entrega: ${esc(o.ENTREGA || '')}</div></div>
    <table><tr><th>Referência</th><td>${esc(o.A03A)}</td><th>Descrição</th><td colspan="3">${esc(o.A03)}</td></tr>
      <tr><th>Quantidade</th><td>${fmt(o.A04, 0)}</td><th>Cores</th><td>${fmt(o.A05, 0)}</td><th>Máquina</th><td>${+o.MB === 2 ? 'Bicolor' : 'KBA Rapida 105'}</td></tr>
      <tr><th>Quebra</th><td>${fmt(o.A06)}%</td><th>Qt. p/ folha</th><td>${fmt(o.A07, 0)}</td><th>Qt. pedaços</th><td>${fmt(o.A07A, 0)}</td></tr>
      <tr><th>Folhas impressas</th><td>${fmt(o.A08, 0)}</td><th>Folhas inteiras</th><td>${fmt(o.A09, 0)}</td><th>Formato corte</th><td>${fmt(o.FC1, 0)} × ${fmt(o.FC2, 0)}</td></tr>
      <tr><th>Papel</th><td>${esc(o.A10)}</td><td colspan="2">${esc(o.PDS1)}</td><th>Formato / gram.</th><td>${fmt(o.A11A, 0)} × ${fmt(o.A11B, 0)} / ${fmt(o.A12, 0)}g</td></tr></table>
    ${tintas ? `<table><tr><th>Tinta</th><th>Descrição</th><th class="num">%</th><th class="num">Valor</th></tr>${tintas}</table>` : ''}
    <div class="dupla"><table><tr><th>Item de custo</th><th class="num">Valor</th></tr>
      ${linhasResumo(o).filter(([, v]) => v).map(([r, v]) => linha(r, v)).join('')}</table>
    ${quantidadesExtras().length ? `<table><tr><th>Quantidade</th><th class="num">Custo total</th><th class="num">Total de venda</th><th class="num">Preço unitário</th></tr>${tabelaQuantidades(o).map((r) => `<tr${r.principal ? ' class="tot"' : ''}><td>${fmt(r.qtd, 0)}</td><td class="num">${fmt(r.custo)}</td><td class="num">${fmt(r.total)}</td><td class="num">${fmt(r.unit, 4)}</td></tr>`).join('')}</table>` : ''}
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
    campos: [['C_CGC', 'CNPJ', 's', 18], ['C_NOME', 'Nome', 's', 40], ['C_REDUZIDO', 'Nome reduzido', 's', 20], ['C_COD', 'Código interno (automático)', 's', 6], ['C_INSC', 'Inscrição estadual', 's', 15],
      ['C_ENDE', 'Endereço', 's', 40], ['C_BAIRRO', 'Bairro', 's', 40], ['C_CIDADE', 'Cidade', 's', 20], ['C_ESTADO', 'UF', 's', 2], ['C_CEP', 'CEP', 's', 9],
      ['C_FONE', 'Telefone', 's', 20], ['C_CONTATO', 'Contato', 's', 15], ['C_FUNCAO', 'Função', 's', 15], ['C_VENDE', 'Vendedor', 's', 3], ['C_PGTO', 'Cond. pagamento', 's', 15],
      ['C_LOCAL', 'Local de entrega', 's', 40], ['C_COBRA', 'Endereço de cobrança', 's', 40]],
    colunas: ['C_CGC', 'C_NOME', 'C_CIDADE', 'C_ESTADO', 'C_FONE', 'C_CONTATO'],
    dica: 'O cliente é identificado pelo CNPJ. Na busca e no orçamento, pode digitar o CNPJ com ou sem ponto, barra e hífen.',
  },
};
// Materiais, verniz e plástico (preços): só administradores alteram.
const SO_ADMIN = ['materiais', 'vernizes', 'plasticos'];
const podeEditar = (tab) => usuario.admin || !SO_ADMIN.includes(tab);
let cadAtual = null;
let cadSel = null;
function abrirCadastro(tab) {
  cadAtual = tab;
  const def = CADASTROS[tab];
  $('#cad-titulo').textContent = def.titulo;
  $('#cad-busca').value = '';
  $('#pag-cadastro .cad-corpo').classList.remove('editando');
  $('#cad-novo').hidden = !podeEditar(tab);
  $('#cad-tabela thead').innerHTML = '<tr>' + def.colunas.map((c) => {
    const f = def.campos.find((x) => x[0] === c);
    return `<th class="${f[2] !== 's' ? 'num' : ''}">${f[1]}</th>`;
  }).join('') + '</tr>';
  listarCadastro();
  editarItem(null);
}
function listarCadastro() {
  const def = CADASTROS[cadAtual];
  const filtro = $('#cad-busca').value.toLowerCase().trim();
  const fd = soDigitos(filtro);
  const itens = [...cache[cadAtual].values()].filter((r) => !filtro
    || def.colunas.some((c) => String(r[c] ?? '').toLowerCase().includes(filtro))
    || (cadAtual === 'clientes' && fd.length >= 3 && soDigitos(r.C_CGC).includes(fd)));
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
  $('#cad-form').innerHTML = `<h3>${cod != null ? 'Editar' : 'Novo'}<button type="button" class="icone so-mobile cad-fechar" id="cad-fechar" aria-label="Fechar"><svg class="ic"><use href="#i-fechar"/></svg></button></h3>` +
    (def.dica ? `<p class="dica">${def.dica}</p>` : '') +
    def.campos.map(([k, r, t, max]) => `<label>${r}<input data-c="${k}" data-t="${t}" ${max ? `maxlength="${max}"` : ''}></label>`).join('') +
    (podeEditar(cadAtual)
      ? `<footer><button class="primario" id="cad-salvar">Salvar</button>${cod != null ? '<button class="perigo" id="cad-excluir">Excluir</button>' : ''}</footer>`
      : '<p class="dica">Só administradores alteram preços e materiais.</p>');
  $('#cad-fechar').onclick = () => $('#pag-cadastro .cad-corpo').classList.remove('editando');
  $$('#cad-form [data-c]').forEach((el) => { el.value = el.dataset.t === 's' ? item[el.dataset.c] ?? '' : item[el.dataset.c] != null ? fmt(item[el.dataset.c], casasDe(el.dataset.t)) : ''; });
  if (!podeEditar(cadAtual)) { $$('#cad-form [data-c]').forEach((el) => (el.disabled = true)); listarCadastro(); return; }
  $('#cad-salvar').onclick = async () => {
    const novo = { ...item };
    $$('#cad-form [data-c]').forEach((el) => { novo[el.dataset.c] = el.dataset.t === 's' ? el.value.trim() : el.dataset.t === 'n0' ? parseInteiro(el.value) : parseNum(el.value); });
    if (cadAtual === 'clientes') {
      const d = soDigitos(novo.C_CGC);
      if (d.length !== 14 && d.length !== 11) return toast('Informe um CNPJ válido (14 números) ou CPF (11 números).', true);
      const outro = porCnpj.get(d);
      if (outro && String(outro.C_COD).trim() !== String(cod ?? '').trim()) return toast(`Este CNPJ já está cadastrado para ${outro.C_NOME}.`, true);
      novo.C_CGC = formatarCnpj(d);
      if (!String(novo.C_COD || '').trim()) {
        const maior = Math.max(0, ...[...cache.clientes.keys()].map((k) => parseInt(k, 10) || 0));
        novo.C_COD = String(maior + 1).padStart(5, '0');
      }
    }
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
    try { await api.cad.excluir(cadAtual, cod); } catch (e) { return toast(e.message, true); }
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
    ${usuario.admin ? '<button class="primario" id="mp-salvar">Salvar</button>' : '<p class="dica">Só administradores alteram o mark-up padrão.</p>'}`;
  const ler = () => { $$('#markup-padrao [data-p]').forEach((el) => (m[el.dataset.p] = lerCampo(el))); Calc.calcularMarkup(m); $('#mp-fator').textContent = fmt(m.FAPRIPOR); };
  $$('#markup-padrao [data-p]').forEach((el) => { el.value = el.dataset.t === 's' ? m[el.dataset.p] ?? '' : fmt(m[el.dataset.p] || 0, casasDe(el.dataset.t)); });
  ler();
  $('#markup-padrao').onchange = ler;
  if (!usuario.admin) { $$('#markup-padrao [data-p]').forEach((el) => (el.disabled = true)); return; }
  $('#mp-salvar').onclick = async () => {
    if (!(await conferirSenha())) return;
    ler(); await api.cfg.set('markup_padrao', m); toast('Mark-up padrão salvo');
  };
}
async function conferirSenha() {
  if (!(await api.cfg.senhaMarkupDefinida())) return true;
  const s = await perguntar('Senha de acesso', 'Informe a senha do mark-up:', '', 'password');
  if (s === null) return false;
  if (await api.cfg.conferirSenhaMarkup(s)) return true;
  toast('Senha incorreta', true);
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
  const bNav = $(`.nav button[data-pag="${p}"]`);
  $('#topo-titulo').textContent = bNav ? bNav.textContent.trim() : p === 'conta' ? 'Minha conta' : '';
  abrirMenuLateral(false);
  abrirResumo(false);
  const id = CADASTROS[p] ? 'cadastro' : p;
  $$('.pagina').forEach((s) => s.classList.toggle('ativa', s.id === 'pag-' + id));
  if (CADASTROS[p]) abrirCadastro(p);
  if (p === 'busca') { buscar(); $('#busca-texto').focus(); }
  if (p === 'markuppadrao') abrirMarkupPadrao();
  if (p === 'config') abrirConfig();
  if (p === 'orcamento') renderOrc();
  if (aoAbrir[p]) await aoAbrir[p]();
}

// ======================================================================
// Layout: menu lateral, ações extras e painel de preço (celular)
// ======================================================================
function abrirMenuLateral(v) {
  document.body.classList.toggle('menu-aberto', v);
  $('#bt-menu').setAttribute('aria-expanded', String(v));
}
function abrirResumo(v) {
  document.body.classList.toggle('resumo-aberto', v);
  $('#bt-resumo').setAttribute('aria-expanded', String(v));
}
function abrirMais(v) {
  $('#acoes-orc').classList.toggle('aberto', v);
  $('#bt-mais').setAttribute('aria-expanded', String(v));
}
// Nas telas estreitas as tabelas viram cartões: cada célula ganha o nome da coluna.
function rotularTabela(tb) {
  const nomes = [...tb.querySelectorAll('thead th')].map((th) => th.textContent.trim());
  tb.querySelectorAll('tbody tr').forEach((tr) => [...tr.children].forEach((td, i) => { if (nomes[i]) td.dataset.l = nomes[i]; }));
}
function ligarLayout() {
  $('#bt-menu').onclick = () => abrirMenuLateral(!document.body.classList.contains('menu-aberto'));
  $('#nav-fundo').onclick = () => abrirMenuLateral(false);
  $('#bt-resumo').onclick = () => abrirResumo(!document.body.classList.contains('resumo-aberto'));
  $('#bt-resumo-fechar').onclick = () => abrirResumo(false);
  $('#resumo-fundo').onclick = () => abrirResumo(false);
  $('#bt-mais').onclick = (e) => { e.stopPropagation(); abrirMais(!$('#acoes-orc').classList.contains('aberto')); };
  $('#acoes-mais').addEventListener('click', () => abrirMais(false));
  document.addEventListener('click', (e) => { if (!e.target.closest('#acoes-orc')) abrirMais(false); });
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') { abrirMenuLateral(false); abrirResumo(false); abrirMais(false); }
  });
  $$('table.lista').forEach((tb) => {
    rotularTabela(tb);
    new MutationObserver(() => rotularTabela(tb)).observe(tb, { childList: true, subtree: true });
  });
}

export async function iniciar() {
  document.body.classList.toggle('admin', !!usuario.admin);
  ligarLayout();
  montarTintas();
  ligarFormulario();
  ligarMarkup();
  ligarConfig();
  ligarQuantidades();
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
  const editando = () => $('#pag-cadastro .cad-corpo').classList.add('editando');
  $('#cad-novo').onclick = () => { editarItem(null); editando(); };
  $('#cad-tabela tbody').addEventListener('click', (e) => { const tr = e.target.closest('tr'); if (tr) { editarItem(tr.dataset.cod); editando(); } });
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
