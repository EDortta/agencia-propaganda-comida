import { z } from "zod";

const envSchema = z.object({
  APP_ENV: z.enum(["development", "test", "production"]).default("development"),
  DATABASE_URL: z.string().min(1).default("file:./data/app.db"),
  ASSET_ROOT: z.string().min(1).default("./storage/assets"),
  RENDER_ROOT: z.string().min(1).default("./storage/renders"),
  PRIVATE_IMAGE_BASE_URL: z.string().min(1).default("/api/assets"),
  AI_PROVIDER: z.string().min(1).default("disabled"),
});

const rawConfig = envSchema.parse({
  APP_ENV: process.env.APP_ENV,
  DATABASE_URL: process.env.DATABASE_URL,
  ASSET_ROOT: process.env.ASSET_ROOT,
  RENDER_ROOT: process.env.RENDER_ROOT,
  PRIVATE_IMAGE_BASE_URL: process.env.PRIVATE_IMAGE_BASE_URL,
  AI_PROVIDER: process.env.AI_PROVIDER,
});

export const appConfig = {
  appEnv: rawConfig.APP_ENV,
  databaseUrl: rawConfig.DATABASE_URL,
  assetRoot: rawConfig.ASSET_ROOT,
  renderRoot: rawConfig.RENDER_ROOT,
  privateImageBaseUrl: rawConfig.PRIVATE_IMAGE_BASE_URL,
  aiProvider: rawConfig.AI_PROVIDER,
};
