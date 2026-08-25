import { existsSync } from "node:fs";

const required = [
  "apps/web/package.json",
  "apps/web/src/lib/db/schema.ts",
  "apps/web/src/lib/render/svg-renderer.ts",
  "apps/web/src/lib/storage/asset-storage.ts",
  "drizzle/0000_foundation.sql",
  "docker-compose.yml",
];

const missing = required.filter((file) => !existsSync(file));

if (missing.length > 0) {
  console.error("Missing foundation files:");
  for (const file of missing) {
    console.error(`- ${file}`);
  }
  process.exit(1);
}

console.log("Foundation files present.");
