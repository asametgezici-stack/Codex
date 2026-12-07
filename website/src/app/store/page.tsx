import { CoinStorePanel } from "@/components/CoinStorePanel";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";

export default async function StorePage() {
  const { dict } = await getRequestLocaleAndDict();
  const t = createServerTranslator(dict);

  return (
    <div className="mx-auto max-w-[1220px] px-4 py-8 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-6 sm:p-8 space-y-1">
        <span className="folio-badge folio-badge-coral">CODEX STORE</span>
        <h1 className="folio-display text-3xl font-bold text-ink-primary">
          {t("coinStore", "Coin Store")}
        </h1>
      </div>
      <CoinStorePanel />
    </div>
  );
}
