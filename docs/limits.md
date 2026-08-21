# Project Limits

limits_ready: yes

These limits are architectural/product boundaries for
`agencia-propaganda-comida`.

They apply to humans, agents, automation and generated code.

## 1. Absolute project isolation

This project is independent from:

- ZeeCred;
- YouBR;
- ZeeCard;
- their services;
- their infrastructure;
- their credentials;
- their private code.

Forbidden:

- importing private packages from those projects;
- copying private source code from them;
- consuming their internal APIs;
- sharing their databases;
- sharing buckets/storage;
- sharing authentication infrastructure;
- sharing JWT issuers;
- sharing secrets;
- sharing environment files;
- depending on their CI/CD pipelines;
- depending on their production domains;
- treating them as upstream runtime services.

Visual/conceptual inspiration does not create a technical dependency.

WA-Keeper is likewise only a UX/visual reference unless a future documented
decision explicitly says otherwise.

## 2. No flattened-image architecture as source of truth

A final PNG/JPEG must not become the canonical representation of a creative.

Canonical state must remain structured enough to edit commercial and visual
layers independently.

In particular, price must remain independently editable.

## 3. AI generation is not the default renderer

Do not call image generation to perform deterministic layout work.

These actions should normally require zero generative-image calls:

- changing price;
- changing date;
- changing coupon;
- changing validity;
- changing title;
- editing ingredients;
- changing an existing theme;
- changing an existing template;
- exporting another aspect ratio;
- recreating a cached render.

## 4. Never invent product facts

Text correction and translation may improve language.

They may not fabricate:

- ingredients;
- side dishes;
- weight;
- quantity;
- prices;
- discounts;
- coupons;
- delivery promises;
- availability;
- preparation method;
- certifications;
- nutritional claims.

Ambiguous commercial facts require confirmation.

## 5. Food-image fidelity

Image enhancement may improve presentation but must not materially falsify the
food sold.

Do not add nonexistent ingredients or transform portions/products into
substantially different food.

Original uploads must be retained according to the storage/retention policy.

## 6. Mobile first is mandatory

Primary workflows must function on small touch screens.

Baseline acceptance begins at 360 px width.

Do not introduce essential functionality that:

- depends on hover;
- requires a mouse;
- requires horizontal page scrolling;
- only exists in desktop navigation;
- requires knowledge of design software.

Desktop is an expansion of the same product, not a separate product.

## 7. User simplicity over editor sophistication

The intended operator is not a graphic designer.

Avoid exposing low-level concepts when the system can safely infer them.

Internal concepts such as:

- render;
- template version;
- creative revision;
- asset hash;

should not be required user vocabulary.

## 8. Historical integrity

Do not silently mutate finalized historical advertising.

Reuse must preserve provenance.

A historical occurrence must continue to correspond to the revision that was
valid for that occurrence.

## 9. No automatic social publishing in MVP

MVP output stops at download/share.

Do not add integrations that automatically publish to Instagram, WhatsApp or
other social networks unless the project scope is explicitly changed.

## 10. No ERP/CRM/order-management expansion in MVP

The initial product is an advertising assistant.

Out of MVP scope:

- CRM;
- stock control;
- ERP;
- order processing;
- payment processing;
- delivery logistics;
- advanced analytics;
- sophisticated multi-tenancy.

Do not expand into these areas simply because they are adjacent to food sales.

## 11. Provider independence

Business rules must not be tightly coupled to one AI provider.

Provider-specific integrations should sit behind explicit boundaries.

A provider change must not require redesigning the commercial domain.

## 12. Cost visibility

Generative operations must be traceable enough to diagnose unexpected cost.

Retries of completed idempotent operations must not cause duplicate paid
generation.

## 13. Asset lifecycle

Do not delete referenced originals or reusable assets during cleanup.

Derived previews and caches may be disposable if reconstructable.

Storage lifecycle must distinguish canonical assets from cache.

## 14. Security and privacy

Forbidden:

- secrets in source control;
- secrets in browser bundles;
- private images exposed through predictable public URLs;
- credentials in logs;
- unrestricted upload endpoints;
- trusting client-side authorization as the only enforcement layer.

Persist only data needed for product operation.

## 15. Offline behavior

Offline capability may preserve editing continuity.

It must not create silent data loss or silently overwrite a newer server
revision.

## 16. Governance precedence

The project-level architectural context is defined primarily by:

1. repository governance contracts;
2. `docs/software-overview.md`;
3. `docs/limits.md`;
4. planning issue #27;
5. individual implementation issues.

When two authoritative sources materially conflict, stop and resolve the
conflict rather than implementing whichever interpretation is convenient.

## 17. Definition of MVP boundary

The MVP is not complete merely because an image can be generated.

Completion requires the end-to-end operational workflow defined by issue #27,
including structured reuse, editing, rendering, campaign history, mobile use,
export/sharing, interruption recovery and critical-path tests.
