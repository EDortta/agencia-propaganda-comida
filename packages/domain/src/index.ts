export type EntityId = string;

export type CreativeStatus = "draft" | "ready" | "published" | "archived";
export type ThemeStatus = "draft" | "ready" | "archived";
export type CampaignStatus = "draft" | "scheduled" | "active" | "ended";
export type AssetStatus = "active" | "archived";
export type RenderStatus = "pending" | "ready" | "failed";

export interface Dish {
  id: EntityId;
  canonicalName: string;
  sourceName?: string;
  description?: string;
  defaultPriceCents?: number;
  defaultCurrency: "BRL";
  status: "active" | "inactive";
}

export interface Theme {
  id: EntityId;
  slug: string;
  displayName: string;
  status: ThemeStatus;
}

export interface Campaign {
  id: EntityId;
  title: string;
  startAt?: string;
  endAt?: string;
  recurrenceRule?: string;
  couponCode?: string;
  status: CampaignStatus;
}

export interface Creative {
  id: EntityId;
  dishId?: EntityId;
  campaignId?: EntityId;
  themeId?: EntityId;
  templateKey: string;
  status: CreativeStatus;
}

export interface Asset {
  id: EntityId;
  dishId?: EntityId;
  storageKey: string;
  originalFilename: string;
  mimeType: string;
  width?: number;
  height?: number;
  checksum: string;
  status: AssetStatus;
}

export interface RenderJob {
  id: EntityId;
  creativeId: EntityId;
  formatKey: "instagram-story" | "instagram-post" | "whatsapp-status" | "whatsapp-square";
  width: number;
  height: number;
  storageKey: string;
  status: RenderStatus;
}

// ---------------------------------------------------------------------------
// AI cost / cache / idempotency policy (issue #15)
//
// Pure, provider-agnostic decision surface for "when must the system pay for
// a generative AI call, and when can the request be satisfied for free by
// reusing, editing a structured layer, deterministically re-rendering, or
// applying a non-generative transform instead".
//
// This module performs no I/O: no HTTP calls, no database access, no
// concrete AI provider SDK, no cache backend. Those concerns belong to
// apps/web. Everything here is a pure function or a plain type contract, so
// "changing price costs zero generative calls" etc. is mechanically true of
// the types themselves, not merely documented.
// ---------------------------------------------------------------------------

/**
 * Preferred-order tiers for satisfying a creative-editing operation, from
 * cheapest to most expensive. Mirrors the strategy order in
 * docs/software-overview.md ("AI cost principle") and issue #15
 * ("Estratégia"):
 *   1. reuse-existing            - reuse an existing structured creative/asset/theme/template or cached render
 *   2. edit-layer                - edit a structured content layer locally (no pixels touched)
 *   3. deterministic-render      - re-render the known composition deterministically
 *   4. non-generative-transform  - crop / resize / compress without any model call
 *   5. text-ai                   - use a textual model (correction / translation) when needed
 *   6. image-ai                  - use image AI only when an asset genuinely needs generation/enhancement
 */
export type AiCostTier =
  | "reuse-existing"
  | "edit-layer"
  | "deterministic-render"
  | "non-generative-transform"
  | "text-ai"
  | "image-ai";

/** Ordered list of tiers, cheapest (index 0) to most expensive (last). */
export const AI_COST_TIER_ORDER: readonly AiCostTier[] = [
  "reuse-existing",
  "edit-layer",
  "deterministic-render",
  "non-generative-transform",
  "text-ai",
  "image-ai",
];

/**
 * The catalogue of change/operation kinds the editor can request against a
 * creative. Deliberately domain-level and provider-agnostic — this is the
 * vocabulary the decision function classifies, not an AI provider's API.
 */
export type CreativeOperationType =
  | "reuse-creative"
  | "reuse-asset"
  | "recreate-cached-render"
  | "change-price"
  | "change-date"
  | "change-coupon"
  | "change-validity"
  | "change-title"
  | "edit-ingredients"
  | "change-theme-existing"
  | "change-template-existing"
  | "crop-resize-compress"
  | "export-new-format"
  | "correct-text"
  | "translate-text"
  | "generate-image"
  | "enhance-image";

/** Which AI modality (if any) a given tier calls out to. */
export type AiModality = "text" | "image";

const OPERATION_TIER: Readonly<Record<CreativeOperationType, AiCostTier>> = {
  "reuse-creative": "reuse-existing",
  "reuse-asset": "reuse-existing",
  "recreate-cached-render": "reuse-existing",
  "change-theme-existing": "reuse-existing",
  "change-template-existing": "reuse-existing",
  "change-price": "edit-layer",
  "change-date": "edit-layer",
  "change-coupon": "edit-layer",
  "change-validity": "edit-layer",
  "change-title": "edit-layer",
  "edit-ingredients": "edit-layer",
  "export-new-format": "deterministic-render",
  "crop-resize-compress": "non-generative-transform",
  "correct-text": "text-ai",
  "translate-text": "text-ai",
  "generate-image": "image-ai",
  "enhance-image": "image-ai",
};

const TIER_MODALITY: Partial<Record<AiCostTier, AiModality>> = {
  "text-ai": "text",
  "image-ai": "image",
};

const RATIONALE: Readonly<Record<AiCostTier, string>> = {
  "reuse-existing":
    "An existing structured creative, asset, theme, template or cached render already satisfies the request; nothing needs to be produced.",
  "edit-layer":
    "The change is confined to a structured content layer (price, date, coupon, validity, title, ingredients) and does not touch pixels.",
  "deterministic-render":
    "The composition (content + template + theme + assets) is already known; the renderer can reproduce the output deterministically.",
  "non-generative-transform":
    "A mechanical transform (crop, resize, compression) is sufficient; no model call is involved.",
  "text-ai":
    "A textual model is used for language assistance (correction/translation); no image is generated.",
  "image-ai":
    "An image asset genuinely needs to be created or generatively enhanced; this is the only tier that spends image-generation budget.",
};

export interface AiCostDecision {
  operation: CreativeOperationType;
  tier: AiCostTier;
  /** True when the tier makes any call to a generative model (text or image). */
  requiresGenerativeAi: boolean;
  /** True only for the single tier that spends image-generation budget. */
  requiresImageGeneration: boolean;
  modality?: AiModality;
  rationale: string;
}

/**
 * Pure decision function: given the kind of change requested, resolve which
 * tier of the preferred order applies and whether it requires a generative
 * AI call.
 *
 * Mechanically guarantees the issue #15 acceptance criteria: changing
 * price, switching to an existing theme, exporting a new format and
 * recreating a cached render all resolve to tiers with
 * `requiresGenerativeAi === false` — by construction of `OPERATION_TIER`,
 * not by convention.
 */
export function decideAiCostTier(operation: CreativeOperationType): AiCostDecision {
  const tier = OPERATION_TIER[operation];
  const modality = TIER_MODALITY[tier];
  return {
    operation,
    tier,
    requiresGenerativeAi: modality !== undefined,
    requiresImageGeneration: tier === "image-ai",
    modality,
    rationale: RATIONALE[tier],
  };
}

// ---------------------------------------------------------------------------
// Vendor-neutral AI provider reference and operation log
// (docs/limits.md #11 "Provider independence", #12 "Cost visibility";
// issue #15 "Observabilidade mínima")
// ---------------------------------------------------------------------------

/**
 * A vendor-neutral reference to whichever AI provider/model served a call.
 * `provider` and `model` are opaque strings on purpose: the domain layer
 * must never encode a specific vendor SDK, capability or field shape here.
 * Concrete provider adapters live in apps/web and map onto this shape.
 */
export interface AiProviderRef {
  provider: string;
  model: string;
}

export type AiOperationOutcome = "success" | "failure";

/**
 * A single observability record for one operation, generative or not.
 * Deliberately excludes prompt/response content and any other potentially
 * sensitive payload — only the metadata needed to diagnose cost, latency
 * and success is retained ("Não registrar conteúdo sensível
 * desnecessariamente").
 */
export interface AiOperationLogEntry {
  id: EntityId;
  operation: CreativeOperationType;
  tier: AiCostTier;
  aiProvider?: AiProviderRef;
  modality?: AiModality;
  inputTokens?: number;
  outputTokens?: number;
  estimatedCostCents?: number;
  durationMs: number;
  outcome: AiOperationOutcome;
  failureReason?: string;
  resultAssetId?: EntityId;
  resultCreativeId?: EntityId;
  idempotencyKey: string;
  createdAt: string;
}

// ---------------------------------------------------------------------------
// Idempotency-key contract
// (docs/limits.md #12 "Retries of completed idempotent operations must not
// cause duplicate paid generation"; issue #15 "Retry idempotente não
// duplica geração já concluída")
// ---------------------------------------------------------------------------

export type IdempotencyStatus = "pending" | "completed" | "failed";

/**
 * The durable record an idempotency store keeps per key. Persistence is an
 * apps/web concern; this is only the contract shape the domain relies on.
 */
export interface IdempotencyRecord {
  key: string;
  operation: CreativeOperationType;
  status: IdempotencyStatus;
  resultAssetId?: EntityId;
  resultCreativeId?: EntityId;
  createdAt: string;
  completedAt?: string;
}

export type IdempotencyResolution =
  | { kind: "new"; key: string }
  | { kind: "duplicate-in-progress"; key: string }
  | {
      kind: "duplicate-completed";
      key: string;
      resultAssetId?: EntityId;
      resultCreativeId?: EntityId;
    };

/**
 * Pure decision function for a retried request: given the (possibly absent)
 * existing record for an idempotency key, decide whether this is a brand
 * new operation, a duplicate of one still running, or a duplicate of one
 * already completed — in which case the caller must reuse the recorded
 * result rather than issuing a new generative call. A record left over
 * from a failed attempt does not block a fresh retry.
 */
export function resolveIdempotency(
  key: string,
  existing: IdempotencyRecord | undefined,
): IdempotencyResolution {
  if (!existing || existing.status === "failed") {
    return { kind: "new", key };
  }
  if (existing.status === "pending") {
    return { kind: "duplicate-in-progress", key };
  }
  return {
    kind: "duplicate-completed",
    key,
    resultAssetId: existing.resultAssetId,
    resultCreativeId: existing.resultCreativeId,
  };
}

// ---------------------------------------------------------------------------
// Cache key contracts (issue #15 "Cache")
// ---------------------------------------------------------------------------

/** Identifies a cached final render by the hash of the composition that produced it. */
export interface RenderCacheKey {
  compositionHash: string;
  formatKey: RenderJob["formatKey"];
}

/** Identifies a cached derived asset (crop/resize/compress/etc.) by its source and transform. */
export interface DerivedAssetCacheKey {
  sourceAssetId: EntityId;
  transformHash: string;
}
