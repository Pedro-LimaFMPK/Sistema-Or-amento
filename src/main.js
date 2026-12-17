import './styles.css';
import { sb, configurado, definirUsuario } from './api.js';
import { iniciar, toast } from './app.js';

const $ = (s) => document.querySelector(s);
let iniciado = false;

function mostrarLogin(msg = '') {
  $('#tela-login').hidden = false;
  $('#login-msg').textContent = msg;
  $('#login-email').focus();
}

async function entrarNoSistema(sessao) {
  const email = sessao.user.email || '';
  // Confere se o e-mail está na lista de usuários autorizados (tabela public.usuarios).
  const { data, error } = await sb.from('usuarios').select('email').limit(1);
  if (error || !data || !data.length) {
    await sb.auth.signOut();
    mostrarLogin(error ? 'Erro ao conferir acesso: ' + error.message : `O usuário ${email} não tem acesso a este sistema. Fale com o administrador.`);
    return;
  }
  definirUsuario(email);
  $('#usuario-email').textContent = email;
  $('#tela-login').hidden = true;
  if (!iniciado) {
    iniciado = true;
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
  $('#bt-sair').addEventListener('click', async () => {
    await sb.auth.signOut();
    location.reload();
  });
  sb.auth.onAuthStateChange((evento) => {
    if (evento === 'SIGNED_OUT' && iniciado) location.reload();
  });
  const { data } = await sb.auth.getSession();
  if (data.session) await entrarNoSistema(data.session);
  else mostrarLogin();
}

começar();
