import type { Metadata } from "next";
import Link from "next/link";
import { BookOpen, Compass, Feather, Globe, MessageSquareText } from "lucide-react";

export const metadata: Metadata = {
  title: "Hakkında",
  description: "Codex hikaye okuma, roman yazma ve edebiyat topluluğu hakkında.",
};

export default function AboutPage() {
  return (
    <div className="mx-auto max-w-[980px] px-4 py-10 sm:px-6 lg:px-8 space-y-8">
      <div className="folio-bento p-8 space-y-5">
        <span className="folio-badge folio-badge-coral">CODEX PLATFORM</span>
        <h1 className="folio-display text-3xl sm:text-4xl font-bold">
          Okurları ve Yazarları Buluşturan Yeni Nesil Edebiyat Alanı
        </h1>
        <p className="text-base leading-relaxed text-ink-secondary">
          Codex; romanları, kısa hikayeleri, sesli anlatıları ve okur-yazar tartışmalarını 60
          farklı dilde bir araya getiren bağımsız hikaye platformudur. Web ve mobil (iOS & Android)
          uygulamaları gerçek zamanlı olarak aynı altyapıda çalışır.
        </p>
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 pt-3">
          <div className="folio-bento-elevated p-5 space-y-2">
            <BookOpen className="h-5 w-5 text-coral" />
            <h2 className="folio-display text-lg font-bold">Sade Okuma Odası</h2>
            <p className="text-sm text-ink-secondary">
              Limestone, Sepia ve Obsidian zeminleri ile her kitap ve bölüm hızlı ve doğrudan
              paylaşılabilir URL üzerinden okunur.
            </p>
          </div>
          <div className="folio-bento-elevated p-5 space-y-2">
            <Feather className="h-5 w-5 text-petrol" />
            <h2 className="folio-display text-lg font-bold">Yazarlık Stüdyosu</h2>
            <p className="text-sm text-ink-secondary">
              Yazarlar eserlerini yayınlayabilir, bölüm yönetimi yapabilir, evren ve karakter
              notları oluşturabilir.
            </p>
          </div>
          <div className="folio-bento-elevated p-5 space-y-2">
            <Globe className="h-5 w-5 text-coral" />
            <h2 className="folio-display text-lg font-bold">60 Dilde Erişim</h2>
            <p className="text-sm text-ink-secondary">
              Tarayıcı dilini otomatik algılar ve tüm arayüzü saniyeler içinde seçili dile çevirir.
            </p>
          </div>
          <div className="folio-bento-elevated p-5 space-y-2">
            <MessageSquareText className="h-5 w-5 text-petrol" />
            <h2 className="folio-display text-lg font-bold">Canlı Topluluk</h2>
            <p className="text-sm text-ink-secondary">
              Kitap kulüpleri, tartışma konuları, mesajlaşma kanalları ve haftalık liderlik
              listeleriyle etkileşim devam eder.
            </p>
          </div>
        </div>
        <div className="flex flex-wrap gap-3 pt-4">
          <Link href="/explore" className="folio-btn folio-btn-coral">
            <Compass className="h-4 w-4" />
            <span>Hikayeleri Keşfet</span>
          </Link>
          <Link href="/contact" className="folio-btn folio-btn-outline">
            <span>İletişime Geç</span>
          </Link>
        </div>
      </div>
    </div>
  );
}
