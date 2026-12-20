"use client";

import React, { useEffect, useRef, useState } from "react";
import { Pause, Play } from "lucide-react";

interface WebVoiceNotePlayerProps {
  audioUrl: string;
  durationMs?: number;
  waveform?: number[];
  isMine: boolean;
}

const FALLBACK_BARS = [
  0.28, 0.55, 0.78, 0.42, 0.92, 0.64, 0.35, 0.74, 0.88, 0.5, 0.32, 0.68, 0.95,
  0.6, 0.4, 0.82, 0.72, 0.48, 0.62, 0.36, 0.58, 0.8, 0.44, 0.3,
];

function formatClock(sec: number): string {
  const s = Math.max(0, Math.floor(sec));
  const m = Math.floor(s / 60);
  const rem = s % 60;
  return `${m}:${String(rem).padStart(2, "0")}`;
}

export function WebVoiceNotePlayer({
  audioUrl,
  durationMs,
  waveform,
  isMine,
}: WebVoiceNotePlayerProps) {
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const [playing, setPlaying] = useState(false);
  const [currentTime, setCurrentTime] = useState(0);
  const [duration, setDuration] = useState(
    durationMs && durationMs > 0 ? durationMs / 1000 : 0
  );
  const [speed, setSpeed] = useState<1 | 1.5 | 2>(1);

  useEffect(() => {
    const el = audioRef.current;
    if (!el) return;
    const onTime = () => setCurrentTime(el.currentTime || 0);
    const onMeta = () => {
      if (Number.isFinite(el.duration) && el.duration > 0) {
        setDuration(el.duration);
      }
    };
    const onEnded = () => {
      setPlaying(false);
      setCurrentTime(0);
    };
    el.addEventListener("timeupdate", onTime);
    el.addEventListener("loadedmetadata", onMeta);
    el.addEventListener("ended", onEnded);
    return () => {
      el.removeEventListener("timeupdate", onTime);
      el.removeEventListener("loadedmetadata", onMeta);
      el.removeEventListener("ended", onEnded);
    };
  }, [audioUrl]);

  const togglePlay = async () => {
    const el = audioRef.current;
    if (!el || !audioUrl) return;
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

  const cycleSpeed = () => {
    const next: 1 | 1.5 | 2 = speed === 1 ? 1.5 : speed === 1.5 ? 2 : 1;
    setSpeed(next);
    if (audioRef.current) audioRef.current.playbackRate = next;
  };

  const seekByRatio = (ratio: number) => {
    const el = audioRef.current;
    if (!el || duration <= 0) return;
    const target = Math.max(0, Math.min(1, ratio)) * duration;
    el.currentTime = target;
    setCurrentTime(target);
  };

  const bars =
    waveform && waveform.length >= 8 ? waveform.slice(0, 26) : FALLBACK_BARS;
  const progress = duration > 0 ? Math.min(1, currentTime / duration) : 0;

  return (
    <div className="flex items-center gap-2.5 w-[236px] sm:w-[252px] select-none">
      <audio ref={audioRef} src={audioUrl} preload="metadata" />
      <button
        type="button"
        onClick={togglePlay}
        className={`h-9 w-9 rounded-full flex items-center justify-center shrink-0 transition-transform active:scale-95 cursor-pointer ${
          isMine
            ? "bg-white/20 hover:bg-white/30 text-white"
            : "bg-[var(--signal-coral)] text-white hover:opacity-90"
        }`}
        aria-label={playing ? "Pause voice message" : "Play voice message"}
      >
        {playing ? (
          <Pause className="h-4 w-4 fill-current" />
        ) : (
          <Play className="h-4 w-4 fill-current ml-0.5" />
        )}
      </button>

      <div className="flex-1 min-w-0">
        <div
          className="h-6 flex items-center justify-between gap-[2px] cursor-pointer"
          onClick={(e) => {
            const rect = e.currentTarget.getBoundingClientRect();
            if (rect.width > 0) {
              seekByRatio((e.clientX - rect.left) / rect.width);
            }
          }}
        >
          {bars.map((v, idx) => {
            const ratio = (idx + 1) / bars.length;
            const active = ratio <= progress;
            const px = Math.max(4, Math.min(22, Math.round(v * 22)));
            return (
              <span
                key={idx}
                style={{ height: `${px}px` }}
                className={`w-[3px] rounded-full transition-colors ${
                  active
                    ? isMine
                      ? "bg-white"
                      : "bg-[var(--signal-coral)]"
                    : isMine
                      ? "bg-white/35"
                      : "bg-ink-muted/35"
                }`}
              />
            );
          })}
        </div>

        <div className="mt-1 flex items-center justify-between">
          <span
            className={`folio-mono text-[10px] font-semibold ${
              isMine ? "text-white/80" : "text-ink-muted"
            }`}
          >
            {formatClock(playing || currentTime > 0 ? currentTime : duration)}
          </span>
          <button
            type="button"
            onClick={cycleSpeed}
            className={`folio-mono text-[10px] font-bold px-1.5 py-0.5 rounded cursor-pointer ${
              isMine
                ? "bg-white/15 text-white hover:bg-white/25"
                : "bg-canvas text-ink-primary border border-border-subtle hover:border-coral"
            }`}
          >
            {speed}x
          </button>
        </div>
      </div>
    </div>
  );
}
