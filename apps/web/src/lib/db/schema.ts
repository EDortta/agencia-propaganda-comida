import { relations, sql } from "drizzle-orm";
import { integer, sqliteTable, text } from "drizzle-orm/sqlite-core";

const timestamps = {
  createdAt: text("created_at").notNull().default(sql`CURRENT_TIMESTAMP`),
  updatedAt: text("updated_at").notNull().default(sql`CURRENT_TIMESTAMP`),
};

export const dishes = sqliteTable("dishes", {
  id: text("id").primaryKey(),
  canonicalName: text("canonical_name").notNull(),
  sourceName: text("source_name"),
  description: text("description"),
  defaultPriceCents: integer("default_price_cents"),
  defaultCurrency: text("default_currency").notNull().default("BRL"),
  status: text("status").notNull().default("active"),
  ...timestamps,
});

export const themes = sqliteTable("themes", {
  id: text("id").primaryKey(),
  slug: text("slug").notNull().unique(),
  displayName: text("display_name").notNull(),
  status: text("status").notNull().default("draft"),
  ...timestamps,
});

export const campaigns = sqliteTable("campaigns", {
  id: text("id").primaryKey(),
  title: text("title").notNull(),
  startAt: text("start_at"),
  endAt: text("end_at"),
  recurrenceRule: text("recurrence_rule"),
  couponCode: text("coupon_code"),
  status: text("status").notNull().default("draft"),
  ...timestamps,
});

export const creatives = sqliteTable("creatives", {
  id: text("id").primaryKey(),
  dishId: text("dish_id").references(() => dishes.id),
  campaignId: text("campaign_id").references(() => campaigns.id),
  themeId: text("theme_id").references(() => themes.id),
  templateKey: text("template_key").notNull(),
  status: text("status").notNull().default("draft"),
  ...timestamps,
});

export const assets = sqliteTable("assets", {
  id: text("id").primaryKey(),
  dishId: text("dish_id").references(() => dishes.id),
  storageKey: text("storage_key").notNull().unique(),
  originalFilename: text("original_filename").notNull(),
  mimeType: text("mime_type").notNull(),
  width: integer("width"),
  height: integer("height"),
  checksum: text("checksum").notNull(),
  status: text("status").notNull().default("active"),
  createdAt: text("created_at").notNull().default(sql`CURRENT_TIMESTAMP`),
});

export const renders = sqliteTable("renders", {
  id: text("id").primaryKey(),
  creativeId: text("creative_id")
    .notNull()
    .references(() => creatives.id),
  formatKey: text("format_key").notNull(),
  width: integer("width").notNull(),
  height: integer("height").notNull(),
  storageKey: text("storage_key").notNull().unique(),
  status: text("status").notNull().default("pending"),
  createdAt: text("created_at").notNull().default(sql`CURRENT_TIMESTAMP`),
});

export const creativeRelations = relations(creatives, ({ one, many }) => ({
  dish: one(dishes, {
    fields: [creatives.dishId],
    references: [dishes.id],
  }),
  campaign: one(campaigns, {
    fields: [creatives.campaignId],
    references: [campaigns.id],
  }),
  theme: one(themes, {
    fields: [creatives.themeId],
    references: [themes.id],
  }),
  renders: many(renders),
}));
