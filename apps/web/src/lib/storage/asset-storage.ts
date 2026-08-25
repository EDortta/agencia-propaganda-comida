import path from "node:path";
import { mkdir, writeFile } from "node:fs/promises";
import { appConfig } from "@/server/config";

export interface AssetStoragePort {
  resolveAbsolutePath(storageKey: string): string;
  store(storageKey: string, content: Buffer): Promise<string>;
}

export class LocalAssetStorage implements AssetStoragePort {
  constructor(private readonly root = appConfig.assetRoot) {}

  resolveAbsolutePath(storageKey: string) {
    return path.join(this.root, storageKey);
  }

  async store(storageKey: string, content: Buffer) {
    const absolutePath = this.resolveAbsolutePath(storageKey);
    await mkdir(path.dirname(absolutePath), { recursive: true });
    await writeFile(absolutePath, content);
    return absolutePath;
  }
}
