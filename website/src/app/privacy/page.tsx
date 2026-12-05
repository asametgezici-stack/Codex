import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Gizlilik Politikası",
  description: "Codex kişisel veri güvenliği ve gizlilik politikası.",
};

export default function PrivacyPage() {
  return (
    <div className="mx-auto max-w-[880px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <article className="folio-bento p-8 space-y-5">
        <span className="folio-badge folio-badge-petrol">GİZLİLİK</span>
        <h1 className="folio-display text-3xl font-bold">Gizlilik Politikası</h1>
        <p className="text-sm leading-relaxed text-ink-secondary">
          Codex platformu, kullanıcı hesap kimliği, seçilen dil tercihi ve okuma listesi gibi
          temel platform verilerini Firebase Authentication ve Cloud Firestore altyapısı üzerinde
          güvenli biçimde işler.
        </p>
        <div className="space-y-3 text-sm leading-relaxed text-ink-secondary">
          <p>
            <strong className="text-ink-primary">Hesap Bilgileri:</strong> E-posta adresi ve gizli
            hesap kayıtları herkese açık profil belgelerinden ayrı olarak <code>private</code>{" "}
            alt koleksiyonunda saklanır ve herkese açılmaz.
          </p>
          <p>
            <strong className="text-ink-primary">Çerezler ve Yerel Depolama:</strong> Dil seçimi
            (<code>codex_locale</code>), tema tercihi (<code>codex_theme</code>) ve okuma
            görünümü tercihleri deneyimini korumak için tarayıcında saklanır.
          </p>
          <p>
            <strong className="text-ink-primary">Hesap Silme Hakkı:</strong> Dilediğin zaman{" "}
            <Link href="/settings" className="text-coral hover:underline">
              Ayarlar
            </Link>{" "}
            sayfasından hesabını ve tüm ilişkili içeriklerini kalıcı olarak silebilirsin.
          </p>
        </div>
      </article>
    </div>
  );
}
