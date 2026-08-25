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
- `#17` (content/template/theme/render) — **BLOQUEADA, sem commit.**
  `origin/development` não tem nenhum scaffold de `packages/domain` (o
  scaffold só existe na branch não mesclada `feature/gh-16/bootstrap-tecnico`);
  o agente que tentou implementar recusou corretamente criar um scaffold
  duplicado e retornou `blocked`. Não retomar direto em `development` — ver
  Next Step.
- `#15` (política de IA/custo/cache) — commit `44b2f55` em
  `feature/gh-17/domain-foundation` (`packages/domain`), mas **sem crítica
  independente ainda** (`commits.ndjson` seq 3, `critique_status:
  pending_review` — não conta para o lote do concílio). Como `development`
  não tinha scaffold, este commit duplicou os 6 tipos-base já existentes em
  `gh-16`; reconciliar no merge.
- `#26` (privacidade/LGPD) — não iniciada.
- 2 CVEs high (`drizzle-orm`, `sharp`) — atualizar antes de uso com dado real.
- **Decisão de arquitetura em aberto (levantada pelo operador 2026-08-25):**
  multi-tenant (mesma solução para outros clientes). Não documentado em
  lugar nenhum; `docs/limits.md` #10 só exclui multi-tenancy *sofisticado* do
  MVP. Operador vai decidir com `@CodexBridge` antes de qualquer novo commit
  de domínio — **#17 e #26 pausadas até essa decisão voltar.**

Frentes F1-F4 seguem bloqueadas em `queue.yaml` até `#17` fechar. Checkout
compartilhado (sem worktree) já causou uma colisão de branch em 2026-08-25
entre duas sessões — sem perda, resolvida via mensagem entre sessões. Nova
frente paralela = `git worktree add` própria, nunca troca de branch neste
checkout.

## Next Step (DO THIS FIRST)

1. Aguardar o operador voltar com a decisão de multi-tenant (`businessId`
   nas entidades de domínio ou não) via `@CodexBridge`. Não commitar nada
   novo em `packages/domain` antes disso.
2. Decidir se `feature/gh-17/domain-foundation` deve re-basear em
   `feature/gh-16/bootstrap-tecnico` (ou aguardar `#16` mesclar em
   `development`) antes de retomar `#17` — resolve o scaffold ausente/
   duplicado de uma vez.
3. Rodar a crítica independente pendente do commit `44b2f55` (seq 3) antes
   de contá-lo como `approved`.
4. Ao chegar a 5 commits `approved` (hoje 2/5), rodar e registrar concílio em
   `coordination/councils/` antes do 6º commit.
5. Infra segue bloqueada até credencial Cloudflare válida de
   `edortta71@gmail.com`; `dom1` responde em `80/443` mas `443` traz o
   certificado/vhost default de `frida`.

## Não fazer agora

Não iniciar editor final, campanhas, histórico, PWA final ou integrações de
redes sociais antes de fechar as decisões estruturais de `#16`/`#17`.
