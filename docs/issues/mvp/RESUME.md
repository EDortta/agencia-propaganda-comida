# Resume — MVP

## Estado atual

A épica está em fase de fundação.

O planejamento funcional inicial está fechado no GitHub.

A issue #27 contém a ordem canônica de implementação e a Definition of Done.

Os documentos de contexto e limites do GovernanceKit já foram preenchidos.

## Última decisão relevante

O núcleo arquitetural do produto deve separar:

    content
    template/layout
    theme/skin
    render

Render é derivado e não é fonte de verdade.

A política de custo exige reutilização e renderização determinística antes de
qualquer geração por IA.

## Trabalho em andamento

Branch `development` criada e publicada (a partir de `main`). Uma rotina
cloud única (`trig_012G5bbRQKskMqE7uuuGhjNh`, work_id
`WK-20260821-agendar-bootstrap-16`) foi agendada para 2026-08-22T00:00:00Z
(21:00 America/Sao_Paulo de 21/08) para implementar `issues/001-bootstrap-
tecnico.md` (GitHub issue #16) numa branch `feature/gh-16/bootstrap-tecnico`
e abrir PR contra `development`. Ela não tem SSH/sudo/Cloudflare — infra fica
só preparada, nunca executada. Ver `handoff.md` para detalhes.

Em `2026-08-24`, foi criado o protocolo persistente de execução paralela em
`docs/issues/mvp/coordination/` para suportar múltiplos agentes de baixo custo,
crítica obrigatória de cada commit e concílio formal a cada cinco commits
aprovados.

Na mesma data, a execução manual da #16 foi retomada diretamente na branch
`feature/gh-16/bootstrap-tecnico`: o scaffold técnico foi criado localmente e
`F0-foundation` ficou `in_progress`, mas a frente parou antes do primeiro
commit porque o lint/toolchain ficou inconsistente após uma instalação parcial
de npm na raiz.

## Próximo passo

Eliminar o bloqueio de lint da #16 e fechar a fundação antes de qualquer outra
movimentação. Não abrir novas frentes de implementação enquanto
`feature/gh-16/bootstrap-tecnico` não tiver pelo menos o primeiro commit
validado e criticado.

## Next Step (DO THIS FIRST)

Retomar `feature/gh-16/bootstrap-tecnico` e consertar a toolchain local antes
de tocar infra:

1. Limpar o estado npm incompleto da raiz sem perder trabalho local.
2. Reinstalar/normalizar as dependências necessárias para `lint` em
   `apps/web`.
3. Rodar e registrar `lint`, `typecheck`, `next build` e
   `node scripts/check-foundation.mjs`.
4. Só então preparar o primeiro commit da #16 e registrar a crítica do commit
   em `docs/issues/mvp/coordination/commits.ndjson`.

Infra continua bloqueada até aparecer credencial Cloudflare válida da conta
`edortta71@gmail.com`; o diagnóstico atual é: `dom1` está no ar em `80/443`,
mas `443` responde com o certificado/vhost default de `frida`.

## Não fazer agora

Não iniciar:

- editor final;
- campanhas;
- histórico;
- PWA final;
- integrações de redes sociais;

antes de fechar as decisões estruturais das issues #16 e #17.
