// Bu script setupCoinPackages fonksiyonunu çağırır
const https = require('https');

const projectId = 'hikaye-uygulamasi-62d96';
const region = 'us-central1';
const functionName = 'setupCoinPackages';

const url = `https://${region}-${projectId}.cloudfunctions.net/${functionName}`;

console.log('setupCoinPackages fonksiyonu çağrılıyor...');
console.log('URL:', url);

const postData = JSON.stringify({ data: {} });

const options = {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(postData)
    }
};

const req = https.request(url, options, (res) => {
    let data = '';
    res.on('data', (chunk) => data += chunk);
    res.on('end', () => {
        console.log('Yanıt:', data);
        if (res.statusCode === 200) {
            console.log('✅ Coin paketleri başarıyla eklendi!');
        } else {
            console.log('⚠️ Status:', res.statusCode);
        }
    });
});

req.on('error', (e) => {
    console.error('Hata:', e.message);
});

req.write(postData);
req.end();
