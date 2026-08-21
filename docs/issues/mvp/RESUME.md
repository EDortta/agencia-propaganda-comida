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

## Próximo passo

Depois de revisar o PR da rotina, executar a GitHub issue #17 antes de
avançar para os fluxos funcionais.

## Next Step (DO THIS FIRST)

Checar o resultado da rotina `trig_012G5bbRQKskMqE7uuuGhjNh`
(`https://claude.ai/code/routines/trig_012G5bbRQKskMqE7uuuGhjNh`): ler o PR
aberto contra `development`, `docs/adr/0001-tech-stack.md` e
`infra/deploy/PENDING-APPROVAL.md`. Confirmar/redirecionar a stack, revisar e
mergear o PR, e só então trabalhar manualmente os itens de infra pendentes
(DNS, nginx em `frida`, `deploy.sh`) antes de seguir para a GitHub issue #17.

## Não fazer agora

Não iniciar:

- editor final;
- campanhas;
- histórico;
- PWA final;
- integrações de redes sociais;

antes de fechar as decisões estruturais das issues #16 e #17.
