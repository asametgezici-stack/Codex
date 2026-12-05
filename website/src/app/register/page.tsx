"use client";

import React, { Suspense } from "react";
import { AuthPortalClient } from "@/components/AuthPortalClient";

export default function RegisterPage() {
  return (
    <Suspense
      fallback={
        <div className="mx-auto max-w-[480px] px-4 py-14 text-center text-sm text-ink-muted">
          Yükleniyor...
        </div>
      }
    >
      <AuthPortalClient initialMode="register" />
    </Suspense>
  );
}
