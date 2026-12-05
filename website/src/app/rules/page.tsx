import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Topluluk Kuralları",
  description: "Codex topluluk standartları ve güvenlik kuralları.",
};

export default function RulesPage() {
  const rules = [
    {
      title: "1. Saygılı İletişim ve Güvenlik",
      body: "Tartışma alanlarında, yorumlarda ve mesajlaşma kanallarında nefret söylemi, taciz, tehdit ve kişisel bilgilerin izinsiz paylaşılması kesinlikle yasaktır.",
    },
    {
      title: "2. Telif ve Özgün İçerik",
      body: "Başka yazarlara ait eserleri izinsiz kopyalamak veya kendine aitmiş gibi yayınlamak hesap kapatma sebebidir. Yalnızca haklarına sahip olduğun içerikleri paylaş.",
    },
    {
      title: "3. Yaş Sınırı (+18) Etiketlemesi",
      body: "Yetişkin veya yoğun hassas tema içeren hikayelerde yaş sınırı (+18) seçeneğini işaretlemek zorunludur.",
    },
    {
      title: "4. Spam ve Manipülasyon",
      body: "Otomatik bot kullanımı, sahte etkileşim, aldatıcı yönlendirmeler ve ticari spam paylaşımlar kaldırılır.",
    },
  ];

  return (
    <div className="mx-auto max-w-[880px] px-4 py-10 sm:px-6 lg:px-8 space-y-6">
      <div className="folio-bento p-8 space-y-6">
        <span className="folio-badge folio-badge-coral">YÖNERGELER</span>
        <h1 className="folio-display text-3xl font-bold">Topluluk Kuralları</h1>
        <div className="space-y-4">
          {rules.map((r) => (
            <div key={r.title} className="folio-bento-elevated p-5 space-y-1.5">
              <h2 className="folio-display text-lg font-bold">{r.title}</h2>
              <p className="text-sm leading-relaxed text-ink-secondary">{r.body}</p>
            </div>
          ))}
        </div>
        <Link href="/explore" className="folio-btn folio-btn-outline">
          ← Keşfet&apos;e Dön
        </Link>
      </div>
    </div>
  );
}
