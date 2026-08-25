# Required Reading

Este projeto não possui documentação externa obrigatória além dos contratos
versionados no próprio repositório.

## Leitura obrigatória antes de qualquer issue

- `AGENTS.md` — contrato universal de operação dos agentes.
- `docs/software-overview.md` — contexto, arquitetura e stack do produto.
- `docs/limits.md` — limites e invariantes que o agente não pode violar.
- `docs/project-rules.md` — regras específicas deste projeto (project-owned).
- `docs/issues/mvp/README.md` — épica ativa do GovernanceKit e estado operacional.
- `docs/issues/mvp/coordination/README.md` — protocolo de execução paralela, crítica de commits e concílio.

## Fontes locais

| caminho | requisito | propósito |
|---|---|---|
| ~/.config/USER.md | opcional | Preferências e instruções locais do operador quando disponíveis neste host. |

A ausência de uma fonte marcada como `opcional` não bloqueia o trabalho.

Se `~/.config/USER.md` existir no host, os agentes devem lê-lo conforme o
contrato de `AGENTS.md`.

Se não existir, seu conteúdo nunca deve ser inferido, reconstruído ou
inventado.
