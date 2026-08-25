# MVP Coordination Protocol

- work_id: `WK-20260824-multi-agent-mvp`
- date: `2026-08-24`

## Objective

Permitir várias frentes paralelas de baixo custo sem perder governança,
criticidade de revisão nem continuidade após reboot.

Tudo o que coordena agentes para a épica MVP fica nesta pasta.

## Cost profile

- worker default: `gpt-5.6-luna`
- critic default: `gpt-5.6-luna`
- council default: `gpt-5.6-terra`

Use modelo mais caro apenas quando a frente estiver bloqueada por arquitetura,
segurança ou regressão difícil de reproduzir.

## Mandatory rules

1. Cada agente só pode pegar uma frente ou subfrente por vez.
2. Toda reserva de trabalho entra primeiro em `queue.yaml`.
3. Todo commit precisa de crítica independente registrada em
   `commits.ndjson`.
4. Autor do commit e crítico não podem ser o mesmo agente.
5. Só commit com `critique_status: approved` conta para o lote do concílio.
6. Após 5 commits aprovados desde o último concílio, nenhum novo commit de
   entrega pode ser aceito até registrar um concílio em `councils/`.
7. Toda mudança relevante de estado atualiza `docs/issues/mvp/RESUME.md`.
8. Os registros desta pasta são append-only sempre que possível. Correções em
   linha devem ser raras e explícitas.

## Working fronts

### F0. Fundação e contratos

- issues: `#16`, `#17`, `#15`, `#26`
- status inicial: `blocked`
- motivo: revisar primeiro o resultado/PR da `#16`, conforme `RESUME.md`

### F1. Design e motor visual

- issues: `#2`, `#3`, `#4`, `#12`, `#23`
- depende de: `#17`

### F2. Dados reutilizáveis

- issues: `#11`, `#5`, `#10`, `#24`
- depende de: `#16` e `#17`

### F3. Fluxo principal

- issues: `#13`, `#21`, `#6`, `#18`, `#19`, `#9`
- depende de: `#17`, `#11`, `#5`

### F4. Campanhas, histórico e entrega

- issues: `#7`, `#20`, `#8`, `#14`, `#22`, `#25`
- depende de: `#12`, `#19` e fluxos principais estáveis

## Files

- `queue.yaml`: estado atual das frentes, reservas, bloqueios e modelos
- `commits.ndjson`: ledger append-only de commits e críticas
- `councils/`: um arquivo por concílio concluído

## Commit flow

1. Reservar a frente em `queue.yaml` com agente, branch e worktree.
2. Implementar e registrar o commit no ledger com testes reais executados.
3. Rodar crítica independente e registrar veredito no ledger.
4. Se o veredito for `changes_requested`, o commit não entra no lote.
5. Se o veredito for `approved`, incrementar a contagem do lote vigente.
6. Ao quinto commit aprovado, abrir e registrar um concílio antes de aceitar o
   sexto.
7. Atualizar `RESUME.md` com bloqueios, último SHA e próximo passo.

## Commit ledger schema

Cada linha de `commits.ndjson` deve ser um JSON válido com estes campos
mínimos:

- `record_type`
- `sequence`
- `sha`
- `issue`
- `front_id`
- `agent_id`
- `branch`
- `worktree`
- `tests`
- `critique_status`
- `critic_agent_id`
- `decision`
- `timestamp`

Campos opcionais recomendados:

- `findings`
- `risks`
- `council_batch`
- `follow_up`

## Council minimum record

Cada arquivo em `councils/` deve registrar:

- `council_id`
- data/hora
- 5 SHAs aprovados do lote
- participantes e lentes
- findings levantados
- findings sobreviventes
- testes adicionados
- questões em aberto
- decisão operacional sobre o próximo lote

## Reboot recovery

Em caso de reboot ou troca de agente:

1. Ler `docs/issues/mvp/RESUME.md`.
2. Ler `coordination/queue.yaml`.
3. Ler o último registro de `commits.ndjson`.
4. Ler o último arquivo em `councils/`, se existir.
5. Só então retomar ou reservar nova frente.
