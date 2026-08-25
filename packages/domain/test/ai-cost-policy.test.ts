import { test } from "node:test";
import assert from "node:assert/strict";

import {
  AI_COST_TIER_ORDER,
  decideAiCostTier,
  resolveIdempotency,
  type CreativeOperationType,
  type IdempotencyRecord,
} from "../src/index.ts";

test("changing price costs zero generative calls", () => {
  const decision = decideAiCostTier("change-price");
  assert.equal(decision.requiresGenerativeAi, false);
  assert.equal(decision.requiresImageGeneration, false);
});

test("switching to an existing theme costs zero generative calls", () => {
  const decision = decideAiCostTier("change-theme-existing");
  assert.equal(decision.requiresGenerativeAi, false);
  assert.equal(decision.requiresImageGeneration, false);
  assert.equal(decision.tier, "reuse-existing");
});

test("exporting a new format costs zero generative calls", () => {
  const decision = decideAiCostTier("export-new-format");
  assert.equal(decision.requiresGenerativeAi, false);
  assert.equal(decision.requiresImageGeneration, false);
});

test("recreating a cached render costs zero generative calls", () => {
  const decision = decideAiCostTier("recreate-cached-render");
  assert.equal(decision.requiresGenerativeAi, false);
  assert.equal(decision.tier, "reuse-existing");
});

test("generating an image requires generative AI and the image-ai tier", () => {
  const decision = decideAiCostTier("generate-image");
  assert.equal(decision.requiresGenerativeAi, true);
  assert.equal(decision.requiresImageGeneration, true);
  assert.equal(decision.tier, "image-ai");
  assert.equal(decision.modality, "image");
});

test("text correction uses the text-ai tier, never image generation", () => {
  const decision = decideAiCostTier("correct-text");
  assert.equal(decision.requiresGenerativeAi, true);
  assert.equal(decision.requiresImageGeneration, false);
  assert.equal(decision.tier, "text-ai");
  assert.equal(decision.modality, "text");
});

test("every operation type resolves to a tier within the preferred order", () => {
  const operations: CreativeOperationType[] = [
    "reuse-creative",
    "reuse-asset",
    "recreate-cached-render",
    "change-price",
    "change-date",
    "change-coupon",
    "change-validity",
    "change-title",
    "edit-ingredients",
    "change-theme-existing",
    "change-template-existing",
    "crop-resize-compress",
    "export-new-format",
    "correct-text",
    "translate-text",
    "generate-image",
    "enhance-image",
  ];

  for (const operation of operations) {
    const decision = decideAiCostTier(operation);
    assert.ok(
      AI_COST_TIER_ORDER.includes(decision.tier),
      `${operation} resolved to an unknown tier: ${decision.tier}`,
    );
  }
});

test("only the image-ai tier requires image generation", () => {
  const nonImageOperations: CreativeOperationType[] = [
    "reuse-creative",
    "reuse-asset",
    "recreate-cached-render",
    "change-price",
    "change-date",
    "change-coupon",
    "change-validity",
    "change-title",
    "edit-ingredients",
    "change-theme-existing",
    "change-template-existing",
    "crop-resize-compress",
    "export-new-format",
    "correct-text",
    "translate-text",
  ];

  for (const operation of nonImageOperations) {
    assert.equal(
      decideAiCostTier(operation).requiresImageGeneration,
      false,
      `${operation} should not require image generation`,
    );
  }

  assert.equal(decideAiCostTier("generate-image").requiresImageGeneration, true);
  assert.equal(decideAiCostTier("enhance-image").requiresImageGeneration, true);
});

test("a retried request with no prior record is treated as new", () => {
  const resolution = resolveIdempotency("key-1", undefined);
  assert.deepEqual(resolution, { kind: "new", key: "key-1" });
});

test("a retry against a completed generation is recognized as a duplicate and reuses the result instead of regenerating", () => {
  const existing: IdempotencyRecord = {
    key: "key-2",
    operation: "generate-image",
    status: "completed",
    resultAssetId: "asset-123",
    createdAt: "2026-08-25T00:00:00.000Z",
    completedAt: "2026-08-25T00:00:05.000Z",
  };

  const resolution = resolveIdempotency("key-2", existing);
  assert.equal(resolution.kind, "duplicate-completed");
  if (resolution.kind === "duplicate-completed") {
    assert.equal(resolution.resultAssetId, "asset-123");
  }
});

test("a retry while a generation is still in progress is a duplicate-in-progress, not a new call", () => {
  const existing: IdempotencyRecord = {
    key: "key-3",
    operation: "generate-image",
    status: "pending",
    createdAt: "2026-08-25T00:00:00.000Z",
  };

  const resolution = resolveIdempotency("key-3", existing);
  assert.equal(resolution.kind, "duplicate-in-progress");
});

test("a retry after a failed attempt is allowed to start a new generation", () => {
  const existing: IdempotencyRecord = {
    key: "key-4",
    operation: "generate-image",
    status: "failed",
    createdAt: "2026-08-25T00:00:00.000Z",
  };

  const resolution = resolveIdempotency("key-4", existing);
  assert.equal(resolution.kind, "new");
});
