"use client";

import React, { Suspense } from "react";
import { AuthPortalClient } from "@/components/AuthPortalClient";
import { useI18n } from "@/components/LocaleProvider";

function AuthLoadingFallback() {
  const { t } = useI18n();
  return (
    <div className="mx-auto max-w-[480px] px-4 py-14 text-center text-sm text-ink-muted">
      {t("loading", "Loading...")}
    </div>
  );
}

export default function RegisterPage() {
  return (
    <Suspense fallback={<AuthLoadingFallback />}>
      <AuthPortalClient initialMode="register" />
    </Suspense>
  );
}
