"use client";

import React, { useEffect, useRef, useState } from "react";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  onSnapshot,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
} from "firebase/firestore";
import { Compass, Image as ImageIcon, MapPin, Plus, Shield, Trash2, Users } from "lucide-react";
import { SafeImg } from "./SafeImg";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";

interface Props {
  storyId: string;
  initialWorldMapUrl?: string;
  mainCharacters?: string[];
}

export function StoryWorldEditor({
  storyId,
  initialWorldMapUrl = "",
  mainCharacters = [],
}: Props) {
  const [charactersLoaded, setCharactersLoaded] = useState(false);
  const syncedCharsRef = useRef(false);
  const [subTab, setSubTab] = useState<
    "characters" | "glossary" | "timeline" | "factions" | "map" | "trees"
  >("characters");

  const [characters, setCharacters] = useState<Array<{ id: string; name: string; role: string; description: string; status: string }>>([]);
  const [glossary, setGlossary] = useState<Array<{ id: string; term: string; definition: string; type: string }>>([]);
  const [timeline, setTimeline] = useState<Array<{ id: string; title: string; date: string; description: string; order: number }>>([]);
  const [factions, setFactions] = useState<Array<{ id: string; name: string; motto: string; leader: string; description: string }>>([]);
  const [mapPins, setMapPins] = useState<Array<{ id: string; x: number; y: number; title: string; description: string; type: string }>>([]);
  const [trees, setTrees] = useState<Array<{ id: string; name: string }>>([]);

  // Quick add inputs
  const [f1, setF1] = useState("");
  const [f2, setF2] = useState("");
  const [f3, setF3] = useState("");
  const [mapUrl, setMapUrl] = useState(initialWorldMapUrl);

  useEffect(() => {
    const unsubs = [
      onSnapshot(collection(db, "stories", storyId, "characters"), (snap) => {
        setCharacters(
          snap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().name || ""),
            role: String(d.data().role || ""),
            description: String(d.data().description || ""),
            status: String(d.data().status || "alive"),
          }))
        );
        setCharactersLoaded(true);
      }),
      onSnapshot(
        query(collection(db, "stories", storyId, "glossary"), orderBy("term")),
        (snap) =>
          setGlossary(
            snap.docs.map((d) => ({
              id: d.id,
              term: String(d.data().term || ""),
              definition: String(d.data().definition || ""),
              type: String(d.data().type || "kavram"),
            }))
          )
      ),
      onSnapshot(
        query(collection(db, "stories", storyId, "timeline"), orderBy("order")),
        (snap) =>
          setTimeline(
            snap.docs.map((d) => ({
              id: d.id,
              title: String(d.data().title || ""),
              date: String(d.data().date || ""),
              description: String(d.data().description || ""),
              order: Number(d.data().order || 0),
            }))
          )
      ),
      onSnapshot(
        query(collection(db, "stories", storyId, "factions"), orderBy("name")),
        (snap) =>
          setFactions(
            snap.docs.map((d) => ({
              id: d.id,
              name: String(d.data().name || ""),
              motto: String(d.data().motto || ""),
              leader: String(d.data().leader || ""),
              description: String(d.data().description || ""),
            }))
          )
      ),
      onSnapshot(collection(db, "stories", storyId, "map_pins"), (snap) =>
        setMapPins(
          snap.docs.map((d) => ({
            id: d.id,
            x: Number(d.data().x || 0.5),
            y: Number(d.data().y || 0.5),
            title: String(d.data().title || ""),
            description: String(d.data().description || ""),
            type: String(d.data().type || "default"),
          }))
        )
      ),
      onSnapshot(collection(db, "stories", storyId, "family_trees"), (snap) =>
        setTrees(
          snap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().name || "Soy Ağacı"),
          }))
        )
      ),
    ];
    return () => unsubs.forEach((u) => u());
  }, [storyId]);

  useEffect(() => {
    if (!charactersLoaded || syncedCharsRef.current || mainCharacters.length === 0) {
      return;
    }
    syncedCharsRef.current = true;
    const existing = new Set(characters.map((c) => c.name.trim().toLowerCase()));
    const missing = mainCharacters
      .map((n) => n.trim())
      .filter((n) => n && !existing.has(n.toLowerCase()));
    if (missing.length === 0) return;

    Promise.all(
      missing.map((name) =>
        addDoc(collection(db, "stories", storyId, "characters"), {
          name,
          role: "Ana Karakter",
          description: "",
          status: "alive",
          imageUrl: "",
          isHidden: false,
          createdAt: serverTimestamp(),
        }).catch(() => {})
      )
    );
  }, [charactersLoaded, characters, mainCharacters, storyId]);

  const clearInputs = () => {
    setF1("");
    setF2("");
    setF3("");
  };

  const handleAddItem = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!f1.trim()) return;
    if (subTab === "characters") {
      await addDoc(collection(db, "stories", storyId, "characters"), {
        name: f1.trim(),
        role: f2.trim() || "Karakter",
        description: f3.trim(),
        status: "alive",
        createdAt: serverTimestamp(),
      });
    } else if (subTab === "glossary") {
      await addDoc(collection(db, "stories", storyId, "glossary"), {
        term: f1.trim(),
        type: f2.trim() || "Terim",
        definition: f3.trim(),
        createdAt: serverTimestamp(),
      });
    } else if (subTab === "timeline") {
      await addDoc(collection(db, "stories", storyId, "timeline"), {
        title: f1.trim(),
        date: f2.trim(),
        description: f3.trim(),
        order: timeline.length + 1,
        createdAt: serverTimestamp(),
      });
    } else if (subTab === "factions") {
      await addDoc(collection(db, "stories", storyId, "factions"), {
        name: f1.trim(),
        leader: f2.trim(),
        motto: f3.trim(),
        description: f3.trim(),
        power: 50,
        influence: 50,
        members: [],
        color: "#E84A27",
      });
    } else if (subTab === "trees") {
      await addDoc(collection(db, "stories", storyId, "family_trees"), {
        name: f1.trim(),
        createdAt: serverTimestamp(),
      });
    }
    clearInputs();
  };

  const handleMapUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    const url = await uploadCompressedWebImage({
      file,
      storagePath: `story_worlds/${storyId}/map_${Date.now()}.jpg`,
      preset: "banner",
    });
    setMapUrl(url);
    await updateDoc(doc(db, "stories", storyId), { worldMapUrl: url });
  };

  const handleMapClick = async (e: React.MouseEvent<HTMLDivElement>) => {
    if (!f1.trim()) return;
    const rect = e.currentTarget.getBoundingClientRect();
    const x = Number(((e.clientX - rect.left) / rect.width).toFixed(3));
    const y = Number(((e.clientY - rect.top) / rect.height).toFixed(3));
    await addDoc(collection(db, "stories", storyId, "map_pins"), {
      x,
      y,
      title: f1.trim(),
      description: f2.trim(),
      type: "castle",
    });
    clearInputs();
  };

  const removeSubDoc = async (col: string, id: string) => {
    await deleteDoc(doc(db, "stories", storyId, col, id)).catch(() => {});
  };

  return (
    <div className="space-y-5">
      <div className="flex flex-wrap gap-2">
        {[
          { k: "characters", l: `Karakterler (${characters.length})` },
          { k: "glossary", l: `Sözlük (${glossary.length})` },
          { k: "timeline", l: `Zaman Çizelgesi (${timeline.length})` },
          { k: "factions", l: `Topluluk/Fraksiyon (${factions.length})` },
          { k: "map", l: `Dünya Haritası (${mapPins.length})` },
          { k: "trees", l: `Soy Ağaçları (${trees.length})` },
        ].map((t) => (
          <button
            key={t.k}
            type="button"
            onClick={() => {
              setSubTab(t.k as typeof subTab);
              clearInputs();
            }}
            className={`folio-btn !py-1.5 !px-3 !text-xs ${
              subTab === t.k ? "folio-btn-coral" : "folio-btn-outline"
            }`}
          >
            {t.l}
          </button>
        ))}
      </div>

      {subTab !== "map" ? (
        <form onSubmit={handleAddItem} className="folio-bento-elevated p-4 grid grid-cols-1 sm:grid-cols-4 gap-3">
          <input
            type="text"
            required
            value={f1}
            onChange={(e) => setF1(e.target.value)}
            placeholder={
              subTab === "characters"
                ? "Karakter Adı"
                : subTab === "glossary"
                  ? "Terim"
                  : subTab === "timeline"
                    ? "Olay Başlığı"
                    : subTab === "factions"
                      ? "Topluluk / Krallık Adı"
                      : "Soy Ağacı Adı"
            }
            className="h-10 rounded-[10px] border border-border-subtle bg-card px-3 text-sm"
          />
          {subTab !== "trees" && (
            <>
              <input
                type="text"
                value={f2}
                onChange={(e) => setF2(e.target.value)}
                placeholder={
                  subTab === "characters"
                    ? "Rolü (Başrol, Antagonist...)"
                    : subTab === "glossary"
                      ? "Türü (Yer, Büyü...)"
                      : subTab === "timeline"
                        ? "Tarih / Dönem"
                        : "Lider"
                }
                className="h-10 rounded-[10px] border border-border-subtle bg-card px-3 text-sm"
              />
              <input
                type="text"
                value={f3}
                onChange={(e) => setF3(e.target.value)}
                placeholder="Kısa açıklama / slogan..."
                className="h-10 rounded-[10px] border border-border-subtle bg-card px-3 text-sm"
              />
            </>
          )}
          <button type="submit" className="folio-btn folio-btn-coral h-10">
            <Plus className="h-4 w-4" />
            <span>Ekle</span>
          </button>
        </form>
      ) : (
        <div className="folio-bento-elevated p-4 space-y-3">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div className="flex flex-wrap gap-2 flex-1">
              <input
                type="text"
                value={f1}
                onChange={(e) => setF1(e.target.value)}
                placeholder="Pin başlığı yazıp haritaya tıkla..."
                className="h-9 flex-1 min-w-[180px] rounded-[10px] border border-border-subtle bg-card px-3 text-xs"
              />
              <input
                type="text"
                value={f2}
                onChange={(e) => setF2(e.target.value)}
                placeholder="Açıklama..."
                className="h-9 flex-1 min-w-[180px] rounded-[10px] border border-border-subtle bg-card px-3 text-xs"
              />
            </div>
            <label className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer">
              <ImageIcon className="h-3.5 w-3.5" />
              <span>Harita Görseli Yükle</span>
              <input type="file" accept="image/*" onChange={handleMapUpload} className="sr-only" />
            </label>
          </div>

          <div
            onClick={handleMapClick}
            className="relative w-full h-72 rounded-[14px] border border-border-subtle bg-card overflow-hidden cursor-crosshair flex items-center justify-center"
          >
            <SafeImg
              src={mapUrl}
              alt="Dünya Haritası"
              className="h-full w-full object-cover"
              fallback={
                <div className="text-center text-xs text-ink-muted">
                  <Compass className="h-8 w-8 mx-auto mb-1 text-coral" />
                  Harita görseli yükle ve üzerine tıklayarak konum pini ekle.
                </div>
              }
            />
            {mapPins.map((pin) => (
              <div
                key={pin.id}
                style={{ left: `${pin.x * 100}%`, top: `${pin.y * 100}%` }}
                title={`${pin.title}: ${pin.description}`}
                className="absolute -translate-x-1/2 -translate-y-1/2 flex flex-col items-center"
              >
                <span className="folio-badge !bg-coral !text-white !border-transparent shadow">
                  <MapPin className="h-3 w-3" /> {pin.title}
                </span>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Active Entity Lists */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
        {subTab === "characters" &&
          characters.map((c) => (
            <div key={c.id} className="folio-bento p-4 flex justify-between gap-3">
              <div>
                <div className="flex items-center gap-2">
                  <Users className="h-4 w-4 text-coral" />
                  <strong className="text-sm">{c.name}</strong>
                  <span className="folio-badge !text-[10px]">{c.role}</span>
                </div>
                {c.description && <p className="text-xs text-ink-secondary mt-1">{c.description}</p>}
              </div>
              <button
                type="button"
                onClick={() => removeSubDoc("characters", c.id)}
                className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
              >
                <Trash2 className="h-4 w-4" />
              </button>
            </div>
          ))}

        {subTab === "glossary" &&
          glossary.map((g) => (
            <div key={g.id} className="folio-bento p-4 flex justify-between gap-3">
              <div>
                <strong className="text-sm">{g.term}</strong>{" "}
                <span className="folio-badge !text-[10px] ml-1">{g.type}</span>
                <p className="text-xs text-ink-secondary mt-1">{g.definition}</p>
              </div>
              <button
                type="button"
                onClick={() => removeSubDoc("glossary", g.id)}
                className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
              >
                <Trash2 className="h-4 w-4" />
              </button>
            </div>
          ))}

        {subTab === "timeline" &&
          timeline.map((t) => (
            <div key={t.id} className="folio-bento p-4 flex justify-between gap-3">
              <div>
                <span className="folio-badge folio-badge-petrol !text-[10px]">{t.date || `#${t.order}`}</span>
                <div className="font-bold text-sm mt-1">{t.title}</div>
                <p className="text-xs text-ink-secondary">{t.description}</p>
              </div>
              <button
                type="button"
                onClick={() => removeSubDoc("timeline", t.id)}
                className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
              >
                <Trash2 className="h-4 w-4" />
              </button>
            </div>
          ))}

        {subTab === "factions" &&
          factions.map((f) => (
            <div key={f.id} className="folio-bento p-4 flex justify-between gap-3">
              <div>
                <div className="flex items-center gap-2">
                  <Shield className="h-4 w-4 text-coral" />
                  <strong className="text-sm">{f.name}</strong>
                </div>
                {f.leader && <div className="folio-mono text-xs text-ink-muted">Lider: {f.leader}</div>}
                {f.motto && <p className="text-xs text-ink-secondary mt-1">{f.motto}</p>}
              </div>
              <button
                type="button"
                onClick={() => removeSubDoc("factions", f.id)}
                className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
              >
                <Trash2 className="h-4 w-4" />
              </button>
            </div>
          ))}

        {subTab === "trees" &&
          trees.map((tr) => (
            <div key={tr.id} className="folio-bento p-4 flex justify-between items-center">
              <strong className="text-sm">{tr.name}</strong>
              <button
                type="button"
                onClick={() => removeSubDoc("family_trees", tr.id)}
                className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
              >
                <Trash2 className="h-4 w-4" />
              </button>
            </div>
          ))}

        {subTab === "map" &&
          mapPins.map((p) => (
            <div key={p.id} className="folio-bento p-3 flex justify-between items-center text-xs">
              <div>
                <strong>{p.title}</strong> ({Math.round(p.x * 100)}%, {Math.round(p.y * 100)}%)
                {p.description && <span className="text-ink-secondary ml-2">— {p.description}</span>}
              </div>
              <button
                type="button"
                onClick={() => removeSubDoc("map_pins", p.id)}
                className="text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
              >
                <Trash2 className="h-4 w-4" />
              </button>
            </div>
          ))}
      </div>
    </div>
  );
}
