"use client";

import React, { useEffect, useRef, useState } from "react";
import {
  Headphones,
  Moon,
  Pause,
  Play,
  RotateCcw,
  RotateCw,
  Volume2,
  VolumeX,
} from "lucide-react";
import { SafeImg } from "@/components/SafeImg";
import { useI18n } from "@/components/LocaleProvider";

export interface NarrationTrack {
  id: string;
  narratorName: string;
  audioUrl: string;
}

interface WebAudiobookPlayerProps {
  storyTitle: string;
  chapterTitle: string;
  coverUrl?: string;
  narrations: NarrationTrack[];
}

const SPEEDS = [0.75, 1, 1.25, 1.5, 2] as const;
const SLEEP_OPTIONS = [0, 5, 15, 30, 60] as const;

function fmtClock(sec: number): string {
  if (!Number.isFinite(sec) || sec < 0) return "00:00";
  const s = Math.floor(sec);
  const h = Math.floor(s / 3600);
  const m = Math.floor((s % 3600) / 60);
  const r = s % 60;
  if (h > 0) {
    return `${h}:${String(m).padStart(2, "0")}:${String(r).padStart(2, "0")}`;
  }
  return `${String(m).padStart(2, "0")}:${String(r).padStart(2, "0")}`;
}

export function WebAudiobookPlayer({
  storyTitle,
  chapterTitle,
  coverUrl,
  narrations,
}: WebAudiobookPlayerProps) {
  const { t } = useI18n();
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const [selectedIdx, setSelectedIdx] = useState(0);
  const [playing, setPlaying] = useState(false);
  const [currentTime, setCurrentTime] = useState(0);
  const [duration, setDuration] = useState(0);
  const [speedIdx, setSpeedIdx] = useState(1); // 1x
  const [muted, setMuted] = useState(false);
  const [sleepMin, setSleepMin] = useState<number>(0);
  const sleepTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null);

  const active = narrations[selectedIdx] || narrations[0];
  const speed = SPEEDS[speedIdx];

  useEffect(() => {
    const el = audioRef.current;
    if (!el) return;
    const onTime = () => setCurrentTime(el.currentTime || 0);
    const onMeta = () => {
      if (Number.isFinite(el.duration) && el.duration > 0) setDuration(el.duration);
    };
    const onEnded = () => setPlaying(false);
    el.addEventListener("timeupdate", onTime);
    el.addEventListener("loadedmetadata", onMeta);
    el.addEventListener("ended", onEnded);
    return () => {
      el.removeEventListener("timeupdate", onTime);
      el.removeEventListener("loadedmetadata", onMeta);
      el.removeEventListener("ended", onEnded);
    };
  }, [active?.audioUrl]);

  useEffect(() => {
    if (sleepTimerRef.current) clearTimeout(sleepTimerRef.current);
    if (sleepMin > 0 && playing) {
      sleepTimerRef.current = setTimeout(() => {
        audioRef.current?.pause();
        setPlaying(false);
        setSleepMin(0);
      }, sleepMin * 60 * 1000);
    }
    return () => {
      if (sleepTimerRef.current) clearTimeout(sleepTimerRef.current);
    };
  }, [sleepMin, playing]);

  if (!active) return null;

  const togglePlay = async () => {
    const el = audioRef.current;
    if (!el) return;
    if (playing) {
      el.pause();
      setPlaying(false);
    } else {
      el.playbackRate = speed;
      try {
        await el.play();
        setPlaying(true);
      } catch {
        setPlaying(false);
      }
    }
  };

  const skip = (deltaSec: number) => {
    const el = audioRef.current;
    if (!el) return;
    const next = Math.max(0, Math.min(duration || 0, el.currentTime + deltaSec));
    el.currentTime = next;
    setCurrentTime(next);
  };

  const cycleSpeed = () => {
    const nextIdx = (speedIdx + 1) % SPEEDS.length;
    setSpeedIdx(nextIdx);
    if (audioRef.current) audioRef.current.playbackRate = SPEEDS[nextIdx];
  };

  const cycleSleep = () => {
    const curPos = SLEEP_OPTIONS.indexOf(sleepMin as (typeof SLEEP_OPTIONS)[number]);
    const nextMin = SLEEP_OPTIONS[(curPos + 1) % SLEEP_OPTIONS.length];
    setSleepMin(nextMin);
  };

  return (
    <div className="mt-5 rounded-[22px] border border-coral/35 bg-[#0E1017] text-[#FAF7F2] p-4 sm:p-5 shadow-xl space-y-4">
      <audio
        ref={audioRef}
        src={active.audioUrl}
        preload="metadata"
        muted={muted}
      />

      <div className="flex items-center gap-4">
        <div
          className={`relative h-16 w-16 sm:h-20 sm:w-20 rounded-2xl overflow-hidden border-2 shrink-0 transition-shadow ${
            playing
              ? "border-[#F97316] shadow-[0_0_24px_rgba(249,115,22,0.4)]"
              : "border-white/15"
          }`}
        >
          <SafeImg
            src={coverUrl || ""}
            alt={storyTitle}
            className="h-full w-full object-cover"
            fallback={
              <div className="h-full w-full bg-[#1A1D28] flex items-center justify-center">
                <Headphones className="h-7 w-7 text-[#F97316]" />
              </div>
            }
          />
        </div>

        <div className="min-w-0 flex-1 space-y-1">
          <div className="flex items-center gap-2">
            <span className="folio-mono text-[10px] font-extrabold uppercase tracking-wider px-2 py-0.5 rounded-md bg-[#F97316]/20 text-[#F97316]">
              {t("audioStory", "Audio Story")}
            </span>
            {playing && (
              <span className="inline-flex items-end gap-[2px] h-3">
                <span className="w-[2.5px] h-2 bg-[#F97316] rounded-full animate-pulse" />
                <span className="w-[2.5px] h-3 bg-[#F97316] rounded-full animate-pulse [animation-delay:150ms]" />
                <span className="w-[2.5px] h-1.5 bg-[#F97316] rounded-full animate-pulse [animation-delay:300ms]" />
              </span>
            )}
          </div>
          <div className="folio-display text-base sm:text-lg font-bold truncate">
            {chapterTitle}
          </div>
          <div className="text-xs text-[#FAF7F2]/70 truncate">
            {t("audioV2NarratorSelect", "Narrator")}: {active.narratorName}
          </div>
        </div>

        {narrations.length > 1 && (
          <select
            value={selectedIdx}
            onChange={(e) => {
              const idx = Number(e.target.value);
              setSelectedIdx(idx);
              setPlaying(false);
              setCurrentTime(0);
            }}
            className="h-8 rounded-lg bg-white/10 border border-white/15 px-2 text-xs text-[#FAF7F2]"
          >
            {narrations.map((n, i) => (
              <option key={n.id} value={i} className="text-black">
                {n.narratorName}
              </option>
            ))}
          </select>
        )}
      </div>

      {/* Scrub Bar */}
      <div className="space-y-1">
        <input
          type="range"
          min={0}
          max={duration > 0 ? duration : 1}
          step={0.25}
          value={Math.min(currentTime, duration || 1)}
          onChange={(e) => {
            const val = Number(e.target.value);
            if (audioRef.current) audioRef.current.currentTime = val;
            setCurrentTime(val);
          }}
          className="w-full h-1.5 accent-[#F97316] cursor-pointer"
        />
        <div className="flex items-center justify-between folio-mono text-[11px] text-[#FAF7F2]/65">
          <span>{fmtClock(currentTime)}</span>
          <span>{fmtClock(duration)}</span>
        </div>
      </div>

      {/* Playback Controls Row */}
      <div className="flex items-center justify-between gap-2">
        <button
          type="button"
          onClick={cycleSpeed}
          className="folio-mono text-xs font-bold px-2.5 py-1.5 rounded-lg bg-white/10 hover:bg-white/15 border border-white/15 cursor-pointer"
        >
          {speed}x
        </button>

        <div className="flex items-center gap-3">
          <button
            type="button"
            onClick={() => skip(-15)}
            className="p-2 rounded-full hover:bg-white/10 text-[#FAF7F2]/85 cursor-pointer"
            title="-15s"
          >
            <RotateCcw className="h-5 w-5" />
          </button>
          <button
            type="button"
            onClick={togglePlay}
            className="h-12 w-12 rounded-full bg-[#F97316] text-white shadow-lg shadow-orange-500/35 flex items-center justify-center hover:scale-105 transition-transform cursor-pointer"
            aria-label={playing ? "Pause" : "Play"}
          >
            {playing ? (
              <Pause className="h-5 w-5 fill-current" />
            ) : (
              <Play className="h-5 w-5 fill-current ml-0.5" />
            )}
          </button>
          <button
            type="button"
            onClick={() => skip(15)}
            className="p-2 rounded-full hover:bg-white/10 text-[#FAF7F2]/85 cursor-pointer"
            title="+15s"
          >
            <RotateCw className="h-5 w-5" />
          </button>
        </div>

        <div className="flex items-center gap-1.5">
          <button
            type="button"
            onClick={cycleSleep}
            className={`folio-mono text-[11px] font-bold px-2.5 py-1.5 rounded-lg border flex items-center gap-1 cursor-pointer ${
              sleepMin > 0
                ? "bg-[#F97316]/20 border-[#F97316] text-[#F97316]"
                : "bg-white/10 border-white/15 text-[#FAF7F2]/80 hover:bg-white/15"
            }`}
            title={t("audioV2SleepTimer", "Sleep Timer")}
          >
            <Moon className="h-3.5 w-3.5" />
            <span>{sleepMin > 0 ? `${sleepMin}m` : "Off"}</span>
          </button>
          <button
            type="button"
            onClick={() => setMuted((m) => !m)}
            className="p-1.5 rounded-lg bg-white/10 border border-white/15 text-[#FAF7F2]/80 hover:bg-white/15 cursor-pointer"
          >
            {muted ? (
              <VolumeX className="h-4 w-4 text-[#F97316]" />
            ) : (
              <Volume2 className="h-4 w-4" />
            )}
          </button>
        </div>
      </div>
    </div>
  );
}
