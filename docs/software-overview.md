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
