import type { MetadataRoute } from "next";

export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "Codex — Stories, Novels & Literary Community",
    short_name: "Codex",
    description:
      "Read and write stories, novels, interactive branching fiction, and audio stories in 60 languages.",
    start_url: "/",
    display: "standalone",
    background_color: "#F2F2EE",
    theme_color: "#FF4F17",
    orientation: "portrait-primary",
    categories: ["books", "entertainment", "social"],
    icons: [
      {
        src: "/icon-192.png",
        sizes: "192x192",
        type: "image/png",
        purpose: "any",
      },
      {
        src: "/icon-512.png",
        sizes: "512x512",
        type: "image/png",
        purpose: "maskable",
      },
      {
        src: "/apple-touch-icon.png",
        sizes: "180x180",
        type: "image/png",
      },
    ],
    shortcuts: [
      {
        name: "Explore Stories",
        short_name: "Explore",
        url: "/explore",
      },
      {
        name: "Discussions",
        short_name: "Discussions",
        url: "/discussions",
      },
      {
        name: "Write a Story",
        short_name: "Studio",
        url: "/studio",
      },
    ],
    related_applications: [
      {
        platform: "play",
        url: "https://play.google.com/store/apps/details?id=com.codex.story.official",
        id: "com.codex.story.official",
      },
    ],
  };
}
