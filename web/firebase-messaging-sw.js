importScripts("https://www.gstatic.com/firebasejs/9.1.1/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/9.1.1/firebase-messaging-compat.js");

firebase.initializeApp({
    apiKey: 'AIzaSyC7kWbnvqh9SQGNtmx6d1sBDzkB1ODY0vw',
    appId: '1:643595869247:web:28397ba0f472626863ec8a',
    messagingSenderId: '643595869247',
    projectId: 'codex-dd290',
    authDomain: 'codex-dd290.firebaseapp.com',
    storageBucket: 'codex-dd290.firebasestorage.app',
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
