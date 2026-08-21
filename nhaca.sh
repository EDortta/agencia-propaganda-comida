#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="/home/esteban/Sync/Projects/InovacaoSistemas/agencia-propaganda-comida"
GK=(governancekit --root "$ROOT")

cd "$ROOT"

echo "==> GovernanceKit — segunda passada"
echo "    root: $ROOT"
echo

# ---------------------------------------------------------------------------
# 1. Apply project configuration
# ---------------------------------------------------------------------------

echo "==> Aplicando configuração compartilhável do projeto"
"${GK[@]}" configure-project apply

# ---------------------------------------------------------------------------
# 2. Required reading
#
# AGENTS.md references ~/.config/USER.md, but this host does not currently
# provide it. GovernanceKit explicitly supports declaring it optional.
# ---------------------------------------------------------------------------

echo "==> Corrigindo docs/required-reading.md"

cat > docs/required-reading.md <<'EOF'
# Required Reading

Este projeto não possui documentação externa obrigatória além dos contratos
versionados no próprio repositório.

## Fontes locais

| caminho | requisito | propósito |
|---|---|---|
| ~/.config/USER.md | opcional | Preferências e instruções locais do operador quando disponíveis neste host. |

A ausência de uma fonte marcada como `opcional` não bloqueia o trabalho.

Se `~/.config/USER.md` existir no host, os agentes devem lê-lo conforme o
contrato de `AGENTS.md`.

Se não existir, seu conteúdo nunca deve ser inferido, reconstruído ou
inventado.
EOF

# ---------------------------------------------------------------------------
# 3. Active epic expected by GovernanceKit
#
# Canonical backlog remains GitHub.
# This local epic gives GovernanceKit a durable execution/handoff structure.
# ---------------------------------------------------------------------------

EPIC_DIR="docs/issues/mvp"
TASK_DIR="$EPIC_DIR/tasks"

echo "==> Criando épica ativa em $EPIC_DIR"

mkdir -p "$TASK_DIR"

cat > "$EPIC_DIR/README.md" <<'EOF'
# MVP — Agência de Propaganda para Comida

Esta é a épica ativa do GovernanceKit para o primeiro produto utilizável de
`agencia-propaganda-comida`.

A fonte canônica do backlog funcional continua sendo o GitHub.

Referências principais:

- GitHub issue #1 — épica funcional do MVP;
- GitHub issue #27 — ordem de implementação, dependências e Definition of Done;
- `docs/software-overview.md` — contexto e arquitetura do produto;
- `docs/limits.md` — limites e invariantes;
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
EOF

cat > "$EPIC_DIR/epic.md" <<'EOF'
# Epic: MVP

## Problema

Merlin Marmitas precisa produzir propaganda visual de boa qualidade com
frequência, principalmente pelo celular, sem depender de um designer e sem
gastar desnecessariamente com geração de imagens por IA.

A operadora deve conseguir trabalhar a partir de pratos, fotografias, preços,
temas e campanhas já existentes, reaproveitando material anterior.

## Resultado esperado

Ao final desta épica, a operadora deverá conseguir:

1. autenticar-se pelo celular;
2. cadastrar e reutilizar pratos e fotos;
3. escrever em espanhol ou português;
4. revisar texto normalizado para PT-BR;
5. criar propaganda de um dia;
6. criar campanhas com período, recorrência, desconto, cupom e horário;
7. consultar agenda e histórico;
8. encontrar peças anteriores por dia da semana;
9. repetir uma peça anterior com alterações;
10. trocar preço sem gerar novamente a imagem-base;
11. trocar template ou vestimenta visual;
12. aplicar temas sazonais;
13. gerar 9:16, 4:5, 1:1 e formato apropriado para WhatsApp;
14. validar a composição antes da exportação;
15. baixar ou compartilhar a peça;
16. recuperar rascunhos após interrupção;
17. preservar o histórico publicado;
18. operar com custos de IA rastreáveis.

## Fases

### Fase 0 — Fundação

- GitHub #16 — bootstrap técnico, persistência e infraestrutura isolada;
- GitHub #17 — separar content/template/theme/render;
- GitHub #15 — política de IA, cache e custo;
- GitHub #26 — privacidade e tratamento de dados.

### Fase 1 — Design e motor visual

- GitHub #2 — design system;
- GitHub #3 — composição em camadas;
- GitHub #4 — temas e skins;
- GitHub #12 — renderer;
- GitHub #23 — validação de composição.

### Fase 2 — Dados reutilizáveis

- GitHub #11 — assets e fotos;
- GitHub #5 — pratos e ingredientes;
- GitHub #10 — assistência ES/PT-BR;
- GitHub #24 — retenção e backup.

### Fase 3 — Fluxos principais

- GitHub #13 — autenticação;
- GitHub #21 — home operacional;
- GitHub #6 — cardápio do dia;
- GitHub #18 — autosave;
- GitHub #19 — versionamento;
- GitHub #9 — editor por camada.

### Fase 4 — Campanhas e histórico

- GitHub #7 — campanhas;
- GitHub #20 — agenda;
- GitHub #8 — histórico domingo–sábado.

### Fase 5 — Entrega

- GitHub #14 — PWA;
- GitHub #22 — download/compartilhamento;
- GitHub #25 — E2E.

## Definition of Done

A épica somente termina quando a Definition of Done descrita na GitHub issue
#27 estiver satisfeita integralmente.

Testes E2E não são opcionais e fazem parte do gate de conclusão.

## Fora do MVP

Não introduzir antes da conclusão desta épica:

- ERP;
- estoque;
- CRM;
- pagamentos;
- gestão de pedidos;
- logística;
- publicação automática em redes sociais;
- analytics avançado;
- multi-tenancy sofisticado;
- integração operacional com ZeeCred, YouBR ou ZeeCard.
EOF

# ---------------------------------------------------------------------------
# 4. First executable task
# ---------------------------------------------------------------------------

cat > "$TASK_DIR/001-bootstrap-tecnico.md" <<'EOF'
# Task 001 — Bootstrap técnico e infraestrutura isolada

GitHub: issue #16

Status: ready

## Objetivo

Criar a fundação técnica do projeto antes de implementar fluxos de negócio ou
interfaces finais.

## Deve definir

- stack frontend;
- backend/API;
- banco de dados;
- storage de imagens/assets;
- autenticação;
- mecanismo de render;
- processamento assíncrono quando necessário;
- abstração de providers de IA;
- ambientes;
- CI/CD;
- migrações;
- estratégia local de desenvolvimento.

## Restrições

A solução deve ser completamente independente de ZeeCred, YouBR e ZeeCard.

Não reutilizar:

- secrets;
- bancos;
- APIs internas;
- buckets;
- JWT;
- serviços;
- bibliotecas privadas;
- deploy;
- pipelines.

## Dependência seguinte

Esta task deve criar uma base suficiente para executar a GitHub issue #17:

`Separar conteúdo comercial, layout/template, tema/skin e render`.

## Critérios de saída

- projeto sobe localmente;
- stack está documentada;
- persistência escolhida;
- storage escolhido;
- autenticação possui direção definida;
- migrations possuem caminho definido;
- providers externos ficam atrás de interfaces próprias;
- nenhum recurso de ZeeCred/YouBR/ZeeCard é necessário;
- `governancekit doctor` continua passando.
EOF

# ---------------------------------------------------------------------------
# 5. Epic resume
# ---------------------------------------------------------------------------

cat > "$EPIC_DIR/RESUME.md" <<'EOF'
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

Nenhuma implementação estrutural do produto foi iniciada ainda.

## Próximo passo

Executar `tasks/001-bootstrap-tecnico.md`, correspondente à GitHub issue #16.

Depois de concluir a fundação técnica, executar a GitHub issue #17 antes de
avançar para os fluxos funcionais.

## Não fazer agora

Não iniciar:

- editor final;
- campanhas;
- histórico;
- PWA final;
- integrações de redes sociais;

antes de fechar as decisões estruturais das issues #16 e #17.
EOF

# ---------------------------------------------------------------------------
# 6. Remove misleading root resume from the first pass
#
# GovernanceKit expects the active epic resume. Keep only one operational
# resume source unless another canonical contract explicitly requires root.
# ---------------------------------------------------------------------------

if [[ -f RESUME.md ]]; then
    echo "==> Removendo RESUME.md da raiz criado na primeira passada"
    rm -f RESUME.md
fi

# ---------------------------------------------------------------------------
# 7. Regenerate codemap after structural docs changed
# ---------------------------------------------------------------------------

echo "==> Atualizando codemap"
"${GK[@]}" map

# ---------------------------------------------------------------------------
# 8. Doctor
# ---------------------------------------------------------------------------

echo
echo "==> GovernanceKit doctor"
"${GK[@]}" doctor

echo
echo "==> Git status"
git status --short

echo
echo "Concluído."
echo "Não fiz git add, commit ou push."
