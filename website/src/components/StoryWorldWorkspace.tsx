"use client";

import React, { useEffect, useMemo, useRef, useState } from "react";
import {
  addDoc,
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  updateDoc,
  writeBatch,
} from "firebase/firestore";
import {
  ArrowDown,
  ArrowUp,
  BookOpen,
  Castle,
  Clock,
  Compass,
  Edit3,
  EyeOff,
  GitFork,
  Globe,
  ImagePlus,
  Link2,
  MapPin,
  Plus,
  Search,
  Shield,
  Sparkles,
  Swords,
  Trash2,
  TreePine,
  Upload,
  Users,
  X,
  ZoomIn,
  ZoomOut,
  RotateCcw,
} from "lucide-react";
import { useAuth } from "./AuthProvider";
import { useI18n } from "./LocaleProvider";
import { SafeImg } from "./SafeImg";
import { sanitizeCoverUrl } from "@/lib/content-parser";
import { db } from "@/lib/firebase-client";
import { uploadCompressedWebImage } from "@/lib/image-compression";

type WorldTabKey =
  | "characters"
  | "glossary"
  | "timeline"
  | "map"
  | "family"
  | "factions";

export interface WorldCharacter {
  id: string;
  name: string;
  role: string;
  description: string;
  quote: string;
  firstAppearance: string;
  status: "alive" | "dead" | "missing" | "unknown";
  imageUrl: string;
  isHidden: boolean;
  traits: Record<string, number>;
}

interface WorldGlossaryItem {
  id: string;
  term: string;
  definition: string;
  type: "location" | "term" | "item" | "magic";
}

interface WorldTimelineEvent {
  id: string;
  title: string;
  date: string;
  description: string;
  order: number;
}

interface WorldMapPin {
  id: string;
  x: number;
  y: number;
  title: string;
  description: string;
  type: "default" | "castle" | "city" | "forest" | "dungeon" | "temple";
}

interface WorldFamilyTree {
  id: string;
  name: string;
}

interface WorldFamilyMember {
  id: string;
  name: string;
  parentId: string;
  relationLabel: string;
  order: number;
}

interface WorldCharacterRelation {
  id: string;
  sourceId: string;
  targetId: string;
  type: string;
  label: string;
}

interface WorldFaction {
  id: string;
  name: string;
  motto: string;
  description: string;
  colorHex: string;
  leader: string;
  members: string[];
  power: number;
  influence: number;
}

const FACTION_COLOR_PRESETS = [
  { hex: "#7C3AED", argb: 0xff7c3aed },
  { hex: "#2563EB", argb: 0xff2563eb },
  { hex: "#DC2626", argb: 0xffdc2626 },
  { hex: "#0F766E", argb: 0xff0f766e },
  { hex: "#E84A27", argb: 0xffe84a27 },
  { hex: "#D97706", argb: 0xffd97706 },
  { hex: "#DB2777", argb: 0xffdb2777 },
  { hex: "#16A34A", argb: 0xff16a34a },
];

const PIN_TYPE_META: Record<
  WorldMapPin["type"],
  { key: string; fallback: string; color: string }
> = {
  city: { key: "effectCity", fallback: "City", color: "#2563EB" },
  castle: { key: "worldPinCastle", fallback: "Castle", color: "#E84A27" },
  forest: { key: "bgMusicForest", fallback: "Forest", color: "#16A34A" },
  dungeon: { key: "worldPinDungeon", fallback: "Dungeon", color: "#7C3AED" },
  temple: { key: "worldPinTemple", fallback: "Temple", color: "#D97706" },
  default: { key: "typeLocation", fallback: "Location", color: "#0F766E" },
};

const RELATION_TYPES = [
  { key: "ally", labelKey: "worldRelAlly", fallback: "Ally", color: "#0F766E" },
  { key: "romantic", labelKey: "moodRomantic", fallback: "Romantic", color: "#DB2777" },
  { key: "family", labelKey: "worldRelFamily", fallback: "Family", color: "#D97706" },
  { key: "mentor", labelKey: "worldRelMentor", fallback: "Mentor", color: "#2563EB" },
  { key: "rival", labelKey: "worldRelRival", fallback: "Rival", color: "#EA580C" },
  { key: "enemy", labelKey: "worldRelEnemy", fallback: "Enemy", color: "#DC2626" },
];

function parseColorHex(raw: unknown, fallback = "#7C3AED"): string {
  if (typeof raw === "string") {
    const clean = raw.trim();
    if (/^#[0-9A-Fa-f]{6}$/.test(clean)) return clean;
  }
  if (typeof raw === "number" && Number.isFinite(raw)) {
    const rgb = (Math.floor(raw) & 0xffffff).toString(16).padStart(6, "0");
    return `#${rgb}`;
  }
  return fallback;
}

function hexToArgb32(hex: string): number {
  const clean = hex.replace("#", "").trim();
  if (clean.length !== 6) return 0xff7c3aed;
  return Number.parseInt(`ff${clean}`, 16);
}

function normalizeGlossaryType(raw: unknown): WorldGlossaryItem["type"] {
  const s = String(raw || "").trim().toLowerCase();
  if (["location", "konum", "yer", "mekan"].includes(s)) return "location";
  if (["item", "eşya", "esya", "nesne"].includes(s)) return "item";
  if (["magic", "büyü", "buyu", "güç"].includes(s)) return "magic";
  return "term";
}

function normalizeStatus(raw: unknown): WorldCharacter["status"] {
  const s = String(raw || "alive").trim().toLowerCase();
  if (s === "dead" || s === "ölü" || s === "öldü") return "dead";
  if (s === "missing" || s === "kayıp") return "missing";
  if (s === "unknown" || s === "bilinmiyor") return "unknown";
  return "alive";
}

function normalizePinType(raw: unknown): WorldMapPin["type"] {
  const s = String(raw || "default").trim().toLowerCase();
  if (
    s === "castle" ||
    s === "city" ||
    s === "forest" ||
    s === "dungeon" ||
    s === "temple"
  ) {
    return s;
  }
  return "default";
}

function CharacterRadarSvg({
  traits,
  labels,
}: {
  traits: Record<string, number>;
  labels: Record<string, string>;
}) {
  const axes = [
    { key: "strength", label: labels.strength },
    { key: "intelligence", label: labels.intelligence },
    { key: "charisma", label: labels.charisma },
    { key: "courage", label: labels.courage },
    { key: "magic", label: labels.magic },
  ];
  const size = 220;
  const cx = size / 2;
  const cy = size / 2;
  const r = 68;
  const pt = (idx: number, ratio: number) => {
    const a = (Math.PI * 2 * idx) / axes.length - Math.PI / 2;
    return { x: cx + Math.cos(a) * r * ratio, y: cy + Math.sin(a) * r * ratio };
  };
  const dataPts = axes.map((ax, i) => {
    const v = Math.max(8, Math.min(100, Number(traits[ax.key] ?? 50))) / 100;
    return pt(i, v);
  });
  return (
    <svg viewBox={`0 0 ${size} ${size}`} className="w-full max-w-[220px] mx-auto">
      {[0.25, 0.5, 0.75, 1].map((ring) => (
        <polygon
          key={ring}
          points={axes
            .map((_, i) => {
              const p = pt(i, ring);
              return `${p.x.toFixed(1)},${p.y.toFixed(1)}`;
            })
            .join(" ")}
          fill="none"
          stroke="currentColor"
          strokeOpacity={ring === 1 ? 0.25 : 0.12}
        />
      ))}
      {axes.map((_, i) => {
        const edge = pt(i, 1);
        return (
          <line
            key={i}
            x1={cx}
            y1={cy}
            x2={edge.x}
            y2={edge.y}
            stroke="currentColor"
            strokeOpacity={0.14}
          />
        );
      })}
      <polygon
        points={dataPts.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(" ")}
        fill="rgba(232, 74, 39, 0.22)"
        stroke="#E84A27"
        strokeWidth={2}
      />
      {dataPts.map((p, i) => (
        <circle key={i} cx={p.x} cy={p.y} r={3.5} fill="#E84A27" />
      ))}
      {axes.map((ax, i) => {
        const lp = pt(i, 1.28);
        return (
          <text
            key={ax.key}
            x={lp.x}
            y={lp.y}
            textAnchor="middle"
            dominantBaseline="middle"
            className="fill-current text-[9.5px] font-bold opacity-85"
          >
            {ax.label}
          </text>
        );
      })}
    </svg>
  );
}

function FamilyTreeSvg({
  members,
  canEdit,
  onEditMember,
  onDeleteMember,
}: {
  members: WorldFamilyMember[];
  canEdit: boolean;
  onEditMember: (m: WorldFamilyMember) => void;
  onDeleteMember: (m: WorldFamilyMember) => void;
}) {
  if (members.length === 0) return null;

  const byId = new Map(members.map((m) => [m.id, m]));
  const childrenMap = new Map<string, WorldFamilyMember[]>();
  const roots: WorldFamilyMember[] = [];

  for (const m of members) {
    if (!m.parentId || !byId.has(m.parentId) || m.parentId === m.id) {
      roots.push(m);
    } else {
      const list = childrenMap.get(m.parentId) || [];
      list.push(m);
      childrenMap.set(m.parentId, list);
    }
  }
  if (roots.length === 0) roots.push(members[0]);

  const NODE_W = 148;
  const NODE_H = 56;
  const H_GAP = 28;
  const V_GAP = 64;

  const positioned = new Map<
    string,
    { member: WorldFamilyMember; x: number; y: number; depth: number }
  >();
  let cursorX = 24;

  const layoutSubtree = (
    node: WorldFamilyMember,
    depth: number,
    visited: Set<string>
  ): number => {
    if (visited.has(node.id)) return cursorX;
    visited.add(node.id);
    const kids = (childrenMap.get(node.id) || []).filter((k) => !visited.has(k.id));
    const y = 24 + depth * (NODE_H + V_GAP);
    if (kids.length === 0) {
      const x = cursorX;
      cursorX += NODE_W + H_GAP;
      positioned.set(node.id, { member: node, x, y, depth });
      return x;
    }
    const childXs = kids.map((k) => layoutSubtree(k, depth + 1, visited));
    const centerX = (childXs[0] + childXs[childXs.length - 1]) / 2;
    positioned.set(node.id, { member: node, x: centerX, y, depth });
    return centerX;
  };

  const visited = new Set<string>();
  for (const r of roots) {
    layoutSubtree(r, 0, visited);
  }
  for (const m of members) {
    if (!visited.has(m.id)) layoutSubtree(m, 0, visited);
  }

  const allNodes = Array.from(positioned.values());
  const svgWidth = Math.max(520, ...allNodes.map((n) => n.x + NODE_W + 28));
  const svgHeight = Math.max(200, ...allNodes.map((n) => n.y + NODE_H + 36));

  return (
    <div className="overflow-x-auto rounded-[16px] border border-border-subtle bg-canvas/70 p-3">
      <svg
        width={svgWidth}
        height={svgHeight}
        viewBox={`0 0 ${svgWidth} ${svgHeight}`}
        className="mx-auto block"
      >
        {/* Orthogonal connectors */}
        {allNodes.map((node) => {
          const parentId = node.member.parentId;
          if (!parentId || !positioned.has(parentId)) return null;
          const p = positioned.get(parentId)!;
          const x1 = p.x + NODE_W / 2;
          const y1 = p.y + NODE_H;
          const x2 = node.x + NODE_W / 2;
          const y2 = node.y;
          const midY = y1 + (y2 - y1) / 2;
          return (
            <g key={`edge-${parentId}-${node.member.id}`}>
              <path
                d={`M ${x1} ${y1} L ${x1} ${midY} L ${x2} ${midY} L ${x2} ${y2}`}
                fill="none"
                stroke="#E84A27"
                strokeOpacity={0.55}
                strokeWidth={2}
              />
              {node.member.relationLabel && (
                <g transform={`translate(${(x1 + x2) / 2}, ${midY - 6})`}>
                  <rect
                    x={-36}
                    y={-10}
                    width={72}
                    height={16}
                    rx={8}
                    fill="var(--surface-card)"
                    stroke="var(--border-subtle)"
                  />
                  <text
                    textAnchor="middle"
                    y={1}
                    className="fill-current text-[9px] font-bold opacity-80"
                  >
                    {node.member.relationLabel.slice(0, 12)}
                  </text>
                </g>
              )}
            </g>
          );
        })}

        {/* Member Nodes */}
        {allNodes.map(({ member, x, y, depth }) => {
          const isRoot = depth === 0;
          return (
            <g key={member.id} transform={`translate(${x}, ${y})`}>
              <rect
                width={NODE_W}
                height={NODE_H}
                rx={14}
                fill={isRoot ? "#E84A27" : "var(--surface-card)"}
                stroke={isRoot ? "#E84A27" : "var(--border-subtle)"}
                strokeWidth={1.5}
              />
              <text
                x={NODE_W / 2}
                y={member.relationLabel ? 23 : 32}
                textAnchor="middle"
                fill={isRoot ? "#FFFFFF" : "currentColor"}
                className="text-[12.5px] font-bold"
              >
                {member.name.slice(0, 18)}
              </text>
              {member.relationLabel && (
                <text
                  x={NODE_W / 2}
                  y={41}
                  textAnchor="middle"
                  fill={isRoot ? "rgba(255,255,255,0.85)" : "currentColor"}
                  opacity={isRoot ? 1 : 0.65}
                  className="text-[10px]"
                >
                  {member.relationLabel.slice(0, 20)}
                </text>
              )}
              {canEdit && (
                <g>
                  <circle
                    cx={NODE_W - 26}
                    cy={10}
                    r={8}
                    fill="#2563EB"
                    className="cursor-pointer"
                    onClick={() => onEditMember(member)}
                  />
                  <text
                    x={NODE_W - 26}
                    y={13}
                    textAnchor="middle"
                    fill="#FFF"
                    className="text-[9px] font-bold pointer-events-none"
                  >
                    ✎
                  </text>
                  <circle
                    cx={NODE_W - 8}
                    cy={10}
                    r={8}
                    fill="#DC2626"
                    className="cursor-pointer"
                    onClick={() => onDeleteMember(member)}
                  />
                  <text
                    x={NODE_W - 8}
                    y={13}
                    textAnchor="middle"
                    fill="#FFF"
                    className="text-[9px] font-bold pointer-events-none"
                  >
                    ×
                  </text>
                </g>
              )}
            </g>
          );
        })}
      </svg>
    </div>
  );
}

export interface StoryWorldWorkspaceProps {
  storyId: string;
  storyTitle?: string;
  authorId?: string;
  coAuthorIds?: string[];
  mainCharacters?: string[];
  initialWorldMapUrl?: string;
  mode?: "reader" | "editor";
  onMapUrlChanged?: (url: string) => void;
}

export function StoryWorldWorkspace({
  storyId,
  storyTitle = "",
  authorId = "",
  coAuthorIds = [],
  mainCharacters = [],
  initialWorldMapUrl = "",
  mode = "reader",
  onMapUrlChanged,
}: StoryWorldWorkspaceProps) {
  const { user, profile } = useAuth();
  const { locale, t } = useI18n();

  const isEditorCapable = Boolean(
    user &&
      (mode === "editor" ||
        user.uid === authorId ||
        coAuthorIds.includes(user.uid) ||
        profile?.isAdmin === true ||
        profile?.role === "admin")
  );
  const [editingActive, setEditingActive] = useState(mode === "editor");
  const canEdit = isEditorCapable && editingActive;

  const [activeTab, setActiveTab] = useState<WorldTabKey>("characters");
  const [searchQuery, setSearchQuery] = useState("");
  const [loading, setLoading] = useState(true);
  const [toast, setToast] = useState("");

  // Data state
  const [characters, setCharacters] = useState<WorldCharacter[]>([]);
  const [glossary, setGlossary] = useState<WorldGlossaryItem[]>([]);
  const [timeline, setTimeline] = useState<WorldTimelineEvent[]>([]);
  const [worldMapUrl, setWorldMapUrl] = useState(initialWorldMapUrl);
  const [mapPins, setMapPins] = useState<WorldMapPin[]>([]);
  const [familyTrees, setFamilyTrees] = useState<WorldFamilyTree[]>([]);
  const [selectedTreeId, setSelectedTreeId] = useState<string>("");
  const [treeMembers, setTreeMembers] = useState<WorldFamilyMember[]>([]);
  const [relations, setRelations] = useState<WorldCharacterRelation[]>([]);
  const [factions, setFactions] = useState<WorldFaction[]>([]);

  // Filters & interactive UI state
  const [charStatusFilter, setCharStatusFilter] = useState<string>("all");
  const [glossaryFilter, setGlossaryFilter] = useState<string>("all");
  const [selectedChar, setSelectedChar] = useState<WorldCharacter | null>(null);
  const [selectedPin, setSelectedPin] = useState<WorldMapPin | null>(null);
  const [mapZoom, setMapZoom] = useState(1);
  const [placingPin, setPlacingPin] = useState(false);
  const [uploadingMap, setUploadingMap] = useState(false);
  const mapImgWrapRef = useRef<HTMLDivElement | null>(null);

  // Modals (Add/Edit)
  const [charModal, setCharModal] = useState<{
    open: boolean;
    id?: string;
    name: string;
    role: string;
    description: string;
    quote: string;
    firstAppearance: string;
    status: WorldCharacter["status"];
    imageUrl: string;
    isHidden: boolean;
    traits: Record<string, number>;
    uploading: boolean;
  } | null>(null);

  const [glossaryModal, setGlossaryModal] = useState<{
    id?: string;
    term: string;
    definition: string;
    type: WorldGlossaryItem["type"];
  } | null>(null);

  const [timelineModal, setTimelineModal] = useState<{
    id?: string;
    title: string;
    date: string;
    description: string;
    order: number;
  } | null>(null);

  const [pinModal, setPinModal] = useState<{
    id?: string;
    x: number;
    y: number;
    title: string;
    description: string;
    type: WorldMapPin["type"];
  } | null>(null);

  const [newTreeName, setNewTreeName] = useState("");
  const [memberModal, setMemberModal] = useState<{
    id?: string;
    name: string;
    parentId: string;
    relationLabel: string;
  } | null>(null);

  const [relationDraft, setRelationDraft] = useState({
    sourceId: "",
    targetId: "",
    type: "ally",
    label: "",
  });

  const [factionModal, setFactionModal] = useState<{
    id?: string;
    name: string;
    motto: string;
    description: string;
    colorHex: string;
    leader: string;
    members: string[];
    power: number;
    influence: number;
  } | null>(null);

  const flash = (msg: string) => {
    setToast(msg);
    setTimeout(() => setToast(""), 2800);
  };

  useEffect(() => {
    let cancelled = false;

    const loadAll = async () => {
      await Promise.resolve();
      if (cancelled) return;
      setLoading(true);
      return Promise.all([
      getDoc(doc(db, "stories", storyId)).catch(() => null),
      getDocs(query(collection(db, "stories", storyId, "characters"), limit(120))).catch(() => null),
      getDocs(query(collection(db, "stories", storyId, "glossary"), limit(150))).catch(() => null),
      getDocs(
        query(
          collection(db, "stories", storyId, "timeline"),
          orderBy("order", "asc"),
          limit(100)
        )
      )
        .catch(() =>
          getDocs(query(collection(db, "stories", storyId, "timeline"), limit(100)))
        )
        .catch(() => null),
      getDocs(query(collection(db, "stories", storyId, "map_pins"), limit(100))).catch(() => null),
      getDocs(query(collection(db, "stories", storyId, "family_trees"), limit(30))).catch(() => null),
      getDocs(query(collection(db, "stories", storyId, "character_relations"), limit(100))).catch(() => null),
      getDocs(query(collection(db, "stories", storyId, "factions"), limit(60))).catch(() => null),
    ]).then(
      ([
        storySnap,
        charSnap,
        glossSnap,
        timeSnap,
        pinSnap,
        treeSnap,
        relSnap,
        facSnap,
      ]) => {
        if (cancelled) return;
        if (storySnap?.exists()) {
          const wUrl = sanitizeCoverUrl(storySnap.data()?.worldMapUrl);
          if (wUrl) setWorldMapUrl(wUrl);
        }
        if (charSnap) {
          setCharacters(
            charSnap.docs.map((d) => {
              const data = d.data() as Record<string, unknown>;
              const rawTraits =
                data.traits && typeof data.traits === "object"
                  ? (data.traits as Record<string, unknown>)
                  : {};
              return {
                id: d.id,
                name: String(data.name || ""),
                role: String(data.role || ""),
                description: String(data.description || data.bio || ""),
                quote: String(data.quote || ""),
                firstAppearance: String(data.firstAppearance || ""),
                status: normalizeStatus(data.status),
                imageUrl: sanitizeCoverUrl(data.imageUrl),
                isHidden: data.isHidden === true,
                traits: {
                  strength: Number(rawTraits.strength ?? 50) || 50,
                  intelligence: Number(rawTraits.intelligence ?? 50) || 50,
                  charisma: Number(rawTraits.charisma ?? 50) || 50,
                  courage: Number(rawTraits.courage ?? 50) || 50,
                  magic: Number(rawTraits.magic ?? 50) || 50,
                },
              };
            })
          );
        }
        if (glossSnap) {
          setGlossary(
            glossSnap.docs
              .map((d) => {
                const data = d.data() as Record<string, unknown>;
                return {
                  id: d.id,
                  term: String(data.term || ""),
                  definition: String(data.definition || ""),
                  type: normalizeGlossaryType(data.type),
                };
              })
              .sort((a, b) => a.term.localeCompare(b.term, locale))
          );
        }
        if (timeSnap) {
          setTimeline(
            timeSnap.docs
              .map((d, idx) => {
                const data = d.data() as Record<string, unknown>;
                return {
                  id: d.id,
                  title: String(data.title || ""),
                  date: String(data.date || ""),
                  description: String(data.description || ""),
                  order: Number(data.order ?? idx) || idx,
                };
              })
              .sort((a, b) => a.order - b.order)
          );
        }
        if (pinSnap) {
          setMapPins(
            pinSnap.docs.map((d) => {
              const data = d.data() as Record<string, unknown>;
              const rawX = Number(data.x ?? 0.5);
              const rawY = Number(data.y ?? 0.5);
              return {
                id: d.id,
                x: rawX > 1 ? Math.min(0.95, Math.max(0.05, rawX / 400)) : Math.min(0.98, Math.max(0.02, rawX)),
                y: rawY > 1 ? Math.min(0.95, Math.max(0.05, rawY / 400)) : Math.min(0.98, Math.max(0.02, rawY)),
                title: String(data.title || ""),
                description: String(data.description || ""),
                type: normalizePinType(data.type),
              };
            })
          );
        }
        if (treeSnap) {
          const loadedTrees = treeSnap.docs.map((d) => ({
            id: d.id,
            name: String(d.data().name || t("webWorldFamilyTreeDefault", "Family Tree")),
          }));
          setFamilyTrees(loadedTrees);
          if (loadedTrees.length > 0) {
            setSelectedTreeId((prev) => prev || loadedTrees[0].id);
          }
        }
        if (relSnap) {
          setRelations(
            relSnap.docs.map((d) => {
              const data = d.data() as Record<string, unknown>;
              return {
                id: d.id,
                sourceId: String(data.sourceId || ""),
                targetId: String(data.targetId || ""),
                type: String(data.type || "ally"),
                label: String(data.label || ""),
              };
            })
          );
        }
        if (facSnap) {
          setFactions(
            facSnap.docs.map((d) => {
              const data = d.data() as Record<string, unknown>;
              return {
                id: d.id,
                name: String(data.name || ""),
                motto: String(data.motto || ""),
                description: String(data.description || ""),
                colorHex: parseColorHex(data.color),
                leader: String(data.leader || ""),
                members: Array.isArray(data.members)
                  ? data.members.map(String).filter(Boolean)
                  : [],
                power: Number(data.power ?? 50) || 50,
                influence: Number(data.influence ?? 50) || 50,
              };
            })
          );
        }
        setLoading(false);
      }
    );
    };
    void loadAll();

    return () => {
      cancelled = true;
    };
  }, [storyId, locale, t]);

  // Load selected family tree's members
  useEffect(() => {
    if (!selectedTreeId) {
      const id = window.setTimeout(() => setTreeMembers([]), 0);
      return () => window.clearTimeout(id);
    }
    let cancelled = false;
    getDocs(
      query(
        collection(db, "stories", storyId, "family_trees", selectedTreeId, "members"),
        limit(120)
      )
    )
      .then((snap) => {
        if (cancelled) return;
        setTreeMembers(
          snap.docs
            .map((d, idx) => {
              const data = d.data() as Record<string, unknown>;
              return {
                id: d.id,
                name: String(data.name || ""),
                parentId: String(data.parentId || ""),
                relationLabel: String(data.relationLabel || ""),
                order: Number(data.order ?? idx) || idx,
              };
            })
            .sort((a, b) => a.order - b.order)
        );
      })
      .catch(() => {});
    return () => {
      cancelled = true;
    };
  }, [storyId, selectedTreeId]);

  const visibleCharacters = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    return characters.filter((c) => {
      if (!canEdit && c.isHidden) return false;
      if (charStatusFilter !== "all" && c.status !== charStatusFilter) return false;
      if (
        q &&
        !c.name.toLowerCase().includes(q) &&
        !c.role.toLowerCase().includes(q) &&
        !c.description.toLowerCase().includes(q)
      ) {
        return false;
      }
      return true;
    });
  }, [characters, canEdit, charStatusFilter, searchQuery]);

  const filteredGlossary = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    return glossary.filter((g) => {
      if (glossaryFilter !== "all" && g.type !== glossaryFilter) return false;
      if (
        q &&
        !g.term.toLowerCase().includes(q) &&
        !g.definition.toLowerCase().includes(q)
      ) {
        return false;
      }
      return true;
    });
  }, [glossary, glossaryFilter, searchQuery]);

  const filteredTimeline = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return timeline;
    return timeline.filter(
      (ev) =>
        ev.title.toLowerCase().includes(q) ||
        ev.date.toLowerCase().includes(q) ||
        ev.description.toLowerCase().includes(q)
    );
  }, [timeline, searchQuery]);

  const totalItemsCount =
    (canEdit ? characters.length : characters.filter((c) => !c.isHidden).length) +
    glossary.length +
    timeline.length +
    mapPins.length +
    (worldMapUrl ? 1 : 0) +
    familyTrees.length +
    relations.length +
    factions.length;

  const charById = useMemo(
    () => new Map(characters.map((c) => [c.id, c])),
    [characters]
  );

  // ── CRUD Handlers ──

  const handleImportMainCharacters = async () => {
    if (!canEdit || mainCharacters.length === 0) return;
    const existingNames = new Set(characters.map((c) => c.name.trim().toLowerCase()));
    const toAdd = mainCharacters.filter(
      (name) => name.trim() && !existingNames.has(name.trim().toLowerCase())
    );
    if (toAdd.length === 0) {
      flash(t("worldAllMainCharsImported", "All main characters already imported."));
      return;
    }
    const defaultRole = t("webMainCharacterRole", "Main Character");
    const created: WorldCharacter[] = [];
    for (const name of toAdd) {
      const ref = await addDoc(collection(db, "stories", storyId, "characters"), {
        name: name.trim(),
        role: defaultRole,
        description: "",
        quote: "",
        firstAppearance: "",
        status: "alive",
        imageUrl: "",
        isHidden: false,
        traits: { strength: 50, intelligence: 50, charisma: 50, courage: 50, magic: 50 },
        createdAt: serverTimestamp(),
      });
      created.push({
        id: ref.id,
        name: name.trim(),
        role: defaultRole,
        description: "",
        quote: "",
        firstAppearance: "",
        status: "alive",
        imageUrl: "",
        isHidden: false,
        traits: { strength: 50, intelligence: 50, charisma: 50, courage: 50, magic: 50 },
      });
    }
    setCharacters((prev) => [...prev, ...created]);
    flash(
      t("worldImportedMainCharsCount", "Imported {count} main characters.", {
        count: created.length,
      })
    );
  };

  const handleSaveCharacter = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!charModal || !charModal.name.trim()) return;
    const payload = {
      name: charModal.name.trim(),
      role: charModal.role.trim(),
      description: charModal.description.trim(),
      quote: charModal.quote.trim(),
      firstAppearance: charModal.firstAppearance.trim(),
      status: charModal.status,
      imageUrl: charModal.imageUrl.trim(),
      isHidden: charModal.isHidden,
      traits: charModal.traits,
      updatedAt: serverTimestamp(),
    };
    if (charModal.id) {
      await updateDoc(doc(db, "stories", storyId, "characters", charModal.id), payload);
      setCharacters((prev) =>
        prev.map((c) =>
          c.id === charModal.id ? { ...c, ...payload, id: charModal.id! } : c
        )
      );
      flash(t("worldCharUpdated", "Character updated."));
    } else {
      const ref = await addDoc(collection(db, "stories", storyId, "characters"), {
        ...payload,
        createdAt: serverTimestamp(),
      });
      setCharacters((prev) => [...prev, { ...payload, id: ref.id }]);
      flash(t("worldCharAdded", "Character added."));
    }
    setCharModal(null);
  };

  const handleDeleteCharacter = async (id: string) => {
    await deleteDoc(doc(db, "stories", storyId, "characters", id));
    setCharacters((prev) => prev.filter((c) => c.id !== id));
    if (selectedChar?.id === id) setSelectedChar(null);
  };

  const handleSaveGlossary = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!glossaryModal || !glossaryModal.term.trim()) return;
    const payload = {
      term: glossaryModal.term.trim(),
      definition: glossaryModal.definition.trim(),
      type: glossaryModal.type,
    };
    if (glossaryModal.id) {
      await updateDoc(doc(db, "stories", storyId, "glossary", glossaryModal.id), payload);
      setGlossary((prev) =>
        prev
          .map((g) => (g.id === glossaryModal.id ? { ...g, ...payload } : g))
          .sort((a, b) => a.term.localeCompare(b.term, locale))
      );
    } else {
      const ref = await addDoc(collection(db, "stories", storyId, "glossary"), {
        ...payload,
        createdAt: serverTimestamp(),
      });
      setGlossary((prev) =>
        [...prev, { id: ref.id, ...payload }].sort((a, b) =>
          a.term.localeCompare(b.term, locale)
        )
      );
    }
    setGlossaryModal(null);
    flash(t("worldGlossarySaved", "Glossary entry saved."));
  };

  const handleSaveTimeline = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!timelineModal || !timelineModal.title.trim()) return;
    const payload = {
      title: timelineModal.title.trim(),
      date: timelineModal.date.trim(),
      description: timelineModal.description.trim(),
      order: timelineModal.order,
    };
    if (timelineModal.id) {
      await updateDoc(doc(db, "stories", storyId, "timeline", timelineModal.id), payload);
      setTimeline((prev) =>
        prev
          .map((ev) => (ev.id === timelineModal.id ? { ...ev, ...payload } : ev))
          .sort((a, b) => a.order - b.order)
      );
    } else {
      const ref = await addDoc(collection(db, "stories", storyId, "timeline"), {
        ...payload,
        createdAt: serverTimestamp(),
      });
      setTimeline((prev) =>
        [...prev, { id: ref.id, ...payload }].sort((a, b) => a.order - b.order)
      );
    }
    setTimelineModal(null);
    flash(t("worldTimelineSaved", "Timeline event saved."));
  };

  const handleMoveTimeline = async (idx: number, dir: -1 | 1) => {
    const target = idx + dir;
    if (target < 0 || target >= timeline.length) return;
    const copy = [...timeline];
    const [item] = copy.splice(idx, 1);
    copy.splice(target, 0, item);
    const reindexed = copy.map((ev, i) => ({ ...ev, order: i }));
    setTimeline(reindexed);
    const batch = writeBatch(db);
    reindexed.forEach((ev) => {
      batch.update(doc(db, "stories", storyId, "timeline", ev.id), { order: ev.order });
    });
    await batch.commit().catch(() => {});
  };

  const handleUploadWorldMap = async (file: File) => {
    if (!user) return;
    setUploadingMap(true);
    try {
      const url = await uploadCompressedWebImage({
        file,
        storagePath: `story_worlds/${storyId}/map/${user.uid}_${Date.now()}.jpg`,
        preset: "cover",
      });
      await updateDoc(doc(db, "stories", storyId), {
        worldMapUrl: url,
        updatedAt: serverTimestamp(),
      });
      setWorldMapUrl(url);
      onMapUrlChanged?.(url);
      flash(t("worldMapUploaded", "World map uploaded!"));
    } catch {
      flash(t("worldMapUploadFailed", "Map upload failed."));
    } finally {
      setUploadingMap(false);
    }
  };

  const handleMapClick = (e: React.MouseEvent<HTMLDivElement>) => {
    if (!canEdit || !placingPin || !mapImgWrapRef.current) return;
    const rect = mapImgWrapRef.current.getBoundingClientRect();
    if (rect.width <= 0 || rect.height <= 0) return;
    const nx = Math.min(0.98, Math.max(0.02, (e.clientX - rect.left) / rect.width));
    const ny = Math.min(0.98, Math.max(0.02, (e.clientY - rect.top) / rect.height));
    setPlacingPin(false);
    setPinModal({
      x: nx,
      y: ny,
      title: "",
      description: "",
      type: "city",
    });
  };

  const handleSavePin = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!pinModal || !pinModal.title.trim()) return;
    const payload = {
      x: pinModal.x,
      y: pinModal.y,
      title: pinModal.title.trim(),
      description: pinModal.description.trim(),
      type: pinModal.type,
    };
    if (pinModal.id) {
      await updateDoc(doc(db, "stories", storyId, "map_pins", pinModal.id), payload);
      setMapPins((prev) =>
        prev.map((p) => (p.id === pinModal.id ? { ...p, ...payload } : p))
      );
      if (selectedPin?.id === pinModal.id) {
        setSelectedPin({ id: pinModal.id, ...payload });
      }
    } else {
      const ref = await addDoc(collection(db, "stories", storyId, "map_pins"), payload);
      const created = { id: ref.id, ...payload };
      setMapPins((prev) => [...prev, created]);
      setSelectedPin(created);
    }
    setPinModal(null);
    flash(t("worldMapPinSaved", "Map pin saved."));
  };

  const handleCreateTree = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!newTreeName.trim()) return;
    const ref = await addDoc(collection(db, "stories", storyId, "family_trees"), {
      name: newTreeName.trim(),
      createdAt: serverTimestamp(),
    });
    const created = { id: ref.id, name: newTreeName.trim() };
    setFamilyTrees((prev) => [...prev, created]);
    setSelectedTreeId(ref.id);
    setNewTreeName("");
    flash(t("worldFamilyTreeCreated", "Family tree created."));
  };

  const handleDeleteTree = async (treeId: string) => {
    const membersSnap = await getDocs(
      collection(db, "stories", storyId, "family_trees", treeId, "members")
    );
    const batch = writeBatch(db);
    membersSnap.docs.forEach((d) => batch.delete(d.ref));
    batch.delete(doc(db, "stories", storyId, "family_trees", treeId));
    await batch.commit();
    const remaining = familyTrees.filter((tr) => tr.id !== treeId);
    setFamilyTrees(remaining);
    setSelectedTreeId(remaining[0]?.id || "");
  };

  const handleSaveMember = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!selectedTreeId || !memberModal || !memberModal.name.trim()) return;
    const payload = {
      name: memberModal.name.trim(),
      parentId: memberModal.parentId || "",
      relationLabel: memberModal.relationLabel.trim(),
      order: treeMembers.length,
    };
    const membersCol = collection(
      db,
      "stories",
      storyId,
      "family_trees",
      selectedTreeId,
      "members"
    );
    if (memberModal.id) {
      await updateDoc(doc(membersCol, memberModal.id), {
        name: payload.name,
        parentId: payload.parentId,
        relationLabel: payload.relationLabel,
      });
      setTreeMembers((prev) =>
        prev.map((m) =>
          m.id === memberModal.id
            ? { ...m, name: payload.name, parentId: payload.parentId, relationLabel: payload.relationLabel }
            : m
        )
      );
    } else {
      const ref = await addDoc(membersCol, payload);
      setTreeMembers((prev) => [...prev, { id: ref.id, ...payload }]);
    }
    setMemberModal(null);
  };

  const handleDeleteMember = async (m: WorldFamilyMember) => {
    if (!selectedTreeId) return;
    await deleteDoc(
      doc(db, "stories", storyId, "family_trees", selectedTreeId, "members", m.id)
    );
    setTreeMembers((prev) => prev.filter((x) => x.id !== m.id));
  };

  const handleAddRelation = async (e: React.FormEvent) => {
    e.preventDefault();
    if (
      !relationDraft.sourceId ||
      !relationDraft.targetId ||
      relationDraft.sourceId === relationDraft.targetId
    ) {
      return;
    }
    const payload = {
      sourceId: relationDraft.sourceId,
      targetId: relationDraft.targetId,
      type: relationDraft.type,
      label: relationDraft.label.trim(),
      createdAt: serverTimestamp(),
    };
    const ref = await addDoc(
      collection(db, "stories", storyId, "character_relations"),
      payload
    );
    setRelations((prev) => [
      ...prev,
      {
        id: ref.id,
        sourceId: payload.sourceId,
        targetId: payload.targetId,
        type: payload.type,
        label: payload.label,
      },
    ]);
    setRelationDraft({ sourceId: "", targetId: "", type: "ally", label: "" });
  };

  const handleSaveFaction = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!factionModal || !factionModal.name.trim()) return;
    const payload = {
      name: factionModal.name.trim(),
      motto: factionModal.motto.trim(),
      description: factionModal.description.trim(),
      color: hexToArgb32(factionModal.colorHex),
      leader: factionModal.leader || null,
      members: factionModal.members,
      power: factionModal.power,
      influence: factionModal.influence,
    };
    if (factionModal.id) {
      await updateDoc(doc(db, "stories", storyId, "factions", factionModal.id), payload);
      setFactions((prev) =>
        prev.map((f) =>
          f.id === factionModal.id
            ? {
                ...f,
                name: payload.name,
                motto: payload.motto,
                description: payload.description,
                colorHex: factionModal.colorHex,
                leader: factionModal.leader,
                members: payload.members,
                power: payload.power,
                influence: payload.influence,
              }
            : f
        )
      );
    } else {
      const ref = await addDoc(collection(db, "stories", storyId, "factions"), {
        ...payload,
        createdAt: serverTimestamp(),
      });
      setFactions((prev) => [
        ...prev,
        {
          id: ref.id,
          name: payload.name,
          motto: payload.motto,
          description: payload.description,
          colorHex: factionModal.colorHex,
          leader: factionModal.leader,
          members: payload.members,
          power: payload.power,
          influence: payload.influence,
        },
      ]);
    }
    setFactionModal(null);
    flash(t("worldFactionSaved", "Faction saved."));
  };

  const tabs: Array<{
    key: WorldTabKey;
    label: string;
    count: number;
    icon: React.ReactNode;
  }> = [
    {
      key: "characters",
      label: t("charactersTab", "Characters"),
      count: canEdit
        ? characters.length
        : characters.filter((c) => !c.isHidden).length,
      icon: <Users className="h-3.5 w-3.5" />,
    },
    {
      key: "glossary",
      label: t("glossaryTab", "Glossary"),
      count: glossary.length,
      icon: <BookOpen className="h-3.5 w-3.5" />,
    },
    {
      key: "timeline",
      label: t("timeline", "Timeline"),
      count: timeline.length,
      icon: <Clock className="h-3.5 w-3.5" />,
    },
    {
      key: "map",
      label: t("worldMap", "World Map"),
      count: mapPins.length,
      icon: <Compass className="h-3.5 w-3.5" />,
    },
    {
      key: "family",
      label: t("worldFamilyRelationsTab", "Family Tree & Relations"),
      count: familyTrees.length + relations.length,
      icon: <GitFork className="h-3.5 w-3.5" />,
    },
    {
      key: "factions",
      label: t("webFactions", "Factions"),
      count: factions.length,
      icon: <Shield className="h-3.5 w-3.5" />,
    },
  ];

  const statusBadge = (status: WorldCharacter["status"]) => {
    const map = {
      alive: {
        label: t("statusAlive", "Alive"),
        cls: "bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border-emerald-500/35",
      },
      dead: {
        label: t("worldStatusDeceased", "Deceased"),
        cls: "bg-red-500/15 text-red-700 dark:text-red-300 border-red-500/35",
      },
      missing: {
        label: t("statusMissing", "Missing"),
        cls: "bg-amber-500/15 text-amber-700 dark:text-amber-300 border-amber-500/35",
      },
      unknown: {
        label: t("statusUnknown", "Unknown"),
        cls: "bg-slate-500/15 text-slate-700 dark:text-slate-300 border-slate-500/35",
      },
    };
    return map[status];
  };

  const glossaryTypeLabel = (tp: WorldGlossaryItem["type"]) => {
    if (tp === "location") return t("typeLocation", "Location");
    if (tp === "item") return t("typeItem", "Item");
    if (tp === "magic") return t("typeMagic", "Magic");
    return t("typeTerm", "Term");
  };

  return (
    <section
      id="story-world-section"
      className="folio-bento overflow-hidden border-[var(--petrol-teal)]/35"
    >
      {/* Editorial Story World Header Banner */}
      <div className="bg-[var(--contrast-block)] text-[var(--contrast-ink)] px-6 py-5 flex flex-wrap items-center justify-between gap-4">
        <div className="space-y-1">
          <div className="flex items-center gap-2">
            <span className="inline-flex items-center gap-1.5 rounded-full bg-[#E84A27]/20 border border-[#E84A27]/45 px-2.5 py-0.5 folio-mono text-[10px] font-bold uppercase tracking-wider text-[#FF8A65]">
              <Globe className="h-3 w-3" />
              {t("storyWorldTitle", "Story World")}
            </span>
            <span className="folio-mono text-[11px] opacity-70">
              {t("worldEntriesCount", "{count} entries", { count: totalItemsCount })}
            </span>
          </div>
          <h2 className="folio-display text-xl sm:text-2xl font-bold">
            {storyTitle
              ? t("worldBibleTitleWithStory", "{title} — Lore & World Bible", {
                  title: storyTitle,
                })
              : t("worldBibleDefaultTitle", "World Bible & Atlas")}
          </h2>
        </div>

        <div className="flex flex-wrap items-center gap-2">
          <div className="relative">
            <Search className="h-3.5 w-3.5 absolute left-3 top-1/2 -translate-y-1/2 opacity-60" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder={t("worldSearchPlaceholder", "Search world...")}
              className="h-9 w-44 sm:w-56 rounded-full border border-white/15 bg-white/10 pl-8 pr-3 text-xs text-white placeholder:text-white/55 focus:outline-none focus:border-[#E84A27]"
            />
          </div>
          {isEditorCapable && mode === "reader" && (
            <button
              type="button"
              onClick={() => setEditingActive((v) => !v)}
              className={`folio-btn !py-1.5 !px-3.5 !text-xs cursor-pointer ${
                editingActive
                  ? "folio-btn-coral"
                  : "!bg-white/12 !text-white !border-white/25 hover:!bg-white/20"
              }`}
            >
              <Edit3 className="h-3.5 w-3.5" />
              <span>
                {editingActive
                  ? t("worldReaderViewBtn", "Reader View")
                  : t("worldEditWorldBtn", "Edit World")}
              </span>
            </button>
          )}
        </div>
      </div>

      {toast && (
        <div className="bg-emerald-600/15 border-b border-emerald-500/30 px-6 py-2 text-xs font-semibold text-emerald-700 dark:text-emerald-300">
          {toast}
        </div>
      )}

      {/* 6-Tab Navigation */}
      <div className="border-b border-border-subtle bg-elevated/50 px-4 py-2.5 flex flex-wrap gap-1.5">
        {tabs.map((tb) => {
          const active = activeTab === tb.key;
          return (
            <button
              key={tb.key}
              type="button"
              onClick={() => setActiveTab(tb.key)}
              className={`folio-mono inline-flex items-center gap-1.5 rounded-[10px] px-3 py-2 text-[11px] font-bold transition-colors cursor-pointer ${
                active
                  ? "bg-[var(--contrast-block)] text-[var(--contrast-ink)] shadow-sm"
                  : "text-ink-secondary hover:bg-card hover:text-ink-primary"
              }`}
            >
              {tb.icon}
              <span>{tb.label}</span>
              <span
                className={`rounded-full px-1.5 py-0.5 text-[10px] ${
                  active ? "bg-white/15" : "bg-canvas text-ink-muted"
                }`}
              >
                {tb.count}
              </span>
            </button>
          );
        })}
      </div>

      {/* Tab Body */}
      <div className="p-5 sm:p-6">
        {loading ? (
          <div className="py-12 text-center text-sm text-ink-muted">
            {t("loading", "Yükleniyor...")}
          </div>
        ) : (
          <>
            {/* ── TAB 1: CHARACTERS ── */}
            {activeTab === "characters" && (
              <div className="space-y-5">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <div className="flex flex-wrap gap-1.5">
                    {(["all", "alive", "dead", "missing", "unknown"] as const).map(
                      (st) => (
                        <button
                          key={st}
                          type="button"
                          onClick={() => setCharStatusFilter(st)}
                          className={`rounded-full border px-3 py-1 text-xs font-semibold cursor-pointer transition-colors ${
                            charStatusFilter === st
                              ? "border-coral bg-[#E84A27]/12 text-coral"
                              : "border-border-subtle bg-canvas text-ink-secondary hover:border-coral/40"
                          }`}
                        >
                          {st === "all"
                            ? t("all", "All")
                            : statusBadge(st).label}
                        </button>
                      )
                    )}
                  </div>

                  {canEdit && (
                    <div className="flex flex-wrap gap-2">
                      {mainCharacters.length > 0 && (
                        <button
                          type="button"
                          onClick={handleImportMainCharacters}
                          className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer"
                        >
                          <Sparkles className="h-3.5 w-3.5 text-coral" />
                          <span>
                            {t("worldImportMainCharsBtn", "Import Main Characters")}
                          </span>
                        </button>
                      )}
                      <button
                        type="button"
                        onClick={() =>
                          setCharModal({
                            open: true,
                            name: "",
                            role: "",
                            description: "",
                            quote: "",
                            firstAppearance: "",
                            status: "alive",
                            imageUrl: "",
                            isHidden: false,
                            traits: {
                              strength: 50,
                              intelligence: 50,
                              charisma: 50,
                              courage: 50,
                              magic: 50,
                            },
                            uploading: false,
                          })
                        }
                        className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
                      >
                        <Plus className="h-3.5 w-3.5" />
                        <span>{t("addCharacter", "Add Character")}</span>
                      </button>
                    </div>
                  )}
                </div>

                {visibleCharacters.length === 0 ? (
                  <div className="rounded-[16px] border border-dashed border-border-subtle p-10 text-center space-y-2">
                    <Users className="h-8 w-8 mx-auto text-ink-muted" />
                    <p className="text-sm text-ink-muted">
                      {t("worldNoCharsEmpty", "No character dossiers added yet.")}
                    </p>
                  </div>
                ) : (
                  <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                    {visibleCharacters.map((c) => {
                      const sb = statusBadge(c.status);
                      return (
                        <div
                          key={c.id}
                          onClick={() => setSelectedChar(c)}
                          className="group rounded-[18px] border border-border-subtle bg-canvas p-4 hover:border-coral transition-all cursor-pointer flex flex-col justify-between gap-3"
                        >
                          <div className="flex items-start gap-3.5">
                            <div className="h-16 w-16 rounded-[14px] overflow-hidden border border-border-subtle bg-gradient-to-br from-[#141413] to-[#E84A27]/70 shrink-0 flex items-center justify-center text-white font-bold text-xl">
                              <SafeImg
                                src={c.imageUrl}
                                alt={c.name}
                                className="h-full w-full object-cover"
                                fallback={c.name.slice(0, 1).toUpperCase() || "?"}
                              />
                            </div>
                            <div className="min-w-0 flex-1 space-y-1">
                              <div className="flex items-center gap-1.5 flex-wrap">
                                <h3 className="folio-display font-bold text-base truncate">
                                  {c.name}
                                </h3>
                                {c.isHidden && (
                                  <span className="inline-flex items-center gap-0.5 rounded-full bg-amber-500/15 px-1.5 py-0.5 text-[9.5px] font-bold text-amber-600">
                                    <EyeOff className="h-2.5 w-2.5" />
                                    {t("worldHiddenBadge", "Hidden")}
                                  </span>
                                )}
                              </div>
                              {c.role && (
                                <div className="text-xs font-semibold text-coral truncate">
                                  {c.role}
                                </div>
                              )}
                              <span
                                className={`inline-block rounded-full border px-2 py-0.5 folio-mono text-[9.5px] font-bold ${sb.cls}`}
                              >
                                {sb.label}
                              </span>
                            </div>
                          </div>

                          {c.quote && (
                            <p className="text-xs italic text-ink-secondary border-l-2 border-coral/50 pl-2.5 line-clamp-2">
                              “{c.quote}”
                            </p>
                          )}
                          {c.description && (
                            <p className="text-xs text-ink-secondary line-clamp-2 leading-relaxed">
                              {c.description}
                            </p>
                          )}

                          {canEdit && (
                            <div
                              className="flex justify-end gap-1.5 pt-2 border-t border-border-subtle"
                              onClick={(e) => e.stopPropagation()}
                            >
                              <button
                                type="button"
                                onClick={() =>
                                  setCharModal({
                                    open: true,
                                    id: c.id,
                                    name: c.name,
                                    role: c.role,
                                    description: c.description,
                                    quote: c.quote,
                                    firstAppearance: c.firstAppearance,
                                    status: c.status,
                                    imageUrl: c.imageUrl,
                                    isHidden: c.isHidden,
                                    traits: { ...c.traits },
                                    uploading: false,
                                  })
                                }
                                className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-[11px] cursor-pointer"
                              >
                                <Edit3 className="h-3 w-3" />
                                <span>{t("edit", "Edit")}</span>
                              </button>
                              <button
                                type="button"
                                onClick={() => handleDeleteCharacter(c.id)}
                                className="rounded-[9px] border border-border-subtle p-1.5 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                              >
                                <Trash2 className="h-3.5 w-3.5" />
                              </button>
                            </div>
                          )}
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>
            )}

            {/* ── TAB 2: GLOSSARY ── */}
            {activeTab === "glossary" && (
              <div className="space-y-5">
                <div className="flex flex-wrap items-center justify-between gap-3">
                  <div className="flex flex-wrap gap-1.5">
                    {(["all", "location", "term", "item", "magic"] as const).map(
                      (tp) => (
                        <button
                          key={tp}
                          type="button"
                          onClick={() => setGlossaryFilter(tp)}
                          className={`rounded-full border px-3 py-1 text-xs font-semibold cursor-pointer transition-colors ${
                            glossaryFilter === tp
                              ? "border-coral bg-[#E84A27]/12 text-coral"
                              : "border-border-subtle bg-canvas text-ink-secondary"
                          }`}
                        >
                          {tp === "all" ? t("all", "All") : glossaryTypeLabel(tp)}
                        </button>
                      )
                    )}
                  </div>
                  {canEdit && (
                    <button
                      type="button"
                      onClick={() =>
                        setGlossaryModal({ term: "", definition: "", type: "term" })
                      }
                      className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
                    >
                      <Plus className="h-3.5 w-3.5" />
                      <span>{t("worldAddTermBtn", "Add Term")}</span>
                    </button>
                  )}
                </div>

                {filteredGlossary.length === 0 ? (
                  <div className="rounded-[16px] border border-dashed border-border-subtle p-10 text-center text-sm text-ink-muted">
                    {t("worldNoGlossaryEmpty", "No glossary entries yet.")}
                  </div>
                ) : (
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-3.5">
                    {filteredGlossary.map((g) => (
                      <div
                        key={g.id}
                        className="rounded-[16px] border border-border-subtle bg-canvas p-4 space-y-2"
                      >
                        <div className="flex items-start justify-between gap-2">
                          <div className="flex items-center gap-2 flex-wrap">
                            <h3 className="folio-display font-bold text-base">
                              {g.term}
                            </h3>
                            <span className="folio-badge folio-badge-petrol !text-[10px]">
                              {glossaryTypeLabel(g.type)}
                            </span>
                          </div>
                          {canEdit && (
                            <div className="flex items-center gap-1 shrink-0">
                              <button
                                type="button"
                                onClick={() => setGlossaryModal({ ...g })}
                                className="p-1 text-ink-muted hover:text-coral cursor-pointer"
                              >
                                <Edit3 className="h-3.5 w-3.5" />
                              </button>
                              <button
                                type="button"
                                onClick={async () => {
                                  await deleteDoc(
                                    doc(db, "stories", storyId, "glossary", g.id)
                                  );
                                  setGlossary((prev) =>
                                    prev.filter((x) => x.id !== g.id)
                                  );
                                }}
                                className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                              >
                                <Trash2 className="h-3.5 w-3.5" />
                              </button>
                            </div>
                          )}
                        </div>
                        <p className="text-sm text-ink-secondary leading-relaxed whitespace-pre-line">
                          {g.definition}
                        </p>
                      </div>
                    ))}
                  </div>
                )}
              </div>
            )}

            {/* ── TAB 3: TIMELINE ── */}
            {activeTab === "timeline" && (
              <div className="space-y-5">
                <div className="flex items-center justify-between gap-3">
                  <p className="text-xs text-ink-secondary">
                    {t(
                      "worldTimelineSubtitle",
                      "Chronological flow of key events in your story world"
                    )}
                  </p>
                  {canEdit && (
                    <button
                      type="button"
                      onClick={() =>
                        setTimelineModal({
                          title: "",
                          date: "",
                          description: "",
                          order: timeline.length,
                        })
                      }
                      className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
                    >
                      <Plus className="h-3.5 w-3.5" />
                      <span>{t("addEvent", "Add Event")}</span>
                    </button>
                  )}
                </div>

                {filteredTimeline.length === 0 ? (
                  <div className="rounded-[16px] border border-dashed border-border-subtle p-10 text-center text-sm text-ink-muted">
                    {t("worldNoTimelineEmpty", "No timeline events added yet.")}
                  </div>
                ) : (
                  <div className="relative pl-6 sm:pl-8 space-y-5 before:content-[''] before:absolute before:left-2.5 sm:before:left-3.5 before:top-2 before:bottom-2 before:w-0.5 before:bg-gradient-to-b before:from-[#E84A27] before:via-[#0F766E] before:to-[#2563EB]/40">
                    {filteredTimeline.map((ev, idx) => (
                      <div key={ev.id} className="relative">
                        <span className="absolute -left-[22px] sm:-left-[26px] top-4 h-4 w-4 rounded-full bg-[#E84A27] ring-4 ring-[var(--surface-card)] shadow-sm" />
                        <div className="rounded-[16px] border border-border-subtle bg-canvas p-4 space-y-2 hover:border-coral/50 transition-colors">
                          <div className="flex flex-wrap items-start justify-between gap-2">
                            <div className="space-y-1">
                              {ev.date && (
                                <span className="folio-mono inline-block rounded-full bg-[#E84A27]/12 text-[#E84A27] px-2.5 py-0.5 text-[10.5px] font-bold">
                                  {ev.date}
                                </span>
                              )}
                              <h3 className="folio-display font-bold text-base">
                                {ev.title}
                              </h3>
                            </div>
                            {canEdit && (
                              <div className="flex items-center gap-1">
                                {!searchQuery && (
                                  <>
                                    <button
                                      type="button"
                                      disabled={idx === 0}
                                      onClick={() => handleMoveTimeline(idx, -1)}
                                      className="p-1 text-ink-muted hover:text-coral disabled:opacity-30 cursor-pointer"
                                    >
                                      <ArrowUp className="h-3.5 w-3.5" />
                                    </button>
                                    <button
                                      type="button"
                                      disabled={idx === timeline.length - 1}
                                      onClick={() => handleMoveTimeline(idx, 1)}
                                      className="p-1 text-ink-muted hover:text-coral disabled:opacity-30 cursor-pointer"
                                    >
                                      <ArrowDown className="h-3.5 w-3.5" />
                                    </button>
                                  </>
                                )}
                                <button
                                  type="button"
                                  onClick={() => setTimelineModal({ ...ev })}
                                  className="p-1 text-ink-muted hover:text-coral cursor-pointer"
                                >
                                  <Edit3 className="h-3.5 w-3.5" />
                                </button>
                                <button
                                  type="button"
                                  onClick={async () => {
                                    await deleteDoc(
                                      doc(db, "stories", storyId, "timeline", ev.id)
                                    );
                                    setTimeline((prev) =>
                                      prev.filter((x) => x.id !== ev.id)
                                    );
                                  }}
                                  className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                                >
                                  <Trash2 className="h-3.5 w-3.5" />
                                </button>
                              </div>
                            )}
                          </div>
                          {ev.description && (
                            <p className="text-sm text-ink-secondary leading-relaxed whitespace-pre-line">
                              {ev.description}
                            </p>
                          )}
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </div>
            )}

            {/* ── TAB 4: WORLD MAP ── */}
            {activeTab === "map" && (
              <div className="space-y-4">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <div className="flex items-center gap-1.5">
                    <button
                      type="button"
                      onClick={() => setMapZoom((z) => Math.min(2.5, +(z + 0.25).toFixed(2)))}
                      className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                      title={t("worldZoomIn", "Zoom in")}
                    >
                      <ZoomIn className="h-3.5 w-3.5" />
                    </button>
                    <button
                      type="button"
                      onClick={() => setMapZoom((z) => Math.max(0.75, +(z - 0.25).toFixed(2)))}
                      className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                      title={t("worldZoomOut", "Zoom out")}
                    >
                      <ZoomOut className="h-3.5 w-3.5" />
                    </button>
                    <button
                      type="button"
                      onClick={() => setMapZoom(1)}
                      className="folio-btn folio-btn-outline !py-1.5 !px-2.5 !text-xs cursor-pointer"
                      title={t("reset", "Reset")}
                    >
                      <RotateCcw className="h-3.5 w-3.5" />
                    </button>
                    <span className="folio-mono text-[11px] text-ink-muted ml-1">
                      {Math.round(mapZoom * 100)}%
                    </span>
                  </div>

                  {canEdit && (
                    <div className="flex flex-wrap items-center gap-2">
                      {worldMapUrl && (
                        <button
                          type="button"
                          onClick={() => setPlacingPin((v) => !v)}
                          className={`folio-btn !py-1.5 !px-3.5 !text-xs cursor-pointer ${
                            placingPin ? "folio-btn-coral" : "folio-btn-outline"
                          }`}
                        >
                          <MapPin className="h-3.5 w-3.5" />
                          <span>
                            {placingPin
                              ? t("worldClickOnMapHint", "Click on Map...")
                              : t("addPin", "Add Pin")}
                          </span>
                        </button>
                      )}
                      <label className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs cursor-pointer">
                        <Upload className="h-3.5 w-3.5 text-coral" />
                        <span>
                          {uploadingMap
                            ? t("uploading", "Uploading...")
                            : worldMapUrl
                              ? t("worldReplaceMap", "Replace Map")
                              : t("uploadMap", "Upload Map")}
                        </span>
                        <input
                          type="file"
                          accept="image/*"
                          className="sr-only"
                          onChange={(e) => {
                            const f = e.target.files?.[0];
                            if (f) handleUploadWorldMap(f);
                          }}
                        />
                      </label>
                    </div>
                  )}
                </div>

                {!worldMapUrl ? (
                  <div className="rounded-[18px] border border-dashed border-border-subtle p-12 text-center space-y-3">
                    <Compass className="h-10 w-10 mx-auto text-ink-muted" />
                    <p className="text-sm text-ink-muted">
                      {t("worldNoMapEmpty", "No world map uploaded for this story yet.")}
                    </p>
                  </div>
                ) : (
                  <div className="grid grid-cols-1 lg:grid-cols-12 gap-4 items-start">
                    <div className="lg:col-span-8 overflow-auto rounded-[18px] border border-border-subtle bg-[#0E0E0D] p-3 max-h-[540px]">
                      <div
                        ref={mapImgWrapRef}
                        onClick={handleMapClick}
                        style={{
                          transform: `scale(${mapZoom})`,
                          transformOrigin: "top left",
                        }}
                        className={`relative inline-block w-full transition-transform ${
                          placingPin ? "cursor-crosshair" : "cursor-default"
                        }`}
                      >
                        <SafeImg
                          src={worldMapUrl}
                          alt={t("worldMap", "World Map")}
                          className="block w-full h-auto rounded-[12px] select-none pointer-events-none"
                        />
                        {mapPins.map((pin) => {
                          const meta = PIN_TYPE_META[pin.type] || PIN_TYPE_META.default;
                          const isSelected = selectedPin?.id === pin.id;
                          return (
                            <button
                              key={pin.id}
                              type="button"
                              onClick={(e) => {
                                e.stopPropagation();
                                setSelectedPin(pin);
                              }}
                              style={{
                                left: `${(pin.x * 100).toFixed(2)}%`,
                                top: `${(pin.y * 100).toFixed(2)}%`,
                              }}
                              className="absolute -translate-x-1/2 -translate-y-full group cursor-pointer z-10"
                              title={pin.title}
                            >
                              <span
                                style={{ backgroundColor: meta.color }}
                                className={`flex h-7 w-7 items-center justify-center rounded-full text-white shadow-lg border-2 transition-transform ${
                                  isSelected
                                    ? "scale-125 border-white"
                                    : "border-white/90 group-hover:scale-115"
                                }`}
                              >
                                {pin.type === "castle" ? (
                                  <Castle className="h-3.5 w-3.5" />
                                ) : pin.type === "forest" ? (
                                  <TreePine className="h-3.5 w-3.5" />
                                ) : (
                                  <MapPin className="h-3.5 w-3.5" />
                                )}
                              </span>
                              <span className="mt-1 block whitespace-nowrap rounded-md bg-black/80 px-1.5 py-0.5 text-[10px] font-bold text-white shadow">
                                {pin.title}
                              </span>
                            </button>
                          );
                        })}
                      </div>
                    </div>

                    {/* Right Map Sidebar: Selected Pin + All Locations */}
                    <div className="lg:col-span-4 space-y-3">
                      {selectedPin && (
                        <div className="rounded-[16px] border border-coral/45 bg-canvas p-4 space-y-2.5">
                          <div className="flex items-start justify-between gap-2">
                            <div>
                              <span
                                style={{
                                  color: PIN_TYPE_META[selectedPin.type].color,
                                }}
                                className="folio-mono text-[10px] font-bold uppercase"
                              >
                                {t(
                                  PIN_TYPE_META[selectedPin.type].key,
                                  PIN_TYPE_META[selectedPin.type].fallback
                                )}
                              </span>
                              <h3 className="folio-display text-base font-bold">
                                {selectedPin.title}
                              </h3>
                            </div>
                            {canEdit && (
                              <div className="flex gap-1">
                                <button
                                  type="button"
                                  onClick={() => setPinModal({ ...selectedPin })}
                                  className="p-1 text-ink-muted hover:text-coral cursor-pointer"
                                >
                                  <Edit3 className="h-3.5 w-3.5" />
                                </button>
                                <button
                                  type="button"
                                  onClick={async () => {
                                    await deleteDoc(
                                      doc(
                                        db,
                                        "stories",
                                        storyId,
                                        "map_pins",
                                        selectedPin.id
                                      )
                                    );
                                    setMapPins((prev) =>
                                      prev.filter((p) => p.id !== selectedPin.id)
                                    );
                                    setSelectedPin(null);
                                  }}
                                  className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                                >
                                  <Trash2 className="h-3.5 w-3.5" />
                                </button>
                              </div>
                            )}
                          </div>
                          {selectedPin.description && (
                            <p className="text-xs text-ink-secondary leading-relaxed whitespace-pre-line">
                              {selectedPin.description}
                            </p>
                          )}
                        </div>
                      )}

                      <div className="rounded-[16px] border border-border-subtle bg-canvas p-3.5 space-y-2">
                        <div className="folio-mono text-[10.5px] font-bold uppercase text-ink-muted">
                          {t("worldMapLocationsCount", "Map Locations ({count})", {
                            count: mapPins.length,
                          })}
                        </div>
                        {mapPins.length === 0 ? (
                          <p className="text-xs text-ink-muted py-2">
                            {t("worldNoMapPinsEmpty", "No map pins placed yet.")}
                          </p>
                        ) : (
                          <div className="space-y-1 max-h-64 overflow-y-auto">
                            {mapPins.map((p) => (
                              <button
                                key={p.id}
                                type="button"
                                onClick={() => setSelectedPin(p)}
                                className={`w-full text-left rounded-[10px] px-2.5 py-2 text-xs flex items-center gap-2 cursor-pointer transition-colors ${
                                  selectedPin?.id === p.id
                                    ? "bg-[#E84A27]/12 text-coral font-bold"
                                    : "hover:bg-elevated text-ink-primary"
                                }`}
                              >
                                <span
                                  className="h-2.5 w-2.5 rounded-full shrink-0"
                                  style={{
                                    backgroundColor: PIN_TYPE_META[p.type].color,
                                  }}
                                />
                                <span className="truncate flex-1">{p.title}</span>
                              </button>
                            ))}
                          </div>
                        )}
                      </div>
                    </div>
                  </div>
                )}
              </div>
            )}

            {/* ── TAB 5: FAMILY TREES & CHARACTER RELATIONS ── */}
            {activeTab === "family" && (
              <div className="space-y-6">
                {/* Family Trees */}
                <div className="space-y-4">
                  <div className="flex flex-wrap items-center justify-between gap-3">
                    <div className="flex flex-wrap items-center gap-2">
                      {familyTrees.map((tr) => (
                        <div key={tr.id} className="inline-flex items-center gap-1">
                          <button
                            type="button"
                            onClick={() => setSelectedTreeId(tr.id)}
                            className={`rounded-full border px-3 py-1 text-xs font-bold cursor-pointer transition-colors ${
                              selectedTreeId === tr.id
                                ? "border-coral bg-[#E84A27] text-white"
                                : "border-border-subtle bg-canvas text-ink-secondary"
                            }`}
                          >
                            {tr.name}
                          </button>
                          {canEdit && selectedTreeId === tr.id && (
                            <button
                              type="button"
                              onClick={() => handleDeleteTree(tr.id)}
                              className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                              title={t("worldDeleteTreeTitle", "Delete Tree")}
                            >
                              <Trash2 className="h-3.5 w-3.5" />
                            </button>
                          )}
                        </div>
                      ))}
                    </div>

                    {canEdit && (
                      <div className="flex flex-wrap items-center gap-2">
                        <form onSubmit={handleCreateTree} className="flex gap-1.5">
                          <input
                            type="text"
                            value={newTreeName}
                            onChange={(e) => setNewTreeName(e.target.value)}
                            placeholder={t(
                              "worldNewTreePlaceholder",
                              "New tree/house name..."
                            )}
                            className="h-8 rounded-[10px] border border-border-subtle bg-canvas px-2.5 text-xs"
                          />
                          <button
                            type="submit"
                            className="folio-btn folio-btn-outline !py-1 !px-2.5 !text-xs cursor-pointer"
                          >
                            <Plus className="h-3.5 w-3.5" />
                            <span>{t("worldTreeShortBtn", "Tree")}</span>
                          </button>
                        </form>
                        {selectedTreeId && (
                          <button
                            type="button"
                            onClick={() =>
                              setMemberModal({
                                name: "",
                                parentId: treeMembers[0]?.id || "",
                                relationLabel: "",
                              })
                            }
                            className="folio-btn folio-btn-coral !py-1.5 !px-3 !text-xs cursor-pointer"
                          >
                            <Plus className="h-3.5 w-3.5" />
                            <span>{t("addMember", "Add Member")}</span>
                          </button>
                        )}
                      </div>
                    )}
                  </div>

                  {selectedTreeId && treeMembers.length > 0 ? (
                    <FamilyTreeSvg
                      members={treeMembers}
                      canEdit={canEdit}
                      onEditMember={(m) =>
                        setMemberModal({
                          id: m.id,
                          name: m.name,
                          parentId: m.parentId,
                          relationLabel: m.relationLabel,
                        })
                      }
                      onDeleteMember={handleDeleteMember}
                    />
                  ) : (
                    <div className="rounded-[16px] border border-dashed border-border-subtle p-8 text-center text-sm text-ink-muted">
                      {familyTrees.length === 0
                        ? t("worldNoTreesEmpty", "No family trees created yet.")
                        : t(
                            "worldNoTreeMembersEmpty",
                            "No members added to this family tree yet."
                          )}
                    </div>
                  )}
                </div>

                {/* Character Relationships Network */}
                <div className="pt-5 border-t border-border-subtle space-y-4">
                  <div className="flex items-center gap-2">
                    <Link2 className="h-4 w-4 text-coral" />
                    <h3 className="folio-display text-base font-bold">
                      {t("worldCharRelationsHeading", "Character Relationships")} (
                      {relations.length})
                    </h3>
                  </div>

                  {canEdit && characters.length >= 2 && (
                    <form
                      onSubmit={handleAddRelation}
                      className="grid grid-cols-1 sm:grid-cols-5 gap-2 rounded-[14px] border border-border-subtle bg-canvas p-3"
                    >
                      <select
                        value={relationDraft.sourceId}
                        onChange={(e) =>
                          setRelationDraft({ ...relationDraft, sourceId: e.target.value })
                        }
                        className="h-9 rounded-[10px] border border-border-subtle bg-card px-2.5 text-xs"
                      >
                        <option value="">{t("worldCharacterOne", "Character 1")}</option>
                        {characters.map((c) => (
                          <option key={c.id} value={c.id}>
                            {c.name}
                          </option>
                        ))}
                      </select>
                      <select
                        value={relationDraft.type}
                        onChange={(e) =>
                          setRelationDraft({ ...relationDraft, type: e.target.value })
                        }
                        className="h-9 rounded-[10px] border border-border-subtle bg-card px-2.5 text-xs"
                      >
                        {RELATION_TYPES.map((rt) => (
                          <option key={rt.key} value={rt.key}>
                            {t(rt.labelKey, rt.fallback)}
                          </option>
                        ))}
                      </select>
                      <select
                        value={relationDraft.targetId}
                        onChange={(e) =>
                          setRelationDraft({ ...relationDraft, targetId: e.target.value })
                        }
                        className="h-9 rounded-[10px] border border-border-subtle bg-card px-2.5 text-xs"
                      >
                        <option value="">{t("worldCharacterTwo", "Character 2")}</option>
                        {characters.map((c) => (
                          <option key={c.id} value={c.id}>
                            {c.name}
                          </option>
                        ))}
                      </select>
                      <input
                        type="text"
                        value={relationDraft.label}
                        onChange={(e) =>
                          setRelationDraft({ ...relationDraft, label: e.target.value })
                        }
                        placeholder={t("worldRelNotePlaceholder", "Note (e.g. Sibling)")}
                        className="h-9 rounded-[10px] border border-border-subtle bg-card px-2.5 text-xs"
                      />
                      <button
                        type="submit"
                        className="folio-btn folio-btn-coral !py-1.5 !text-xs cursor-pointer"
                      >
                        <Plus className="h-3.5 w-3.5" />
                        <span>{t("worldLinkBtn", "Link")}</span>
                      </button>
                    </form>
                  )}

                  {relations.length > 0 && (
                    <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
                      {relations.map((rel) => {
                        const src = charById.get(rel.sourceId);
                        const dst = charById.get(rel.targetId);
                        const meta =
                          RELATION_TYPES.find((r) => r.key === rel.type) ||
                          RELATION_TYPES[0];
                        return (
                          <div
                            key={rel.id}
                            className="rounded-[14px] border border-border-subtle bg-canvas p-3.5 flex items-center justify-between gap-2"
                          >
                            <div className="min-w-0 space-y-1">
                              <div className="text-xs font-bold truncate">
                                {src?.name || "?"} ↔ {dst?.name || "?"}
                              </div>
                              <div className="flex items-center gap-1.5">
                                <span
                                  style={{ backgroundColor: meta.color }}
                                  className="rounded-full px-2 py-0.5 text-[10px] font-bold text-white"
                                >
                                  {t(meta.labelKey, meta.fallback)}
                                </span>
                                {rel.label && (
                                  <span className="text-[11px] text-ink-secondary truncate">
                                    {rel.label}
                                  </span>
                                )}
                              </div>
                            </div>
                            {canEdit && (
                              <button
                                type="button"
                                onClick={async () => {
                                  await deleteDoc(
                                    doc(
                                      db,
                                      "stories",
                                      storyId,
                                      "character_relations",
                                      rel.id
                                    )
                                  );
                                  setRelations((prev) =>
                                    prev.filter((r) => r.id !== rel.id)
                                  );
                                }}
                                className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer shrink-0"
                              >
                                <Trash2 className="h-3.5 w-3.5" />
                              </button>
                            )}
                          </div>
                        );
                      })}
                    </div>
                  )}
                </div>
              </div>
            )}

            {/* ── TAB 6: FACTIONS ── */}
            {activeTab === "factions" && (
              <div className="space-y-5">
                <div className="flex items-center justify-between gap-3">
                  <p className="text-xs text-ink-secondary">
                    {t(
                      "worldFactionsSubtitle",
                      "Kingdoms, guilds, houses, and secret orders"
                    )}
                  </p>
                  {canEdit && (
                    <button
                      type="button"
                      onClick={() =>
                        setFactionModal({
                          name: "",
                          motto: "",
                          description: "",
                          colorHex: "#7C3AED",
                          leader: "",
                          members: [],
                          power: 50,
                          influence: 50,
                        })
                      }
                      className="folio-btn folio-btn-coral !py-1.5 !px-3.5 !text-xs cursor-pointer"
                    >
                      <Plus className="h-3.5 w-3.5" />
                      <span>{t("addFaction", "Add Faction")}</span>
                    </button>
                  )}
                </div>

                {factions.length === 0 ? (
                  <div className="rounded-[16px] border border-dashed border-border-subtle p-10 text-center text-sm text-ink-muted">
                    {t("worldNoFactionsEmpty", "No factions added yet.")}
                  </div>
                ) : (
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                    {factions.map((fac) => {
                      const leaderChar = fac.leader ? charById.get(fac.leader) : null;
                      const memberChars = fac.members
                        .map((id) => charById.get(id))
                        .filter((c): c is WorldCharacter => Boolean(c));
                      return (
                        <div
                          key={fac.id}
                          style={{ borderColor: `${fac.colorHex}55` }}
                          className="rounded-[18px] border bg-canvas p-5 space-y-3"
                        >
                          <div className="flex items-start justify-between gap-2">
                            <div className="flex items-center gap-3">
                              <span
                                style={{
                                  backgroundColor: `${fac.colorHex}20`,
                                  color: fac.colorHex,
                                }}
                                className="h-11 w-11 rounded-[12px] flex items-center justify-center shrink-0"
                              >
                                <Shield className="h-5 w-5" />
                              </span>
                              <div>
                                <h3 className="folio-display text-base font-bold">
                                  {fac.name}
                                </h3>
                                {fac.motto && (
                                  <p
                                    style={{ color: fac.colorHex }}
                                    className="text-xs italic font-medium"
                                  >
                                    “{fac.motto}”
                                  </p>
                                )}
                              </div>
                            </div>
                            {canEdit && (
                              <div className="flex gap-1">
                                <button
                                  type="button"
                                  onClick={() => setFactionModal({ ...fac })}
                                  className="p-1 text-ink-muted hover:text-coral cursor-pointer"
                                >
                                  <Edit3 className="h-3.5 w-3.5" />
                                </button>
                                <button
                                  type="button"
                                  onClick={async () => {
                                    await deleteDoc(
                                      doc(db, "stories", storyId, "factions", fac.id)
                                    );
                                    setFactions((prev) =>
                                      prev.filter((f) => f.id !== fac.id)
                                    );
                                  }}
                                  className="p-1 text-ink-muted hover:text-[var(--status-danger)] cursor-pointer"
                                >
                                  <Trash2 className="h-3.5 w-3.5" />
                                </button>
                              </div>
                            )}
                          </div>

                          {fac.description && (
                            <p className="text-xs text-ink-secondary leading-relaxed">
                              {fac.description}
                            </p>
                          )}

                          <div className="grid grid-cols-2 gap-3 pt-1">
                            <div>
                              <div className="flex justify-between folio-mono text-[10px] text-ink-muted mb-1 uppercase">
                                <span>{t("factionPower", "Power")}</span>
                                <span>{Math.round(fac.power)}%</span>
                              </div>
                              <div className="h-1.5 rounded-full bg-elevated overflow-hidden">
                                <div
                                  className="h-full rounded-full"
                                  style={{
                                    width: `${fac.power}%`,
                                    backgroundColor: fac.colorHex,
                                  }}
                                />
                              </div>
                            </div>
                            <div>
                              <div className="flex justify-between folio-mono text-[10px] text-ink-muted mb-1 uppercase">
                                <span>{t("factionInfluence", "Influence")}</span>
                                <span>{Math.round(fac.influence)}%</span>
                              </div>
                              <div className="h-1.5 rounded-full bg-elevated overflow-hidden">
                                <div
                                  className="h-full rounded-full"
                                  style={{
                                    width: `${fac.influence}%`,
                                    backgroundColor: fac.colorHex,
                                  }}
                                />
                              </div>
                            </div>
                          </div>

                          {(leaderChar || memberChars.length > 0) && (
                            <div className="flex flex-wrap items-center gap-1.5 pt-2 border-t border-border-subtle">
                              {leaderChar && (
                                <span className="folio-badge !text-[10px]">
                                  <Swords className="h-3 w-3 text-coral" />
                                  {t("worldLeaderPrefix", "Leader:")} {leaderChar.name}
                                </span>
                              )}
                              {memberChars.map((mc) => (
                                <span key={mc.id} className="folio-badge !text-[10px]">
                                  {mc.name}
                                </span>
                              ))}
                            </div>
                          )}
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>
            )}
          </>
        )}
      </div>

      {/* ── CHARACTER DETAIL MODAL (WITH SVG RADAR CHART) ── */}
      {selectedChar && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/70 p-4 backdrop-blur-sm"
          onClick={() => setSelectedChar(null)}
        >
          <div
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-2xl max-h-[88vh] overflow-y-auto p-6 space-y-5"
          >
            <div className="flex items-start justify-between gap-4">
              <div className="flex items-center gap-4">
                <div className="h-20 w-20 rounded-[16px] overflow-hidden border border-border-subtle bg-gradient-to-br from-[#141413] to-[#E84A27] flex items-center justify-center text-white text-2xl font-bold shrink-0">
                  <SafeImg
                    src={selectedChar.imageUrl}
                    alt={selectedChar.name}
                    className="h-full w-full object-cover"
                    fallback={selectedChar.name.slice(0, 1).toUpperCase()}
                  />
                </div>
                <div>
                  <h3 className="folio-display text-2xl font-bold">
                    {selectedChar.name}
                  </h3>
                  {selectedChar.role && (
                    <div className="text-sm font-semibold text-coral">
                      {selectedChar.role}
                    </div>
                  )}
                  <span
                    className={`mt-1 inline-block rounded-full border px-2.5 py-0.5 folio-mono text-[10px] font-bold ${
                      statusBadge(selectedChar.status).cls
                    }`}
                  >
                    {statusBadge(selectedChar.status).label}
                  </span>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setSelectedChar(null)}
                className="p-1 cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            {selectedChar.quote && (
              <blockquote className="rounded-[14px] border-l-4 border-coral bg-elevated/60 px-4 py-3 text-sm italic text-ink-primary">
                “{selectedChar.quote}”
              </blockquote>
            )}

            <div className="grid grid-cols-1 md:grid-cols-2 gap-5 items-center">
              <div className="space-y-3">
                {selectedChar.description && (
                  <div>
                    <div className="folio-mono text-[10px] font-bold uppercase text-ink-muted mb-1">
                      {t("matchBio", "Biography")}
                    </div>
                    <p className="text-sm text-ink-secondary leading-relaxed whitespace-pre-line">
                      {selectedChar.description}
                    </p>
                  </div>
                )}
                {selectedChar.firstAppearance && (
                  <div className="text-xs text-ink-secondary">
                    <span className="font-bold text-ink-primary">
                      {t("worldFirstAppearancePrefix", "First Appearance:")}
                    </span>{" "}
                    {selectedChar.firstAppearance}
                  </div>
                )}
              </div>
              <div className="rounded-[16px] border border-border-subtle bg-canvas p-4 text-ink-primary">
                <div className="folio-mono text-[10px] font-bold uppercase text-ink-muted text-center mb-1">
                  {t("worldTraitsHeadingUpper", "CHARACTER TRAITS")}
                </div>
                <CharacterRadarSvg
                  traits={selectedChar.traits}
                  labels={{
                    strength: t("worldTraitStrength", "Strength"),
                    intelligence: t("worldTraitIntelligence", "Intelligence"),
                    charisma: t("worldTraitCharisma", "Charisma"),
                    courage: t("worldTraitCourage", "Courage"),
                    magic: t("worldTraitMagicSkill", "Magic / Skill"),
                  }}
                />
              </div>
            </div>
          </div>
        </div>
      )}

      {/* ── CHARACTER ADD / EDIT MODAL ── */}
      {charModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm"
          onClick={() => setCharModal(null)}
        >
          <form
            onSubmit={handleSaveCharacter}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-lg max-h-[88vh] overflow-y-auto p-6 space-y-4"
          >
            <div className="flex items-center justify-between">
              <h3 className="folio-display text-lg font-bold">
                {charModal.id
                  ? t("editCharacter", "Edit Character")
                  : t("worldNewCharModalTitle", "New Character")}
              </h3>
              <button
                type="button"
                onClick={() => setCharModal(null)}
                className="cursor-pointer"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="flex items-center gap-3">
              <div className="h-14 w-14 rounded-[12px] overflow-hidden bg-elevated border border-border-subtle flex items-center justify-center shrink-0">
                <SafeImg
                  src={charModal.imageUrl}
                  alt={charModal.name || "Portrait"}
                  className="h-full w-full object-cover"
                  fallback={<ImagePlus className="h-5 w-5 text-ink-muted" />}
                />
              </div>
              <label className="folio-btn folio-btn-outline !py-1.5 !px-3 !text-xs cursor-pointer">
                <Upload className="h-3.5 w-3.5 text-coral" />
                <span>
                  {charModal.uploading
                    ? t("uploading", "Uploading...")
                    : t("worldUploadPortrait", "Upload Portrait")}
                </span>
                <input
                  type="file"
                  accept="image/*"
                  className="sr-only"
                  onChange={async (e) => {
                    const f = e.target.files?.[0];
                    if (!f || !user) return;
                    setCharModal((prev) => (prev ? { ...prev, uploading: true } : null));
                    try {
                      const url = await uploadCompressedWebImage({
                        file: f,
                        storagePath: `story_worlds/${storyId}/characters/${user.uid}_${Date.now()}.jpg`,
                        preset: "avatar",
                      });
                      setCharModal((prev) =>
                        prev ? { ...prev, imageUrl: url, uploading: false } : null
                      );
                    } catch {
                      setCharModal((prev) => (prev ? { ...prev, uploading: false } : null));
                    }
                  }}
                />
              </label>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <input
                type="text"
                required
                value={charModal.name}
                onChange={(e) => setCharModal({ ...charModal, name: e.target.value })}
                placeholder={t("worldCharNameRequired", "Character Name *")}
                className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
              />
              <input
                type="text"
                value={charModal.role}
                onChange={(e) => setCharModal({ ...charModal, role: e.target.value })}
                placeholder={t("worldCharRolePlaceholder", "Role (e.g. Protagonist)")}
                className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            </div>

            <textarea
              rows={3}
              value={charModal.description}
              onChange={(e) =>
                setCharModal({ ...charModal, description: e.target.value })
              }
              placeholder={t("worldCharBioPlaceholder", "Character biography...")}
              className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-sm"
            />

            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              <input
                type="text"
                value={charModal.quote}
                onChange={(e) => setCharModal({ ...charModal, quote: e.target.value })}
                placeholder={t("worldSignatureQuotePlaceholder", "Signature quote...")}
                className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
              />
              <input
                type="text"
                value={charModal.firstAppearance}
                onChange={(e) =>
                  setCharModal({ ...charModal, firstAppearance: e.target.value })
                }
                placeholder={t("worldFirstAppPlaceholder", "First appearance (e.g. Chapter 1)")}
                className="h-10 rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
              />
            </div>

            <div className="flex flex-wrap items-center gap-2">
              {(["alive", "dead", "missing", "unknown"] as const).map((st) => (
                <button
                  key={st}
                  type="button"
                  onClick={() => setCharModal({ ...charModal, status: st })}
                  className={`rounded-full border px-3 py-1 text-xs font-bold cursor-pointer ${
                    charModal.status === st
                      ? "border-coral bg-[#E84A27] text-white"
                      : "border-border-subtle bg-canvas text-ink-secondary"
                  }`}
                >
                  {statusBadge(st).label}
                </button>
              ))}
            </div>

            {/* 5-Axis Traits Sliders */}
            <div className="space-y-2 rounded-[14px] border border-border-subtle bg-canvas p-3.5">
              <div className="folio-mono text-[10.5px] font-bold uppercase text-ink-muted">
                {t("worldTraitsRadarLabel", "Character Traits (Radar Chart)")}
              </div>
              {(
                [
                  ["strength", t("worldTraitStrength", "Strength")],
                  ["intelligence", t("worldTraitIntelligence", "Intelligence")],
                  ["charisma", t("worldTraitCharisma", "Charisma")],
                  ["courage", t("worldTraitCourage", "Courage")],
                  ["magic", t("worldTraitMagicSkill", "Magic / Skill")],
                ] as const
              ).map(([key, label]) => (
                <label key={key} className="flex items-center gap-3 text-xs">
                  <span className="w-28 font-semibold">
                    {label} ({charModal.traits[key] ?? 50})
                  </span>
                  <input
                    type="range"
                    min={0}
                    max={100}
                    step={5}
                    value={charModal.traits[key] ?? 50}
                    onChange={(e) =>
                      setCharModal({
                        ...charModal,
                        traits: {
                          ...charModal.traits,
                          [key]: Number(e.target.value),
                        },
                      })
                    }
                    className="flex-1 accent-[#E84A27]"
                  />
                </label>
              ))}
            </div>

            <label className="flex items-center gap-2 text-xs font-semibold cursor-pointer">
              <input
                type="checkbox"
                checked={charModal.isHidden}
                onChange={(e) =>
                  setCharModal({ ...charModal, isHidden: e.target.checked })
                }
                className="accent-[#E84A27]"
              />
              <span>
                {t("worldHideFromReadersSpoiler", "Hide from readers (Spoiler guard)")}
              </span>
            </label>

            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCharModal(null)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "İptal")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral !text-xs cursor-pointer">
                {t("save", "Kaydet")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* ── GLOSSARY MODAL ── */}
      {glossaryModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm"
          onClick={() => setGlossaryModal(null)}
        >
          <form
            onSubmit={handleSaveGlossary}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <h3 className="folio-display text-lg font-bold">
              {glossaryModal.id
                ? t("worldEditTermModalTitle", "Edit Glossary Term")
                : t("worldNewTermModalTitle", "New Glossary Term")}
            </h3>
            <input
              type="text"
              required
              value={glossaryModal.term}
              onChange={(e) =>
                setGlossaryModal({ ...glossaryModal, term: e.target.value })
              }
              placeholder={t("worldTermNameRequired", "Term name *")}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <select
              value={glossaryModal.type}
              onChange={(e) =>
                setGlossaryModal({
                  ...glossaryModal,
                  type: e.target.value as WorldGlossaryItem["type"],
                })
              }
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            >
              <option value="location">{t("typeLocation", "Location")}</option>
              <option value="term">{t("typeTerm", "Term")}</option>
              <option value="item">{t("typeItem", "Item")}</option>
              <option value="magic">{t("typeMagic", "Magic")}</option>
            </select>
            <textarea
              rows={4}
              required
              value={glossaryModal.definition}
              onChange={(e) =>
                setGlossaryModal({ ...glossaryModal, definition: e.target.value })
              }
              placeholder={t("worldDefinitionRequired", "Definition *")}
              className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setGlossaryModal(null)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "İptal")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral !text-xs cursor-pointer">
                {t("save", "Kaydet")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* ── TIMELINE MODAL ── */}
      {timelineModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm"
          onClick={() => setTimelineModal(null)}
        >
          <form
            onSubmit={handleSaveTimeline}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <h3 className="folio-display text-lg font-bold">
              {timelineModal.id
                ? t("worldEditEventModalTitle", "Edit Event")
                : t("worldNewEventModalTitle", "New Timeline Event")}
            </h3>
            <input
              type="text"
              required
              value={timelineModal.title}
              onChange={(e) =>
                setTimelineModal({ ...timelineModal, title: e.target.value })
              }
              placeholder={t("worldEventTitleRequired", "Event title *")}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <input
              type="text"
              value={timelineModal.date}
              onChange={(e) =>
                setTimelineModal({ ...timelineModal, date: e.target.value })
              }
              placeholder={t("worldDateEraPlaceholder", "Date / Era (e.g. 3rd Age, 412)")}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={4}
              value={timelineModal.description}
              onChange={(e) =>
                setTimelineModal({ ...timelineModal, description: e.target.value })
              }
              placeholder={t("worldEventDetailsPlaceholder", "Event details...")}
              className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setTimelineModal(null)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "İptal")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral !text-xs cursor-pointer">
                {t("save", "Kaydet")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* ── MAP PIN MODAL ── */}
      {pinModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm"
          onClick={() => setPinModal(null)}
        >
          <form
            onSubmit={handleSavePin}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <h3 className="folio-display text-lg font-bold">
              {pinModal.id
                ? t("worldEditPinModalTitle", "Edit Map Pin")
                : t("worldNewPinModalTitle", "New Map Pin")}
            </h3>
            <input
              type="text"
              required
              value={pinModal.title}
              onChange={(e) => setPinModal({ ...pinModal, title: e.target.value })}
              placeholder={t("worldLocationTitleRequired", "Location title *")}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <select
              value={pinModal.type}
              onChange={(e) =>
                setPinModal({
                  ...pinModal,
                  type: e.target.value as WorldMapPin["type"],
                })
              }
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            >
              {(Object.keys(PIN_TYPE_META) as WorldMapPin["type"][]).map((k) => (
                <option key={k} value={k}>
                  {t(PIN_TYPE_META[k].key, PIN_TYPE_META[k].fallback)}
                </option>
              ))}
            </select>
            <textarea
              rows={3}
              value={pinModal.description}
              onChange={(e) =>
                setPinModal({ ...pinModal, description: e.target.value })
              }
              placeholder={t("worldLocationDescPlaceholder", "Location description...")}
              className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setPinModal(null)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "İptal")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral !text-xs cursor-pointer">
                {t("save", "Kaydet")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* ── FAMILY MEMBER MODAL ── */}
      {memberModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm"
          onClick={() => setMemberModal(null)}
        >
          <form
            onSubmit={handleSaveMember}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-md p-6 space-y-4"
          >
            <h3 className="folio-display text-lg font-bold">
              {memberModal.id
                ? t("worldEditMemberModalTitle", "Edit Family Member")
                : t("worldAddMemberModalTitle", "Add Family Member")}
            </h3>
            <input
              type="text"
              required
              value={memberModal.name}
              onChange={(e) =>
                setMemberModal({ ...memberModal, name: e.target.value })
              }
              placeholder={t("worldMemberNameRequired", "Member name *")}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <select
              value={memberModal.parentId}
              onChange={(e) =>
                setMemberModal({ ...memberModal, parentId: e.target.value })
              }
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            >
              <option value="">
                {t("worldRootFounderOption", "Root / Founder (No Parent)")}
              </option>
              {treeMembers
                .filter((m) => m.id !== memberModal.id)
                .map((m) => (
                  <option key={m.id} value={m.id}>
                    {m.name}
                  </option>
                ))}
            </select>
            <input
              type="text"
              value={memberModal.relationLabel}
              onChange={(e) =>
                setMemberModal({ ...memberModal, relationLabel: e.target.value })
              }
              placeholder={t(
                "worldRelationLabelPlaceholder",
                "Relation (e.g. Son, Daughter, Spouse)"
              )}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setMemberModal(null)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "İptal")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral !text-xs cursor-pointer">
                {t("save", "Kaydet")}
              </button>
            </div>
          </form>
        </div>
      )}

      {/* ── FACTION MODAL ── */}
      {factionModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/65 p-4 backdrop-blur-sm"
          onClick={() => setFactionModal(null)}
        >
          <form
            onSubmit={handleSaveFaction}
            onClick={(e) => e.stopPropagation()}
            className="folio-bento w-full max-w-lg max-h-[88vh] overflow-y-auto p-6 space-y-4"
          >
            <h3 className="folio-display text-lg font-bold">
              {factionModal.id
                ? t("worldEditFactionModalTitle", "Edit Faction")
                : t("worldNewFactionModalTitle", "New Faction")}
            </h3>
            <input
              type="text"
              required
              value={factionModal.name}
              onChange={(e) =>
                setFactionModal({ ...factionModal, name: e.target.value })
              }
              placeholder={t("worldFactionNameRequired", "Faction name *")}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <input
              type="text"
              value={factionModal.motto}
              onChange={(e) =>
                setFactionModal({ ...factionModal, motto: e.target.value })
              }
              placeholder={t("factionMotto", "Motto")}
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            />
            <textarea
              rows={3}
              value={factionModal.description}
              onChange={(e) =>
                setFactionModal({ ...factionModal, description: e.target.value })
              }
              placeholder={t("webDescriptionPlaceholder", "Description...")}
              className="w-full rounded-[10px] border border-border-subtle bg-canvas p-3 text-sm"
            />
            <select
              value={factionModal.leader}
              onChange={(e) =>
                setFactionModal({ ...factionModal, leader: e.target.value })
              }
              className="h-10 w-full rounded-[10px] border border-border-subtle bg-canvas px-3 text-sm"
            >
              <option value="">{t("worldSelectLeaderOptional", "Select Leader (Optional)")}</option>
              {characters.map((c) => (
                <option key={c.id} value={c.id}>
                  {c.name}
                </option>
              ))}
            </select>
            <div className="space-y-2">
              <label className="flex items-center gap-3 text-xs">
                <span className="w-24 font-semibold">
                  {t("factionPower", "Power")} ({factionModal.power}%)
                </span>
                <input
                  type="range"
                  min={0}
                  max={100}
                  value={factionModal.power}
                  onChange={(e) =>
                    setFactionModal({ ...factionModal, power: Number(e.target.value) })
                  }
                  className="flex-1 accent-[#E84A27]"
                />
              </label>
              <label className="flex items-center gap-3 text-xs">
                <span className="w-24 font-semibold">
                  {t("factionInfluence", "Influence")} ({factionModal.influence}%)
                </span>
                <input
                  type="range"
                  min={0}
                  max={100}
                  value={factionModal.influence}
                  onChange={(e) =>
                    setFactionModal({
                      ...factionModal,
                      influence: Number(e.target.value),
                    })
                  }
                  className="flex-1 accent-[#0F766E]"
                />
              </label>
            </div>
            <div className="flex flex-wrap gap-2">
              {FACTION_COLOR_PRESETS.map((c) => (
                <button
                  key={c.hex}
                  type="button"
                  onClick={() => setFactionModal({ ...factionModal, colorHex: c.hex })}
                  style={{ backgroundColor: c.hex }}
                  className={`h-7 w-7 rounded-full cursor-pointer border-2 ${
                    factionModal.colorHex.toLowerCase() === c.hex.toLowerCase()
                      ? "border-ink-primary scale-110"
                      : "border-transparent"
                  }`}
                />
              ))}
            </div>
            {characters.length > 0 && (
              <div className="space-y-1.5">
                <div className="folio-mono text-[10px] font-bold uppercase text-ink-muted">
                  {t("factionMembers", "Members")}
                </div>
                <div className="flex flex-wrap gap-1.5">
                  {characters.map((c) => {
                    const active = factionModal.members.includes(c.id);
                    return (
                      <button
                        key={c.id}
                        type="button"
                        onClick={() =>
                          setFactionModal({
                            ...factionModal,
                            members: active
                              ? factionModal.members.filter((id) => id !== c.id)
                              : [...factionModal.members, c.id],
                          })
                        }
                        className={`rounded-full border px-2.5 py-1 text-xs font-semibold cursor-pointer ${
                          active
                            ? "border-coral bg-[#E84A27]/15 text-coral"
                            : "border-border-subtle bg-canvas text-ink-secondary"
                        }`}
                      >
                        {c.name}
                      </button>
                    );
                  })}
                </div>
              </div>
            )}
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setFactionModal(null)}
                className="folio-btn folio-btn-outline !text-xs cursor-pointer"
              >
                {t("cancel", "İptal")}
              </button>
              <button type="submit" className="folio-btn folio-btn-coral !text-xs cursor-pointer">
                {t("save", "Kaydet")}
              </button>
            </div>
          </form>
        </div>
      )}
    </section>
  );
}
