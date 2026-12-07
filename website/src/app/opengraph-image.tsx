import { ImageResponse } from "next/og";

export const runtime = "nodejs";
export const size = { width: 1200, height: 630 };
export const contentType = "image/png";
export const alt = "Codex — Stories, Novels & Literary Community";

export default function OpenGraphImage() {
  return new ImageResponse(
    (
      <div
        style={{
          width: "100%",
          height: "100%",
          display: "flex",
          flexDirection: "column",
          justifyContent: "space-between",
          padding: "64px 72px",
          background:
            "radial-gradient(circle at 85% 15%, rgba(255,79,23,0.34), transparent 45%), radial-gradient(circle at 12% 90%, rgba(15,118,110,0.32), transparent 45%), #121110",
          color: "#FBF9F5",
          fontFamily: "sans-serif",
        }}
      >
        <div
          style={{
            display: "flex",
            alignItems: "center",
            justifyContent: "space-between",
          }}
        >
          <div style={{ display: "flex", alignItems: "center", gap: "18px" }}>
            <div
              style={{
                width: "64px",
                height: "64px",
                borderRadius: "18px",
                background: "#FF4F17",
                display: "flex",
                alignItems: "center",
                justifyContent: "center",
                fontSize: "36px",
                fontWeight: 900,
                color: "#FFFFFF",
              }}
            >
              C
            </div>
            <div style={{ display: "flex", flexDirection: "column" }}>
              <span
                style={{
                  fontSize: "34px",
                  fontWeight: 900,
                  letterSpacing: "4px",
                }}
              >
                CODEX
              </span>
              <span
                style={{
                  fontSize: "14px",
                  letterSpacing: "3px",
                  color: "#FF8C66",
                  fontWeight: 700,
                }}
              >
                LITERARY STUDIO
              </span>
            </div>
          </div>

          <div
            style={{
              padding: "10px 22px",
              borderRadius: "999px",
              border: "1px solid rgba(255,255,255,0.2)",
              background: "rgba(255,255,255,0.06)",
              fontSize: "16px",
              color: "rgba(255,255,255,0.85)",
              fontWeight: 600,
            }}
          >
            codexstories.com
          </div>
        </div>

        <div style={{ display: "flex", flexDirection: "column", gap: "18px" }}>
          <div
            style={{
              fontSize: "60px",
              fontWeight: 800,
              lineHeight: 1.08,
              maxWidth: "940px",
              letterSpacing: "-1.5px",
            }}
          >
            Where Every Story Comes Alive.
          </div>
          <div
            style={{
              fontSize: "24px",
              color: "rgba(251,249,245,0.72)",
              maxWidth: "860px",
              lineHeight: 1.4,
            }}
          >
            Read and write novels, interactive branching fiction, and audio
            stories across 60 languages.
          </div>
        </div>

        <div
          style={{
            display: "flex",
            gap: "14px",
            alignItems: "center",
            borderTop: "1px solid rgba(255,255,255,0.14)",
            paddingTop: "24px",
          }}
        >
          {["Written Stories", "Interactive Fiction", "Audio Stories", "60 Languages"].map(
            (pill) => (
              <div
                key={pill}
                style={{
                  padding: "8px 18px",
                  borderRadius: "999px",
                  background: "rgba(255,255,255,0.08)",
                  border: "1px solid rgba(255,255,255,0.14)",
                  fontSize: "16px",
                  fontWeight: 600,
                  color: "#FBF9F5",
                }}
              >
                {pill}
              </div>
            )
          )}
        </div>
      </div>
    ),
    { ...size }
  );
}
