import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Kullanım Koşulları ve Yasal Bilgilendirme",
  description: "Codex kullanım şartları ve yasal sorumluluk bildirimi.",
};

export default function TermsPage() {
  return (
    <div className="mx-auto max-w-[880px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <article className="folio-bento p-8 space-y-5">
        <span className="folio-badge folio-badge-coral">YASAL</span>
        <h1 className="folio-display text-3xl font-bold">Kullanım Koşulları</h1>
        <div className="space-y-4 text-sm leading-relaxed text-ink-secondary">
          <p>
            Codex web sitesini ve mobil uygulamalarını kullanarak platformda yayınlanan tüm içerik
            kurallarına, fikri mülkiyet haklarına ve topluluk ilkelerine uymayı kabul etmiş
            sayılırsın.
          </p>
          <p>
            Platformda paylaşılan hikayeler, yorumlar ve tartışmalar yazarların kendi sorumluluğundadır.
            Yazarlar, yayınladıkları eserlerin fikri mülkiyet haklarını elinde tutar.
          </p>
          <p>
            Uygulama içi satın almalar (Jetonlar / Abonelikler) ilgili uygulama mağazası
            (App Store / Google Play) koşullarına tabidir. Hesap silme işlemi aktif mağaza
            aboneliklerini otomatik olarak iptal etmez; mağaza hesap ayarlarından yönetilir.
          </p>
        </div>
        <div className="pt-2 flex gap-3">
          <Link href="/rules" className="folio-btn folio-btn-outline">
            Topluluk Kuralları
          </Link>
          <Link href="/privacy" className="folio-btn folio-btn-outline">
            Gizlilik Politikası
          </Link>
        </div>
      </article>
    </div>
  );
}
