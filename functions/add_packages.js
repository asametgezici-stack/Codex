const admin = require("firebase-admin");
const {
  DEFAULT_ECONOMY_CONFIG,
  OPTION_A_COIN_PACKAGES,
} = require("./economy");

// Firebase Admin SDK'yı başlat
if (admin.apps.length === 0) {
  admin.initializeApp();
}

const db = admin.firestore();

/**
 * Seeds Seçenek A coin packages and economy config into Firestore.
 * @return {Promise<void>} Completes when all packages are written.
 */
async function addCoinPackages() {
  console.log("Seçenek A Coin paketleri ve ekonomi ayarları ekleniyor...");

  for (const rawPkg of OPTION_A_COIN_PACKAGES) {
    const pkg = {...rawPkg};
    const docId = pkg.id;
    delete pkg.id;

    await db.collection("coin_packages").doc(docId).set(pkg, {merge: true});
    console.log(`✓ ${docId} eklendi (${pkg.priceTL} TL / $${pkg.priceUSD})`);
  }

  await db.collection("app_config").doc("economy").set(
      {
        ...DEFAULT_ECONOMY_CONFIG,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      {merge: true},
  );
  console.log("✓ app_config/economy (Seçenek A) kaydedildi");
  console.log("\n✅ Tüm paketler ve ekonomi ayarları başarıyla eklendi!");
}

addCoinPackages()
    .then(() => process.exit(0))
    .catch((err) => {
      console.error("Hata:", err);
      process.exit(1);
    });
