"use client";

import React, { useCallback, useEffect, useRef, useState } from "react";
import {
  Check,
  Headphones,
  Mic,
  Pause,
  Play,
  RotateCcw,
  Scissors,
  Sliders,
  Sparkles,
  Square,
  Upload,
  Volume2,
  X,
} from "lucide-react";
import { useI18n } from "@/components/LocaleProvider";
import {
  analyzeBufferLoudness,
  BufferLoudnessProfile,
  createLiveStudioChain,
  decodeAudioBlobToBuffer,
  DEFAULT_MASTERING_SETTINGS,
  encodeAudioBufferToWavBlob,
  extractBufferWaveform,
  LiveStudioChainHandles,
  renderMasteredAudio,
  settingsForPreset,
  StudioMasteringSettings,
  StudioPresetId,
} from "@/lib/web-audio-dsp";

export type StudioPublishTarget = "narration" | "voiceNote";

interface WebAudioStudioModalProps {
  open: boolean;
  chapterTitle: string;
  initialScript: string;
  modeLabel: string;
  initialPublishTarget?: StudioPublishTarget;
  allowTargetSwitch?: boolean;
  initialAudioFile?: File | null;
  onClose: () => void;
  onPublish: (result: {
    file: File;
    durationSec: number;
    scriptText: string;
    publishTarget: StudioPublishTarget;
  }) => Promise<void>;
}

export function WebAudioStudioModal({
  open,
  chapterTitle,
  initialScript,
  modeLabel,
  initialPublishTarget = "narration",
  allowTargetSwitch = false,
  initialAudioFile = null,
  onClose,
  onPublish,
}: WebAudioStudioModalProps) {
  const { t } = useI18n();

  const [step, setStep] = useState<"record" | "master">("record");
  const [publishTarget, setPublishTarget] = useState<StudioPublishTarget>(
    initialPublishTarget
  );
  const [scriptTab, setScriptTab] = useState<"read" | "write">("read");
  const [scriptText, setScriptText] = useState(initialScript);
  const [fontSize, setFontSize] = useState(18);
  const [autoScroll, setAutoScroll] = useState(true);
  const [scrollSpeed, setScrollSpeed] = useState(1.2);

  // Microphone & Recording State
  const [devices, setDevices] = useState<MediaDeviceInfo[]>([]);
  const [selectedDeviceId, setSelectedDeviceId] = useState<string>("");
  const [hwNoiseSuppression, setHwNoiseSuppression] = useState(true);
  const [countdownEnabled, setCountdownEnabled] = useState(false);
  const [countdownSec, setCountdownSec] = useState(0);
  const [recState, setRecState] = useState<"idle" | "recording" | "paused">("idle");
  const [recSeconds, setRecSeconds] = useState(0);
  const [liveDb, setLiveDb] = useState(-60);
  const [peakDb, setPeakDb] = useState(-60);
  const [isClipping, setIsClipping] = useState(false);

  // Recorded / Imported Audio + Mastering State
  const [sourceBlob, setSourceBlob] = useState<Blob | null>(null);
  const [sourceBuffer, setSourceBuffer] = useState<AudioBuffer | null>(null);
  const [waveformPeaks, setWaveformPeaks] = useState<number[]>([]);
  const [settings, setSettings] = useState<StudioMasteringSettings>(
    DEFAULT_MASTERING_SETTINGS
  );
  const [listenMode, setListenMode] = useState<"mastered" | "original">("mastered");
  const [isPreviewPlaying, setIsPreviewPlaying] = useState(false);
  const [previewPosSec, setPreviewPosSec] = useState(0);
  const [publishing, setPublishing] = useState(false);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);

  // Refs
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const teleprompterRef = useRef<HTMLDivElement | null>(null);
  const mediaStreamRef = useRef<MediaStream | null>(null);
  const mediaRecorderRef = useRef<MediaRecorder | null>(null);
  const recChunksRef = useRef<BlobPart[]>([]);
  const recCtxRef = useRef<AudioContext | null>(null);
  const analyserRef = useRef<AnalyserNode | null>(null);
  const animFrameRef = useRef<number | null>(null);
  const liveBarsRef = useRef<number[]>(Array(64).fill(0.03));
  const recTimerRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const countdownTimerRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const autoScrollTimerRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const previewCtxRef = useRef<AudioContext | null>(null);
  const previewAudioRef = useRef<HTMLAudioElement | null>(null);
  const previewWavUrlRef = useRef<string | null>(null);
  const liveChainRef = useRef<LiveStudioChainHandles | null>(null);
  const loudnessProfileRef = useRef<BufferLoudnessProfile>({
    peak: 0,
    activeRms: 0.17,
    voiceRms: 0.17,
    targetLufsGain: 1.0,
  });
  const settingsRef = useRef<StudioMasteringSettings>(DEFAULT_MASTERING_SETTINGS);
  const listenModeRef = useRef<"mastered" | "original">("mastered");
  const previewTickRef = useRef<ReturnType<typeof setInterval> | null>(null);
  const importInputRef = useRef<HTMLInputElement | null>(null);
  const loadedInitialFileRef = useRef<File | null>(null);

  useEffect(() => {
    settingsRef.current = settings;
  }, [settings]);

  useEffect(() => {
    listenModeRef.current = listenMode;
  }, [listenMode]);

  useEffect(() => {
    const id = requestAnimationFrame(() => setScriptText(initialScript));
    return () => cancelAnimationFrame(id);
  }, [initialScript, open]);

  useEffect(() => {
    if (!open) return;
    const id = requestAnimationFrame(() => setPublishTarget(initialPublishTarget));
    return () => cancelAnimationFrame(id);
  }, [initialPublishTarget, open]);

  // Enumerate microphone devices when modal opens
  useEffect(() => {
    if (!open || typeof navigator === "undefined" || !navigator.mediaDevices?.enumerateDevices) {
      return;
    }
    navigator.mediaDevices
      .enumerateDevices()
      .then((list) => {
        const mics = list.filter((d) => d.kind === "audioinput");
        setDevices(mics);
        if (mics.length > 0 && !selectedDeviceId) {
          setSelectedDeviceId(mics[0].deviceId);
        }
      })
      .catch(() => {});
  }, [open, selectedDeviceId]);

  const pausePreview = useCallback(() => {
    if (previewTickRef.current) {
      clearInterval(previewTickRef.current);
      previewTickRef.current = null;
    }
    try {
      previewAudioRef.current?.pause();
    } catch {}
    liveChainRef.current?.setGateActive(false);
    setIsPreviewPlaying(false);
  }, []);

  const disposePreviewEngine = useCallback(() => {
    pausePreview();
    liveChainRef.current?.dispose();
    liveChainRef.current = null;
    if (previewAudioRef.current) {
      try {
        previewAudioRef.current.pause();
        previewAudioRef.current.src = "";
      } catch {}
      previewAudioRef.current = null;
    }
    if (previewCtxRef.current) {
      previewCtxRef.current.close().catch(() => {});
      previewCtxRef.current = null;
    }
    if (previewWavUrlRef.current) {
      URL.revokeObjectURL(previewWavUrlRef.current);
      previewWavUrlRef.current = null;
    }
  }, [pausePreview]);

  const stopPreview = useCallback(() => {
    pausePreview();
  }, [pausePreview]);

  const cancelCountdown = useCallback(() => {
    if (countdownTimerRef.current) {
      clearInterval(countdownTimerRef.current);
      countdownTimerRef.current = null;
    }
    setCountdownSec(0);
  }, []);

  const cleanupRecordingHandles = useCallback(() => {
    if (recTimerRef.current) clearInterval(recTimerRef.current);
    if (countdownTimerRef.current) clearInterval(countdownTimerRef.current);
    if (autoScrollTimerRef.current) clearInterval(autoScrollTimerRef.current);
    if (animFrameRef.current) cancelAnimationFrame(animFrameRef.current);
    recTimerRef.current = null;
    countdownTimerRef.current = null;
    autoScrollTimerRef.current = null;
    animFrameRef.current = null;
    try {
      if (mediaRecorderRef.current && mediaRecorderRef.current.state !== "inactive") {
        mediaRecorderRef.current.stop();
      }
    } catch {}
    mediaStreamRef.current?.getTracks().forEach((tr) => tr.stop());
    mediaStreamRef.current = null;
    if (recCtxRef.current) {
      recCtxRef.current.close().catch(() => {});
      recCtxRef.current = null;
    }
    analyserRef.current = null;
  }, []);

  useEffect(() => {
    if (!open) {
      disposePreviewEngine();
      cleanupRecordingHandles();
      loadedInitialFileRef.current = null;
      const id = requestAnimationFrame(() => {
        setStep("record");
        setRecState("idle");
        setRecSeconds(0);
        setCountdownSec(0);
        setSourceBlob(null);
        setSourceBuffer(null);
        setWaveformPeaks([]);
        setPreviewPosSec(0);
        setErrorMsg(null);
      });
      return () => {
        cancelAnimationFrame(id);
        disposePreviewEngine();
        cleanupRecordingHandles();
      };
    }
    return () => {
      disposePreviewEngine();
      cleanupRecordingHandles();
    };
  }, [open, disposePreviewEngine, cleanupRecordingHandles]);

  // Real-time 60fps Canvas Waveform & dBFS VU Sampler
  const drawWaveformLoop = useCallback(() => {
    const analyser = analyserRef.current;
    const canvas = canvasRef.current;
    if (!analyser || !canvas) return;

    const data = new Float32Array(analyser.fftSize);
    const renderFrame = () => {
      if (!analyserRef.current) return;
      analyserRef.current.getFloatTimeDomainData(data);

      let sumSq = 0;
      let peak = 0;
      for (let i = 0; i < data.length; i++) {
        const abs = Math.abs(data[i]);
        sumSq += data[i] * data[i];
        if (abs > peak) peak = abs;
      }
      const rms = Math.sqrt(sumSq / data.length);
      const db = rms > 0.00001 ? Math.max(-60, Math.min(0, 20 * Math.log10(rms))) : -60;
      const peakDbVal = peak > 0.00001 ? Math.max(-60, Math.min(0, 20 * Math.log10(peak))) : -60;

      setLiveDb(db);
      setPeakDb((prev) => (peakDbVal > prev ? peakDbVal : Math.max(-60, prev - 0.6)));
      setIsClipping(peak >= 0.96);

      const norm = Math.max(0.03, Math.min(1, (db + 52) / 46));
      const bars = liveBarsRef.current;
      bars.shift();
      bars.push(norm);

      const ctx = canvas.getContext("2d");
      if (ctx) {
        const w = canvas.width;
        const h = canvas.height;
        ctx.clearRect(0, 0, w, h);

        // Baseline
        ctx.strokeStyle = "rgba(148, 163, 184, 0.2)";
        ctx.lineWidth = 1;
        ctx.beginPath();
        ctx.moveTo(0, h / 2);
        ctx.lineTo(w, h / 2);
        ctx.stroke();

        const stepX = w / bars.length;
        const barW = Math.max(2.5, stepX * 0.56);
        for (let i = 0; i < bars.length; i++) {
          const v = bars[i];
          const bh = Math.max(4, v * h * 0.88);
          const x = i * stepX + (stepX - barW) / 2;
          const y = (h - bh) / 2;
          const alpha = 0.38 + (i / bars.length) * 0.62;
          ctx.fillStyle =
            v > 0.92
              ? "#EF4444"
              : `rgba(249, 115, 22, ${alpha.toFixed(2)})`;
          ctx.beginPath();
          ctx.roundRect(x, y, barW, bh, barW / 2);
          ctx.fill();
        }
      }

      animFrameRef.current = requestAnimationFrame(renderFrame);
    };
    animFrameRef.current = requestAnimationFrame(renderFrame);
  }, []);

  const loadDecodedAudioForMastering = useCallback(async (blob: Blob) => {
    setErrorMsg(null);
    try {
      disposePreviewEngine();
      const buf = await decodeAudioBlobToBuffer(blob);
      const peaks = extractBufferWaveform(buf, 72);
      loudnessProfileRef.current = analyzeBufferLoudness(buf);
      const wavBlob = encodeAudioBufferToWavBlob(buf);
      previewWavUrlRef.current = URL.createObjectURL(wavBlob);

      setSourceBlob(blob);
      setSourceBuffer(buf);
      setWaveformPeaks(peaks);
      setSettings((prev) =>
        settingsForPreset(prev.preset === "original" ? "broadcast" : prev.preset, 0, buf.duration)
      );
      setListenMode("mastered");
      setPreviewPosSec(0);
      setStep("master");
    } catch (e) {
      setErrorMsg(
        t("audioV2ProcessingFailed", "Audio processing failed: {error}", {
          error: e instanceof Error ? e.message : String(e),
        })
      );
    }
  }, [t, disposePreviewEngine]);

  // Auto-load preselected audio file (e.g. from quick-upload or quick-record on Studio page)
  useEffect(() => {
    if (open && initialAudioFile && loadedInitialFileRef.current !== initialAudioFile) {
      loadedInitialFileRef.current = initialAudioFile;
      void loadDecodedAudioForMastering(initialAudioFile);
    }
  }, [open, initialAudioFile, loadDecodedAudioForMastering]);

  // Soft Web Audio countdown cue tone
  const playCountdownTone = useCallback((highPitch = false) => {
    try {
      const AudioCtx =
        window.AudioContext ||
        (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
      if (!AudioCtx) return;
      const ctx = new AudioCtx();
      const osc = ctx.createOscillator();
      const gain = ctx.createGain();
      osc.type = "sine";
      osc.frequency.value = highPitch ? 880 : 620;
      gain.gain.setValueAtTime(0.08, ctx.currentTime);
      gain.gain.exponentialRampToValueAtTime(0.001, ctx.currentTime + 0.11);
      osc.connect(gain);
      gain.connect(ctx.destination);
      osc.start();
      osc.stop(ctx.currentTime + 0.12);
      setTimeout(() => {
        ctx.close().catch(() => {});
      }, 220);
    } catch {
      // non-fatal cue sound error
    }
  }, []);

  // Start Mic Recording (immediate)
  const startRecordingNow = async () => {
    setErrorMsg(null);
    if (
      typeof navigator === "undefined" ||
      !navigator.mediaDevices?.getUserMedia ||
      typeof MediaRecorder === "undefined"
    ) {
      setErrorMsg(
        t(
          "webMicPermissionDenied",
          "Microphone recording is not supported in this browser or insecure context."
        )
      );
      return;
    }

    try {
      const stream = await navigator.mediaDevices.getUserMedia({
        audio: {
          ...(selectedDeviceId ? { deviceId: { exact: selectedDeviceId } } : {}),
          echoCancellation: hwNoiseSuppression,
          noiseSuppression: hwNoiseSuppression,
          autoGainControl: hwNoiseSuppression,
        },
      });
      mediaStreamRef.current = stream;

      const AudioCtx =
        window.AudioContext ||
        (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
      const ctx = new AudioCtx();
      if (ctx.state === "suspended") {
        await ctx.resume().catch(() => {});
      }
      const src = ctx.createMediaStreamSource(stream);
      const analyser = ctx.createAnalyser();
      analyser.fftSize = 2048;
      analyser.smoothingTimeConstant = 0.65;
      src.connect(analyser);
      recCtxRef.current = ctx;
      analyserRef.current = analyser;

      const mimes = [
        "audio/webm;codecs=opus",
        "audio/webm",
        "audio/mp4",
        "audio/ogg;codecs=opus",
      ];
      const chosen =
        typeof MediaRecorder.isTypeSupported === "function"
          ? mimes.find((m) => MediaRecorder.isTypeSupported(m)) || ""
          : "";

      recChunksRef.current = [];
      const rec = chosen
        ? new MediaRecorder(stream, { mimeType: chosen, audioBitsPerSecond: 128000 })
        : new MediaRecorder(stream);

      rec.ondataavailable = (ev) => {
        if (ev.data && ev.data.size > 0) recChunksRef.current.push(ev.data);
      };
      rec.onstop = async () => {
        const rawMime = (rec.mimeType || chosen || "audio/webm").split(";")[0];
        const blob = new Blob(recChunksRef.current, { type: rawMime || "audio/webm" });
        cleanupRecordingHandles();
        setRecState("idle");
        if (blob.size > 0) {
          await loadDecodedAudioForMastering(blob);
        }
      };

      mediaRecorderRef.current = rec;
      liveBarsRef.current = Array(64).fill(0.03);
      rec.start(200);
      setScriptTab("read");
      setRecState("recording");
      setRecSeconds(0);
      setPeakDb(-60);
      setLiveDb(-60);

      recTimerRef.current = setInterval(() => {
        setRecSeconds((s) => s + 1);
      }, 1000);

      if (autoScroll) {
        autoScrollTimerRef.current = setInterval(() => {
          if (teleprompterRef.current) {
            teleprompterRef.current.scrollTop += scrollSpeed;
          }
        }, 45);
      }

      drawWaveformLoop();
    } catch {
      setErrorMsg(t("webMicPermissionDenied", "Microphone permission denied."));
    }
  };

  // Start Recording with optional 3-2-1 countdown
  const startRecording = () => {
    if (countdownSec > 0) {
      cancelCountdown();
      return;
    }
    if (!countdownEnabled) {
      void startRecordingNow();
      return;
    }
    setErrorMsg(null);
    let remaining = 3;
    setCountdownSec(remaining);
    playCountdownTone(false);
    countdownTimerRef.current = setInterval(() => {
      remaining -= 1;
      if (remaining > 0) {
        setCountdownSec(remaining);
        playCountdownTone(false);
      } else {
        if (countdownTimerRef.current) {
          clearInterval(countdownTimerRef.current);
          countdownTimerRef.current = null;
        }
        setCountdownSec(0);
        playCountdownTone(true);
        void startRecordingNow();
      }
    }, 1000);
  };

  const togglePauseRecording = () => {
    const rec = mediaRecorderRef.current;
    if (!rec) return;
    if (recState === "recording" && rec.state === "recording") {
      rec.pause();
      if (recTimerRef.current) clearInterval(recTimerRef.current);
      if (autoScrollTimerRef.current) clearInterval(autoScrollTimerRef.current);
      if (animFrameRef.current) cancelAnimationFrame(animFrameRef.current);
      setRecState("paused");
    } else if (recState === "paused" && rec.state === "paused") {
      rec.resume();
      recTimerRef.current = setInterval(() => setRecSeconds((s) => s + 1), 1000);
      if (autoScroll) {
        autoScrollTimerRef.current = setInterval(() => {
          if (teleprompterRef.current) teleprompterRef.current.scrollTop += scrollSpeed;
        }, 45);
      }
      drawWaveformLoop();
      setRecState("recording");
    }
  };

  const stopRecording = () => {
    const rec = mediaRecorderRef.current;
    if (rec && rec.state !== "inactive") {
      try {
        rec.requestData();
      } catch {
        // ignore if unsupported
      }
      rec.stop();
    }
  };

  // External Audio Import (MP3, M4A, WAV, OGG, WEBM) -> goes straight to Studio Mix & Trim!
  const handleExternalImport = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = "";
    if (!file) return;
    await loadDecodedAudioForMastering(file);
  };

  // LIVE Real-Time A/B Preview using HTMLAudioElement (preservesPitch = true) + persistent LiveStudioChain.
  // Tweak EQ, Reverb, Volume, Speed, Pitch, Noise Gate, -16 LUFS, or A/B Original/Mastered in real time WITHOUT restarting!
  const ensureLivePreviewEngine = useCallback(() => {
    if (previewAudioRef.current && previewCtxRef.current && liveChainRef.current) {
      return {
        audio: previewAudioRef.current,
        ctx: previewCtxRef.current,
        chain: liveChainRef.current,
      };
    }
    if (!sourceBuffer) return null;

    if (!previewWavUrlRef.current) {
      const wavBlob = encodeAudioBufferToWavBlob(sourceBuffer);
      previewWavUrlRef.current = URL.createObjectURL(wavBlob);
    }

    const audio = new Audio(previewWavUrlRef.current);
    audio.preload = "auto";
    // Decouple speed from pitch natively in the browser!
    const pitchAudio = audio as HTMLAudioElement & {
      preservesPitch?: boolean;
      mozPreservesPitch?: boolean;
      webkitPreservesPitch?: boolean;
    };
    pitchAudio.preservesPitch = true;
    pitchAudio.mozPreservesPitch = true;
    pitchAudio.webkitPreservesPitch = true;

    const AudioCtx =
      window.AudioContext ||
      (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    const ctx = new AudioCtx();
    const mediaSrc = ctx.createMediaElementSource(audio);
    const chain = createLiveStudioChain(
      ctx,
      mediaSrc,
      ctx.destination,
      settingsRef.current,
      loudnessProfileRef.current,
      listenModeRef.current === "original"
    );

    audio.onended = () => {
      if (previewAudioRef.current === audio) {
        pausePreview();
        setPreviewPosSec(Math.max(0, settingsRef.current.trimStartSec));
      }
    };

    previewAudioRef.current = audio;
    previewCtxRef.current = ctx;
    liveChainRef.current = chain;
    return { audio, ctx, chain };
  }, [sourceBuffer, pausePreview]);

  // Real-time DSP parameter sync: updates Web Audio graph + playbackRate LIVE without stopping audio!
  useEffect(() => {
    const isBypassed = listenMode === "original";
    liveChainRef.current?.update(settings, isBypassed);
    const audio = previewAudioRef.current;
    if (audio) {
      const targetSpeed = isBypassed
        ? 1.0
        : Math.max(0.7, Math.min(1.5, settings.speed));
      if (Math.abs(audio.playbackRate - targetSpeed) > 0.001) {
        audio.playbackRate = targetSpeed;
      }
    }
  }, [settings, listenMode]);

  const startLivePreview = useCallback(
    (modeOverride?: "mastered" | "original", offsetOverride?: number) => {
      if (!sourceBuffer) return;
      const engine = ensureLivePreviewEngine();
      if (!engine) return;

      const { audio, ctx, chain } = engine;
      const activeMode = modeOverride ?? listenModeRef.current;
      const curSettings = settingsRef.current;
      const isBypassed = activeMode === "original";

      const startSec = Math.max(0, curSettings.trimStartSec);
      const endSec =
        curSettings.trimEndSec > startSec + 0.3
          ? Math.min(sourceBuffer.duration, curSettings.trimEndSec)
          : sourceBuffer.duration;
      const basePos = offsetOverride ?? previewPosSec;
      const clampedOffset =
        basePos >= endSec - 0.12 || basePos < startSec
          ? startSec
          : Math.max(startSec, Math.min(endSec - 0.1, basePos));

      if (ctx.state === "suspended") {
        void ctx.resume().catch(() => {});
      }
      chain.update(curSettings, isBypassed);
      chain.setGateActive(true);
      audio.playbackRate = isBypassed
        ? 1.0
        : Math.max(0.7, Math.min(1.5, curSettings.speed));

      if (offsetOverride !== undefined || audio.paused || Math.abs(audio.currentTime - clampedOffset) > 0.25) {
        try {
          audio.currentTime = clampedOffset;
        } catch {}
      }

      void audio.play().catch((err) => {
        console.error("Live preview play failed:", err);
      });
      setIsPreviewPlaying(true);

      if (previewTickRef.current) {
        clearInterval(previewTickRef.current);
      }
      previewTickRef.current = setInterval(() => {
        const a = previewAudioRef.current;
        if (!a) return;
        const s = settingsRef.current;
        const sStart = Math.max(0, s.trimStartSec);
        const sEnd =
          s.trimEndSec > sStart + 0.3
            ? Math.min(sourceBuffer.duration, s.trimEndSec)
            : sourceBuffer.duration;
        const cur = a.currentTime;
        if (cur >= sEnd - 0.04) {
          pausePreview();
          try {
            a.currentTime = sStart;
          } catch {}
          setPreviewPosSec(sStart);
          return;
        }
        setPreviewPosSec(Math.min(sEnd, cur));
      }, 60);
    },
    [sourceBuffer, previewPosSec, ensureLivePreviewEngine, pausePreview]
  );

  // Updates settings smoothly — active live preview picks up every change instantaneously!
  const updateSettings = (patch: Partial<StudioMasteringSettings>) => {
    setSettings((prev) => ({ ...prev, ...patch }));
  };

  // Publish Mastered Audio
  const handleConfirmPublish = async () => {
    if (!sourceBuffer || !sourceBlob || publishing) return;
    stopPreview();
    setPublishing(true);
    setErrorMsg(null);
    try {
      const hasTrim =
        settings.trimStartSec > 0.25 ||
        sourceBuffer.duration - settings.trimEndSec > 0.25;
      const hasEffects =
        settings.noiseLevel > 0 ||
        settings.voiceClarity ||
        settings.loudnessNormalize ||
        Math.abs((settings.volume ?? 1) - 1) >= 0.01 ||
        Math.abs(settings.bass) >= 0.1 ||
        Math.abs(settings.mid) >= 0.1 ||
        Math.abs(settings.treble) >= 0.1 ||
        settings.reverb ||
        Math.abs(settings.speed - 1) >= 0.01 ||
        Math.abs(settings.pitch - 1) >= 0.01;

      // Guard against publishing dead silence (e.g. muted or wrong Windows virtual mic)
      let rawPeak = 0;
      for (let ch = 0; ch < sourceBuffer.numberOfChannels; ch++) {
        const d = sourceBuffer.getChannelData(ch);
        for (let i = 0; i < d.length; i += 4) {
          const a = Math.abs(d[i]);
          if (a > rawPeak) rawPeak = a;
        }
      }
      if (rawPeak < 0.00015) {
        setErrorMsg(
          t(
            "audioV2SilentMicError",
            "No sound was captured from the microphone (silent recording). Please select another microphone above or check your system microphone volume."
          )
        );
        return;
      }

      const rawMime = (sourceBlob.type || "").toLowerCase();
      const needsUniversalWav =
        hasTrim || hasEffects || !rawMime || rawMime.includes("webm") || rawMime.includes("ogg");

      let outFile: File;
      let outDurationSec: number;

      if (needsUniversalWav) {
        const rendered = await renderMasteredAudio(sourceBuffer, settings);
        outFile = new File(
          [rendered.blob],
          `codex_mastered_${Date.now()}.wav`,
          { type: "audio/wav" }
        );
        outDurationSec = rendered.durationSec;
      } else {
        const mime = sourceBlob.type || "audio/mp4";
        const ext = mime.includes("mp4")
          ? "m4a"
          : mime.includes("mpeg")
            ? "mp3"
            : mime.includes("wav")
              ? "wav"
              : "m4a";
        outFile = new File([sourceBlob], `codex_raw_${Date.now()}.${ext}`, {
          type: mime,
        });
        outDurationSec = Math.max(1, Math.round(sourceBuffer.duration));
      }

      await onPublish({
        file: outFile,
        durationSec: outDurationSec,
        scriptText,
        publishTarget,
      });
      onClose();
    } catch (e) {
      setErrorMsg(
        e instanceof Error ? e.message : String(e)
      );
    } finally {
      setPublishing(false);
    }
  };

  if (!open) return null;

  const fmtSec = (s: number) => {
    const clean = Math.max(0, Math.floor(s));
    return `${String(Math.floor(clean / 60)).padStart(2, "0")}:${String(clean % 60).padStart(2, "0")}`;
  };

  const totalDur = sourceBuffer?.duration ?? 0;
  const presets: Array<{ id: StudioPresetId; icon: string; label: string }> = [
    { id: "broadcast", icon: "🎙️", label: t("audioV2PresetBroadcast", "Broadcast Pro") },
    { id: "warmBook", icon: "📖", label: t("audioV2PresetWarmBook", "Warm Audiobook") },
    { id: "deepClean", icon: "🧹", label: t("audioV2PresetDeepClean", "Deep Clean") },
    { id: "cinematic", icon: "🎭", label: t("audioV2PresetCinematic", "Cinematic") },
    { id: "original", icon: "🎚️", label: t("audioV2PresetOriginal", "Original") },
  ];

  const vuNorm = Math.max(0, Math.min(100, ((liveDb + 60) / 60) * 100));

  return (
    <div className="fixed inset-0 z-50 bg-black/75 backdrop-blur-md flex items-center justify-center p-2 sm:p-4">
      <div className="w-full max-w-4xl max-h-[92vh] rounded-[24px] bg-card border border-border-subtle shadow-2xl flex flex-col overflow-hidden">
        {/* Top Studio Bar */}
        <header className="px-5 py-3.5 border-b border-border-subtle flex items-center justify-between gap-3 bg-card">
          <div className="flex items-center gap-3 min-w-0">
            <div className="h-10 w-10 rounded-xl bg-[var(--signal-coral)]/15 border border-coral/35 flex items-center justify-center shrink-0">
              <Mic className="h-5 w-5 text-coral" />
            </div>
            <div className="min-w-0">
              <div className="folio-mono text-[10px] font-bold uppercase text-coral tracking-wider">
                {t("audioV2StudioTitle", "Audio Studio")} ·{" "}
                {allowTargetSwitch
                  ? publishTarget === "voiceNote"
                    ? t("webAuthorVoiceNoteTitle", "Author's Voice Note")
                    : t("audioStory", "Chapter Narration")
                  : modeLabel}
              </div>
              <h2 className="folio-display text-base sm:text-lg font-bold truncate">
                {chapterTitle}
              </h2>
            </div>
          </div>

          {allowTargetSwitch && (
            <div className="flex items-center gap-1 bg-canvas p-1 rounded-xl border border-border-subtle">
              <button
                type="button"
                onClick={() => setPublishTarget("narration")}
                className={`px-2.5 py-1 rounded-lg text-[11px] font-bold cursor-pointer transition-colors ${
                  publishTarget === "narration"
                    ? "bg-[var(--signal-coral)] text-white"
                    : "text-ink-secondary hover:text-ink-primary"
                }`}
              >
                {t("audioStory", "Chapter Narration")}
              </button>
              <button
                type="button"
                onClick={() => setPublishTarget("voiceNote")}
                className={`px-2.5 py-1 rounded-lg text-[11px] font-bold cursor-pointer transition-colors ${
                  publishTarget === "voiceNote"
                    ? "bg-[var(--signal-coral)] text-white"
                    : "text-ink-secondary hover:text-ink-primary"
                }`}
              >
                {t("webAuthorVoiceNoteTitle", "Voice Note")}
              </button>
            </div>
          )}

          {/* Stepper Pills */}
          <div className="hidden sm:flex items-center gap-1.5 bg-canvas p-1 rounded-xl border border-border-subtle">
            <button
              type="button"
              onClick={() => {
                stopPreview();
                setStep("record");
              }}
              className={`px-3 py-1 rounded-lg text-xs font-bold cursor-pointer ${
                step === "record"
                  ? "bg-[var(--signal-coral)] text-white"
                  : "text-ink-secondary hover:text-ink-primary"
              }`}
            >
              1. {t("audioV2StepRecord", "Record")}
            </button>
            <button
              type="button"
              disabled={!sourceBuffer}
              onClick={() => setStep("master")}
              className={`px-3 py-1 rounded-lg text-xs font-bold cursor-pointer disabled:opacity-40 ${
                step === "master"
                  ? "bg-[var(--signal-coral)] text-white"
                  : "text-ink-secondary hover:text-ink-primary"
              }`}
            >
              2. {t("audioV2StepMaster", "Studio Mix")}
            </button>
          </div>

          <button
            type="button"
            onClick={onClose}
            className="p-2 rounded-xl border border-border-subtle hover:bg-elevated cursor-pointer"
          >
            <X className="h-4 w-4" />
          </button>
        </header>

        {errorMsg && (
          <div className="mx-5 mt-3 p-3 rounded-xl bg-red-500/12 border border-red-500/35 text-xs text-red-500 font-semibold">
            {errorMsg}
          </div>
        )}

        {/* STEP 1: RECORD + EXTERNAL AUDIO IMPORT + SMART TELEPROMPTER */}
        {step === "record" ? (
          <div className="flex-1 overflow-y-auto p-4 sm:p-5 space-y-4">
            {/* Teleprompter Card */}
            <div className="rounded-[18px] border border-border-subtle bg-canvas overflow-hidden">
              <div className="px-4 py-2.5 border-b border-border-subtle bg-card/70 flex flex-wrap items-center justify-between gap-2">
                <div className="flex items-center gap-1 bg-canvas p-0.5 rounded-lg border border-border-subtle">
                  <button
                    type="button"
                    onClick={() => setScriptTab("read")}
                    className={`px-3 py-1 rounded-md text-xs font-bold cursor-pointer ${
                      scriptTab === "read"
                        ? "bg-[var(--signal-coral)] text-white"
                        : "text-ink-secondary"
                    }`}
                  >
                    {t("scriptReading", "Teleprompter")}
                  </button>
                  <button
                    type="button"
                    onClick={() => setScriptTab("write")}
                    className={`px-3 py-1 rounded-md text-xs font-bold cursor-pointer ${
                      scriptTab === "write"
                        ? "bg-[var(--signal-coral)] text-white"
                        : "text-ink-secondary"
                    }`}
                  >
                    {t("scriptWriting", "Edit Script")}
                  </button>
                </div>

                <div className="flex items-center gap-2 text-xs">
                  <button
                    type="button"
                    onClick={() => setFontSize((f) => Math.max(14, f - 2))}
                    className="px-2 py-1 rounded-md border border-border-subtle hover:border-coral cursor-pointer"
                  >
                    A-
                  </button>
                  <button
                    type="button"
                    onClick={() => setFontSize((f) => Math.min(30, f + 2))}
                    className="px-2 py-1 rounded-md border border-border-subtle hover:border-coral cursor-pointer"
                  >
                    A+
                  </button>
                  <label className="flex items-center gap-1.5 text-[11px] text-ink-secondary ml-1">
                    <input
                      type="checkbox"
                      checked={autoScroll}
                      onChange={(e) => setAutoScroll(e.target.checked)}
                    />
                    <span>{t("okumaHizi", "Auto-Scroll")}</span>
                  </label>
                  {autoScroll && (
                    <input
                      type="range"
                      min={0.4}
                      max={3.5}
                      step={0.2}
                      value={scrollSpeed}
                      onChange={(e) => setScrollSpeed(Number(e.target.value))}
                      className="w-16 accent-[var(--signal-coral)]"
                    />
                  )}
                </div>
              </div>

              {scriptTab === "read" ? (
                <div className="relative">
                  <div
                    ref={teleprompterRef}
                    style={{ fontSize: `${fontSize}px` }}
                    className="h-52 sm:h-60 overflow-y-auto px-6 py-10 whitespace-pre-wrap font-serif leading-relaxed text-ink-primary text-center"
                  >
                    {scriptText.trim() ||
                      t("writeYourScript", "Write or paste your chapter script here...")}
                  </div>
                  {recState === "recording" && (
                    <div className="pointer-events-none absolute inset-x-8 top-1/2 -translate-y-1/2 h-[2px] bg-[var(--signal-coral)]/45" />
                  )}
                </div>
              ) : (
                <textarea
                  value={scriptText}
                  onChange={(e) => setScriptText(e.target.value)}
                  rows={8}
                  placeholder={t("writeYourScript", "Write your chapter script...")}
                  className="w-full p-4 bg-canvas text-sm leading-relaxed focus:outline-none resize-none"
                />
              )}
            </div>

            {/* Mic Settings Row */}
            <div className="flex flex-wrap items-center justify-between gap-3 px-1 text-xs">
              <div className="flex items-center gap-2">
                <span className="folio-mono text-[11px] font-bold text-ink-muted">
                  {t("audioV2SelectMic", "Microphone")}:
                </span>
                <select
                  value={selectedDeviceId}
                  onChange={(e) => setSelectedDeviceId(e.target.value)}
                  disabled={recState !== "idle" || countdownSec > 0}
                  className="h-8 rounded-lg border border-border-subtle bg-canvas px-2.5 text-xs max-w-[230px]"
                >
                  {devices.length === 0 ? (
                    <option value="">
                      {t("audioV2DefaultMic", "Default Microphone")}
                    </option>
                  ) : (
                    devices.map((d, idx) => (
                      <option key={d.deviceId || idx} value={d.deviceId}>
                        {d.label ||
                          t("audioV2MicNumber", "Microphone {n}", {
                            n: idx + 1,
                          })}
                      </option>
                    ))
                  )}
                </select>
              </div>
              <div className="flex flex-wrap items-center gap-4">
                <label className="flex items-center gap-2 text-xs text-ink-secondary cursor-pointer">
                  <input
                    type="checkbox"
                    checked={countdownEnabled}
                    disabled={recState !== "idle" || countdownSec > 0}
                    onChange={(e) => setCountdownEnabled(e.target.checked)}
                    className="accent-[var(--signal-coral)]"
                  />
                  <span>{t("audioV2CountdownToggle", "3-2-1 Countdown")}</span>
                </label>
                <label className="flex items-center gap-2 text-xs text-ink-secondary cursor-pointer">
                  <input
                    type="checkbox"
                    checked={hwNoiseSuppression}
                    disabled={recState !== "idle" || countdownSec > 0}
                    onChange={(e) => setHwNoiseSuppression(e.target.checked)}
                    className="accent-[var(--signal-coral)]"
                  />
                  <span>{t("audioV2NoiseLevel", "Background Noise Clean")} (Mic)</span>
                </label>
              </div>
            </div>

            {/* Live Voice-Reactive Waveform + VU Meter Console */}
            <div className="rounded-[20px] border border-border-subtle bg-canvas p-4 space-y-3">
              <div className="flex items-center justify-between gap-3">
                <div className="inline-flex items-center gap-2 px-3 py-1 rounded-lg bg-[var(--signal-coral)]/12 border border-coral/35">
                  <span
                    className={`h-2.5 w-2.5 rounded-full ${
                      recState === "recording"
                        ? "bg-red-500 animate-pulse"
                        : "bg-coral"
                    }`}
                  />
                  <span className="folio-mono text-sm font-bold">
                    {fmtSec(recSeconds)}
                  </span>
                </div>

                {/* Live dBFS Input Meter + CLIP Badge */}
                <div className="flex-1 max-w-xs space-y-1">
                  <div className="flex items-center justify-between folio-mono text-[10px]">
                    <span className="text-ink-muted">
                      {t("audioV2InputLevel", "Input Level")}
                    </span>
                    <div className="flex items-center gap-1.5">
                      {isClipping && (
                        <span className="px-1.5 py-0.5 rounded bg-red-500 text-white font-extrabold text-[9px]">
                          {t("audioV2ClipWarning", "CLIP")}
                        </span>
                      )}
                      <span className="text-ink-secondary font-bold">
                        {liveDb <= -58 ? "-∞ dB" : `${Math.round(liveDb)} dB`}
                      </span>
                    </div>
                  </div>
                  <div className="h-2.5 w-full rounded-full bg-elevated overflow-hidden border border-border-subtle">
                    <div
                      style={{ width: `${recState === "recording" ? vuNorm : 0}%` }}
                      className={`h-full transition-all duration-75 ${
                        isClipping
                          ? "bg-red-500"
                          : vuNorm > 70
                            ? "bg-[var(--signal-coral)]"
                            : "bg-emerald-500"
                      }`}
                    />
                  </div>
                  <div className="hidden">{peakDb}</div>
                </div>
              </div>

              {recState === "recording" && recSeconds >= 2 && peakDb <= -54 && (
                <div className="px-3 py-2 rounded-xl bg-amber-500/15 border border-amber-500/40 text-xs text-amber-500 font-semibold">
                  {t(
                    "audioV2SilentMicWarning",
                    "No sound detected from this microphone. Try switching to another Microphone above or check your system mic settings."
                  )}
                </div>
              )}

              {/* 60fps Canvas Voice-Reactive Waveform + Optional 3-2-1 Countdown Overlay */}
              <div className="relative">
                <canvas
                  ref={canvasRef}
                  width={760}
                  height={76}
                  className="w-full h-[76px] rounded-xl bg-card border border-border-subtle"
                />
                {countdownSec > 0 && (
                  <div className="absolute inset-0 rounded-xl bg-black/75 backdrop-blur-xs flex items-center justify-center gap-4">
                    <span className="folio-display text-4xl font-black text-[var(--signal-coral)] animate-pulse">
                      {countdownSec}
                    </span>
                    <button
                      type="button"
                      onClick={cancelCountdown}
                      className="px-3 py-1 rounded-lg border border-white/25 text-xs font-bold text-white hover:bg-white/10 cursor-pointer"
                    >
                      {t("cancel", "Cancel")}
                    </button>
                  </div>
                )}
              </div>

              {/* Studio Deck Controls */}
              <div className="flex flex-wrap items-center justify-center gap-4 pt-2">
                <input
                  ref={importInputRef}
                  type="file"
                  accept="audio/*,.mp3,.m4a,.wav,.ogg,.webm,.aac"
                  onChange={handleExternalImport}
                  className="sr-only"
                />

                {recState === "idle" ? (
                  <>
                    <button
                      type="button"
                      disabled={countdownSec > 0}
                      onClick={() => importInputRef.current?.click()}
                      className="folio-btn folio-btn-outline !py-2.5 !px-4 !text-xs disabled:opacity-40"
                    >
                      <Upload className="h-4 w-4 text-coral" />
                      <span>{t("audioV2ImportAudio", "Import Audio")}</span>
                    </button>
                    <button
                      type="button"
                      onClick={startRecording}
                      className="h-16 w-16 rounded-full bg-[var(--signal-coral)] text-white shadow-lg shadow-orange-500/30 flex items-center justify-center hover:scale-105 transition-transform cursor-pointer"
                      title={
                        countdownSec > 0
                          ? t("cancel", "Cancel")
                          : t("audioV2StepRecord", "Record")
                      }
                    >
                      {countdownSec > 0 ? (
                        <span className="folio-display text-2xl font-black">
                          {countdownSec}
                        </span>
                      ) : (
                        <Mic className="h-7 w-7" />
                      )}
                    </button>
                    {sourceBuffer && (
                      <button
                        type="button"
                        disabled={countdownSec > 0}
                        onClick={() => setStep("master")}
                        className="folio-btn folio-btn-outline !py-2.5 !px-4 !text-xs disabled:opacity-40"
                      >
                        <Sliders className="h-4 w-4 text-coral" />
                        <span>{t("audioV2StepMaster", "Studio Mix")}</span>
                      </button>
                    )}
                  </>
                ) : (
                  <>
                    <button
                      type="button"
                      onClick={stopRecording}
                      className="h-12 w-12 rounded-2xl bg-red-500/15 border border-red-500/40 text-red-500 flex items-center justify-center hover:bg-red-500/25 cursor-pointer"
                      title={t("audioCommentsStop", "Stop")}
                    >
                      <Square className="h-5 w-5 fill-current" />
                    </button>
                    <button
                      type="button"
                      onClick={togglePauseRecording}
                      className="h-16 w-16 rounded-full bg-red-500 text-white shadow-lg flex items-center justify-center hover:opacity-95 cursor-pointer"
                    >
                      {recState === "recording" ? (
                        <Pause className="h-7 w-7" />
                      ) : (
                        <Mic className="h-7 w-7" />
                      )}
                    </button>
                  </>
                )}
              </div>
              {recState === "idle" && (
                <p className="text-center text-[11px] text-ink-muted">
                  {t(
                    "audioV2ImportAudioHint",
                    "MP3, M4A, WAV, OGG — edit & master before publishing"
                  )}
                </p>
              )}
            </div>
          </div>
        ) : (
          /* STEP 2: STUDIO MIX, TRIM & LIVE A/B PREVIEW */
          <div className="flex-1 overflow-y-auto p-4 sm:p-5 space-y-5">
            {/* Live Waveform + Trim + A/B Player */}
            <div className="rounded-[18px] border border-border-subtle bg-canvas p-4 space-y-3">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="flex items-center gap-2.5">
                  <button
                    type="button"
                    onClick={() =>
                      isPreviewPlaying ? stopPreview() : startLivePreview()
                    }
                    className="h-11 w-11 rounded-full bg-[var(--signal-coral)] text-white flex items-center justify-center shadow-md cursor-pointer"
                  >
                    {isPreviewPlaying ? (
                      <Pause className="h-5 w-5 fill-current" />
                    ) : (
                      <Play className="h-5 w-5 fill-current ml-0.5" />
                    )}
                  </button>
                  <div>
                    <div className="folio-mono text-xs font-bold">
                      {fmtSec(previewPosSec)} / {fmtSec(totalDur)}
                    </div>
                    <div className="text-[11px] text-ink-muted">
                      {t("audioV2TrimStart", "Start")} {fmtSec(settings.trimStartSec)} ·{" "}
                      {t("audioV2TrimEnd", "End")} {fmtSec(settings.trimEndSec)}
                    </div>
                  </div>
                </div>

                {/* Live A/B Switcher (seamless real-time bypass crossfade, no restart!) */}
                <div className="flex items-center gap-1 bg-card p-1 rounded-xl border border-border-subtle">
                  <button
                    type="button"
                    onClick={() => setListenMode("original")}
                    className={`px-3 py-1 rounded-lg folio-mono text-[11px] font-bold cursor-pointer ${
                      listenMode === "original"
                        ? "bg-ink-primary text-canvas"
                        : "text-ink-secondary"
                    }`}
                  >
                    {t("audioV2CompareOriginal", "Original")}
                  </button>
                  <button
                    type="button"
                    onClick={() => setListenMode("mastered")}
                    className={`px-3 py-1 rounded-lg folio-mono text-[11px] font-bold cursor-pointer flex items-center gap-1 ${
                      listenMode === "mastered"
                        ? "bg-[var(--signal-coral)] text-white"
                        : "text-ink-secondary"
                    }`}
                  >
                    <Sparkles className="h-3 w-3" />
                    <span>{t("audioV2CompareMastered", "Mastered")}</span>
                  </button>
                </div>
              </div>

              {/* Static Waveform with Trim Mask & Click-to-Seek */}
              <div
                onClick={(e) => {
                  if (!totalDur) return;
                  const rect = e.currentTarget.getBoundingClientRect();
                  const ratio = Math.max(
                    0,
                    Math.min(1, (e.clientX - rect.left) / rect.width)
                  );
                  const target = ratio * totalDur;
                  setPreviewPosSec(target);
                  if (previewAudioRef.current) {
                    try {
                      previewAudioRef.current.currentTime = target;
                    } catch {}
                  }
                }}
                className="relative h-16 rounded-xl bg-card border border-border-subtle px-2 flex items-center justify-between gap-[2px] cursor-pointer overflow-hidden"
              >
                {waveformPeaks.map((p, i) => {
                  const ratio = (i + 0.5) / Math.max(1, waveformPeaks.length);
                  const sec = ratio * totalDur;
                  const insideTrim =
                    sec >= settings.trimStartSec && sec <= settings.trimEndSec;
                  const played = sec <= previewPosSec;
                  return (
                    <span
                      key={i}
                      style={{ height: `${Math.max(5, Math.round(p * 52))}px` }}
                      className={`w-[3px] sm:w-1 rounded-full ${
                        !insideTrim
                          ? "bg-ink-muted/20"
                          : played
                            ? "bg-[var(--signal-coral)]"
                            : "bg-ink-secondary/50"
                      }`}
                    />
                  );
                })}
              </div>

              {/* Start & End Trim Sliders */}
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 pt-1">
                <label className="flex items-center gap-2 text-xs">
                  <Scissors className="h-3.5 w-3.5 text-coral shrink-0" />
                  <span className="folio-mono text-[11px] w-16">
                    {t("audioV2TrimStart", "Start")}
                  </span>
                  <input
                    type="range"
                    min={0}
                    max={Math.max(0.5, settings.trimEndSec - 0.5)}
                    step={0.1}
                    value={settings.trimStartSec}
                    onChange={(e) =>
                      updateSettings({ trimStartSec: Number(e.target.value) })
                    }
                    className="flex-1 accent-[var(--signal-coral)]"
                  />
                  <span className="folio-mono text-[11px] w-11 text-right">
                    {fmtSec(settings.trimStartSec)}
                  </span>
                </label>
                <label className="flex items-center gap-2 text-xs">
                  <Scissors className="h-3.5 w-3.5 text-coral shrink-0" />
                  <span className="folio-mono text-[11px] w-16">
                    {t("audioV2TrimEnd", "End")}
                  </span>
                  <input
                    type="range"
                    min={Math.min(totalDur, settings.trimStartSec + 0.5)}
                    max={totalDur || 1}
                    step={0.1}
                    value={settings.trimEndSec}
                    onChange={(e) =>
                      updateSettings({ trimEndSec: Number(e.target.value) })
                    }
                    className="flex-1 accent-[var(--signal-coral)]"
                  />
                  <span className="folio-mono text-[11px] w-11 text-right">
                    {fmtSec(settings.trimEndSec)}
                  </span>
                </label>
              </div>
            </div>

            {/* 1-Tap Studio Presets */}
            <div className="space-y-2">
              <div className="folio-mono text-[11px] font-bold uppercase text-ink-secondary">
                {t("audioV2PresetsTitle", "One-Tap Studio Presets")}
              </div>
              <div className="flex flex-wrap gap-2">
                {presets.map((p) => (
                  <button
                    key={p.id}
                    type="button"
                    onClick={() => {
                      const next = settingsForPreset(
                        p.id,
                        settings.trimStartSec,
                        settings.trimEndSec
                      );
                      setSettings(next);
                      setListenMode(p.id === "original" ? "original" : "mastered");
                    }}
                    className={`px-3.5 py-2 rounded-xl border text-xs font-bold flex items-center gap-1.5 transition-colors cursor-pointer ${
                      settings.preset === p.id
                        ? "border-[var(--signal-coral)] bg-[var(--signal-coral)]/15 text-coral"
                        : "border-border-subtle bg-canvas text-ink-primary hover:border-coral"
                    }`}
                  >
                    <span>{p.icon}</span>
                    <span>{p.label}</span>
                  </button>
                ))}
              </div>
            </div>

            {/* Mastering Tools Grid */}
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              {/* Left: Noise Clean + Clarity + Loudness + Reverb */}
              <div className="rounded-[16px] border border-border-subtle bg-canvas p-4 space-y-3.5">
                <div className="space-y-1.5">
                  <div className="text-xs font-bold">
                    {t("audioV2NoiseLevel", "Background Noise Clean")}
                  </div>
                  <div className="grid grid-cols-4 gap-1.5">
                    {(
                      [
                        [0, t("audioV2NoiseOff", "Off")],
                        [1, t("audioV2NoiseLight", "Light")],
                        [2, t("audioV2NoiseStudio", "Studio")],
                        [3, t("audioV2NoiseMax", "Max")],
                      ] as const
                    ).map(([lvl, label]) => (
                      <button
                        key={lvl}
                        type="button"
                        onClick={() => updateSettings({ noiseLevel: lvl })}
                        className={`py-1.5 rounded-lg folio-mono text-[11px] font-bold border cursor-pointer ${
                          settings.noiseLevel === lvl
                            ? "bg-[var(--signal-coral)] text-white border-[var(--signal-coral)]"
                            : "bg-card text-ink-secondary border-border-subtle"
                        }`}
                      >
                        {label}
                      </button>
                    ))}
                  </div>
                </div>

                <label className="flex items-center justify-between gap-2 text-xs cursor-pointer">
                  <div>
                    <div className="font-bold">
                      {t("sesNetlestirme", "Voice Clarity")}
                    </div>
                    <div className="text-[11px] text-ink-muted">
                      {t("insanSesiniOnPlana", "Brings vocal clarity forward")}
                    </div>
                  </div>
                  <input
                    type="checkbox"
                    checked={settings.voiceClarity}
                    onChange={(e) =>
                      updateSettings({ voiceClarity: e.target.checked })
                    }
                    className="h-4 w-4 accent-[var(--signal-coral)]"
                  />
                </label>

                <label className="flex items-center justify-between gap-2 text-xs cursor-pointer">
                  <div>
                    <div className="font-bold">
                      {t("audioV2LoudnessNorm", "Auto Volume (-16 LUFS)")}
                    </div>
                    <div className="text-[11px] text-ink-muted">
                      {t(
                        "audioV2LoudnessNormDesc",
                        "Broadcast loudness leveling & anti-clipping limiter"
                      )}
                    </div>
                  </div>
                  <input
                    type="checkbox"
                    checked={settings.loudnessNormalize}
                    onChange={(e) =>
                      updateSettings({ loudnessNormalize: e.target.checked })
                    }
                    className="h-4 w-4 accent-[var(--signal-coral)]"
                  />
                </label>

                <div className="space-y-1.5">
                  <label className="flex items-center justify-between gap-2 text-xs cursor-pointer">
                    <div className="font-bold">
                      {t("studyoYankisi", "Studio Reverb")}
                    </div>
                    <input
                      type="checkbox"
                      checked={settings.reverb}
                      onChange={(e) => updateSettings({ reverb: e.target.checked })}
                      className="h-4 w-4 accent-[var(--signal-coral)]"
                    />
                  </label>
                  {settings.reverb && (
                    <input
                      type="range"
                      min={0.05}
                      max={0.65}
                      step={0.05}
                      value={settings.reverbLevel}
                      onChange={(e) =>
                        updateSettings({ reverbLevel: Number(e.target.value) })
                      }
                      className="w-full accent-[var(--signal-coral)]"
                    />
                  )}
                </div>
              </div>

              {/* Right: 3-Band EQ + Speed & Pitch */}
              <div className="rounded-[16px] border border-border-subtle bg-canvas p-4 space-y-3">
                <div className="text-xs font-bold flex items-center gap-1.5">
                  <Volume2 className="h-3.5 w-3.5 text-coral" />
                  <span>{t("audioProEq", "Pro EQ (3-Band)")}</span>
                </div>
                {(
                  [
                    [
                      "bass",
                      t("bass", "Bass"),
                      settings.bass,
                      (v: number) => updateSettings({ bass: v }),
                    ],
                    [
                      "mid",
                      t("audioEqMid", "Mid"),
                      settings.mid,
                      (v: number) => updateSettings({ mid: v }),
                    ],
                    [
                      "treble",
                      t("treble", "Treble"),
                      settings.treble,
                      (v: number) => updateSettings({ treble: v }),
                    ],
                  ] as const
                ).map(([bandKey, label, val, setter]) => (
                  <div key={bandKey} className="flex items-center gap-2 text-xs">
                    <span className="folio-mono text-[11px] w-14 truncate text-ink-secondary">
                      {label}
                    </span>
                    <input
                      type="range"
                      min={-10}
                      max={10}
                      step={0.5}
                      value={val}
                      onChange={(e) => setter(Number(e.target.value))}
                      className="flex-1 accent-[var(--signal-coral)]"
                    />
                    <span className="folio-mono text-[11px] w-11 text-right text-ink-muted">
                      {val >= 0 ? `+${val}` : val} dB
                    </span>
                  </div>
                ))}

                <div className="pt-2 border-t border-border-subtle space-y-2">
                  <div className="flex items-center gap-2 text-xs">
                    <span className="folio-mono text-[11px] w-16 truncate text-ink-secondary">
                      {t("audioVolume", "Volume")}
                    </span>
                    <input
                      type="range"
                      min={0.3}
                      max={2.0}
                      step={0.05}
                      value={settings.volume ?? 1.0}
                      onChange={(e) =>
                        updateSettings({ volume: Number(e.target.value) })
                      }
                      className="flex-1 accent-[var(--signal-coral)]"
                    />
                    <span className="folio-mono text-[11px] w-11 text-right text-coral font-bold">
                      {Math.round((settings.volume ?? 1.0) * 100)}%
                    </span>
                  </div>
                  <div className="flex items-center gap-2 text-xs">
                    <span className="folio-mono text-[11px] w-16 text-ink-secondary">
                      {t("hizSpeed", "Speed")}
                    </span>
                    <input
                      type="range"
                      min={0.75}
                      max={1.4}
                      step={0.05}
                      value={settings.speed}
                      onChange={(e) =>
                        updateSettings({ speed: Number(e.target.value) })
                      }
                      className="flex-1 accent-[var(--signal-coral)]"
                    />
                    <span className="folio-mono text-[11px] w-11 text-right text-coral font-bold">
                      {settings.speed.toFixed(2)}x
                    </span>
                  </div>
                  <div className="flex items-center gap-2 text-xs">
                    <span className="folio-mono text-[11px] w-16 text-ink-secondary">
                      {t("perdePitch", "Pitch")}
                    </span>
                    <input
                      type="range"
                      min={0.8}
                      max={1.25}
                      step={0.02}
                      value={settings.pitch}
                      onChange={(e) =>
                        updateSettings({ pitch: Number(e.target.value) })
                      }
                      className="flex-1 accent-[var(--signal-coral)]"
                    />
                    <span className="folio-mono text-[11px] w-11 text-right text-coral font-bold">
                      {Math.round((settings.pitch - 1) * 100)}%
                    </span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Modal Footer */}
        <footer className="px-5 py-3.5 border-t border-border-subtle bg-card flex flex-wrap items-center justify-between gap-2">
          {step === "master" ? (
            <>
              <button
                type="button"
                onClick={() => {
                  stopPreview();
                  setStep("record");
                }}
                className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs"
              >
                <RotateCcw className="h-3.5 w-3.5" />
                <span>{t("audioV2StepRecord", "Re-record")}</span>
              </button>
              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={() => {
                    if (isPreviewPlaying) stopPreview();
                    else {
                      setListenMode("mastered");
                      startLivePreview("mastered");
                    }
                  }}
                  className="folio-btn folio-btn-outline !py-2 !px-3.5 !text-xs"
                >
                  <Headphones className="h-3.5 w-3.5 text-coral" />
                  <span>
                    {isPreviewPlaying
                      ? t("podcastPauseAction", "Pause")
                      : t("previewAction", "Preview")}
                  </span>
                </button>
                <button
                  type="button"
                  disabled={publishing}
                  onClick={handleConfirmPublish}
                  className="folio-btn folio-btn-coral !py-2 !px-5 !text-xs"
                >
                  <Check className="h-4 w-4" />
                  <span>
                    {publishing
                      ? t("processing", "Processing...")
                      : t("publish", "Publish")}
                  </span>
                </button>
              </div>
            </>
          ) : (
            <div className="w-full flex items-center justify-between">
              <span className="text-[11px] text-ink-muted">
                {t("audioStoryInfo", "Record with your microphone or import your audio file.")}
              </span>
              <button
                type="button"
                onClick={onClose}
                className="folio-btn folio-btn-outline !py-1.5 !px-3.5 !text-xs"
              >
                {t("close", "Close")}
              </button>
            </div>
          )}
        </footer>
      </div>
    </div>
  );
}
