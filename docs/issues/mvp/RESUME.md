# Resume — MVP

## Estado atual

Épica em fase de fundação (F0). Núcleo arquitetural fixado: content /
template-layout / theme-skin / render, render sempre derivado. Issue #27 tem
a ordem canônica e a Definition of Done.

`feature/gh-16/bootstrap-tecnico`: toolchain destravada, primeiro lote de
commits (`183aadd`, `06d7e3f`) validado (lint/typecheck/build/db:check
verdes) e criticado `approved` (`commits.ndjson` seq 1-2, `queue.yaml`
2/5 no lote do concílio). Isolamento de ZeeCred/YouBR/ZeeCard confirmado.

Em aberto dentro de F0:
- `#17` (content/template/theme/render) — não implementada; `templateKey`
  ainda é texto livre.
- `#15` (política de IA/custo/cache) — progresso independente da sessão
  `agencia-propaganda-comida-01`, commit `44b2f55` em
  `feature/gh-17/domain-foundation` (`packages/domain`). Reconciliar
  `package.json` raiz (`apps/*`+`packages/*` vs só `packages/*`) no merge.
- `#26` (privacidade/LGPD) — não iniciada.
- 2 CVEs high (`drizzle-orm`, `sharp`) — atualizar antes de uso com dado real.

Frentes F1-F4 seguem bloqueadas em `queue.yaml` até `#17` fechar. Checkout
compartilhado (sem worktree) já causou uma colisão de branch em 2026-08-25
entre duas sessões — sem perda, resolvida via mensagem entre sessões. Nova
frente paralela = `git worktree add` própria, nunca troca de branch neste
checkout.

## Next Step (DO THIS FIRST)

1. Implementar `#17` em worktree própria — libera F1 e F2.
2. Reconciliar `package.json` raiz entre `feature/gh-16/bootstrap-tecnico` e
   `feature/gh-17/domain-foundation` ao integrar em `development`.
3. Ao chegar a 5 commits `approved` (hoje 2/5), rodar e registrar concílio em
   `coordination/councils/` antes do 6º commit.
4. Infra segue bloqueada até credencial Cloudflare válida de
   `edortta71@gmail.com`; `dom1` responde em `80/443` mas `443` traz o
   certificado/vhost default de `frida`.

## Não fazer agora

Não iniciar editor final, campanhas, histórico, PWA final ou integrações de
redes sociais antes de fechar as decisões estruturais de `#16`/`#17`.
