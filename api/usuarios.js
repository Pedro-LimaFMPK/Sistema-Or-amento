// Função do servidor (Vercel) para gestão de usuários.
// Usa a chave secreta do Supabase, que fica só aqui no servidor (variável SUPABASE_SECRET_KEY).
// Toda chamada precisa do token de quem está logado; ações de administração exigem administrador ativo.
import { createClient } from '@supabase/supabase-js';

const URL_SB = process.env.SUPABASE_URL || process.env.VITE_SUPABASE_URL;
const SECRETA = process.env.SUPABASE_SECRET_KEY;
const PUBLICA = process.env.SUPABASE_PUBLISHABLE_KEY || process.env.VITE_SUPABASE_PUBLISHABLE_KEY;
const SENHA_MIN = 8;
const BANIDO = '876000h'; // ~100 anos: usuário desativado não consegue entrar

class Erro extends Error {
  constructor(status, msg) { super(msg); this.status = status; }
}
const exigir = (cond, status, msg) => { if (!cond) throw new Erro(status, msg); };
const emailValido = (e) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(e);
const limpaEmail = (e) => String(e || '').trim().toLowerCase();
const limpaNome = (n) => String(n || '').trim().slice(0, 120);

function clienteAdmin() {
  return createClient(URL_SB, SECRETA, { auth: { persistSession: false, autoRefreshToken: false } });
}

async function todosAuth(sb) {
  const lista = [];
  for (let page = 1; ; page++) {
    const { data, error } = await sb.auth.admin.listUsers({ page, perPage: 1000 });
    if (error) throw new Erro(500, error.message);
    lista.push(...data.users);
    if (data.users.length < 1000) return lista;
  }
}
async function authPorEmail(sb, email) {
  return (await todosAuth(sb)).find((u) => limpaEmail(u.email) === email) || null;
}
async function linhaUsuario(sb, email) {
  const { data, error } = await sb.from('usuarios').select('*').eq('email', email).maybeSingle();
  if (error) throw new Erro(500, error.message);
  return data;
}

// Quem está chamando (pelo token de login enviado pelo navegador).
async function chamador(sb, req) {
  const token = String(req.headers.authorization || '').replace(/^Bearer\s+/i, '');
  exigir(token, 401, 'Faça login novamente.');
  const { data, error } = await sb.auth.getUser(token);
  exigir(!error && data && data.user, 401, 'Sessão expirada. Faça login novamente.');
  const email = limpaEmail(data.user.email);
  const linha = await linhaUsuario(sb, email);
  exigir(linha && linha.ativo, 403, 'Você não tem acesso a este sistema.');
  return { user: data.user, email, linha };
}

async function senhaConfere(email, senha) {
  const sb = createClient(URL_SB, PUBLICA, { auth: { persistSession: false, autoRefreshToken: false } });
  const { error } = await sb.auth.signInWithPassword({ email, password: senha });
  return !error;
}

// ---------------- ações ----------------
async function listar(sb) {
  const { data, error } = await sb.from('usuarios').select('*').order('nome', { nullsFirst: false });
  if (error) throw new Erro(500, error.message);
  const auth = new Map((await todosAuth(sb)).map((u) => [limpaEmail(u.email), u]));
  return data.map((l) => {
    const a = auth.get(l.email);
    return {
      email: l.email, nome: l.nome || '', admin: l.admin, ativo: l.ativo, criado_em: l.criado_em,
      ultimo_acesso: a ? a.last_sign_in_at : null,
      pendente: !a || !a.last_sign_in_at, // nunca entrou (convite ainda não usado)
    };
  });
}

async function criar(sb, b, origem) {
  const email = limpaEmail(b.email), nome = limpaNome(b.nome), senha = String(b.senha || '');
  exigir(nome, 400, 'Informe o nome.');
  exigir(emailValido(email), 400, 'Informe um e-mail completo, como nome@empresa.com.br.');
  exigir(!senha || senha.length >= SENHA_MIN, 400, `A senha precisa ter pelo menos ${SENHA_MIN} caracteres.`);
  exigir(!(await linhaUsuario(sb, email)), 409, 'Já existe um usuário com este e-mail.');

  let a = await authPorEmail(sb, email);
  if (a) {
    // Já existia no login (ex.: removido antes): reaproveita.
    const { error } = await sb.auth.admin.updateUserById(a.id, {
      ...(senha ? { password: senha } : {}), email_confirm: true, ban_duration: 'none', user_metadata: { nome },
    });
    if (error) throw new Erro(400, error.message);
  } else if (senha) {
    const { data, error } = await sb.auth.admin.createUser({ email, password: senha, email_confirm: true, user_metadata: { nome } });
    if (error) throw new Erro(400, error.message);
    a = data.user;
  } else {
    const { data, error } = await sb.auth.admin.inviteUserByEmail(email, { redirectTo: origem, data: { nome } });
    if (error) throw new Erro(400, traduz(error.message));
    a = data.user;
  }
  const { error } = await sb.from('usuarios').insert({ email, nome, admin: !!b.admin, ativo: true });
  if (error) throw new Erro(500, error.message);
  return { convite: !senha };
}

async function editar(sb, eu, b) {
  const antigo = limpaEmail(b.email_antigo);
  const email = limpaEmail(b.email), nome = limpaNome(b.nome), senha = String(b.senha || '');
  const linha = await linhaUsuario(sb, antigo);
  exigir(linha, 404, 'Usuário não encontrado.');
  exigir(nome, 400, 'Informe o nome.');
  exigir(emailValido(email), 400, 'Informe um e-mail completo, como nome@empresa.com.br.');
  exigir(!senha || senha.length >= SENHA_MIN, 400, `A senha precisa ter pelo menos ${SENHA_MIN} caracteres.`);
  const proprio = antigo === eu.email;
  exigir(!proprio || (b.admin && b.ativo), 400, 'Você não pode tirar o seu próprio acesso de administrador nem se desativar.');
  if (email !== antigo) exigir(!(await linhaUsuario(sb, email)), 409, 'Já existe um usuário com este e-mail.');

  const a = await authPorEmail(sb, antigo);
  if (a) {
    const { error } = await sb.auth.admin.updateUserById(a.id, {
      ...(email !== antigo ? { email, email_confirm: true } : {}),
      ...(senha ? { password: senha } : {}),
      ban_duration: b.ativo ? 'none' : BANIDO,
      user_metadata: { ...(a.user_metadata || {}), nome },
    });
    if (error) throw new Erro(400, traduz(error.message));
  }
  const { error } = await sb.from('usuarios')
    .update({ email, nome, admin: !!b.admin, ativo: !!b.ativo, atualizado_em: new Date().toISOString() })
    .eq('email', antigo);
  if (error) throw new Erro(500, error.message);
  return {};
}

async function excluir(sb, eu, b) {
  const email = limpaEmail(b.email);
  exigir(email !== eu.email, 400, 'Você não pode excluir o seu próprio usuário.');
  exigir(await linhaUsuario(sb, email), 404, 'Usuário não encontrado.');
  const a = await authPorEmail(sb, email);
  if (a) {
    const { error } = await sb.auth.admin.deleteUser(a.id);
    if (error) throw new Erro(400, error.message);
  }
  const { error } = await sb.from('usuarios').delete().eq('email', email);
  if (error) throw new Erro(500, error.message);
  return {};
}

// Manda por e-mail um link para a pessoa criar a senha (convite se nunca entrou, senão "trocar senha").
async function enviarLink(sb, b, origem) {
  const email = limpaEmail(b.email);
  const linha = await linhaUsuario(sb, email);
  exigir(linha, 404, 'Usuário não encontrado.');
  exigir(linha.ativo, 400, 'Ative o usuário antes de enviar o link.');
  const a = await authPorEmail(sb, email);
  const nunca = !a || (!a.last_sign_in_at && !a.email_confirmed_at);
  const { error } = nunca
    ? await sb.auth.admin.inviteUserByEmail(email, { redirectTo: origem, data: { nome: linha.nome } })
    : await sb.auth.resetPasswordForEmail(email, { redirectTo: origem });
  if (error) throw new Erro(400, traduz(error.message));
  return {};
}

// Minha conta: o próprio usuário muda nome, e-mail e senha. E-mail e senha pedem a senha atual.
async function minhaConta(sb, eu, b) {
  const nome = limpaNome(b.nome), email = limpaEmail(b.email), senha = String(b.senha || '');
  exigir(nome, 400, 'Informe o seu nome.');
  exigir(emailValido(email), 400, 'Informe um e-mail completo, como nome@empresa.com.br.');
  exigir(!senha || senha.length >= SENHA_MIN, 400, `A nova senha precisa ter pelo menos ${SENHA_MIN} caracteres.`);
  const mudaEmail = email !== eu.email;
  if (mudaEmail || senha) {
    exigir(b.senha_atual, 400, 'Digite a sua senha atual para alterar o e-mail ou a senha.');
    exigir(await senhaConfere(eu.email, String(b.senha_atual)), 400, 'A senha atual não confere.');
  }
  if (mudaEmail) exigir(!(await linhaUsuario(sb, email)), 409, 'Já existe um usuário com este e-mail.');

  const { error: e1 } = await sb.auth.admin.updateUserById(eu.user.id, {
    ...(mudaEmail ? { email, email_confirm: true } : {}),
    ...(senha ? { password: senha } : {}),
    user_metadata: { ...(eu.user.user_metadata || {}), nome },
  });
  if (e1) throw new Erro(400, traduz(e1.message));
  const { error } = await sb.from('usuarios')
    .update({ email, nome, atualizado_em: new Date().toISOString() }).eq('email', eu.email);
  if (error) throw new Erro(500, error.message);
  return { mudouEmail: mudaEmail };
}

function traduz(msg) {
  if (/rate limit/i.test(msg)) return 'Muitos e-mails enviados agora. Espere alguns minutos e tente de novo.';
  if (/already (been )?registered|already exists/i.test(msg)) return 'Já existe um usuário com este e-mail.';
  if (/password/i.test(msg) && /weak|short|least/i.test(msg)) return `Senha fraca: use pelo menos ${SENHA_MIN} caracteres.`;
  return msg;
}

export default async function handler(req, res) {
  res.setHeader('Cache-Control', 'no-store');
  try {
    exigir(req.method === 'POST', 405, 'Método não permitido.');
    exigir(URL_SB && SECRETA && PUBLICA, 500, 'Servidor sem configuração do Supabase (SUPABASE_SECRET_KEY).');
    const b = typeof req.body === 'string' ? JSON.parse(req.body || '{}') : req.body || {};
    const sb = clienteAdmin();
    const eu = await chamador(sb, req);
    const origem = `https://${req.headers['x-forwarded-host'] || req.headers.host}`;
    let r;
    if (b.acao === 'minha-conta') r = await minhaConta(sb, eu, b);
    else if (b.acao === 'conferir-senha') {
      // Libera o mark-up: confere a senha de login de um administrador.
      exigir(eu.linha.admin, 403, 'Só administradores podem liberar com a própria senha.');
      r = { ok: await senhaConfere(eu.email, String(b.senha || '')) };
    } else {
      exigir(eu.linha.admin, 403, 'Só administradores podem gerenciar usuários.');
      if (b.acao === 'listar') r = await listar(sb);
      else if (b.acao === 'criar') r = await criar(sb, b, origem);
      else if (b.acao === 'editar') r = await editar(sb, eu, b);
      else if (b.acao === 'excluir') r = await excluir(sb, eu, b);
      else if (b.acao === 'enviar-link') r = await enviarLink(sb, b, origem);
      else throw new Erro(400, 'Ação desconhecida.');
    }
    res.status(200).json({ ok: true, dados: r });
  } catch (e) {
    res.status(e.status || 500).json({ ok: false, erro: e.message || 'Erro inesperado.' });
  }
}
