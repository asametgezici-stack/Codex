"use client";

import React, { useState } from "react";
import { sanitizeCoverUrl } from "@/lib/content-parser";

interface SafeImgProps {
  src?: string | null;
  alt: string;
  className?: string;
  loading?: "lazy" | "eager";
  fallback?: React.ReactNode;
}

export function SafeImg({
  src,
  alt,
  className = "",
  loading = "lazy",
  fallback = null,
}: SafeImgProps) {
  const [failedSrc, setFailedSrc] = useState<string | null>(null);

  const raw = typeof src === "string" ? src.trim() : "";
  const resolved =
    raw.startsWith("data:") || raw.startsWith("blob:")
      ? raw
      : sanitizeCoverUrl(raw);

  if (!resolved || failedSrc === resolved) {
    return <>{fallback}</>;
  }

  return (
    // eslint-disable-next-line @next/next/no-img-element
    <img
      src={resolved}
      alt={alt}
      loading={loading}
      referrerPolicy="no-referrer"
      onError={() => setFailedSrc(resolved)}
      className={className}
    />
  );
}
