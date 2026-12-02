// Bu script admin Firebase ID Token ile setupCoinPackages fonksiyonunu çağırır
const https = require("https");

const projectId = "codex-dd290";
const region = "us-central1";
const functionName = "setupCoinPackages";
const idToken = process.env.FIREBASE_ADMIN_ID_TOKEN;

if (!idToken) {
  console.error(
      "Hata: FIREBASE_ADMIN_ID_TOKEN ortam değişkeni gerekli.",
  );
  process.exit(1);
}

const url = `https://${region}-${projectId}.cloudfunctions.net/${functionName}`;

console.log("setupCoinPackages fonksiyonu çağrılıyor...");
console.log("URL:", url);

const postData = JSON.stringify({data: {}});

const options = {
  method: "POST",
  headers: {
    "Authorization": `Bearer ${idToken}`,
    "Content-Type": "application/json",
    "Content-Length": Buffer.byteLength(postData),
  },
};

const req = https.request(url, options, (res) => {
  let data = "";
  res.on("data", (chunk) => {
    data += chunk;
  });
  res.on("end", () => {
    console.log("Yanıt:", data);
    if (res.statusCode === 200) {
      console.log("✅ Coin paketleri başarıyla eklendi!");
    } else {
      console.log("⚠️ Status:", res.statusCode);
    }
  });
});

req.on("error", (e) => {
  console.error("Hata:", e.message);
});

req.write(postData);
req.end();
