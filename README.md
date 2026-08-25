# Agencia de Propaganda para Comida

Aplicacao web **mobile first** para ajudar pequenos negocios de alimentacao a criar propaganda visual profissional, reutilizavel e de baixo custo operacional, sem exigir conhecimento de design.

O primeiro caso real e a **Merlin Marmitas**. A usuaria deve conseguir produzir cardapios do dia, promocoes e campanhas pelo celular em poucos passos, reutilizando pratos, fotos, textos, layouts e identidades visuais ja existentes.

> Este README e a referencia de produto e de fronteiras arquiteturais para desenvolvimento, revisao e governance. O planejamento executavel esta nas issues, especialmente #1 e #27.

## Bootstrap tecnico local

Base inicial da `#16`:

- `apps/web`: Next.js + React + TypeScript
- `packages/domain`: tipos de dominio e IDs estaveis
- `drizzle/0000_foundation.sql`: schema inicial versionado
- `docker-compose.yml`: ambiente local isolado
- `.env.example`: configuracao minima sem segredos rastreados

### Subir localmente

1. `cp .env.example .env`
2. `npm install`
3. `npm run dev`

Ou com Docker:

1. `docker compose up web`

## 1. Problema

A usuária produz comida de boa qualidade, mas possui poucos recursos, material fotográfico limitado e não domina ferramentas de design. As peças atuais são feitas manualmente, variam bastante em composição e exigem trabalho repetido para mudanças pequenas como preço, data ou promoção.

O sistema deve transformar esse processo em uma operação simples: informar **o que vender, quando, por quanto e com qual foto**; o restante deve ser assistido pela plataforma.

A aplicação não é um Canva genérico e não deve se tornar um editor gráfico complexo. Seu propósito é produzir divulgação de comida rapidamente a partir de estruturas reutilizáveis.

## 2. Usuária e experiência pretendida

A experiência principal acontece no telefone. Toda funcionalidade essencial deve ser desenhada primeiro para aproximadamente 390 px e permanecer utilizável a partir de 360 px.

A interface deve esconder conceitos técnicos como render, revision, template ou provider. A usuária deve enxergar ações do domínio, por exemplo:

- Criar cardápio de hoje;
- Criar promoção/campanha;
- Repetir uma propaganda anterior;
- Ver o que está ativo hoje;
- Trocar a aparência da propaganda;
- Alterar preço;
- Baixar ou compartilhar.

Desktop e mobile são manifestações responsivas do **mesmo produto e do mesmo design system**, não aplicações visualmente independentes.

## 3. Identidade e referências visuais

A identidade do produto é própria e ligada ao contexto da Merlin Marmitas.

ZeeCard e WA-Keeper foram citados apenas como **referências conceituais de interface**: limpeza, cards, espaçamento, hierarquia, legibilidade e sensação de aplicativo mobile. Eles não são dependências e não fazem parte deste projeto.

A interface operacional e as propagandas possuem papéis visuais diferentes:

- `app-ui`: neutra, clara, consistente e orientada à operação;
- `creative`: expressiva, orientada à comida, à marca e à campanha.

Temas publicitários podem variar sem alterar a identidade da aplicação.

## 4. Isolamento obrigatório

Este projeto é **totalmente independente de ZeeCred, YouBR, ZeeCard e demais sistemas relacionados a esses ambientes**.

É proibido depender de:

- código ou packages privados desses projetos;
- APIs ou serviços internos;
- autenticação/SSO/JWT compartilhado;
- bancos de dados;
- buckets/storage;
- secrets;
- pipelines;
- infraestrutura;
- domínios ou endpoints operacionais;
- configuração copiada que crie acoplamento operacional.

Referência visual não autoriza reutilização técnica. Qualquer dependência futura entre esses ambientes deve ser tratada como violação arquitetural salvo decisão explícita posterior registrada no próprio repositório.

## 5. Princípio arquitetural central

Uma propaganda **não é uma imagem achatada como fonte de verdade**.

O domínio separa quatro níveis:

### 5.1 Content

Dados comerciais/editoriais independentes da apresentação:

- prato;
- ingredientes/acompanhamentos;
- preço;
- título;
- texto promocional;
- desconto;
- cupom;
- CTA/WhatsApp;
- validade;
- duração;
- recorrência e condições.

### 5.2 Template / Layout

Define geometria e regras de composição:

- slots;
- zonas seguras;
- hierarquia;
- alinhamentos;
- posição da fotografia;
- posição e limites dos textos;
- comportamento por proporção/formato.

Não contém dados comerciais específicos.

### 5.3 Theme / Skin

É a vestimenta visual aplicada ao layout:

- identidade padrão;
- Dia das Mães;
- Dia dos Pais;
- Natal;
- Páscoa;
- Festa Junina;
- identidade específica de campanha;
- outras variações futuras.

O tema pode definir paleta, fundo, ornamentos e estilos, mas não muda preço, prato ou regras comerciais.

### 5.4 Render

É o artefato final derivado de conteúdo + template + tema + assets para um formato específico.

Render é reproduzível e descartável quando puder ser reconstruído. Nunca é a fonte de verdade do conteúdo.

Essa separação é uma **invariante arquitetural**.

## 6. Camadas e reutilização

Elementos que mudam com frequência devem permanecer independentes sempre que tecnicamente razoável:

- fundo;
- fotografia da comida;
- título;
- prato;
- ingredientes/acompanhamentos;
- preço;
- promoção;
- cupom;
- CTA;
- validade;
- tema;
- template.

Alterar `R$ 20,00` para `R$ 23,00` não pode exigir nova geração de imagem por IA.

Trocar tema Natal por identidade padrão não deve exigir nova geração generativa quando os assets do tema já existem.

Trocar 4:5 por 9:16 deve ser responsabilidade do sistema de composição/renderização, não de uma nova geração integral da arte.

## 7. Estratégia de custo e IA

O projeto é destinado inicialmente a uma operação de poucos recursos. Portanto, minimizar chamadas de IA — especialmente geração de imagem — é requisito funcional e arquitetural.

Ordem preferencial para resolver uma operação:

1. reutilizar documento ou asset existente;
2. editar uma camada localmente;
3. re-renderizar deterministicamente;
4. aplicar transformação não generativa, como crop, resize ou compressão;
5. usar LLM textual quando necessário;
6. usar IA generativa de imagem somente quando houver necessidade real de criar ou tratar um asset.

Chamadas devem ser idempotentes quando aplicável e resultados reutilizáveis devem ser persistidos/cacheados.

Operações com IA devem permitir rastrear provider/modelo, duração, sucesso/falha e consumo/custo quando esses dados estiverem disponíveis.

## 8. Biblioteca de pratos

Pratos devem ser cadastráveis e reutilizáveis.

Cada prato pode possuir:

- nome canônico em PT-BR;
- nome original;
- descrição;
- ingredientes/acompanhamentos usuais;
- preço padrão;
- várias fotografias;
- fotografia preferida;
- observações internas;
- estado ativo/inativo.

Uma peça pode sobrescrever preço ou ingredientes para aquela ocorrência sem alterar automaticamente o padrão do prato.

## 9. Fotografias e fidelidade

Fotos originais devem ser preservadas.

O sistema pode oferecer tratamento explícito para melhorar iluminação, enquadramento, crop e apresentação, inclusive com IA quando necessário.

A melhoria não pode transformar o produto real em outro produto. Não deve inventar ingredientes, aumentar porções, adicionar acompanhamentos inexistentes ou criar uma representação substancialmente enganosa da comida vendida.

Versões derivadas devem manter vínculo com o original.

## 10. Assistência de idioma e texto

A usuária pode escrever em espanhol ou português.

O sistema deve conseguir:

- detectar o idioma;
- traduzir ES -> PT-BR;
- corrigir ortografia e concordância;
- normalizar nomes;
- produzir texto curto adequado à peça;
- sugerir legenda para compartilhamento quando solicitado.

A assistência nunca pode inventar fatos comerciais: ingredientes, preço, gramatura, disponibilidade, desconto, prazo, método de preparo ou certificações.

Não chamar LLM a cada tecla. Correção/tradução deve acontecer em pontos controlados e seus resultados devem ser reutilizados.

## 11. Cardápio do dia

Fluxo esperado:

1. escolher data;
2. escolher prato existente ou cadastrar um novo;
3. confirmar acompanhamentos;
4. confirmar/alterar preço;
5. escolher foto;
6. escolher aparência/tema;
7. revisar texto;
8. visualizar preview;
9. exportar/compartilhar.

Dados conhecidos devem vir pré-preenchidos. O objetivo é que um prato recorrente possa ser divulgado novamente em poucos toques.

## 12. Campanhas e promoções

O sistema deve suportar, no mínimo:

- campanha entre datas;
- campanha válida em determinados dias da semana;
- próximas N ocorrências de um dia, como cinco quartas-feiras;
- campanhas de quarta a domingo;
- datas comemorativas;
- desconto percentual;
- preço promocional;
- código/cupom;
- condição por horário, como desconto para pedidos antes de 10:30;
- condições e validade em texto.

Separar conceitualmente campanha, oferta, agenda/recorrência e peça visual. Uma campanha pode ter várias peças sem duplicar suas regras comerciais.

## 13. Histórico semanal

Deve existir uma visão de domingo a sábado.

Para cada dia da semana, mostrar as **últimas cinco peças** associadas àquele dia. No mobile isso pode ser uma lista/card horizontal em vez de tabela HTML larga.

Ao tocar no dia, mostrar todo o histórico daquele dia, começando pela ocorrência mais recente.

Ao tocar numa peça, permitir visualizá-la, editá-la conforme as regras de versionamento ou usar **Repetir com mudanças**.

Uma alteração numa propaganda histórica já finalizada/publicada não deve destruir a versão histórica.

## 14. Versionamento

Peças finalizadas devem ser preservadas por revisão.

`Repetir com mudanças` cria uma derivação/revisão nova, mantendo a origem rastreável.

Templates e temas também precisam de versionamento suficiente para que uma peça histórica continue reproduzível mesmo depois de evoluções do design.

Render deve apontar para uma revisão concreta da peça.

## 15. Agenda

Além do histórico por dia da semana, a aplicação deve permitir identificar:

- o que vale hoje;
- próximos sete dias;
- campanhas ativas;
- campanhas futuras;
- campanhas encerradas.

Recorrências devem ser compreensíveis em linguagem humana. Cancelar uma ocorrência não deve necessariamente cancelar toda a campanha.

## 16. Editor

O editor deve ser orientado a propriedades da peça, não a desenho livre.

Deve permitir editar, no mínimo:

- preço;
- título;
- prato;
- ingredientes;
- promoção;
- cupom;
- validade;
- CTA;
- foto;
- template quando disponível;
- tema.

Alterações baratas devem atualizar preview sem IA generativa. A interface deve deixar claro quando uma ação cara de IA está sendo solicitada.

## 17. Autosave e rascunhos

Uso mobile implica interrupções frequentes. A aplicação deve suportar:

- autosave;
- rascunhos;
- recuperação após fechamento/refresh;
- estado offline explícito;
- persistência local temporária quando necessário;
- sincronização posterior;
- proteção contra conflito de versões;
- descarte explícito.

Autosave nunca deve disparar geração por IA.

## 18. Renderer e formatos

O renderer combina dados e assets existentes deterministicamente.

Formatos mínimos:

- Story / 9:16;
- feed Instagram / 4:5;
- quadrado / 1:1;
- imagem adequada para WhatsApp.

Preview e export final devem preservar a mesma composição.

Renders podem ser cacheados por hash da composição. Mudança de uma camada invalida o necessário, não toda a cadeia generativa.

## 19. Validação visual

Antes da exportação, validar automaticamente problemas como:

- overflow;
- texto fora da área segura;
- preço cortado/ilegível;
- contraste inadequado em elementos críticos;
- imagem cobrindo texto obrigatório;
- elemento fora do canvas;
- fonte abaixo de limite legível;
- conteúdo obrigatório ausente.

Validação de composição deve ser determinística e não depender de IA generativa.

## 20. Download e compartilhamento

O MVP não publica automaticamente em redes sociais.

Deve permitir:

- download;
- compartilhamento via Web Share API quando disponível;
- fallback adequado em desktop/navegadores sem share nativo;
- seleção de formato.

A publicação final em Instagram, WhatsApp ou outro canal continua sob controle da usuária.

## 21. PWA

A aplicação deve ser uma PWA instalável e mobile first, usando a mesma base web do desktop.

Requisitos incluem manifest, ícones próprios, interação por toque, inputs adequados ao teclado móvel, upload de câmera/galeria quando suportado e comunicação explícita de perda de conexão.

Nenhuma funcionalidade essencial pode depender de hover ou de largura desktop.

## 22. Autenticação e dados do negócio

O acesso é privado e deve usar autenticação própria deste projeto.

Perfil do negócio deve concentrar informações reutilizáveis como nome, logotipo, WhatsApp e preferências.

O MVP começa com Merlin Marmitas, mas a modelagem não deve impedir evolução futura. Isso não significa implementar multi-tenancy sofisticado agora.

## 23. Privacidade

Coletar somente dados necessários.

Fotos e textos só devem ser enviados a providers externos quando necessários para a operação explicitamente solicitada.

Uploads remotos devem ser privados por padrão. Secrets e credenciais não entram em logs.

Deve existir procedimento administrativo para remoção/exportação dos dados e política documentada para retenção em backups.

## 24. Storage, retenção e backup

Classificação básica:

- originais da usuária: preservar;
- assets tratados e referenciados: preservar;
- renders históricos necessários: preservar conforme política;
- thumbnails/previews/cache: regeneráveis;
- uploads órfãos: elegíveis para limpeza após janela segura.

Jobs de limpeza devem ser idempotentes e nunca remover assets referenciados.

Banco e storage devem possuir estratégia própria de backup e restauração.

## 25. Qualidade e testes

Fluxos críticos devem possuir testes E2E em CI, priorizando viewport mobile.

Caminhos críticos incluem:

- login -> cardápio -> preview -> render -> share/download;
- alteração somente de preço sem geração de imagem;
- campanha recorrente;
- histórico -> repetir -> trocar tema -> exportar;
- recuperação de rascunho;
- perda e retorno de conexão;
- espanhol -> PT-BR;
- mudança de formato sem IA;
- bloqueio de composição inválida;
- reutilização de fotografia.

## 26. Observabilidade mínima

O sistema deve produzir diagnóstico suficiente para investigar falhas sem registrar conteúdo sensível desnecessário.

Em especial, operações de IA e processamento assíncrono devem ser rastreáveis e idempotentes.

Não criar plataforma de observabilidade complexa antes de haver necessidade real.

## 27. Escopo do MVP

O MVP inclui:

- design system responsivo;
- autenticação e onboarding;
- PWA;
- biblioteca de pratos/fotos;
- cardápio diário;
- campanhas e recorrência;
- histórico semanal;
- agenda;
- temas sazonais;
- templates reutilizáveis;
- editor por camadas/propriedades;
- assistência ES/PT-BR;
- tratamento controlado de fotos;
- renderer multiformato;
- validação visual;
- autosave/versionamento;
- download/share;
- cache/controle de custo;
- backup/privacidade;
- testes E2E.

## 28. Fora do MVP

Não implementar antes de evidência concreta de necessidade:

- CRM;
- gestão de pedidos;
- estoque/ERP;
- publicação automática em redes sociais;
- analytics avançado;
- editor gráfico genérico;
- multi-tenant sofisticado;
- integrações com ZeeCred/YouBR/ZeeCard;
- funcionalidades adicionadas apenas porque seriam tecnicamente interessantes.

## 29. Ordem de implementação

A referência executável é a issue **#27**.

Resumo:

### Fase 0 — Fundação
#16 -> #17 -> #15 -> #26

### Fase 1 — Design e motor visual
#2 -> #3 -> #4 -> #12 -> #23

### Fase 2 — Dados reutilizáveis
#11 -> #5 -> #10 -> #24

### Fase 3 — Fluxos principais
#13 -> #21 -> #6 -> #18 -> #19 -> #9

### Fase 4 — Campanhas e histórico
#7 -> #20 -> #8

### Fase 5 — Entrega
#14 -> #22 -> #25

Dependências reais prevalecem sobre paralelismo artificial.

## 30. Definition of Done do MVP

O MVP somente pode ser considerado concluído quando:

- não possui dependência operacional de ZeeCred/YouBR/ZeeCard;
- funciona em mobile desde 360 px e em desktop;
- permite criar cardápio reutilizando prato e foto;
- aceita ES/PT e permite revisar PT-BR;
- cria campanhas com datas, recorrência, desconto/cupom e horário;
- consulta histórico domingo–sábado;
- repete peça histórica sem destruir a anterior;
- troca preço/texto/foto/template/tema sem regeneração integral quando assets existentes bastam;
- aplica tema sazonal;
- recupera rascunhos;
- preserva revisões finalizadas;
- gera 9:16, 4:5, 1:1 e formato para WhatsApp;
- bloqueia exportações visualmente inválidas;
- permite download/share;
- operações generativas são rastreáveis e idempotentes;
- backup, retenção e privacidade estão definidos;
- testes E2E críticos passam em CI.

## 31. Regras para Governance Kit e agentes

Ao analisar ou modificar este projeto, agentes devem tratar as seguintes regras como invariantes:

1. **Isolamento total** de ZeeCred/YouBR/ZeeCard.
2. **Mobile first** não é melhoria posterior; é requisito de arquitetura e UX.
3. `content`, `template/layout`, `theme/skin` e `render` são conceitos distintos.
4. Render final não é fonte de verdade.
5. Dados comerciais não devem ser queimados permanentemente em assets quando puderem permanecer como camada estruturada.
6. Mudanças simples não justificam IA generativa.
7. Reutilização e determinismo têm precedência sobre geração.
8. Histórico finalizado não pode ser sobrescrito silenciosamente.
9. IA textual não pode inventar fatos comerciais.
10. IA de imagem não pode produzir representação enganosa da comida.
11. Funcionalidade essencial deve funcionar no celular.
12. Não ampliar escopo do MVP sem problema concreto e decisão registrada.
13. Nova dependência deve justificar custo, manutenção, segurança e necessidade.
14. Jobs externos/IA devem ser idempotentes quando houver risco de retry.
15. Assets originais não devem ser destruídos por processamento derivado.
16. Privacidade e custo são requisitos de produto, não tarefas pós-release.
17. Uma issue só está pronta quando seus critérios de aceite são verificáveis.
18. O Definition of Done da #27 é o portão do MVP.

### Ao detectar deriva

Governance deve sinalizar mudanças que:

- aproximem o produto de um editor gráfico genérico;
- introduzam dependências de projetos proibidos;
- façam mobile virar adaptação secundária;
- misturem conteúdo com tema/layout de forma irreversível;
- introduzam geração de IA para operações determinísticas;
- destruam reprodutibilidade histórica;
- adicionem escopo pós-MVP ao caminho crítico;
- criem custo recorrente evitável;
- façam o produto exigir conhecimento de design da usuária.

## 32. Fonte de verdade

Há três níveis de referência:

1. **README.md** — propósito, fronteiras, invariantes e visão consolidada do produto.
2. **Issue #27** — ordem de implementação, dependências e Definition of Done.
3. **Issues funcionais #2–#26** — especificação e critérios de aceite das unidades de trabalho.

Se houver contradição relevante entre esses níveis, não escolher silenciosamente uma interpretação: registrar a divergência e corrigir a documentação antes de construir comportamento incompatível.

---

O objetivo final é simples: **permitir que uma pessoa sem formação em design produza divulgação atraente da comida que realmente vende, pelo celular, em poucos passos e com o menor custo recorrente possível.**
