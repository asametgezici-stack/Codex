export async function GET() {
  const aasa = {
    applinks: {
      apps: [],
      details: [
        {
          appIDs: ["T7484L9YLH.com.codex.story.official"],
          components: [
            { "/": "/story/*", comment: "Open story detail in Codex iOS app" },
            { "/": "/read/*", comment: "Open chapter reader in Codex iOS app" },
            { "/": "/listen/*", comment: "Open audio story chapter in Codex iOS app" },
            { "/": "/user/*", comment: "Open author profile in Codex iOS app" },
            { "/": "/discussion/*", comment: "Open discussion detail in Codex iOS app" },
            { "/": "/discussions", comment: "Open discussions in Codex iOS app" },
            { "/": "/explore", comment: "Open explore in Codex iOS app" },
            { "/": "/quote-studio", comment: "Open Quote Studio in Codex iOS app" },
            { "/": "/clubs/*", comment: "Open book club in Codex iOS app" },
            { "/": "/codys", comment: "Open Cody's feed in Codex iOS app" },
            { "/": "/playlist/*", comment: "Open curated playlist in Codex iOS app" },
            { "/": "/privacy", comment: "Open privacy policy" },
            { "/": "/terms", comment: "Open terms of service" },
            { "/": "/rules", comment: "Open community guidelines" },
            { "/": "/help", comment: "Open help center" },
            { "/": "/about", comment: "Open about page" },
          ],
        },
      ],
    },
    webcredentials: {
      apps: ["T7484L9YLH.com.codex.story.official"],
    },
  };

  return new Response(JSON.stringify(aasa, null, 2), {
    headers: {
      "Content-Type": "application/json; charset=utf-8",
      "Cache-Control": "public, max-age=3600",
    },
  });
}
