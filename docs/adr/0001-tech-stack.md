# ADR 0001: Stack da fundacao tecnica

- Status: aceito para a issue #16
- Data: 2026-08-24

## Decisao

Adotar uma aplicacao TypeScript com Next.js, persistencia SQLite acessada por
Drizzle, armazenamento local privado atras de uma abstracao de storage e
renderizacao deterministica em SVG/Sharp. O ambiente local e de homologacao
sera orquestrado por Docker Compose.

## Motivo

Essa composicao atende ao MVP mobile-first com baixo custo operacional, mantem
content, template, theme e render estruturados e permite trocar o backend de
storage sem acoplar o dominio a um fornecedor. Nenhum provider de IA e
requisito da fundacao; integracoes futuras devem permanecer atras de uma
abstracao.

## Limites

Banco, storage, autenticacao, secrets, dominios e infraestrutura sao proprios
deste projeto. Esta ADR nao autoriza deploy, abertura de DNS, configuracao de
nginx ou uso de infraestrutura compartilhada.

