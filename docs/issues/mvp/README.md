# MVP — Agência de Propaganda para Comida

Esta é a épica ativa do GovernanceKit para o primeiro produto utilizável de
`agencia-propaganda-comida`.

A fonte canônica do backlog funcional continua sendo o GitHub.

Referências principais:

- GitHub issue #1 — épica funcional do MVP;
- GitHub issue #27 — ordem de implementação, dependências e Definition of Done;
- `docs/software-overview.md` — contexto e arquitetura do produto;
- `docs/limits.md` — limites e invariantes;
- `docs/issues/mvp/coordination/README.md` — protocolo de execução paralela;
- este diretório — estado operacional para agentes e handoffs.

## Objetivo

Entregar uma aplicação web mobile first, instalável como PWA, que permita a uma
operadora sem experiência em design criar, reaproveitar, editar e compartilhar
propagandas de comida com baixo custo operacional e mínimo uso desnecessário de
IA generativa.

## Invariante arquitetural central

A propaganda não é uma imagem achatada como fonte de verdade.

O modelo é:

    conteúdo comercial
          +
    template/layout
          +
    tema/skin
          +
    assets reutilizáveis
          ↓
    renderer determinístico
          ↓
    render final

Mudanças de preço, data, texto, cupom, validade, formato, template existente ou
tema existente não devem exigir regeneração integral por IA.

## Isolamento

Este projeto é tecnicamente independente de ZeeCred, YouBR e ZeeCard.

Esses projetos não podem fornecer:

- código privado;
- autenticação;
- APIs;
- banco;
- storage;
- secrets;
- infraestrutura;
- pipelines;
- dependências internas.

ZeeCard e WA-Keeper foram usados apenas como referências conceituais de UX/UI.

## Execução paralela

Quando a implementação rodar com múltiplos agentes, a fila, o ledger de commits,
as críticas obrigatórias por commit e os concílios a cada cinco commits
aprovados devem ser registrados em `docs/issues/mvp/coordination/`.
