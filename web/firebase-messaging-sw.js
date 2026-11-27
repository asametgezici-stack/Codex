importScripts("https://www.gstatic.com/firebasejs/9.1.1/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/9.1.1/firebase-messaging-compat.js");

firebase.initializeApp({
    apiKey: 'AIzaSyCS-k9OiRGAy2Id0dfEaMy0BSXsGBVPgTU',
    appId: '1:271923214298:web:bbc3e00b6c13c0a11ab2e3',
    messagingSenderId: '271923214298',
    projectId: 'hikaye-uygulamasi-62d96',
    authDomain: 'hikaye-uygulamasi-62d96.firebaseapp.com',
    storageBucket: 'hikaye-uygulamasi-62d96.firebasestorage.app',
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage((payload) => {
    console.log("[firebase-messaging-sw.js] Background message received: ", payload);
    const notificationTitle = payload.notification.title;
    const notificationOptions = {
        body: payload.notification.body,
        icon: "/icons/Icon-192.png",
    };

    return self.registration.showNotification(
        notificationTitle,
        notificationOptions
    );
});
