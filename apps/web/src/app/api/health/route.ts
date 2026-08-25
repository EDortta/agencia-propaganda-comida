import { NextResponse } from "next/server";
import { appConfig } from "@/server/config";

export function GET() {
  return NextResponse.json({
    status: "ok",
    environment: appConfig.appEnv,
    storageRoot: appConfig.assetRoot,
    renderRoot: appConfig.renderRoot,
    aiProvider: appConfig.aiProvider,
  });
}
