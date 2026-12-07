"use client";

import React, { useEffect, useState } from "react";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDocs,
  serverTimestamp,
  updateDoc,
} from "firebase/firestore";
import { httpsCallable } from "firebase/functions";
import { Coins, Plus, RefreshCw, Sparkles, Trash2 } from "lucide-react";
import { db, functions } from "@/lib/firebase-client";
import { useI18n } from "./LocaleProvider";

interface AdminCoinPackage {
  id: string;
  coins: number;
  bonusCoins: number;
  priceTL: number;
  priceUSD: number;
  isPopular: boolean;
  isActive: boolean;
}

export function AdminStoreTab({
  onStatus,
}: {
  onStatus: (msg: string) => void;
}) {
  const { t } = useI18n();
  const [packages, setPackages] = useState<AdminCoinPackage[]>([]);
  const [busy, setBusy] = useState(false);

  const [coins, setCoins] = useState("100");
  const [bonus, setBonus] = useState("0");
  const [priceTL, setPriceTL] = useState("189.99");
  const [priceUSD, setPriceUSD] = useState("4.79");
  const [popular, setPopular] = useState(false);

  const fetchPackages = async (): Promise<AdminCoinPackage[]> => {
    const snap = await getDocs(collection(db, "coin_packages"));
    return snap.docs
      .map((d) => {
        const data = d.data() as Record<string, unknown>;
        return {
          id: d.id,
          coins: Number(data.coins || data.amount || 0),
          bonusCoins: Number(data.bonusCoins || data.bonus || 0),
          priceTL: Number(data.priceTL || data.price || 0),
          priceUSD: Number(data.priceUSD || 0),
          isPopular: data.isPopular === true || data.popular === true,
          isActive: data.isActive !== false,
        };
      })
      .sort((a, b) => a.coins - b.coins);
  };

  const load = async () => {
    const rows = await fetchPackages();
    setPackages(rows);
  };

  useEffect(() => {
    let active = true;
    fetchPackages()
      .then((rows) => {
        if (active) setPackages(rows);
      })
      .catch(() => {});
    return () => {
      active = false;
    };
  }, []);

  const handleAddPackage = async (e: React.FormEvent) => {
    e.preventDefault();
    const coinVal = Math.max(10, Number(coins) || 100);
    setBusy(true);
    try {
      await addDoc(collection(db, "coin_packages"), {
        coins: coinVal,
        amount: coinVal,
        bonusCoins: Math.max(0, Number(bonus) || 0),
        priceTL: Math.max(1, Number(priceTL) || 49),
        price: Math.max(1, Number(priceTL) || 49),
        priceUSD: Math.max(0.5, Number(priceUSD) || 0.99),
        isPopular: popular,
        isActive: true,
        createdAt: serverTimestamp(),
      });
      await load();
      onStatus(t("webAdminPackageSaved", "Coin package added."));
    } finally {
      setBusy(false);
    }
  };

  const handleSeedDefaults = async () => {
    setBusy(true);
    try {
      const fn = httpsCallable(functions, "setupCoinPackages");
      await fn({});
      await load();
      onStatus(t("webAdminPackagesSeeded", "Default store packages synchronized."));
    } catch {
      onStatus(t("webOperationErrorRetry", "Could not run setupCoinPackages."));
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="space-y-6">
      <div className="folio-bento p-6 space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2">
            <Coins className="h-5 w-5 text-coral" />
            <h2 className="folio-display text-xl font-bold">
              {t("coinStore", "Coin Store Packages")} ({packages.length})
            </h2>
          </div>
          <div className="flex gap-2">
            <button
              type="button"
              disabled={busy}
              onClick={handleSeedDefaults}
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
            >
              <Sparkles className="h-3.5 w-3.5 text-coral" />
              <span>{t("webAdminSyncDefaultPackages", "Setup Default Packages")}</span>
            </button>
            <button
              type="button"
              onClick={load}
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
            >
              <RefreshCw className="h-3.5 w-3.5" />
            </button>
          </div>
        </div>

        <form onSubmit={handleAddPackage} className="grid grid-cols-2 sm:grid-cols-6 gap-2.5 items-end">
          <div>
            <label className="block folio-mono text-[10px] text-ink-muted mb-1">
              {t("coin", "Coins")}
            </label>
            <input
              type="number"
              value={coins}
              onChange={(e) => setCoins(e.target.value)}
              className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
            />
          </div>
          <div>
            <label className="block folio-mono text-[10px] text-ink-muted mb-1">
              {t("bonus", "Bonus")}
            </label>
            <input
              type="number"
              value={bonus}
              onChange={(e) => setBonus(e.target.value)}
              className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
            />
          </div>
          <div>
            <label className="block folio-mono text-[10px] text-ink-muted mb-1">TRY (₺)</label>
            <input
              type="number"
              value={priceTL}
              onChange={(e) => setPriceTL(e.target.value)}
              className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
            />
          </div>
          <div>
            <label className="block folio-mono text-[10px] text-ink-muted mb-1">USD ($)</label>
            <input
              type="number"
              step="0.01"
              value={priceUSD}
              onChange={(e) => setPriceUSD(e.target.value)}
              className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
            />
          </div>
          <label className="flex items-center gap-1.5 text-xs font-semibold h-9 cursor-pointer">
            <input
              type="checkbox"
              checked={popular}
              onChange={(e) => setPopular(e.target.checked)}
              className="accent-[var(--signal-coral)]"
            />
            <span>{t("mostPopular", "Popular")}</span>
          </label>
          <button
            type="submit"
            disabled={busy}
            className="folio-btn folio-btn-coral h-9 !text-xs cursor-pointer"
          >
            <Plus className="h-3.5 w-3.5" />
            <span>{t("add", "Add")}</span>
          </button>
        </form>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
        {packages.map((p) => (
          <div key={p.id} className="folio-bento p-4 flex items-center justify-between gap-3">
            <div>
              <div className="flex items-center gap-2">
                <strong className="folio-display text-lg">{p.coins} Coin</strong>
                {p.isPopular && (
                  <span className="folio-badge folio-badge-coral !text-[9px] uppercase">
                    {t("mostPopular", "Popular")}
                  </span>
                )}
              </div>
              <div className="folio-mono text-xs text-ink-muted">
                +{p.bonusCoins} bonus · ₺{p.priceTL} / ${p.priceUSD}
              </div>
            </div>
            <div className="flex items-center gap-2">
              <input
                type="checkbox"
                checked={p.isActive}
                onChange={async (e) => {
                  const next = e.target.checked;
                  setPackages((prev) =>
                    prev.map((x) => (x.id === p.id ? { ...x, isActive: next } : x))
                  );
                  await updateDoc(doc(db, "coin_packages", p.id), { isActive: next });
                }}
              />
              <button
                type="button"
                onClick={async () => {
                  await deleteDoc(doc(db, "coin_packages", p.id));
                  setPackages((prev) => prev.filter((x) => x.id !== p.id));
                }}
                className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
              >
                <Trash2 className="h-4 w-4" />
              </button>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
