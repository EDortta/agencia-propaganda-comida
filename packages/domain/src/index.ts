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
