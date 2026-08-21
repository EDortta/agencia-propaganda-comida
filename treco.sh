#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="/home/esteban/Sync/Projects/InovacaoSistemas/agencia-propaganda-comida"
GK=(governancekit --root "$ROOT")

OPERATOR_NAME="Esteban"
HOST_ID="devel3"
INSTANCE_PATH="$ROOT"

cd "$ROOT"

echo "==> Agência Propaganda Comida — GovernanceKit bootstrap"
echo "    root: $ROOT"
echo

# -------------------------------------------------------------------
# 0. Sanity checks
# -------------------------------------------------------------------

if [[ ! -d "$ROOT/.git" ]]; then
    echo "ERRO: $ROOT não é um repositório Git."
    exit 1
fi

if ! command -v governancekit >/dev/null 2>&1; then
    echo "ERRO: governancekit não encontrado no PATH."
    exit 1
fi

mkdir -p docs docs/issues

BACKUP_DIR="/tmp/agencia-propaganda-comida-governance-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

for file in \
    docs/software-overview.md \
    docs/limits.md \
    docs/required-reading.md \
    RESUME.md
do
    if [[ -f "$file" ]]; then
        mkdir -p "$BACKUP_DIR/$(dirname "$file")"
        cp -a "$file" "$BACKUP_DIR/$file"
    fi
done

echo "==> Backup dos documentos anteriores: $BACKUP_DIR"

# -------------------------------------------------------------------
# 1. Software overview
# -------------------------------------------------------------------

cat > docs/software-overview.md <<'EOF'
# Software Overview

project_context_ready: yes

## Project

**Name:** agencia-propaganda-comida

The project is an independent web application for creating attractive food
advertising material for Merlin Marmitas.

Its primary user is a small food business operator with limited technical and
design experience. The application must therefore optimize for simplicity,
reuse, low operating cost and safe defaults rather than exposing professional
design-tool complexity.

The application is being created as an independent project and is not a module,
service, derivative or extension of ZeeCred, YouBR, ZeeCard or any other
external product.

## Product goal

Allow the operator to create and reuse advertising pieces for:

- daily menus;
- individual dishes;
- temporary promotions;
- discount campaigns;
- coupon campaigns;
- recurring campaigns;
- campaigns restricted by date, weekday or time;
- seasonal campaigns;
- Instagram;
- WhatsApp;
- other image-based sharing channels.

The normal workflow must be practical from a phone.

## Primary UX principle

The product is **mobile first**.

A user must be able to perform the complete primary workflow from a phone
without horizontal scrolling, desktop-only interactions or knowledge of
graphic-design terminology.

The same design system must be used across mobile, tablet and desktop.

There must not be one visual product for desktop and another for mobile.

## Interface references

Two existing applications were mentioned during product definition only as
visual/conceptual references:

- ZeeCard: reference for clean surfaces, cards, spacing and visual hierarchy;
- WA-Keeper: reference for compact mobile usability and readable typography.

These references do NOT authorize source-code reuse, infrastructure reuse,
package reuse, API reuse, credential reuse or dependency on those projects.

The actual visual identity belongs to this project and to Merlin Marmitas.

## Core architectural principle

An advertisement is NOT primarily a flattened image.

The source of truth is a structured composition.

The model must distinguish at least four independent concepts:

### 1. Content

Commercial/editorial facts, for example:

- dish;
- title;
- ingredients;
- side dishes;
- price;
- promotional price;
- discount;
- coupon;
- CTA;
- validity;
- campaign conditions.

Content must not depend on graphical coordinates.

### 2. Template / layout

Structural composition rules, for example:

- slots;
- regions;
- hierarchy;
- alignment;
- safe areas;
- text bounds;
- image regions;
- behavior by output aspect ratio.

A template must not contain business-specific prices or dishes.

### 3. Theme / skin

Visual dressing, for example:

- standard Merlin Marmitas identity;
- Mother's Day;
- Father's Day;
- Christmas season;
- Easter;
- Festa Junina;
- campaign-specific visual identities.

Changing a theme must not alter the commercial content.

### 4. Render

A final derived image.

Renders are disposable/reproducible artifacts. They are not the source of
truth.

The intended pipeline is:

    content
       +
    template/layout
       +
    theme/skin
       +
    reusable assets
       ↓
    deterministic renderer
       ↓
    output image

## Layered editing

Elements that are expected to change frequently must remain independently
editable whenever technically reasonable.

Examples include:

- background;
- food photo;
- title;
- ingredients;
- side dishes;
- price;
- promotional text;
- coupon;
- validity;
- CTA.

Changing only a price must not require a new generative-image request.

Changing from the standard visual identity to a Christmas skin must not require
regeneration of the underlying food photograph or commercial data.

## AI cost principle

Generative AI is a tool of last resort for operations that genuinely require
generation.

Preferred order:

1. reuse an existing structured creative;
2. reuse an existing asset;
3. edit a structured layer;
4. re-render deterministically;
5. crop, resize or compress without generative AI;
6. use text AI when textual correction/translation is required;
7. use image AI only when an image asset genuinely needs generation or
   controlled enhancement.

Changing price, date, coupon, title, output format or an existing theme must not
consume image-generation tokens.

## Language assistance

The primary output language is Brazilian Portuguese.

The operator may provide content in Spanish or Portuguese.

The system may:

- detect Spanish;
- translate ES -> PT-BR;
- correct spelling;
- correct grammar;
- normalize wording;
- propose concise advertising copy.

It must never silently invent business facts.

In particular, AI must not invent:

- ingredients;
- portion sizes;
- preparation methods;
- prices;
- discounts;
- availability;
- delivery conditions;
- certifications;
- product qualities not supplied by the operator.

## Food images

Uploaded originals must be preserved.

Derived versions may improve:

- crop;
- framing;
- exposure;
- presentation;
- distracting backgrounds.

Enhancement must not turn the photograph into a materially different product.

The final advertising image must remain a credible representation of the food
actually sold.

## Dish library

The system must support reusable dishes containing, at minimum:

- canonical PT-BR name;
- optional original name;
- description;
- common ingredients/side dishes;
- default price;
- one or more photos;
- preferred photo;
- active/inactive state.

A piece may override the default price or ingredients without necessarily
changing the master dish.

## Daily advertising

The user must be able to create a daily advertisement from existing data with
few interactions:

1. choose date;
2. choose dish;
3. confirm ingredients/side dishes;
4. confirm price;
5. choose photo;
6. choose theme;
7. review text;
8. preview;
9. export/share.

## Campaigns

Campaigns and individual visual pieces are separate concepts.

The system must support at least:

- date ranges;
- selected weekdays;
- N future occurrences of a weekday;
- fixed promotional price;
- percentage discount;
- coupon code;
- time-based conditions;
- recurring promotions;
- seasonal campaigns.

Examples:

- Wednesday through Sunday;
- the next five Wednesdays;
- 5% discount for orders before 10:30;
- use code MERLIN10;
- Father's Day campaign;
- Christmas-month visual identity.

## Weekly history

There must be a fast reuse-oriented history organized from Sunday through
Saturday.

For each weekday, the summary shows up to the last five relevant pieces.

Tapping a weekday opens the complete history for that weekday, newest first.

Tapping a piece opens it for inspection/reuse/editing.

The primary historical action is conceptually:

    Repeat with changes

Historical published/finalized revisions must not be silently mutated.

## Versioning

The application must preserve enough revision information to reconstruct
historical pieces.

A finalized/published revision must remain historically stable.

Reusing an old advertisement should create a new revision or derived creative
rather than rewriting the historical artifact.

Templates and themes must also be versionable so historical renders remain
reproducible.

## Renderer

The renderer should combine structured content and existing assets without
generative AI.

Required initial output targets:

- 9:16;
- 4:5;
- 1:1;
- WhatsApp-friendly image.

The renderer must respect template safe areas and validate composition before
export.

## Composition validation

Before export, detect at least:

- text overflow;
- content outside canvas;
- clipped price;
- unreadable critical text;
- insufficient text region;
- image covering required text;
- required content missing;
- unsafe font shrinking;
- clipped CTA/phone when present.

Deterministic layout problems must not be delegated to generative AI.

## Drafts and interruption safety

Phone usage is interruption-prone.

The application must support:

- autosave;
- drafts;
- recovery after refresh/close;
- temporary offline persistence;
- synchronization after reconnection;
- conflict detection;
- explicit save state.

Autosave must never trigger image generation.

## PWA

The planned delivery is a mobile-first Progressive Web App unless a later
documented architectural decision changes this.

It should be installable where supported and behave appropriately as a
touch-first application.

No native Android application is required for the MVP.

## Sharing

The application must support:

- downloading generated output;
- Web Share API where available;
- clear fallback where native sharing is unavailable.

Direct automatic publishing to Instagram or WhatsApp is outside the MVP.

## Privacy

The system may hold:

- account information;
- business contact information;
- uploaded photos;
- advertising text;
- campaigns;
- AI-operation metadata.

Collect only what is required.

Private assets must not become publicly enumerable by default.

Credentials and secrets must never be persisted in frontend source or logs.

## Current project state

The repository is in planning/foundation stage.

The architectural and functional backlog has been defined in GitHub issues.

Issue #27 is the execution-plan reference and defines implementation phases,
dependencies and the MVP Definition of Done.

Technology choices that have not yet been explicitly adopted in repository
architecture decisions are intentionally not asserted here.

## Governance invariant

When implementation, an issue and this project context disagree materially,
do not silently choose one.

Stop the conflicting change, identify the discrepancy and update the canonical
project documentation/decision before introducing architectural drift.
EOF

# -------------------------------------------------------------------
# 2. Limits
# -------------------------------------------------------------------

cat > docs/limits.md <<'EOF'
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
EOF

# -------------------------------------------------------------------
# 3. Required local reading
# -------------------------------------------------------------------

cat > docs/required-reading.md <<'EOF'
# Required Reading

The following local operator contract is required because `AGENTS.md`
references it:

- `~/.config/USER.md` — operator-level instructions and preferences.

Agents must load it when the execution environment provides that file.

If it is unavailable, they must not fabricate its contents. They should
continue only when the applicable governance contract permits operation
without it.
EOF

# -------------------------------------------------------------------
# 4. docs/issues must be tracked by Git
# -------------------------------------------------------------------

cat > docs/issues/README.md <<'EOF'
# Issue Working Documents

This directory exists for issue-specific analysis, implementation notes,
decisions, handoffs and other GovernanceKit working artifacts when required.

GitHub issues remain the canonical backlog.

Planning issue #27 defines the current MVP execution order and Definition of
Done.

Do not duplicate the complete GitHub backlog here unless a governance workflow
explicitly requires a local issue document.
EOF

# -------------------------------------------------------------------
# 5. RESUME.md
# -------------------------------------------------------------------

cat > RESUME.md <<'EOF'
# Project Resume

## Current state

Project planning and governance bootstrap are being completed before structural
implementation.

The GitHub backlog contains the MVP architecture, functional work,
dependencies and Definition of Done.

Planning issue #27 is the execution-order reference.

## Current architectural direction

The central model is:

    content
      + template/layout
      + theme/skin
      + reusable assets
      -> deterministic render

Generative AI is used only when generation or controlled enhancement is
actually required.

The project is absolutely isolated from ZeeCred, YouBR and ZeeCard.

## Next step

Next step: execute issue #16, "Bootstrap técnico, persistência e infraestrutura
isolada do projeto", then issue #17 before implementing higher-level product
flows.

Before structural implementation, `governancekit doctor` must pass or all
remaining failures must be explicitly understood and accepted.
EOF

# -------------------------------------------------------------------
# 6. Project configuration
# -------------------------------------------------------------------

echo
echo "==> Configurando projeto"

# GovernanceKit 0.3.x normally exposes plan/apply semantics.
# Detect rather than blindly assuming the exact CLI surface.
if "${GK[@]}" configure-project --help 2>&1 | grep -Eq '(^|[[:space:]])apply([[:space:]]|$)'; then
    "${GK[@]}" configure-project apply
else
    echo "    'configure-project apply' não apareceu no help."
    echo "    Tentando configuração interativa/non-plan..."
    if ! "${GK[@]}" configure-project; then
        echo
        echo "ATENÇÃO: a configuração automática do projeto não foi aplicada."
        echo "O plano conhecido é:"
        "${GK[@]}" configure-project plan || true
    fi
fi

# -------------------------------------------------------------------
# 7. Host identity
# -------------------------------------------------------------------

echo
echo "==> Configurando identidade do host"

"${GK[@]}" configure \
    --operator-name "$OPERATOR_NAME" \
    --host-id "$HOST_ID" \
    --instance-path "$INSTANCE_PATH"

# -------------------------------------------------------------------
# 8. Codemap
# -------------------------------------------------------------------

echo
echo "==> Gerando codemap"
"${GK[@]}" map

# -------------------------------------------------------------------
# 9. Final checks
# -------------------------------------------------------------------

echo
echo "==> Git status"
git status --short

echo
echo "==> GovernanceKit doctor"
set +e
"${GK[@]}" doctor
DOCTOR_RC=$?
set -e

echo
if [[ $DOCTOR_RC -eq 0 ]]; then
    echo "GovernanceKit doctor: PASS"
else
    echo "GovernanceKit doctor ainda reportou pendências."
    echo "Não foi feito commit automático."
    echo "Revise a saída acima antes de continuar."
fi

echo
echo "Backup: $BACKUP_DIR"
exit "$DOCTOR_RC"
