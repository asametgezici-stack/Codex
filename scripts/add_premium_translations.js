const fs = require('fs');
const path = require('path');

// Premium translations for each language
const translations = {
    ar: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'نشط',
        premiumFeatureNoAds: 'تجربة بدون إعلانات',
        premiumFeatureMonthlyCoins: '45 عملة Codex كل شهر',
        premiumFeatureBadge: 'شارة بريميوم حصرية',
        premiumExpiryDate: 'ينتهي في: {date}',
        purchaseButton: 'شراء',
        restorePurchases: 'استعادة المشتريات',
        coinPackageSubtitle: 'حزمة عملات Codex',
        premiumActivated: 'تم تفعيل عضوية البريميوم! 🎉'
    },
    de: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'AKTIV',
        premiumFeatureNoAds: 'Werbefreies Erlebnis',
        premiumFeatureMonthlyCoins: '45 Codex Coins jeden Monat',
        premiumFeatureBadge: 'Exklusives Premium-Abzeichen',
        premiumExpiryDate: 'Läuft ab: {date}',
        purchaseButton: 'Kaufen',
        restorePurchases: 'Käufe wiederherstellen',
        coinPackageSubtitle: 'Codex Coin Paket',
        premiumActivated: 'Premium-Mitgliedschaft aktiviert! 🎉'
    },
    es: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'ACTIVO',
        premiumFeatureNoAds: 'Experiencia sin anuncios',
        premiumFeatureMonthlyCoins: '45 Codex Coins cada mes',
        premiumFeatureBadge: 'Insignia premium exclusiva',
        premiumExpiryDate: 'Expira: {date}',
        purchaseButton: 'Comprar',
        restorePurchases: 'Restaurar compras',
        coinPackageSubtitle: 'Paquete de Codex Coins',
        premiumActivated: '¡Membresía premium activada! 🎉'
    },
    fr: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'ACTIF',
        premiumFeatureNoAds: 'Expérience sans publicité',
        premiumFeatureMonthlyCoins: '45 Codex Coins chaque mois',
        premiumFeatureBadge: 'Badge premium exclusif',
        premiumExpiryDate: 'Expire le: {date}',
        purchaseButton: 'Acheter',
        restorePurchases: 'Restaurer les achats',
        coinPackageSubtitle: 'Pack de Codex Coins',
        premiumActivated: 'Abonnement premium activé! 🎉'
    },
    hi: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'सक्रिय',
        premiumFeatureNoAds: 'विज्ञापन-मुक्त अनुभव',
        premiumFeatureMonthlyCoins: 'हर महीने 45 Codex Coins',
        premiumFeatureBadge: 'विशेष प्रीमियम बैज',
        premiumExpiryDate: 'समाप्ति: {date}',
        purchaseButton: 'खरीदें',
        restorePurchases: 'खरीदारी पुनर्स्थापित करें',
        coinPackageSubtitle: 'Codex Coin पैकेज',
        premiumActivated: 'प्रीमियम सदस्यता सक्रिय! 🎉'
    },
    it: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'ATTIVO',
        premiumFeatureNoAds: 'Esperienza senza pubblicità',
        premiumFeatureMonthlyCoins: '45 Codex Coins ogni mese',
        premiumFeatureBadge: 'Badge premium esclusivo',
        premiumExpiryDate: 'Scade: {date}',
        purchaseButton: 'Acquista',
        restorePurchases: 'Ripristina acquisti',
        coinPackageSubtitle: 'Pacchetto Codex Coins',
        premiumActivated: 'Abbonamento premium attivato! 🎉'
    },
    ja: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'アクティブ',
        premiumFeatureNoAds: '広告なし体験',
        premiumFeatureMonthlyCoins: '毎月45 Codex Coins',
        premiumFeatureBadge: '限定プレミアムバッジ',
        premiumExpiryDate: '有効期限: {date}',
        purchaseButton: '購入',
        restorePurchases: '購入を復元',
        coinPackageSubtitle: 'Codex Coinパッケージ',
        premiumActivated: 'プレミアム会員登録完了! 🎉'
    },
    ko: {
        premiumSubscription: 'Codex Premium',
        premiumActive: '활성',
        premiumFeatureNoAds: '광고 없는 경험',
        premiumFeatureMonthlyCoins: '매월 45 Codex 코인',
        premiumFeatureBadge: '독점 프리미엄 배지',
        premiumExpiryDate: '만료: {date}',
        purchaseButton: '구매',
        restorePurchases: '구매 복원',
        coinPackageSubtitle: 'Codex 코인 패키지',
        premiumActivated: '프리미엄 멤버십 활성화! 🎉'
    },
    pt: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'ATIVO',
        premiumFeatureNoAds: 'Experiência sem anúncios',
        premiumFeatureMonthlyCoins: '45 Codex Coins todo mês',
        premiumFeatureBadge: 'Emblema premium exclusivo',
        premiumExpiryDate: 'Expira em: {date}',
        purchaseButton: 'Comprar',
        restorePurchases: 'Restaurar compras',
        coinPackageSubtitle: 'Pacote de Codex Coins',
        premiumActivated: 'Assinatura premium ativada! 🎉'
    },
    ru: {
        premiumSubscription: 'Codex Premium',
        premiumActive: 'АКТИВЕН',
        premiumFeatureNoAds: 'Без рекламы',
        premiumFeatureMonthlyCoins: '45 Codex Coins каждый месяц',
        premiumFeatureBadge: 'Эксклюзивный премиум значок',
        premiumExpiryDate: 'Истекает: {date}',
        purchaseButton: 'Купить',
        restorePurchases: 'Восстановить покупки',
        coinPackageSubtitle: 'Пакет Codex Coins',
        premiumActivated: 'Премиум подписка активирована! 🎉'
    },
    zh: {
        premiumSubscription: 'Codex Premium',
        premiumActive: '已激活',
        premiumFeatureNoAds: '无广告体验',
        premiumFeatureMonthlyCoins: '每月45 Codex币',
        premiumFeatureBadge: '专属高级徽章',
        premiumExpiryDate: '到期日: {date}',
        purchaseButton: '购买',
        restorePurchases: '恢复购买',
        coinPackageSubtitle: 'Codex币套餐',
        premiumActivated: '高级会员已激活! 🎉'
    }
};

const l10nDir = path.join(__dirname, '..', 'lib', 'l10n');

Object.keys(translations).forEach(lang => {
    const filePath = path.join(l10nDir, `app_${lang}.arb`);

    try {
        let content = fs.readFileSync(filePath, 'utf8');
        const jsonData = JSON.parse(content);

        // Add translations
        const trans = translations[lang];
        jsonData.premiumSubscription = trans.premiumSubscription;
        jsonData.premiumActive = trans.premiumActive;
        jsonData.premiumFeatureNoAds = trans.premiumFeatureNoAds;
        jsonData.premiumFeatureMonthlyCoins = trans.premiumFeatureMonthlyCoins;
        jsonData.premiumFeatureBadge = trans.premiumFeatureBadge;
        jsonData.premiumExpiryDate = trans.premiumExpiryDate;
        jsonData['@premiumExpiryDate'] = {
            placeholders: {
                date: { type: 'String' }
            }
        };
        jsonData.purchaseButton = trans.purchaseButton;
        jsonData.restorePurchases = trans.restorePurchases;
        jsonData.coinPackageSubtitle = trans.coinPackageSubtitle;
        jsonData.premiumActivated = trans.premiumActivated;

        // Write back
        fs.writeFileSync(filePath, JSON.stringify(jsonData, null, 2), 'utf8');
        console.log(`✓ Updated ${lang}`);
    } catch (err) {
        console.error(`✗ Error updating ${lang}:`, err.message);
    }
});

console.log('Done!');
