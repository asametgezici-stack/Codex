import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Yardım & Sıkça Sorulan Sorular",
  description: "Codex platformu yardım merkezi ve sıkça sorulan sorular.",
};

const FAQS = [
  {
    q: "Hikaye yazmaya nasıl başlayabilirim?",
    a: "Giriş yaptıktan sonra üst menüden Yazarlık (/studio) sayfasına giderek yeni hikaye oluşturabilir, kapak ekleyebilir ve bölümlerini yayınlayabilirsin.",
  },
  {
    q: "Mobil uygulamadaki hesabım ve kütüphanem webde görünür mü?",
    a: "Evet. Web sitesi ve mobil uygulamalar aynı Firebase hesabı ve veritabanı üzerinden çalışır; Google, Apple veya e-posta hesabınla girdiğinde tüm verilerin senkron görünür.",
  },
  {
    q: "Site dilini nasıl değiştirebilirim?",
    a: "Web sitesi tarayıcı dilini otomatik açar; üst çubuktaki dil menüsünden veya Ayarlar > Dil ve Bölge sekmesinden desteklenen 60 dilden birini seçebilirsin.",
  },
  {
    q: "Kazançlarımı banka hesabıma nasıl çekebilirim?",
    a: "Yazar Cüzdanı (/wallet) sayfasında kazandığın TL/USD karşılığı bakiye minimum limite ulaştığında IBAN bilgilerinle para çekme talebi oluşturabilirsin.",
  },
];

export default function HelpPage() {
  return (
    <div className="mx-auto max-w-[900px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-8 space-y-6">
        <span className="folio-badge folio-badge-coral">YARDIM MERKEZİ</span>
        <h1 className="folio-display text-3xl font-bold">Sıkça Sorulan Sorular</h1>
        <div className="space-y-4">
          {FAQS.map((f) => (
            <div key={f.q} className="folio-bento-elevated p-5 space-y-1.5">
              <h2 className="folio-display text-base font-bold">{f.q}</h2>
              <p className="text-sm text-ink-secondary leading-relaxed">{f.a}</p>
            </div>
          ))}
        </div>
        <div className="pt-2">
          <Link href="/contact" className="folio-btn folio-btn-coral">
            Ekibe Mesaj Gönder
          </Link>
        </div>
      </div>
    </div>
  );
}
