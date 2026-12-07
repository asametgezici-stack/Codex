const DEFAULT_ANDROID_SHA256_FINGERPRINTS = [
  "F9:05:30:3F:3C:D8:E1:FE:12:82:F4:F2:8E:35:41:A3:6A:B9:64:76:12:AE:33:D6:18:80:08:67:55:58:05:D7",
  "60:98:62:6D:B4:37:D2:91:E4:05:43:1E:0B:3A:E1:7F:EA:71:B0:81:2A:84:F2:E1:98:FD:95:BB:19:6A:0E:24",
  "38:99:0D:30:0C:0F:2B:F4:1A:CC:A7:56:AF:97:D2:67:8A:1A:55:5B:DF:3E:10:69:14:13:E7:E5:03:7A:0E:5C",
];

export async function GET() {
  const envPrints = (process.env.NEXT_PUBLIC_ANDROID_SHA256_FINGERPRINTS || "")
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
  const rawPrints = envPrints.length > 0 ? envPrints : DEFAULT_ANDROID_SHA256_FINGERPRINTS;

  const assetLinks =
    rawPrints.length > 0
      ? [
          {
            relation: ["delegate_permission/common.handle_all_urls"],
            target: {
              namespace: "android_app",
              package_name: "com.codex.story.official",
              sha256_cert_fingerprints: rawPrints,
            },
          },
        ]
      : [];

  return new Response(JSON.stringify(assetLinks, null, 2), {
    headers: {
      "Content-Type": "application/json; charset=utf-8",
      "Cache-Control": "public, max-age=3600",
    },
  });
}
