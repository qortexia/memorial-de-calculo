# Memorial de Cálculo — MC Áreas ATEX

Classificador de áreas ATEX conforme **ABNT NBR IEC 60079-10-1:2022**.

Produto: [mc.areaex.com.br](https://mc.areaex.com.br) · org [Qortexia](https://github.com/qortexia)

## Stack

- HTML + CSS + JavaScript (ES5, sem build)
- Motor de cálculo: `engine/engine.js` (golden tests 10/10)
- Persistência local: IndexedDB (`mc2026`)
- Nuvem (Fase 3): Supabase Auth + sync local-first + licenciamento

## Desenvolvimento local

```bash
npx serve -l 8080 .
# Abrir http://localhost:8080/index.html
```

### Supabase (opcional)

Copie credenciais para `js/config.local.js` (git-ignored):

```javascript
window.MCConfigLocal = {
  SUPABASE_URL: 'https://SEU-PROJETO.supabase.co',
  SUPABASE_ANON_KEY: 'sua-anon-key'
};
```

Sem credenciais válidas, o app degrada para o modo Fase 2 (offline/local).

## Testes

```bash
node --test engine/golden.test.mjs
node --test engine/fontes.test.mjs engine/sync.test.mjs engine/licenca.test.mjs
```

## Estrutura principal

```
engine/          Motor IEC 60079-10-1 (não alterar lógica sem golden)
js/              App: store, auth, sync, projetos, fontes
css/             Tokens, shell, views
supabase/        Migrations e seed SQL
docs/            Spec e planos de fases
```

## Licença

Proprietário — Conatex / Qortexia.
