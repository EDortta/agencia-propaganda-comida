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
- GitHub #28 — reservar identificação de negócio/tenant nas entidades de domínio;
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
