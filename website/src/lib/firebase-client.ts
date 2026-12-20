"use client";

import { getApp, getApps, initializeApp } from "firebase/app";
import { initializeAppCheck, ReCaptchaV3Provider } from "firebase/app-check";
import { getAuth, GoogleAuthProvider } from "firebase/auth";
import { getFirestore } from "firebase/firestore";
import { getFunctions } from "firebase/functions";
import { firebaseConfig } from "./firebase-config";

const app = getApps().length > 0 ? getApp() : initializeApp(firebaseConfig);

// Optional Firebase App Check activation when NEXT_PUBLIC_RECAPTCHA_V3_KEY is configured.
if (typeof window !== "undefined") {
  const siteKey = process.env.NEXT_PUBLIC_RECAPTCHA_V3_KEY?.trim();
  const w = window as unknown as { __codexAppCheckInit?: boolean };
  if (siteKey && !w.__codexAppCheckInit) {
    try {
      initializeAppCheck(app, {
        provider: new ReCaptchaV3Provider(siteKey),
        isTokenAutoRefreshEnabled: true,
      });
      w.__codexAppCheckInit = true;
    } catch {
      // ignore duplicate init in HMR
    }
  }
}

export const firebaseApp = app;
export const auth = getAuth(app);
export const db = getFirestore(app);
export const functions = getFunctions(app, "us-central1");
export const googleProvider = new GoogleAuthProvider();
