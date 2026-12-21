# Sistema de Orçamentos — versão web

Versão web do sistema de orçamentos da gráfica. Ela substitui o antigo `CUSTO.EXE` (FoxPro, Windows 7).
Funciona em qualquer navegador e os dados ficam num só lugar para todos os usuários.

* **Site:** hospedado na Vercel. É um site estático feito com Vite, sem servidor próprio.
* **Banco de dados e login:** Supabase (Postgres e Auth).
* **Cálculo:** é o mesmo motor da versão desktop ([`public/calc.js`](public/calc.js)), reconstruído do programa original e conferido com os orçamentos reais.
  As fórmulas estão em [docs/LOGICA-DE-CALCULO.md](docs/LOGICA-DE-CALCULO.md).

## Configuração (uma vez só)

### 1. Supabase

1. Crie o projeto no Supabase.
2. Abra **SQL Editor → New query**, cole todo o arquivo [`supabase/migrations/0001_inicial.sql`](supabase/migrations/0001_inicial.sql) e clique em **Run**.
3. Em **Authentication → Sign In / Providers**, desligue **Allow new users to sign up**. Assim ninguém cria conta sozinho.
4. Convide os usuários em **Authentication → Users → Add user → Send invitation**.
   A pessoa recebe um e-mail, clica no link e cria a própria senha no site.
   Se esquecer a senha, ela mesma usa **Esqueci minha senha** na tela de entrada.
5. Libere esses e-mails no sistema. No SQL Editor:
   ```sql
   insert into public.usuarios (email, nome) values
     ('fulano@empresa.com.br', 'Fulano'),
     ('ciclano@empresa.com.br', 'Ciclano');
   ```
   Só quem está nessa tabela consegue ver ou alterar os dados, mesmo que tenha conseguido fazer login.
6. Anote, em **Project Settings → API**, a **Project URL** e a chave **publishable** (ou *anon*).
   A chave *secret*/*service_role* **não** é usada e não deve ir para o site.

### 2. Vercel

1. **Add New → Project** e importe este repositório do GitHub. O framework (Vite) é detectado sozinho.
2. Em **Environment Variables**, cadastre:
   * `VITE_SUPABASE_URL`: a Project URL
   * `VITE_SUPABASE_PUBLISHABLE_KEY`: a chave publishable/anon
3. Clique em **Deploy**. Se cadastrar ou mudar as variáveis depois, faça um *Redeploy*.

### 3. Trazer os dados do sistema antigo

Entre no site e vá em **Configurações → Escolher arquivos .DBF…**.
Na pasta do programa antigo, selecione:
`FICHAORC.DBF`, `TABORC.DBF`, `MATER.DBF`, `VERNIZ.DBF`, `PLASTICO.DBF`, `CLIORC.DBF`, `TABFIX.DBF` e `TABELA.DBF`
(pode selecionar todos os arquivos da pasta: o sistema usa só esses).

Os arquivos são lidos no próprio navegador e enviados ao Supabase. São cerca de 22 mil orçamentos, o que leva alguns minutos.
A importação **substitui** os dados que já estão no sistema.

O administrador também pode importar por linha de comando, com a chave secreta do Supabase (que nunca vai para o site):
`SUPABASE_URL=... SUPABASE_SECRET_KEY=... node scripts/importar-dbf.mjs C:\custo`

## Desenvolvimento

```
npm install
copy .env.example .env.local   # e preencha com os dados do Supabase
npm run dev                    # http://localhost:5173
npm test                       # testes do cálculo
npm run build                  # roda os testes e gera a pasta dist/
```

### Testes do cálculo

`npm test` confere o motor de cálculo contra 40 orçamentos reais gravados pelo
sistema antigo (`test/casos-reais.json`: só campos de cálculo, sem dados de
cliente, com os preços congelados). Também confere as regras: mudar a
quantidade, totais, gofragem, impressão bicolor, mark-up e leitura de números e
CNPJ. O `npm run build` roda os testes antes: se algum falhar, a Vercel não
publica a versão nova e o site continua na anterior.

## Estrutura

```
index.html               telas
src/main.js              login (Supabase Auth) e inicialização
src/app.js               lógica das telas
src/api.js               acesso ao Supabase (orçamentos, mark-up, cadastros, importação, cópia de segurança)
src/dbf.js               leitor dos arquivos .DBF do sistema antigo
src/numeros.js           leitura de números e CNPJ digitados
public/calc.js           motor de cálculo
test/                    testes do cálculo (npm test)
supabase/migrations/     estrutura do banco e regras de acesso
docs/                    lógica de cálculo e código decompilado do sistema antigo
```

## Observações

* A **senha do mark-up** é conferida no banco (`conferir_senha_markup`); só administradores leem ou trocam a senha.
* **Permissões:** todos os usuários autorizados fazem orçamentos e cadastram clientes; materiais, verniz, plástico, mark-up padrão, configurações e importação só os administradores (regras no banco, `0004_estrutura.sql`).
* **Histórico:** a tabela `historico` guarda a versão anterior de tudo que é alterado ou excluído (orçamentos, mark-up, cadastros e configurações), com quem e quando.
  A segurança de verdade é o login e a lista de usuários.
* Se duas pessoas salvarem o mesmo orçamento ao mesmo tempo, vale a última gravação, como no sistema antigo.
* **Imprimir** e **PDF** usam a impressão do navegador. Para gerar PDF, escolha *Salvar como PDF* na janela de impressão.
* A tabela `orcamentos` guarda quem alterou cada orçamento por último (`atualizado_por`) e quando (`atualizado_em`).
