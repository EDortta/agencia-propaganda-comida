# Task: Bootstrap técnico, persistência e infraestrutura isolada

## Metadata
- work_id: WK-20260821-bootstrap-tecnico
- date: 2026-08-21
- owner: Esteban D.Dortta
- related_commit: planned

## Parent Epic
- mvp (Fase 0 — Fundação)

## Objective
Estabelecer a fundação técnica do projeto: estrutura de repositório, persistência
e infraestrutura isolada de ZeeCred, YouBR e ZeeCard, conforme GitHub issue #16.

## In Scope
- Estrutura inicial de projeto (stack, layout de diretórios, configuração base).
- Persistência isolada (banco/storage próprios deste projeto).
- Infraestrutura sem dependências privadas de outros projetos.

## Out of Scope
- Separação content/template/theme/render (GitHub issue #17, próxima tarefa).
- Qualquer fluxo funcional (autenticação, editor, campanhas, histórico, PWA).

## ARO
- Acceptance: critérios definidos na GitHub issue #16.
- Risk: acoplamento acidental com ZeeCred/YouBR/ZeeCard; ver `docs/limits.md`.
- Operations: nenhuma infraestrutura compartilhada deve ser referenciada.

## Test Plan
- A definir junto com a GitHub issue #16.

## Security
- Nenhum secret ou credencial de outro projeto pode ser reaproveitado.

## Privacy
- Personal data impact: não, nesta tarefa (fundação técnica sem dados de operadora).

## Session-Close
- Add/update handoff entry in `handoff.md`: sim.
- Add napkin lesson in `docs/napkin-lessons.md`: se houver decisão não óbvia.

## DoD
- GitHub issue #16 fechada e critérios de aceite satisfeitos.
