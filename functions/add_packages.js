const admin = require("firebase-admin");

// Firebase Admin SDK'yı başlat
if (admin.apps.length === 0) {
    admin.initializeApp();
}

const db = admin.firestore();

async function addCoinPackages() {
    const packages = [
        {
            id: "coin_50",
            amount: 50,
            price: 49,
            priceUSD: 0.99,
            productId: "coin_50",
            name: "50 Codex Coin",
            description: "50 adet Codex Coin",
            type: "consumable",
            isActive: true,
        },
        {
            id: "coin_100",
            amount: 100,
            price: 89,
            priceUSD: 1.79,
            productId: "coin_100",
            name: "100 Codex Coin",
            description: "100 adet Codex Coin",
            type: "consumable",
            isActive: true,
        },
        {
            id: "coin_500",
            amount: 500,
            price: 399,
            priceUSD: 7.99,
            productId: "coin_500",
            name: "500 Codex Coin",
            description: "500 adet Codex Coin",
            type: "consumable",
            isActive: true,
        },
        {
            id: "coin_1000",
            amount: 1000,
            price: 659,
            priceUSD: 14.99,
            productId: "coin_1000",
            name: "1000 Codex Coin",
            description: "1000 adet Codex Coin",
            type: "consumable",
            isActive: true,
        },
        {
            id: "codex_premium_monthly",
            amount: 45, // Aylık bonus coin
            price: 139,
            priceUSD: 7.90,
            productId: "codex_premium_monthly",
            name: "Codex Premium",
            description: "Reklamsız deneyim + Aylık 45 Codex Coin",
            type: "subscription",
            features: [
                "Reklamsız deneyim",
                "Her ay 45 Codex Coin",
                "Özel premium rozeti"
            ],
            billingPeriod: "monthly",
            isActive: true,
        },
    ];

    console.log("Coin paketleri ekleniyor...");

    for (const pkg of packages) {
        const docId = pkg.id;
        delete pkg.id; // id'yi field olarak değil doc id olarak kullan

        await db.collection("coin_packages").doc(docId).set(pkg, { merge: true });
        console.log(`✓ ${docId} eklendi`);
    }

    console.log("\n✅ Tüm paketler başarıyla eklendi!");
}

addCoinPackages()
    .then(() => process.exit(0))
    .catch((err) => {
        console.error("Hata:", err);
        process.exit(1);
    });
