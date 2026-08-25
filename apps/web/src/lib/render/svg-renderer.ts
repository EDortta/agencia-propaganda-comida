export interface RenderFormatPreset {
  key: "instagram-story" | "instagram-post" | "whatsapp-status" | "whatsapp-square";
  label: string;
  width: number;
  height: number;
}

const PRESETS: RenderFormatPreset[] = [
  { key: "instagram-story", label: "Instagram Story", width: 1080, height: 1920 },
  { key: "instagram-post", label: "Instagram 4:5", width: 1080, height: 1350 },
  { key: "whatsapp-status", label: "WhatsApp Status", width: 1080, height: 1920 },
  { key: "whatsapp-square", label: "WhatsApp Square", width: 1080, height: 1080 },
];

export function renderFormatPresets() {
  return PRESETS;
}

export function renderPlaceholderSvg(title: string, priceLabel: string, preset: RenderFormatPreset) {
  return `
    <svg xmlns="http://www.w3.org/2000/svg" width="${preset.width}" height="${preset.height}" viewBox="0 0 ${preset.width} ${preset.height}">
      <defs>
        <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0%" stop-color="#FFF5E4" />
          <stop offset="100%" stop-color="#F6C89F" />
        </linearGradient>
      </defs>
      <rect width="${preset.width}" height="${preset.height}" rx="48" fill="url(#bg)" />
      <rect x="72" y="72" width="${preset.width - 144}" height="${preset.height - 144}" rx="40" fill="#FFFDF8" />
      <text x="120" y="220" font-size="72" font-family="Arial, sans-serif" fill="#6F2E18">${title}</text>
      <text x="120" y="340" font-size="56" font-family="Arial, sans-serif" fill="#20251E">${priceLabel}</text>
    </svg>
  `.trim();
}
