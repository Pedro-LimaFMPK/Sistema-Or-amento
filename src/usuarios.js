// Menu da conta (canto superior direito), tela "Minha conta" e tela "Usuários".
import { sb, servUsuarios, definirUsuario, usuario } from './api.js';
import { irPagina, registrarPagina, toast } from './app.js';

const $ = (s) => document.querySelector(s);
const esc = (t) => String(t ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

export function iniciais(nome, email) {
  const partes = String(nome || '').trim().split(/\s+/).filter(Boolean);
  if (partes.length >= 2) return (partes[0][0] + partes[partes.length - 1][0]).toUpperCase();
  if (partes.length === 1) return partes[0].slice(0, 2).toUpperCase();
  return String(email || '?').slice(0, 2).toUpperCase();
}
const dataHora = (iso) => (iso ? new Date(iso).toLocaleString('pt-BR', { dateStyle: 'short', timeStyle: 'short' }) : '—');

// Usuário logado: { email, nome, admin }
let eu = null;

function atualizarTopo() {
  Object.assign(usuario, eu);
  const ini = iniciais(eu.nome, eu.email);
  $('#bt-conta').textContent = ini;
  $('#bt-conta').title = `${eu.nome || eu.email} — Minha conta`;
  $('#menu-avatar').textContent = ini;
  $('#menu-nome').textContent = eu.nome || 'Sem nome';
  $('#menu-email').textContent = eu.email;
  $('#nav-usuarios').hidden = !eu.admin;
}

// ---------------- menu da conta ----------------
function abrirMenu(abrir) {
  $('#menu-conta').hidden = !abrir;
  $('#bt-conta').setAttribute('aria-expanded', String(abrir));
  if (abrir) $('#bt-minha-conta').focus();
}
function ligarMenu() {
  $('#bt-conta').addEventListener('click', (e) => { e.stopPropagation(); abrirMenu($('#menu-conta').hidden); });
  document.addEventListener('click', (e) => { if (!e.target.closest('.conta-topo')) abrirMenu(false); });
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && !$('#menu-conta').hidden) { abrirMenu(false); $('#bt-conta').focus(); }
  });
  $('#bt-minha-conta').addEventListener('click', () => { abrirMenu(false); irPagina('conta'); });
  $('#bt-sair').addEventListener('click', async () => {
    abrirMenu(false);
    await sb.auth.signOut();
    location.reload();
  });
}

// ---------------- Minha conta ----------------
function contaMudou() {
  const mudaEmail = $('#conta-email').value.trim().toLowerCase() !== eu.email;
  const mudaSenha = Boolean($('#conta-senha').value || $('#conta-senha2').value);
  const mudaNome = $('#conta-nome').value.trim() !== (eu.nome || '');
  $('#conta-atual-rot').hidden = !(mudaEmail || mudaSenha);
  $('#bt-conta-salvar').disabled = !(mudaEmail || mudaSenha || mudaNome);
  return { mudaEmail, mudaSenha };
}
function abrirConta() {
  $('#conta-nome').value = eu.nome || '';
  $('#conta-email').value = eu.email;
  $('#conta-senha').value = $('#conta-senha2').value = $('#conta-atual').value = '';
  $('#conta-msg').textContent = '';
  contaMudou();
  $('#conta-nome').focus();
}
function ligarConta() {
  registrarPagina('conta', abrirConta);
  $('#form-conta').addEventListener('input', contaMudou);
  $('#form-conta').addEventListener('submit', async (e) => {
    e.preventDefault();
    const msg = $('#conta-msg');
    msg.className = 'form-msg';
    msg.textContent = '';
    const { mudaEmail, mudaSenha } = contaMudou();
    const senha = $('#conta-senha').value;
    if (mudaSenha && senha.length < 8) { msg.textContent = 'A nova senha precisa ter pelo menos 8 caracteres.'; $('#conta-senha').focus(); return; }
    if (mudaSenha && senha !== $('#conta-senha2').value) { msg.textContent = 'A confirmação não é igual à nova senha.'; $('#conta-senha2').focus(); return; }
    if ((mudaEmail || mudaSenha) && !$('#conta-atual').value) { msg.textContent = 'Digite a sua senha atual.'; $('#conta-atual').focus(); return; }
    const bt = $('#bt-conta-salvar');
    bt.disabled = true;
    bt.textContent = 'Salvando…';
    try {
      const r = await servUsuarios('minha-conta', {
        nome: $('#conta-nome').value, email: $('#conta-email').value, senha, senha_atual: $('#conta-atual').value,
      });
      // O login guarda o e-mail no token: renova a sessão para valer o novo e-mail.
      if (r.mudouEmail || mudaSenha) await sb.auth.refreshSession();
      eu = { ...eu, nome: $('#conta-nome').value.trim(), email: $('#conta-email').value.trim().toLowerCase() };
      definirUsuario(eu.email);
      atualizarTopo();
      abrirConta();
      msg.className = 'form-msg ok';
      msg.textContent = 'Alterações salvas.';
      toast('Sua conta foi atualizada.');
    } catch (err) {
      msg.textContent = err.message;
    } finally {
      bt.textContent = 'Salvar alterações';
      contaMudou();
    }
  });
}

// ---------------- Usuários ----------------
let lista = [];
let editando = null; // usuário em edição (null = novo)

function situacao(u) {
  if (!u.ativo) return '<span class="etiqueta inativo">Inativo</span>';
  if (u.pendente) return '<span class="etiqueta pendente">Convite pendente</span>';
  return '<span class="etiqueta ativo">Ativo</span>';
}
function desenharLista() {
  const f = $('#usr-busca').value.trim().toLowerCase();
  const vis = lista.filter((u) => !f || u.nome.toLowerCase().includes(f) || u.email.includes(f));
  $('#usr-total').textContent = lista.length || '';
  $('#usr-tabela tbody').innerHTML = vis.map((u) => `
    <tr data-email="${esc(u.email)}" tabindex="0">
      <td><span class="avatar pequeno" aria-hidden="true">${esc(iniciais(u.nome, u.email))}</span>${esc(u.nome || '—')}${u.email === eu.email ? ' <span class="dica">(você)</span>' : ''}</td>
      <td>${esc(u.email)}</td>
      <td>${u.admin ? '<span class="etiqueta admin">Administrador</span>' : '<span class="etiqueta">Usuário</span>'}</td>
      <td>${situacao(u)}</td>
      <td>${esc(dataHora(u.ultimo_acesso))}</td>
    </tr>`).join('');
  const vazio = $('#usr-vazio');
  vazio.hidden = vis.length > 0;
  vazio.textContent = lista.length ? 'Nenhum usuário encontrado com esse filtro.' : 'Nenhum usuário cadastrado.';
}
async function carregarUsuarios() {
  $('#usr-vazio').hidden = false;
  $('#usr-vazio').textContent = 'Carregando…';
  try {
    lista = await servUsuarios('listar');
    desenharLista();
  } catch (e) {
    $('#usr-vazio').textContent = 'Não foi possível carregar os usuários: ' + e.message;
  }
}

function abrirUsuario(u) {
  editando = u;
  const novo = !u;
  const proprio = !novo && u.email === eu.email;
  $('#usr-titulo').textContent = novo ? 'Adicionar usuário' : 'Editar usuário';
  $('#usr-nome').value = novo ? '' : u.nome;
  $('#usr-email').value = novo ? '' : u.email;
  $('#usr-senha').value = '';
  $('#usr-senha-rot').textContent = novo ? 'Senha inicial (opcional)' : 'Nova senha (opcional)';
  $('#usr-senha-dica').textContent = novo
    ? 'Em branco: a pessoa recebe um convite por e-mail para criar a própria senha. Preenchida: mínimo de 8 caracteres; passe a senha para a pessoa.'
    : 'Em branco mantém a senha atual. Mínimo de 8 caracteres.';
  $('#usr-admin').checked = novo ? false : u.admin;
  $('#usr-ativo').checked = novo ? true : u.ativo;
  $('#usr-ativo-rot').hidden = novo;
  $('#usr-admin').disabled = $('#usr-ativo').disabled = proprio;
  $('#usr-excluir').hidden = novo || proprio;
  $('#usr-link').hidden = novo;
  $('#usr-msg').textContent = '';
  $('#usr-msg').className = 'form-msg';
  $('#dlg-usuario').showModal();
  $('#usr-nome').focus();
}

async function comBotao(bt, rotulo, fn) {
  const antes = bt.textContent;
  $('#form-usuario').querySelectorAll('button').forEach((b) => (b.disabled = true));
  bt.textContent = rotulo;
  try { await fn(); } catch (e) {
    $('#usr-msg').className = 'form-msg';
    $('#usr-msg').textContent = e.message;
  } finally {
    bt.textContent = antes;
    $('#form-usuario').querySelectorAll('button').forEach((b) => (b.disabled = false));
  }
}

function ligarUsuarios() {
  registrarPagina('usuarios', carregarUsuarios);
  $('#usr-busca').addEventListener('input', desenharLista);
  $('#usr-novo').addEventListener('click', () => abrirUsuario(null));
  const abrirLinha = (tr) => tr && abrirUsuario(lista.find((u) => u.email === tr.dataset.email));
  $('#usr-tabela tbody').addEventListener('click', (e) => abrirLinha(e.target.closest('tr')));
  $('#usr-tabela tbody').addEventListener('keydown', (e) => { if (e.key === 'Enter') abrirLinha(e.target.closest('tr')); });
  $('#usr-cancelar').addEventListener('click', () => $('#dlg-usuario').close());

  $('#form-usuario').addEventListener('submit', (e) => {
    e.preventDefault();
    const senha = $('#usr-senha').value;
    if (senha && senha.length < 8) { $('#usr-msg').textContent = 'A senha precisa ter pelo menos 8 caracteres.'; $('#usr-senha').focus(); return; }
    comBotao($('#usr-salvar'), 'Salvando…', async () => {
      const dados = { nome: $('#usr-nome').value, email: $('#usr-email').value, senha, admin: $('#usr-admin').checked, ativo: $('#usr-ativo').checked };
      if (!editando) {
        const r = await servUsuarios('criar', dados);
        toast(r.convite ? `Usuário criado. Convite enviado para ${dados.email.trim()}.` : 'Usuário criado com a senha informada.');
      } else {
        await servUsuarios('editar', { ...dados, email_antigo: editando.email });
        if (editando.email === eu.email) {
          eu = { ...eu, nome: dados.nome.trim(), email: dados.email.trim().toLowerCase() };
          if (eu.email !== editando.email) await sb.auth.refreshSession();
          definirUsuario(eu.email);
          atualizarTopo();
        }
        toast('Usuário atualizado.');
      }
      $('#dlg-usuario').close();
      await carregarUsuarios();
    });
  });

  $('#usr-excluir').addEventListener('click', () => {
    if (!editando || !confirm(`Excluir o usuário ${editando.nome || editando.email}? A pessoa perde o acesso na hora. Esta ação não pode ser desfeita.`)) return;
    comBotao($('#usr-excluir'), 'Excluindo…', async () => {
      await servUsuarios('excluir', { email: editando.email });
      toast('Usuário excluído.');
      $('#dlg-usuario').close();
      await carregarUsuarios();
    });
  });

  $('#usr-link').addEventListener('click', () => {
    if (!editando) return;
    comBotao($('#usr-link'), 'Enviando…', async () => {
      await servUsuarios('enviar-link', { email: editando.email });
      $('#usr-msg').className = 'form-msg ok';
      $('#usr-msg').textContent = `Link enviado para ${editando.email}.`;
    });
  });
}

export function iniciarUsuarios(usuario) {
  eu = usuario;
  atualizarTopo();
  ligarMenu();
  ligarConta();
  ligarUsuarios();
}
