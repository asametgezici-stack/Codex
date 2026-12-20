"use client";

import React, { useCallback, useEffect, useState } from "react";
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
import {
  AlertTriangle,
  Check,
  Coins,
  Pencil,
  Plus,
  RefreshCw,
  Sparkles,
  Trash2,
  X,
} from "lucide-react";
import { db, functions } from "@/lib/firebase-client";
import { useI18n } from "./LocaleProvider";

interface AdminCoinPackage {
  id: string;
  name: string;
  description: string;
  coins: number;
  bonusCoins: number;
  priceTL: number;
  priceUSD: number;
  productId: string;
  iosProductId: string;
  androidProductId: string;
  type: "consumable" | "subscription";
  order: number;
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
  const [loadingList, setLoadingList] = useState(true);
  const [busy, setBusy] = useState(false);

  // Create / Edit Form State
  const [editingId, setEditingId] = useState<string | null>(null);
  const [name, setName] = useState("");
  const [description, setDescription] = useState("");
  const [coins, setCoins] = useState("100");
  const [bonus, setBonus] = useState("0");
  const [priceTL, setPriceTL] = useState("284.99");
  const [priceUSD, setPriceUSD] = useState("23.99");
  const [productId, setProductId] = useState("coin_100");
  const [iosProductId, setIosProductId] = useState("");
  const [androidProductId, setAndroidProductId] = useState("");
  const [pkgType, setPkgType] = useState<"consumable" | "subscription">("consumable");
  const [orderNum, setOrderNum] = useState("0");
  const [popular, setPopular] = useState(false);
  const [isActive, setIsActive] = useState(true);

  // Inline Folio Delete Confirmation Modal
  const [deleteTarget, setDeleteTarget] = useState<AdminCoinPackage | null>(null);

  const sortPackages = (rows: AdminCoinPackage[]) =>
    [...rows].sort((a, b) => a.order - b.order || a.coins - b.coins);

  const fetchPackages = useCallback(async (): Promise<AdminCoinPackage[]> => {
    const snap = await getDocs(collection(db, "coin_packages"));
    const mapped = snap.docs.map((d) => {
      const data = d.data() as Record<string, unknown>;
      const rawType = String(data.type || "consumable").toLowerCase();
      return {
        id: d.id,
        name: String(data.name || ""),
        description: String(data.description || ""),
        coins: Number(data.coins || data.amount || 0),
        bonusCoins: Number(data.bonusCoins || data.bonus || 0),
        priceTL: Number(data.priceTL || data.price || 0),
        priceUSD: Number(data.priceUSD || 0),
        productId: String(data.productId || d.id || ""),
        iosProductId: String(data.iosProductId || ""),
        androidProductId: String(data.androidProductId || ""),
        type: rawType === "subscription" ? "subscription" : "consumable",
        order: Number(data.order || 0),
        isPopular: data.isPopular === true || data.popular === true,
        isActive: data.isActive !== false,
      } satisfies AdminCoinPackage;
    });
    return sortPackages(mapped);
  }, []);

  const load = useCallback(async () => {
    setLoadingList(true);
    try {
      const rows = await fetchPackages();
      setPackages(rows);
    } catch (err) {
      onStatus(err instanceof Error ? err.message : String(err));
    } finally {
      setLoadingList(false);
    }
  }, [fetchPackages, onStatus]);

  useEffect(() => {
    let active = true;
    fetchPackages()
      .then((rows) => {
        if (active) setPackages(rows);
      })
      .catch(() => {})
      .finally(() => {
        if (active) setLoadingList(false);
      });
    return () => {
      active = false;
    };
  }, [fetchPackages]);

  const resetForm = () => {
    setEditingId(null);
    setName("");
    setDescription("");
    setCoins("100");
    setBonus("0");
    setPriceTL("284.99");
    setPriceUSD("23.99");
    setProductId("coin_100");
    setIosProductId("");
    setAndroidProductId("");
    setPkgType("consumable");
    setOrderNum("0");
    setPopular(false);
    setIsActive(true);
  };

  const startEdit = (pkg: AdminCoinPackage) => {
    setEditingId(pkg.id);
    setName(pkg.name || `${pkg.coins} Codex Coin`);
    setDescription(pkg.description || "");
    setCoins(String(pkg.coins));
    setBonus(String(pkg.bonusCoins));
    setPriceTL(String(pkg.priceTL));
    setPriceUSD(String(pkg.priceUSD));
    setProductId(pkg.productId || pkg.id);
    setIosProductId(pkg.iosProductId || "");
    setAndroidProductId(pkg.androidProductId || "");
    setPkgType(pkg.type);
    setOrderNum(String(pkg.order));
    setPopular(pkg.isPopular);
    setIsActive(pkg.isActive);
  };

  const handleSavePackage = async (e: React.FormEvent) => {
    e.preventDefault();
    const coinVal = Math.max(1, Math.round(Number(coins) || 100));
    const bonusVal = Math.max(0, Math.round(Number(bonus) || 0));
    const tlVal = Math.max(0.5, Number(priceTL) || 49);
    const usdVal = Math.max(0.1, Number(priceUSD) || 0.99);
    const cleanProductId = productId.trim() || `coin_${coinVal}`;
    const cleanIosId = iosProductId.trim();
    const cleanAndroidId = androidProductId.trim();
    const cleanName = name.trim() || `${coinVal} Codex Coin`;
    const cleanDesc = description.trim();
    const parsedOrder = Number.isFinite(Number(orderNum)) ? Number(orderNum) : 0;

    const payload: Record<string, unknown> = {
      name: cleanName,
      description: cleanDesc,
      coins: coinVal,
      amount: coinVal,
      bonusCoins: bonusVal,
      priceTL: tlVal,
      price: tlVal,
      priceUSD: usdVal,
      productId: cleanProductId,
      iosProductId: cleanIosId || null,
      androidProductId: cleanAndroidId || null,
      type: pkgType,
      order: parsedOrder,
      isPopular: popular,
      isActive,
      updatedAt: serverTimestamp(),
    };

    setBusy(true);
    try {
      if (editingId) {
        await updateDoc(doc(db, "coin_packages", editingId), payload);
        setPackages((prev) =>
          sortPackages(
            prev.map((x) =>
              x.id === editingId
                ? {
                    ...x,
                    name: cleanName,
                    description: cleanDesc,
                    coins: coinVal,
                    bonusCoins: bonusVal,
                    priceTL: tlVal,
                    priceUSD: usdVal,
                    productId: cleanProductId,
                    iosProductId: cleanIosId,
                    androidProductId: cleanAndroidId,
                    type: pkgType,
                    order: parsedOrder,
                    isPopular: popular,
                    isActive,
                  }
                : x
            )
          )
        );
        onStatus(t("webAdminPackageUpdated", "Coin package updated."));
        resetForm();
      } else {
        const ref = await addDoc(collection(db, "coin_packages"), {
          ...payload,
          createdAt: serverTimestamp(),
        });
        setPackages((prev) =>
          sortPackages([
            ...prev,
            {
              id: ref.id,
              name: cleanName,
              description: cleanDesc,
              coins: coinVal,
              bonusCoins: bonusVal,
              priceTL: tlVal,
              priceUSD: usdVal,
              productId: cleanProductId,
              iosProductId: cleanIosId,
              androidProductId: cleanAndroidId,
              type: pkgType,
              order: parsedOrder,
              isPopular: popular,
              isActive,
            },
          ])
        );
        onStatus(t("webAdminPackageSaved", "Coin package added."));
        resetForm();
      }
    } catch (err) {
      onStatus(err instanceof Error ? err.message : String(err));
    } finally {
      setBusy(false);
    }
  };

  const handleConfirmDelete = async () => {
    if (!deleteTarget) return;
    setBusy(true);
    try {
      await deleteDoc(doc(db, "coin_packages", deleteTarget.id));
      setPackages((prev) => prev.filter((x) => x.id !== deleteTarget.id));
      if (editingId === deleteTarget.id) resetForm();
      onStatus(t("adminStorePkgRemoved", "Coin package removed."));
      setDeleteTarget(null);
    } catch (err) {
      onStatus(err instanceof Error ? err.message : String(err));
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
            {editingId && (
              <span className="folio-badge folio-badge-coral !text-[10px]">
                {t("edit", "Editing")}: {editingId}
              </span>
            )}
          </div>
          <div className="flex gap-2">
            {editingId && (
              <button
                type="button"
                onClick={resetForm}
                className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer inline-flex items-center gap-1"
              >
                <X className="h-3.5 w-3.5" />
                <span>{t("cancel", "Cancel Edit")}</span>
              </button>
            )}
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
              disabled={loadingList}
              onClick={load}
              className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
              title={t("refresh", "Refresh")}
            >
              <RefreshCw className={`h-3.5 w-3.5 ${loadingList ? "animate-spin" : ""}`} />
            </button>
          </div>
        </div>

        <form onSubmit={handleSavePackage} className="space-y-3">
          <div className="grid grid-cols-1 sm:grid-cols-4 gap-2.5">
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">
                {t("webFieldTitle", "Package Name")}
              </label>
              <input
                type="text"
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="100 Codex Coin"
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
              />
            </div>
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">
                Product ID (SKU) *
              </label>
              <input
                type="text"
                required
                value={productId}
                onChange={(e) => setProductId(e.target.value)}
                placeholder="coin_100"
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs folio-mono"
              />
            </div>
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">
                iOS Product ID (Optional)
              </label>
              <input
                type="text"
                value={iosProductId}
                onChange={(e) => setIosProductId(e.target.value)}
                placeholder="com.codex.coin_100"
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs folio-mono"
              />
            </div>
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">
                Android Product ID (Optional)
              </label>
              <input
                type="text"
                value={androidProductId}
                onChange={(e) => setAndroidProductId(e.target.value)}
                placeholder="coin_100"
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs folio-mono"
              />
            </div>
          </div>

          <div className="grid grid-cols-2 sm:grid-cols-7 gap-2.5 items-end">
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">
                {t("coin", "Coins")}
              </label>
              <input
                type="number"
                min={1}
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
                min={0}
                value={bonus}
                onChange={(e) => setBonus(e.target.value)}
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
              />
            </div>
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">TRY (₺)</label>
              <input
                type="number"
                step="0.01"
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
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">Type</label>
              <select
                value={pkgType}
                onChange={(e) =>
                  setPkgType(e.target.value === "subscription" ? "subscription" : "consumable")
                }
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2 text-xs"
              >
                <option value="consumable">Consumable</option>
                <option value="subscription">Subscription</option>
              </select>
            </div>
            <div>
              <label className="block folio-mono text-[10px] text-ink-muted mb-1">Order</label>
              <input
                type="number"
                value={orderNum}
                onChange={(e) => setOrderNum(e.target.value)}
                className="h-9 w-full rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
              />
            </div>
            <button
              type="submit"
              disabled={busy}
              className="folio-btn folio-btn-coral h-9 !text-xs cursor-pointer inline-flex items-center justify-center gap-1"
            >
              {editingId ? <Check className="h-3.5 w-3.5" /> : <Plus className="h-3.5 w-3.5" />}
              <span>{editingId ? t("save", "Save Changes") : t("add", "Add")}</span>
            </button>
          </div>

          <div className="flex flex-wrap items-center gap-4">
            <input
              type="text"
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              placeholder={t("description", "Short package description (optional)")}
              className="h-9 flex-1 min-w-[220px] rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
            />
            <label className="flex items-center gap-1.5 text-xs font-semibold cursor-pointer">
              <input
                type="checkbox"
                checked={popular}
                onChange={(e) => setPopular(e.target.checked)}
                className="accent-[var(--signal-coral)]"
              />
              <span>{t("mostPopular", "Popular")}</span>
            </label>
            <label className="flex items-center gap-1.5 text-xs font-semibold cursor-pointer">
              <input
                type="checkbox"
                checked={isActive}
                onChange={(e) => setIsActive(e.target.checked)}
                className="accent-[var(--signal-coral)]"
              />
              <span>{t("active", "Active")}</span>
            </label>
          </div>
        </form>
      </div>

      {loadingList ? (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {[1, 2, 3].map((n) => (
            <div key={n} className="h-28 rounded-[20px] bg-elevated animate-pulse" />
          ))}
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {packages.map((p) => (
            <div
              key={p.id}
              className={`folio-bento p-4 flex items-start justify-between gap-3 transition-colors ${
                editingId === p.id ? "border-coral ring-1 ring-coral/40" : ""
              }`}
            >
              <div className="min-w-0 space-y-1">
                <div className="flex flex-wrap items-center gap-1.5">
                  <strong className="folio-display text-lg">
                    {p.name || `${p.coins} Coin`}
                  </strong>
                  {p.isPopular && (
                    <span className="folio-badge folio-badge-coral !text-[9px] uppercase">
                      {t("mostPopular", "Popular")}
                    </span>
                  )}
                  {p.type === "subscription" && (
                    <span className="folio-badge !text-[9px] uppercase">SUB</span>
                  )}
                </div>
                <div className="folio-mono text-xs text-ink-secondary">
                  {p.coins} Coin{p.bonusCoins > 0 ? ` (+${p.bonusCoins} bonus)` : ""} · ₺
                  {p.priceTL} / ${p.priceUSD}
                </div>
                <div className="folio-mono text-[10px] text-ink-muted truncate">
                  SKU: {p.productId || p.id}
                  {p.iosProductId ? ` · iOS: ${p.iosProductId}` : ""}
                  {p.androidProductId ? ` · Android: ${p.androidProductId}` : ""}
                </div>
                {p.description && (
                  <p className="text-[11px] text-ink-muted line-clamp-2">{p.description}</p>
                )}
              </div>
              <div className="flex items-center gap-1.5 shrink-0">
                <input
                  type="checkbox"
                  checked={p.isActive}
                  title={t("active", "Active")}
                  onChange={async (e) => {
                    const next = e.target.checked;
                    setPackages((prev) =>
                      prev.map((x) => (x.id === p.id ? { ...x, isActive: next } : x))
                    );
                    try {
                      await updateDoc(doc(db, "coin_packages", p.id), {
                        isActive: next,
                        updatedAt: serverTimestamp(),
                      });
                    } catch (err) {
                      setPackages((prev) =>
                        prev.map((x) => (x.id === p.id ? { ...x, isActive: !next } : x))
                      );
                      onStatus(err instanceof Error ? err.message : String(err));
                    }
                  }}
                />
                <button
                  type="button"
                  onClick={() => startEdit(p)}
                  title={t("edit", "Edit")}
                  className="text-ink-muted hover:text-coral cursor-pointer p-1"
                >
                  <Pencil className="h-4 w-4" />
                </button>
                <button
                  type="button"
                  onClick={() => setDeleteTarget(p)}
                  title={t("delete", "Delete")}
                  className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer p-1"
                >
                  <Trash2 className="h-4 w-4" />
                </button>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Inline Folio Delete Confirmation Modal */}
      {deleteTarget && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-sm">
          <div className="folio-bento w-full max-w-sm p-6 space-y-4">
            <div className="flex items-center justify-between gap-2">
              <div className="flex items-center gap-2 text-[var(--status-danger)]">
                <AlertTriangle className="h-5 w-5" />
                <h3 className="folio-display text-lg font-bold">
                  {t("adminStoreDeletePkgTitle", "Delete Store Package")}
                </h3>
              </div>
              <button
                type="button"
                onClick={() => setDeleteTarget(null)}
                className="cursor-pointer text-ink-muted hover:text-ink-primary"
              >
                <X className="h-5 w-5" />
              </button>
            </div>
            <p className="text-sm text-ink-secondary">
              {t(
                "webAdminDeletePackageConfirmMsg",
                "Are you sure you want to permanently remove this store package?"
              )}
            </p>
            <div className="rounded-[12px] border border-border-subtle bg-elevated/60 p-3 text-xs space-y-1">
              <div className="font-bold">
                {deleteTarget.name || `${deleteTarget.coins} Coin`}
              </div>
              <div className="folio-mono text-ink-muted">
                SKU: {deleteTarget.productId || deleteTarget.id} · ₺{deleteTarget.priceTL} / $
                {deleteTarget.priceUSD}
              </div>
            </div>
            <div className="flex justify-end gap-2">
              <button
                type="button"
                disabled={busy}
                onClick={() => setDeleteTarget(null)}
                className="folio-btn folio-btn-outline !py-2 !px-4 !text-xs cursor-pointer"
              >
                {t("cancel", "Cancel")}
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={handleConfirmDelete}
                className="folio-btn !bg-red-600 !text-white hover:!bg-red-700 !py-2 !px-4 !text-xs cursor-pointer"
              >
                {busy ? "..." : t("delete", "Delete")}
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
