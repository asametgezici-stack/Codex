"use client";

import React, { createContext, useCallback, useContext, useEffect, useSyncExternalStore } from "react";

export type FolioTheme = "light" | "dark";
export type ThemePreference = "light" | "dark" | "system";

interface ThemeContextValue {
  theme: FolioTheme;
  preference: ThemePreference;
  toggleTheme: () => void;
  setTheme: (next: ThemePreference) => void;
}

const ThemeContext = createContext<ThemeContextValue>({
  theme: "light",
  preference: "system",
  toggleTheme: () => {},
  setTheme: () => {},
});

const THEME_EVENT = "codex-theme-change";

function resolvePreference(pref: ThemePreference): FolioTheme {
  if (pref === "light" || pref === "dark") return pref;
  if (typeof window !== "undefined" && window.matchMedia?.("(prefers-color-scheme: dark)").matches) {
    return "dark";
  }
  return "light";
}

function subscribeTheme(callback: () => void): () => void {
  if (typeof window === "undefined") return () => {};
  window.addEventListener(THEME_EVENT, callback);
  return () => window.removeEventListener(THEME_EVENT, callback);
}

function getThemeSnapshot(): FolioTheme {
  if (typeof document === "undefined") return "light";
  return document.documentElement.getAttribute("data-theme") === "dark"
    ? "dark"
    : "light";
}

function getPreferenceSnapshot(): ThemePreference {
  if (typeof window === "undefined") return "system";
  try {
    const saved = localStorage.getItem("codex_theme");
    if (saved === "light" || saved === "dark" || saved === "system") {
      return saved;
    }
  } catch {}
  return "system";
}

function getServerThemeSnapshot(): FolioTheme {
  return "light";
}

function getServerPrefSnapshot(): ThemePreference {
  return "system";
}

export function ThemeProvider({ children }: { children: React.ReactNode }) {
  const theme = useSyncExternalStore(
    subscribeTheme,
    getThemeSnapshot,
    getServerThemeSnapshot
  );
  const preference = useSyncExternalStore(
    subscribeTheme,
    getPreferenceSnapshot,
    getServerPrefSnapshot
  );

  useEffect(() => {
    if (typeof window === "undefined") return;
    const mq = window.matchMedia("(prefers-color-scheme: dark)");
    const onChange = () => {
      if (getPreferenceSnapshot() === "system") {
        document.documentElement.setAttribute(
          "data-theme",
          mq.matches ? "dark" : "light"
        );
        window.dispatchEvent(new Event(THEME_EVENT));
      }
    };
    mq.addEventListener?.("change", onChange);
    return () => mq.removeEventListener?.("change", onChange);
  }, []);

  const applyTheme = useCallback((next: ThemePreference) => {
    const resolved = resolvePreference(next);
    document.documentElement.setAttribute("data-theme", resolved);
    try {
      localStorage.setItem("codex_theme", next);
    } catch {
      // Ignore storage failures
    }
    window.dispatchEvent(new Event(THEME_EVENT));
  }, []);

  const toggleTheme = useCallback(() => {
    const current = getThemeSnapshot();
    applyTheme(current === "dark" ? "light" : "dark");
  }, [applyTheme]);

  return (
    <ThemeContext.Provider
      value={{ theme, preference, toggleTheme, setTheme: applyTheme }}
    >
      {children}
    </ThemeContext.Provider>
  );
}

export function useFolioTheme() {
  return useContext(ThemeContext);
}
