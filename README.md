# 🧠 Segundo Cérebro — Deploy Guide

App de notas + tarefas com Kanban, IA e Post Mortem.

---

## Pré-requisitos

- Conta no [GitHub](https://github.com)
- Conta no [Supabase](https://supabase.com) (gratuito)
- Conta no [Vercel](https://vercel.com) (gratuito)

---

## Passo 1 — Configurar o Supabase

### 1.1 Criar projeto
1. Acesse [supabase.com](https://supabase.com) → **New project**
2. Escolha um nome e senha para o banco
3. Aguarde a criação (~2 min)

### 1.2 Criar as tabelas
1. No painel do projeto, vá em **SQL Editor**
2. Cole o conteúdo do arquivo `supabase/migration.sql`
3. Clique em **Run**

### 1.3 Pegar as credenciais
1. Vá em **Settings → API**
2. Copie:
   - **Project URL** (ex: `https://xyzxyz.supabase.co`)
   - **anon / public** key (começa com `eyJ...`)

### 1.4 Inserir no index.html
Abra `index.html` e substitua as linhas no topo do `<script>`:

```javascript
const SUPABASE_URL      = 'https://SEU-PROJETO.supabase.co';
const SUPABASE_ANON_KEY = 'eyJ...SUA_CHAVE...';
```

> **Segurança:** a `anon key` é segura para expor — o acesso aos dados é controlado pelo Row Level Security (RLS) que já está configurado no SQL.

---

## Passo 2 — Publicar no GitHub

```bash
# Dentro da pasta deploy/
git init
git add .
git commit -m "feat: segundo-cerebro v1"

# Crie um repositório novo no github.com (sem README)
git remote add origin https://github.com/SEU_USUARIO/segundo-cerebro.git
git push -u origin main
```

---

## Passo 3 — Deploy no Vercel

1. Acesse [vercel.com](https://vercel.com) → **Add New → Project**
2. Conecte sua conta GitHub e selecione o repositório `segundo-cerebro`
3. Configurações:
   - **Framework Preset:** Other
   - **Root Directory:** `.` (raiz)
   - Deixe todo o resto padrão
4. Clique em **Deploy**

Em ~30 segundos o app estará online em uma URL do tipo `segundo-cerebro.vercel.app`.

---

## Passo 4 — Configurar email de confirmação (opcional)

Por padrão o Supabase envia um e-mail de confirmação ao cadastrar.  
Para desativar (mais simples para uso pessoal):

1. Supabase → **Authentication → Providers → Email**
2. Desmarque **Confirm email**
3. Salvar

---

## Funcionalidades

| Recurso | Descrição |
|---|---|
| 🔐 Auth | Login/cadastro com e-mail e senha |
| 📝 Notas | Editor com tags, busca, auto-save |
| ✅ Tarefas | Board Kanban com drag & drop |
| 🔗 Vínculos | Notas ↔ Tarefas bidirecionais |
| 🎤 Áudio | Gravação + transcrição Whisper (Groq) |
| 📄 Upload | Import de .txt, .md, .csv, .pdf |
| 🤖 IA | Resumo, Insights, Ideias, Organizar |
| 🔍 Post Mortem | Análise estruturada com cards coloridos |
| ☁️ Sync | Dados salvos no Supabase por usuário |
| 📶 Offline | Backup automático no localStorage |

---

## Estrutura do projeto

```
segundo-cerebro/
├── index.html          # App completo (HTML + CSS + JS)
├── vercel.json         # Config de deploy estático
├── supabase/
│   └── migration.sql   # Schema e políticas RLS
└── README.md
```

---

## Atualizar o deploy

Qualquer `git push` para a branch `main` faz o Vercel republicar automaticamente.
