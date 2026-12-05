"use client";

import { getDownloadURL, getStorage, ref, uploadBytes } from "firebase/storage";
import { firebaseApp } from "./firebase-client";

export type WebImagePreset = "avatar" | "cover" | "banner" | "post";

const PRESET_CONFIG: Record<
  WebImagePreset,
  { maxDim: number; maxBytes: number }
> = {
  avatar: { maxDim: 512, maxBytes: 110 * 1024 },
  cover: { maxDim: 1080, maxBytes: 185 * 1024 },
  banner: { maxDim: 1280, maxBytes: 220 * 1024 },
  post: { maxDim: 1200, maxBytes: 220 * 1024 },
};

async function canvasToBlob(
  canvas: HTMLCanvasElement,
  type: string,
  quality: number
): Promise<Blob> {
  return new Promise((resolve, reject) => {
    canvas.toBlob(
      (blob) => {
        if (blob) resolve(blob);
        else reject(new Error("Canvas compression failed"));
      },
      type,
      quality
    );
  });
}

export async function compressImageFile(
  file: File,
  preset: WebImagePreset = "cover"
): Promise<{ blob: Blob; contentType: string }> {
  const cfg = PRESET_CONFIG[preset];

  if (file.type === "image/gif" && file.size <= cfg.maxBytes * 2) {
    return { blob: file, contentType: "image/gif" };
  }

  const imgUrl = URL.createObjectURL(file);
  try {
    const img = await new Promise<HTMLImageElement>((resolve, reject) => {
      const el = new Image();
      el.onload = () => resolve(el);
      el.onerror = reject;
      el.src = imgUrl;
    });

    const scale = Math.min(
      1,
      cfg.maxDim / Math.max(img.naturalWidth || 1, img.naturalHeight || 1)
    );
    let width = Math.max(1, Math.round(img.naturalWidth * scale));
    let height = Math.max(1, Math.round(img.naturalHeight * scale));

    const canvas = document.createElement("canvas");
    canvas.width = width;
    canvas.height = height;
    const ctx = canvas.getContext("2d");
    if (!ctx) throw new Error("2D context unavailable");
    ctx.drawImage(img, 0, 0, width, height);

    const qualities = [0.84, 0.72, 0.6, 0.48];
    let bestBlob = await canvasToBlob(canvas, "image/jpeg", 0.84);
    for (const q of qualities) {
      bestBlob = await canvasToBlob(canvas, "image/jpeg", q);
      if (bestBlob.size <= cfg.maxBytes) break;
    }

    if (bestBlob.size > cfg.maxBytes && Math.max(width, height) > 720) {
      const shrink = 0.72;
      width = Math.max(1, Math.round(width * shrink));
      height = Math.max(1, Math.round(height * shrink));
      canvas.width = width;
      canvas.height = height;
      ctx.drawImage(img, 0, 0, width, height);
      bestBlob = await canvasToBlob(canvas, "image/jpeg", 0.68);
    }

    return { blob: bestBlob, contentType: "image/jpeg" };
  } finally {
    URL.revokeObjectURL(imgUrl);
  }
}

export async function uploadCompressedWebImage(options: {
  file: File;
  storagePath: string;
  preset?: WebImagePreset;
}): Promise<string> {
  const { file, storagePath, preset = "cover" } = options;
  const { blob, contentType } = await compressImageFile(file, preset);
  const storage = getStorage(firebaseApp);
  const storageRef = ref(storage, storagePath);
  await uploadBytes(storageRef, blob, {
    contentType,
    cacheControl: "public, max-age=31536000",
  });
  return getDownloadURL(storageRef);
}
