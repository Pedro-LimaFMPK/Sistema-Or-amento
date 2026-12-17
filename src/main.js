import './styles.css';
import { sb, configurado, definirUsuario, tipoLink } from './api.js';
import { iniciar, toast } from './app.js';
import { iniciarUsuarios } from './usuarios.js';

const $ = (s) => document.querySelector(s);
let iniciado = false;

function mostrarLogin(msg = '', ok = false) {
  $('#tela-login').hidden = false;
  $('#form-senha').hidden = true;
  $('#form-login').hidden = false;
  $('#login-msg').textContent = msg;
  $('#login-msg').classList.toggle('ok', ok);
  $('#login-email').focus();
}

// Chegou pelo link do e-mail (convite ou troca de senha): pede a senha nova.
function mostrarDefinirSenha(sessao) {
  $('#tela-login').hidden = false;
  $('#form-login').hidden = true;
  $('#form-senha').hidden = false;
  $('#senha-email').textContent = sessao.user.email || '';
  $('#senha-nova').focus();
}

async function entrarNoSistema(sessao) {
  const email = (sessao.user.email || '').toLowerCase();
  // Confere se o e-mail está na lista de usuários autorizados e ativos (tabela public.usuarios).
  const { data, error } = await sb.from('usuarios').select('email, nome, admin, ativo').eq('email', email).maybeSingle();
  if (error || !data || !data.ativo) {
    await sb.auth.signOut();
    mostrarLogin(error ? 'Erro ao conferir acesso: ' + error.message : `O usuário ${email} não tem acesso a este sistema. Fale com o administrador.`);
    return;
  }
  definirUsuario(email);
  $('#tela-login').hidden = true;
  if (!iniciado) {
    iniciado = true;
    iniciarUsuarios({ email, nome: data.nome || sessao.user.user_metadata?.nome || '', admin: data.admin });
    try { await iniciar(); } catch (e) { toast('Erro ao iniciar: ' + e.message, true); }
  }
}

async function começar() {
  if (!configurado) {
    mostrarLogin('Sistema não configurado: defina VITE_SUPABASE_URL e VITE_SUPABASE_PUBLISHABLE_KEY.');
    $('#bt-entrar').disabled = true;
    return;
  }
  $('#form-login').addEventListener('submit', async (e) => {
    e.preventDefault();
    const bt = $('#bt-entrar');
    bt.disabled = true;
    $('#login-msg').textContent = '';
    const { data, error } = await sb.auth.signInWithPassword({ email: $('#login-email').value.trim(), password: $('#login-senha').value });
    bt.disabled = false;
    if (error) { $('#login-msg').textContent = /invalid/i.test(error.message) ? 'E-mail ou senha incorretos.' : error.message; return; }
    $('#login-senha').value = '';
    await entrarNoSistema(data.session);
  });
  $('#bt-esqueci').addEventListener('click', async () => {
    const email = $('#login-email').value.trim();
    if (!email) { mostrarLogin('Digite seu e-mail acima e clique de novo em "Esqueci minha senha".'); return; }
    const { error } = await sb.auth.resetPasswordForEmail(email, { redirectTo: location.origin });
    if (error) mostrarLogin('Não foi possível enviar: ' + error.message);
    else mostrarLogin('Se o e-mail estiver cadastrado, você vai receber um link para criar uma senha nova.', true);
  });
  $('#form-senha').addEventListener('submit', async (e) => {
    e.preventDefault();
    const nova = $('#senha-nova').value;
    if (nova !== $('#senha-repete').value) { $('#senha-msg').textContent = 'As duas senhas não são iguais.'; return; }
    const bt = $('#bt-gravar-senha');
    bt.disabled = true;
    const { data, error } = await sb.auth.updateUser({ password: nova });
    bt.disabled = false;
    if (error) { $('#senha-msg').textContent = error.message; return; }
    $('#senha-nova').value = $('#senha-repete').value = '';
    const { data: s } = await sb.auth.getSession();
    await entrarNoSistema(s.session || { user: data.user });
  });
  sb.auth.onAuthStateChange((evento, sessao) => {
    if (evento === 'PASSWORD_RECOVERY' && sessao) mostrarDefinirSenha(sessao);
    if (evento === 'SIGNED_OUT' && iniciado) location.reload();
  });
  const { data } = await sb.auth.getSession();
  if (data.session && (tipoLink === 'invite' || tipoLink === 'recovery')) mostrarDefinirSenha(data.session);
  else if (data.session) await entrarNoSistema(data.session);
  else mostrarLogin();
}

começar();
