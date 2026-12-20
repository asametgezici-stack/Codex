"use client";

export type StudioPresetId =
  | "original"
  | "broadcast"
  | "warmBook"
  | "deepClean"
  | "cinematic";

export interface StudioMasteringSettings {
  preset: StudioPresetId;
  noiseLevel: 0 | 1 | 2 | 3; // 0=Off, 1=Light, 2=Studio, 3=Max
  voiceClarity: boolean;
  loudnessNormalize: boolean;
  volume?: number; // 0.3 .. 2.0 (default 1.0)
  bass: number; // -10 .. +10 dB
  mid: number; // -10 .. +10 dB
  treble: number; // -10 .. +10 dB
  reverb: boolean;
  reverbLevel: number; // 0.05 .. 0.7
  speed: number; // 0.7 .. 1.5
  pitch: number; // 0.7 .. 1.3
  trimStartSec: number;
  trimEndSec: number;
}

export interface BufferLoudnessProfile {
  peak: number;
  activeRms: number;
  voiceRms: number;
  targetLufsGain: number;
}

export interface LiveStudioChainHandles {
  update: (settings: StudioMasteringSettings, isBypassed: boolean) => void;
  setGateActive: (active: boolean) => void;
  dispose: () => void;
}

export const DEFAULT_MASTERING_SETTINGS: StudioMasteringSettings = {
  preset: "broadcast",
  noiseLevel: 2,
  voiceClarity: true,
  loudnessNormalize: true,
  volume: 1.0,
  bass: 1.5,
  mid: 0.5,
  treble: 2.0,
  reverb: false,
  reverbLevel: 0.2,
  speed: 1.0,
  pitch: 1.0,
  trimStartSec: 0,
  trimEndSec: 0,
};

export function settingsForPreset(
  preset: StudioPresetId,
  trimStartSec: number,
  trimEndSec: number
): StudioMasteringSettings {
  switch (preset) {
    case "original":
      return {
        preset,
        noiseLevel: 0,
        voiceClarity: false,
        loudnessNormalize: false,
        volume: 1.0,
        bass: 0,
        mid: 0,
        treble: 0,
        reverb: false,
        reverbLevel: 0.2,
        speed: 1.0,
        pitch: 1.0,
        trimStartSec,
        trimEndSec,
      };
    case "broadcast":
      return {
        preset,
        noiseLevel: 2,
        voiceClarity: true,
        loudnessNormalize: true,
        volume: 1.0,
        bass: 1.5,
        mid: 0.5,
        treble: 2.0,
        reverb: false,
        reverbLevel: 0.15,
        speed: 1.0,
        pitch: 1.0,
        trimStartSec,
        trimEndSec,
      };
    case "warmBook":
      return {
        preset,
        noiseLevel: 1,
        voiceClarity: true,
        loudnessNormalize: true,
        volume: 1.0,
        bass: 2.5,
        mid: 0,
        treble: -0.5,
        reverb: false,
        reverbLevel: 0.2,
        speed: 1.0,
        pitch: 1.0,
        trimStartSec,
        trimEndSec,
      };
    case "deepClean":
      return {
        preset,
        noiseLevel: 3,
        voiceClarity: true,
        loudnessNormalize: true,
        volume: 1.0,
        bass: 0,
        mid: 1.0,
        treble: 1.5,
        reverb: false,
        reverbLevel: 0,
        speed: 1.0,
        pitch: 1.0,
        trimStartSec,
        trimEndSec,
      };
    case "cinematic":
      return {
        preset,
        noiseLevel: 1,
        voiceClarity: true,
        loudnessNormalize: true,
        volume: 1.0,
        bass: 3.0,
        mid: -0.5,
        treble: 1.5,
        reverb: true,
        reverbLevel: 0.32,
        speed: 1.0,
        pitch: 0.97,
        trimStartSec,
        trimEndSec,
      };
  }
}

export async function decodeAudioBlobToBuffer(blob: Blob): Promise<AudioBuffer> {
  const arr = await blob.arrayBuffer();
  const AudioCtx =
    window.AudioContext ||
    (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
  const ctx = new AudioCtx();
  try {
    return await ctx.decodeAudioData(arr.slice(0));
  } finally {
    await ctx.close().catch(() => {});
  }
}

export function extractBufferWaveform(buffer: AudioBuffer, bars = 72): number[] {
  const ch = buffer.getChannelData(0);
  const blockSize = Math.max(1, Math.floor(ch.length / bars));
  const out: number[] = [];
  let maxPeak = 0.001;

  for (let i = 0; i < bars; i++) {
    const start = i * blockSize;
    const end = Math.min(ch.length, start + blockSize);
    let sumSq = 0;
    for (let j = start; j < end; j++) {
      sumSq += ch[j] * ch[j];
    }
    const rms = Math.sqrt(sumSq / Math.max(1, end - start));
    out.push(rms);
    if (rms > maxPeak) maxPeak = rms;
  }
  return out.map((v) => Math.max(0.05, Math.min(1, v / maxPeak)));
}

/**
 * Computes active speech RMS, peak, and exact -16 LUFS makeup gain for an AudioBuffer.
 * Powers real-time audible -16 LUFS normalization and adaptive noise gate in live preview.
 */
export function analyzeBufferLoudness(buffer: AudioBuffer): BufferLoudnessProfile {
  const ch = buffer.getChannelData(0);
  const stride = Math.max(1, Math.floor(ch.length / 240000));
  let peak = 0;
  for (let i = 0; i < ch.length; i += stride) {
    const a = Math.abs(ch[i]);
    if (a > peak) peak = a;
  }
  if (peak < 0.00005) {
    return { peak: 0, activeRms: 0, voiceRms: 0, targetLufsGain: 1.0 };
  }

  const activeFloor = Math.max(0.0001, peak * 0.08);
  let sumSq = 0;
  let activeCount = 0;
  for (let i = 0; i < ch.length; i += stride) {
    const v = ch[i];
    if (Math.abs(v) > activeFloor) {
      sumSq += v * v;
      activeCount += 1;
    }
  }
  const activeRms = Math.sqrt(sumSq / Math.max(1, activeCount));
  const targetRms = 0.17; // ~ -15.5 / -16 LUFS broadcast speech loudness
  const rawGain = activeRms > 0.0002 ? targetRms / activeRms : 1.0;
  const targetLufsGain = Math.min(8.0, Math.max(0.4, rawGain));

  return {
    peak,
    activeRms,
    voiceRms: Math.max(0.003, activeRms),
    targetLufsGain,
  };
}

export function buildRoomImpulseResponse(
  ctx: BaseAudioContext,
  durationSec = 1.15,
  decay = 2.6
): AudioBuffer {
  const sr = ctx.sampleRate;
  const len = Math.floor(sr * durationSec);
  const impulse = ctx.createBuffer(1, len, sr);
  const data = impulse.getChannelData(0);
  for (let i = 0; i < len; i++) {
    const t = i / len;
    // Soft diffused tail with smooth attack so speech never sounds metallic
    const env = Math.min(1, i / (sr * 0.015)) * Math.pow(1 - t, decay);
    data[i] = (Math.random() * 2 - 1) * env * 0.55;
  }
  return impulse;
}

/**
 * Dual-delay Hann-windowed granular pitch shifter built purely with native Web Audio nodes.
 * Decouples pitch from speed in real-time live preview without AudioWorklet CSP issues
 * or restarting playback when sliders change.
 */
interface LivePitchShifterHandles {
  input: AudioNode;
  output: AudioNode;
  setPitch: (pitchRatio: number) => void;
  dispose: () => void;
}

function createLivePitchShifter(ctx: AudioContext): LivePitchShifterHandles {
  const WINDOW_SEC = 0.06; // 60ms vocal grain window
  const BUF_LEN = 4096;
  const sr = ctx.sampleRate;

  const input = ctx.createGain();
  const output = ctx.createGain();
  const dryGain = ctx.createGain();
  const wetGain = ctx.createGain();

  dryGain.gain.value = 1.0;
  wetGain.gain.value = 0.0;

  input.connect(dryGain);
  dryGain.connect(output);

  // Two parallel variable delay branches offset by half a cycle (180 deg)
  const delayA = ctx.createDelay(0.25);
  const delayB = ctx.createDelay(0.25);
  delayA.delayTime.value = 0;
  delayB.delayTime.value = 0;

  const fadeGainA = ctx.createGain();
  const fadeGainB = ctx.createGain();
  fadeGainA.gain.value = 0;
  fadeGainB.gain.value = 0;

  const wetSum = ctx.createGain();
  input.connect(delayA);
  delayA.connect(fadeGainA);
  fadeGainA.connect(wetSum);

  input.connect(delayB);
  delayB.connect(fadeGainB);
  fadeGainB.connect(wetSum);

  wetSum.connect(wetGain);
  wetGain.connect(output);

  // Create phase-locked 1-second normalized ramp & sin^2(pi*u) Hann fade buffers
  const rampBufA = ctx.createBuffer(1, BUF_LEN, sr);
  const rampBufB = ctx.createBuffer(1, BUF_LEN, sr);
  const fadeBufA = ctx.createBuffer(1, BUF_LEN, sr);
  const fadeBufB = ctx.createBuffer(1, BUF_LEN, sr);

  const rA = rampBufA.getChannelData(0);
  const rB = rampBufB.getChannelData(0);
  const fA = fadeBufA.getChannelData(0);
  const fB = fadeBufB.getChannelData(0);

  for (let i = 0; i < BUF_LEN; i++) {
    const u = i / BUF_LEN;
    const v = (u + 0.5) % 1;
    rA[i] = WINDOW_SEC * u;
    rB[i] = WINDOW_SEC * v;
    const sA = Math.sin(Math.PI * u);
    const sB = Math.sin(Math.PI * v);
    // sin^2(pi*u) + cos^2(pi*u) == 1.0 everywhere, 0 at wraparound discontinuities
    fA[i] = sA * sA;
    fB[i] = sB * sB;
  }

  const rampSrcA = ctx.createBufferSource();
  const rampSrcB = ctx.createBufferSource();
  const fadeSrcA = ctx.createBufferSource();
  const fadeSrcB = ctx.createBufferSource();

  rampSrcA.buffer = rampBufA;
  rampSrcB.buffer = rampBufB;
  fadeSrcA.buffer = fadeBufA;
  fadeSrcB.buffer = fadeBufB;

  rampSrcA.loop = true;
  rampSrcB.loop = true;
  fadeSrcA.loop = true;
  fadeSrcB.loop = true;

  // Slope sign (+1 for pitch down -> increasing delay 0..W; -1 for pitch up -> decreasing delay W..0)
  const slopeGainA = ctx.createGain();
  const slopeGainB = ctx.createGain();
  slopeGainA.gain.value = 1;
  slopeGainB.gain.value = 1;

  const offsetConst = ctx.createConstantSource();
  offsetConst.offset.value = 0;

  rampSrcA.connect(slopeGainA);
  slopeGainA.connect(delayA.delayTime);
  offsetConst.connect(delayA.delayTime);

  rampSrcB.connect(slopeGainB);
  slopeGainB.connect(delayB.delayTime);
  offsetConst.connect(delayB.delayTime);

  fadeSrcA.connect(fadeGainA.gain);
  fadeSrcB.connect(fadeGainB.gain);

  const bufDurationSec = BUF_LEN / sr;
  const startAt = ctx.currentTime + 0.005;
  rampSrcA.playbackRate.value = 0.0001;
  rampSrcB.playbackRate.value = 0.0001;
  fadeSrcA.playbackRate.value = 0.0001;
  fadeSrcB.playbackRate.value = 0.0001;

  rampSrcA.start(startAt);
  rampSrcB.start(startAt);
  fadeSrcA.start(startAt);
  fadeSrcB.start(startAt);
  offsetConst.start(startAt);

  const setPitch = (pitchRatio: number) => {
    const p = Math.max(0.7, Math.min(1.3, pitchRatio));
    const now = ctx.currentTime;
    const delta = p - 1.0;

    if (Math.abs(delta) < 0.005) {
      dryGain.gain.setTargetAtTime(1.0, now, 0.015);
      wetGain.gain.setTargetAtTime(0.0, now, 0.015);
      return;
    }

    // Frequency (cycles/sec) = |P - 1| / W. Buffer plays 1 cycle in bufDurationSec at rate 1.0,
    // so playbackRate = cyclesPerSec * bufDurationSec.
    const cyclesPerSec = Math.abs(delta) / WINDOW_SEC;
    const modRate = Math.max(0.0001, cyclesPerSec * bufDurationSec);
    const isPitchUp = delta > 0;

    slopeGainA.gain.setValueAtTime(isPitchUp ? -1 : 1, now);
    slopeGainB.gain.setValueAtTime(isPitchUp ? -1 : 1, now);
    offsetConst.offset.setValueAtTime(isPitchUp ? WINDOW_SEC : 0, now);

    rampSrcA.playbackRate.setValueAtTime(modRate, now);
    rampSrcB.playbackRate.setValueAtTime(modRate, now);
    fadeSrcA.playbackRate.setValueAtTime(modRate, now);
    fadeSrcB.playbackRate.setValueAtTime(modRate, now);

    dryGain.gain.setTargetAtTime(0.0, now, 0.015);
    wetGain.gain.setTargetAtTime(1.0, now, 0.015);
  };

  const dispose = () => {
    try {
      rampSrcA.stop();
      rampSrcB.stop();
      fadeSrcA.stop();
      fadeSrcB.stop();
      offsetConst.stop();
    } catch {
      // ignore already stopped
    }
    try {
      input.disconnect();
      output.disconnect();
    } catch {
      // ignore
    }
  };

  return { input, output, setPitch, dispose };
}

/**
 * Builds an ALWAYS-WIRED, real-time updateable Web Audio broadcast mastering chain
 * with instant A/B bypass crossfade, live adaptive noise gate, live -16 LUFS loudness
 * gain stage, live 3-band EQ, live reverb wet/dry mix, live volume, and independent live pitch!
 */
export function createLiveStudioChain(
  ctx: AudioContext,
  source: AudioNode,
  destination: AudioNode,
  initialSettings: StudioMasteringSettings,
  loudness: BufferLoudnessProfile,
  initialBypassed = false
): LiveStudioChainHandles {
  // Parallel A/B outputs (Original vs Mastered) for click-free instant toggling
  const bypassGain = ctx.createGain();
  const masteredOutGain = ctx.createGain();
  source.connect(bypassGain);
  bypassGain.connect(destination);

  // 0. Independent Live Pitch Shifter
  const pitchShifter = createLivePitchShifter(ctx);
  source.connect(pitchShifter.input);

  // 1. High-Pass Rumble & Low-Pass Hiss Filters (always wired, dynamically swept)
  const hp = ctx.createBiquadFilter();
  hp.type = "highpass";
  hp.Q.value = 0.71;

  const hissCut = ctx.createBiquadFilter();
  hissCut.type = "lowpass";
  hissCut.Q.value = 0.7;

  // 2. Real-Time Adaptive Noise Gate Stage (audible immediately in live preview!)
  const gateAnalyser = ctx.createAnalyser();
  gateAnalyser.fftSize = 512;
  const gateGain = ctx.createGain();
  gateGain.gain.value = 1.0;

  // 3. Voice Clarity Stage (De-mud 240Hz + Presence 3.2kHz + Air 9kHz)
  const deMud = ctx.createBiquadFilter();
  deMud.type = "peaking";
  deMud.frequency.value = 240;
  deMud.Q.value = 1.2;

  const presence = ctx.createBiquadFilter();
  presence.type = "peaking";
  presence.frequency.value = 3200;
  presence.Q.value = 1.3;

  const air = ctx.createBiquadFilter();
  air.type = "highshelf";
  air.frequency.value = 9000;

  // 4. 3-Band EQ
  const bass = ctx.createBiquadFilter();
  bass.type = "lowshelf";
  bass.frequency.value = 120;

  const mid = ctx.createBiquadFilter();
  mid.type = "peaking";
  mid.frequency.value = 1000;
  mid.Q.value = 1.1;

  const treble = ctx.createBiquadFilter();
  treble.type = "highshelf";
  treble.frequency.value = 4600;

  // 5. Broadcast Dynamics Compressor + Real-Time -16 LUFS Loudness Gain + Master Volume
  const comp = ctx.createDynamicsCompressor();
  comp.attack.value = 0.008;
  comp.release.value = 0.14;

  const loudnessGain = ctx.createGain();
  const volumeGain = ctx.createGain();

  // 6. Parallel Studio Room Reverb (always wired, dry/wet adjusted live)
  const reverbDry = ctx.createGain();
  const reverbWet = ctx.createGain();
  const convolver = ctx.createConvolver();
  convolver.buffer = buildRoomImpulseResponse(ctx, 1.0, 2.8);
  const reverbMix = ctx.createGain();

  // 7. Safety Brickwall Limiter
  const limiter = ctx.createDynamicsCompressor();
  limiter.threshold.value = -1.5;
  limiter.knee.value = 0;
  limiter.ratio.value = 20;
  limiter.attack.value = 0.002;
  limiter.release.value = 0.05;

  // Connect Mastered Chain
  pitchShifter.output.connect(hp);
  hp.connect(hissCut);
  hissCut.connect(gateAnalyser);
  gateAnalyser.connect(gateGain);
  gateGain.connect(deMud);
  deMud.connect(presence);
  presence.connect(air);
  air.connect(bass);
  bass.connect(mid);
  mid.connect(treble);
  treble.connect(comp);
  comp.connect(loudnessGain);
  loudnessGain.connect(volumeGain);

  volumeGain.connect(reverbDry);
  reverbDry.connect(reverbMix);
  volumeGain.connect(convolver);
  convolver.connect(reverbWet);
  reverbWet.connect(reverbMix);

  reverbMix.connect(limiter);
  limiter.connect(masteredOutGain);
  masteredOutGain.connect(destination);

  let currentNoiseLevel: 0 | 1 | 2 | 3 = initialSettings.noiseLevel;
  let currentBypassed = initialBypassed;
  let gateInterval: ReturnType<typeof setInterval> | null = null;
  const gateBuf = new Float32Array(gateAnalyser.fftSize);
  const maxLowpass = Math.min(20000, Math.floor(ctx.sampleRate * 0.48));

  const update = (s: StudioMasteringSettings, isBypassed: boolean) => {
    const now = ctx.currentTime;
    const tc = 0.015;
    currentNoiseLevel = s.noiseLevel;
    currentBypassed = isBypassed;

    // A/B bypass crossfade
    bypassGain.gain.setTargetAtTime(isBypassed ? 1.0 : 0.0, now, 0.012);
    masteredOutGain.gain.setTargetAtTime(isBypassed ? 0.0 : 1.0, now, 0.012);

    // Live independent pitch shift (bypassed when listening to Original)
    pitchShifter.setPitch(isBypassed ? 1.0 : s.pitch);

    // High-pass & hiss low-pass
    const hpFreq =
      s.noiseLevel >= 3
        ? 105
        : s.noiseLevel === 2
          ? 85
          : s.noiseLevel === 1 || s.voiceClarity
            ? 75
            : 15;
    hp.frequency.setTargetAtTime(hpFreq, now, tc);

    const lpFreq =
      s.noiseLevel >= 3
        ? 9000
        : s.noiseLevel === 2
          ? 12000
          : s.noiseLevel === 1
            ? 15500
            : maxLowpass;
    hissCut.frequency.setTargetAtTime(lpFreq, now, tc);

    if (s.noiseLevel === 0) {
      gateGain.gain.setTargetAtTime(1.0, now, tc);
    }

    // Voice Clarity
    deMud.gain.setTargetAtTime(s.voiceClarity ? -2.2 : 0, now, tc);
    presence.gain.setTargetAtTime(s.voiceClarity ? 3.0 : 0, now, tc);
    air.gain.setTargetAtTime(s.voiceClarity ? 1.5 : 0, now, tc);

    // 3-Band EQ
    bass.gain.setTargetAtTime(Math.max(-10, Math.min(10, s.bass)), now, tc);
    mid.gain.setTargetAtTime(Math.max(-10, Math.min(10, s.mid)), now, tc);
    treble.gain.setTargetAtTime(Math.max(-10, Math.min(10, s.treble)), now, tc);

    // Broadcast Compressor + -16 LUFS Loudness Leveling Makeup Gain
    if (s.loudnessNormalize) {
      comp.threshold.setTargetAtTime(-22, now, tc);
      comp.knee.setTargetAtTime(16, now, tc);
      comp.ratio.setTargetAtTime(3.6, now, tc);
      loudnessGain.gain.setTargetAtTime(loudness.targetLufsGain, now, 0.025);
    } else if (s.voiceClarity) {
      comp.threshold.setTargetAtTime(-16, now, tc);
      comp.knee.setTargetAtTime(18, now, tc);
      comp.ratio.setTargetAtTime(2.8, now, tc);
      loudnessGain.gain.setTargetAtTime(1.12, now, 0.025);
    } else {
      comp.threshold.setTargetAtTime(0, now, tc);
      comp.knee.setTargetAtTime(0, now, tc);
      comp.ratio.setTargetAtTime(1, now, tc);
      loudnessGain.gain.setTargetAtTime(1.0, now, 0.025);
    }

    // Master Volume
    const vol = Math.max(0.3, Math.min(2.0, s.volume ?? 1.0));
    volumeGain.gain.setTargetAtTime(vol, now, tc);

    // Parallel Studio Room Reverb
    if (s.reverb && s.reverbLevel > 0.02) {
      const wet = Math.min(0.65, Math.max(0.05, s.reverbLevel));
      reverbDry.gain.setTargetAtTime(1 - wet * 0.35, now, tc);
      reverbWet.gain.setTargetAtTime(wet * 0.55, now, tc);
    } else {
      reverbDry.gain.setTargetAtTime(1.0, now, tc);
      reverbWet.gain.setTargetAtTime(0.0, now, tc);
    }
  };

  const tickGate = () => {
    if (ctx.state !== "running") return;
    const now = ctx.currentTime;
    if (currentBypassed || currentNoiseLevel === 0) {
      gateGain.gain.setTargetAtTime(1.0, now, 0.02);
      return;
    }
    gateAnalyser.getFloatTimeDomainData(gateBuf);
    let sumSq = 0;
    for (let i = 0; i < gateBuf.length; i++) {
      sumSq += gateBuf[i] * gateBuf[i];
    }
    const rms = Math.sqrt(sumSq / gateBuf.length);
    const relFactor =
      currentNoiseLevel === 3 ? 0.18 : currentNoiseLevel === 2 ? 0.12 : 0.075;
    const threshold = Math.min(
      0.022,
      Math.max(0.0018, loudness.voiceRms * relFactor)
    );
    const attenuation =
      currentNoiseLevel === 3 ? 0.1 : currentNoiseLevel === 2 ? 0.24 : 0.46;
    const isBelowFloor = rms < threshold;
    gateGain.gain.setTargetAtTime(
      isBelowFloor ? attenuation : 1.0,
      now,
      isBelowFloor ? 0.045 : 0.008
    );
  };

  const setGateActive = (active: boolean) => {
    if (active) {
      if (!gateInterval) {
        gateInterval = setInterval(tickGate, 28);
      }
    } else if (gateInterval) {
      clearInterval(gateInterval);
      gateInterval = null;
    }
  };

  const dispose = () => {
    setGateActive(false);
    pitchShifter.dispose();
    try {
      bypassGain.disconnect();
      masteredOutGain.disconnect();
    } catch {
      // ignore
    }
  };

  update(initialSettings, initialBypassed);
  return { update, setGateActive, dispose };
}

/**
 * Connects a Web Audio broadcast mastering chain between `source` and `destination`.
 * Used for offline studio rendering and legacy callers.
 */
export function connectStudioChain(
  ctx: BaseAudioContext,
  source: AudioNode,
  destination: AudioNode,
  settings: StudioMasteringSettings
): void {
  let cursor: AudioNode = source;

  // 1. High-Pass Rumble & AC Hum Removal
  if (settings.noiseLevel > 0 || settings.voiceClarity) {
    const hp = ctx.createBiquadFilter();
    hp.type = "highpass";
    hp.frequency.value =
      settings.noiseLevel >= 3 ? 105 : settings.noiseLevel === 2 ? 85 : 75;
    hp.Q.value = 0.71;
    cursor.connect(hp);
    cursor = hp;
  }

  // Gentle high-frequency hiss softener on aggressive noise clean
  if (settings.noiseLevel >= 2) {
    const hissCut = ctx.createBiquadFilter();
    hissCut.type = "lowpass";
    hissCut.frequency.value = settings.noiseLevel >= 3 ? 9000 : 12000;
    hissCut.Q.value = 0.7;
    cursor.connect(hissCut);
    cursor = hissCut;
  }

  // 2. Voice Clarity (De-mud 240Hz + Presence 3.2kHz + Air 9kHz)
  if (settings.voiceClarity) {
    const deMud = ctx.createBiquadFilter();
    deMud.type = "peaking";
    deMud.frequency.value = 240;
    deMud.Q.value = 1.2;
    deMud.gain.value = -2.2;

    const presence = ctx.createBiquadFilter();
    presence.type = "peaking";
    presence.frequency.value = 3200;
    presence.Q.value = 1.3;
    presence.gain.value = 3.0;

    const air = ctx.createBiquadFilter();
    air.type = "highshelf";
    air.frequency.value = 9000;
    air.gain.value = 1.5;

    cursor.connect(deMud);
    deMud.connect(presence);
    presence.connect(air);
    cursor = air;
  }

  // 3. 3-Band EQ
  if (Math.abs(settings.bass) >= 0.1) {
    const bass = ctx.createBiquadFilter();
    bass.type = "lowshelf";
    bass.frequency.value = 120;
    bass.gain.value = settings.bass;
    cursor.connect(bass);
    cursor = bass;
  }
  if (Math.abs(settings.mid) >= 0.1) {
    const mid = ctx.createBiquadFilter();
    mid.type = "peaking";
    mid.frequency.value = 1000;
    mid.Q.value = 1.1;
    mid.gain.value = settings.mid;
    cursor.connect(mid);
    cursor = mid;
  }
  if (Math.abs(settings.treble) >= 0.1) {
    const treble = ctx.createBiquadFilter();
    treble.type = "highshelf";
    treble.frequency.value = 4600;
    treble.gain.value = settings.treble;
    cursor.connect(treble);
    cursor = treble;
  }

  // 4. Broadcast Dynamics Compressor
  if (settings.voiceClarity || settings.loudnessNormalize) {
    const comp = ctx.createDynamicsCompressor();
    comp.threshold.value = settings.loudnessNormalize ? -22 : -16;
    comp.knee.value = 16;
    comp.ratio.value = settings.loudnessNormalize ? 3.6 : 2.8;
    comp.attack.value = 0.008;
    comp.release.value = 0.14;
    cursor.connect(comp);
    cursor = comp;
  }

  // 4b. Master Volume trim
  const vol = Math.max(0.3, Math.min(2.0, settings.volume ?? 1.0));
  if (Math.abs(vol - 1.0) >= 0.01) {
    const volGain = ctx.createGain();
    volGain.gain.value = vol;
    cursor.connect(volGain);
    cursor = volGain;
  }

  // 5. Studio Room Reverb (parallel dry/wet mix)
  if (settings.reverb && settings.reverbLevel > 0.02) {
    const dryGain = ctx.createGain();
    const wetGain = ctx.createGain();
    const convolver = ctx.createConvolver();
    convolver.buffer = buildRoomImpulseResponse(ctx, 1.0, 2.8);

    const wet = Math.min(0.65, Math.max(0.05, settings.reverbLevel));
    dryGain.gain.value = 1 - wet * 0.35;
    wetGain.gain.value = wet * 0.55;

    const mix = ctx.createGain();
    cursor.connect(dryGain);
    dryGain.connect(mix);

    cursor.connect(convolver);
    convolver.connect(wetGain);
    wetGain.connect(mix);
    cursor = mix;
  }

  // 6. Safety Limiter
  const limiter = ctx.createDynamicsCompressor();
  limiter.threshold.value = -1.5;
  limiter.knee.value = 0;
  limiter.ratio.value = 20;
  limiter.attack.value = 0.002;
  limiter.release.value = 0.05;
  cursor.connect(limiter);
  limiter.connect(destination);
}

/**
 * High-quality WSOLA (Waveform Similarity Overlap-Add) time-stretcher for mono speech PCM.
 * Stretches/compresses duration by `timeScale` (>1 lengthens, <1 shortens) while preserving pitch.
 * Combined with resampling at `pitch`, this cleanly decouples speed & pitch during offline export.
 */
function timeStretchWSOLA(
  input: Float32Array,
  sampleRate: number,
  timeScale: number
): Float32Array {
  const safeScale = Math.max(0.45, Math.min(2.2, timeScale));
  if (Math.abs(safeScale - 1.0) < 0.004 || input.length < 2048) {
    return input;
  }

  // ~32ms window aligned to speech pitch periods (even length for 50% COLA Hann)
  const rawWin = Math.round(sampleRate * 0.032);
  const winLen = Math.max(512, Math.min(2048, rawWin + (rawWin % 2)));
  const hopS = winLen >> 1;
  const searchDelta = Math.max(64, Math.min(320, Math.round(sampleRate * 0.008)));

  const hann = new Float32Array(winLen);
  for (let i = 0; i < winLen; i++) {
    hann[i] = 0.5 * (1 - Math.cos((2 * Math.PI * i) / winLen));
  }

  const outLen = Math.max(winLen, Math.round(input.length * safeScale));
  const out = new Float32Array(outLen);

  // Seed first frame directly
  for (let i = 0; i < winLen && i < input.length && i < outLen; i++) {
    out[i] += input[i] * hann[i];
  }

  let outPos = hopS;
  let naturalPos = hopS;
  const maxStart = input.length - winLen;

  while (outPos + winLen <= outLen) {
    const nominalA = Math.round(outPos / safeScale);
    const lo = Math.max(0, nominalA - searchDelta);
    const hi = Math.min(maxStart, nominalA + searchDelta);
    if (lo > hi) break;

    let bestPos = Math.max(0, Math.min(maxStart, nominalA));
    if (naturalPos >= 0 && naturalPos + hopS <= input.length) {
      let bestScore = -1e9;
      // Coarse search (step 4, decimated 4x correlation)
      for (let cand = lo; cand <= hi; cand += 4) {
        let dot = 0;
        let energy = 1e-8;
        for (let k = 0; k < hopS; k += 4) {
          const ref = input[naturalPos + k];
          const c = input[cand + k];
          dot += ref * c;
          energy += c * c;
        }
        const score = dot / Math.sqrt(energy);
        if (score > bestScore) {
          bestScore = score;
          bestPos = cand;
        }
      }
      // Fine refinement around best coarse match
      const fineLo = Math.max(lo, bestPos - 3);
      const fineHi = Math.min(hi, bestPos + 3);
      for (let cand = fineLo; cand <= fineHi; cand++) {
        let dot = 0;
        let energy = 1e-8;
        for (let k = 0; k < hopS; k += 2) {
          const ref = input[naturalPos + k];
          const c = input[cand + k];
          dot += ref * c;
          energy += c * c;
        }
        const score = dot / Math.sqrt(energy);
        if (score > bestScore) {
          bestScore = score;
          bestPos = cand;
        }
      }
    }

    for (let i = 0; i < winLen; i++) {
      out[outPos + i] += input[bestPos + i] * hann[i];
    }

    naturalPos = bestPos + hopS;
    outPos += hopS;
  }

  return out;
}

/**
 * Applies pre-leveling, adaptive noise gate (relative to voice level so quiet mics are NEVER silenced!),
 * and final -16 LUFS broadcast loudness leveling + soft-clip limiter on mono Float32 PCM.
 */
function applyNoiseGateAndLeveling(
  pcm: Float32Array,
  sampleRate: number,
  noiseLevel: 0 | 1 | 2 | 3,
  loudnessNormalize: boolean,
  volume = 1.0
): Float32Array {
  const out = new Float32Array(pcm.length);
  out.set(pcm);

  // Measure overall peak & active RMS BEFORE any gating so quiet microphones are properly boosted first!
  let peak = 0;
  for (let i = 0; i < out.length; i++) {
    const a = Math.abs(out[i]);
    if (a > peak) peak = a;
  }
  if (peak < 0.00005) {
    // Truly digital silence from mic
    return out;
  }

  // Step A: Pre-normalize very quiet microphones so they reach a healthy working level before gating
  const activeFloor = Math.max(0.0001, peak * 0.08);
  let preSumSq = 0;
  let preActive = 0;
  for (let i = 0; i < out.length; i++) {
    const v = out[i];
    if (Math.abs(v) > activeFloor) {
      preSumSq += v * v;
      preActive += 1;
    }
  }
  const preRms = Math.sqrt(preSumSq / Math.max(1, preActive));
  if (preRms > 0.00005 && (loudnessNormalize || peak < 0.12)) {
    const preScale = Math.min(18.0, Math.max(1.0, 0.14 / preRms));
    const peakLimitScale = 0.88 / peak;
    const safePreScale = Math.min(preScale, peakLimitScale);
    if (safePreScale > 1.05) {
      for (let i = 0; i < out.length; i++) {
        out[i] *= safePreScale;
      }
    }
  }

  // Step B: Adaptive soft noise gate (threshold scaled relative to actual voice RMS — NEVER mutes speech!)
  if (noiseLevel >= 1) {
    let postSumSq = 0;
    let postActive = 0;
    for (let i = 0; i < out.length; i++) {
      const a = Math.abs(out[i]);
      if (a > 0.003) {
        postSumSq += out[i] * out[i];
        postActive += 1;
      }
    }
    const voiceRms = Math.sqrt(postSumSq / Math.max(1, postActive));
    const relFactor = noiseLevel === 3 ? 0.16 : noiseLevel === 2 ? 0.11 : 0.07;
    const threshold = Math.min(0.018, Math.max(0.0015, voiceRms * relFactor));
    const attenuation =
      noiseLevel === 3 ? 0.12 : noiseLevel === 2 ? 0.25 : 0.48;
    const attackCoef = Math.exp(-1 / (sampleRate * 0.005));
    const releaseCoef = Math.exp(-1 / (sampleRate * 0.1));
    let env = 0;
    let gain = 1;

    for (let i = 0; i < out.length; i++) {
      const abs = Math.abs(out[i]);
      env =
        abs > env
          ? attackCoef * env + (1 - attackCoef) * abs
          : releaseCoef * env + (1 - releaseCoef) * abs;
      const targetGain = env < threshold ? attenuation : 1.0;
      gain = gain * 0.992 + targetGain * 0.008;
      out[i] *= gain;
    }
  }

  // Step C: Final broadcast -16 LUFS RMS normalization + soft-clip ceiling
  const safeVol = Math.max(0.3, Math.min(2.0, volume));
  if (loudnessNormalize) {
    let sumSq = 0;
    let activeSamples = 0;
    for (let i = 0; i < out.length; i++) {
      const v = out[i];
      if (Math.abs(v) > 0.003) {
        sumSq += v * v;
        activeSamples += 1;
      }
    }
    const rms = Math.sqrt(sumSq / Math.max(1, activeSamples));
    if (rms > 0.0002) {
      const targetRms = 0.17 * safeVol; // ~ -15.5 LUFS scaled by user volume trim
      const scale = Math.min(12.0, Math.max(0.35, targetRms / rms));
      const ceiling = 0.92;
      for (let i = 0; i < out.length; i++) {
        let s = out[i] * scale;
        if (Math.abs(s) > ceiling) {
          s =
            Math.sign(s) *
            (ceiling +
              (1 - ceiling) *
                Math.tanh((Math.abs(s) - ceiling) / (1 - ceiling)));
        }
        out[i] = Math.max(-0.98, Math.min(0.98, s));
      }
    }
  }

  return out;
}

/**
 * Encodes mono Float32Array PCM to a universal 16-bit PCM WAV Blob (plays natively on iOS, Android, Chrome, Safari, Firefox).
 */
function encodeMonoWav(samples: Float32Array, sampleRate: number): Blob {
  const numSamples = samples.length;
  const buffer = new ArrayBuffer(44 + numSamples * 2);
  const view = new DataView(buffer);

  const writeStr = (offset: number, s: string) => {
    for (let i = 0; i < s.length; i++) view.setUint8(offset + i, s.charCodeAt(i));
  };

  writeStr(0, "RIFF");
  view.setUint32(4, 36 + numSamples * 2, true);
  writeStr(8, "WAVE");
  writeStr(12, "fmt ");
  view.setUint32(16, 16, true); // PCM chunk size
  view.setUint16(20, 1, true); // PCM format
  view.setUint16(22, 1, true); // mono
  view.setUint32(24, sampleRate, true);
  view.setUint32(28, sampleRate * 2, true);
  view.setUint16(32, 2, true);
  view.setUint16(34, 16, true);
  writeStr(36, "data");
  view.setUint32(40, numSamples * 2, true);

  let offset = 44;
  for (let i = 0; i < numSamples; i++) {
    const s = Math.max(-1, Math.min(1, samples[i]));
    view.setInt16(offset, s < 0 ? s * 0x8000 : s * 0x7fff, true);
    offset += 2;
  }

  return new Blob([buffer], { type: "audio/wav" });
}

/**
 * Encodes an AudioBuffer into a frame-accurately seekable mono WAV Blob
 * for live HTMLAudioElement preview with native `preservesPitch = true`.
 */
export function encodeAudioBufferToWavBlob(buffer: AudioBuffer): Blob {
  const len = buffer.length;
  const channels = buffer.numberOfChannels;
  if (channels <= 1) {
    return encodeMonoWav(buffer.getChannelData(0), buffer.sampleRate);
  }
  const mono = new Float32Array(len);
  const inv = 1 / channels;
  for (let ch = 0; ch < channels; ch++) {
    const data = buffer.getChannelData(ch);
    for (let i = 0; i < len; i++) {
      mono[i] += data[i] * inv;
    }
  }
  return encodeMonoWav(mono, buffer.sampleRate);
}

/**
 * Renders the trimmed + mastered audio offline at 32kHz Mono 16-bit WAV (broadcast voice crispness, compact ~3.8 MB/min).
 * Uses WSOLA overlap-add time-stretching + pitch-rate resampling to truly decouple `speed` and `pitch`.
 */
export async function renderMasteredAudio(
  sourceBuffer: AudioBuffer,
  settings: StudioMasteringSettings
): Promise<{ blob: Blob; durationSec: number; peaks: number[] }> {
  const targetSampleRate = 32000;
  const startSec = Math.max(0, Math.min(sourceBuffer.duration - 0.3, settings.trimStartSec));
  const rawEnd =
    settings.trimEndSec > startSec + 0.3
      ? Math.min(sourceBuffer.duration, settings.trimEndSec)
      : sourceBuffer.duration;
  const segDuration = Math.max(0.3, rawEnd - startSec);
  const speed = Math.max(0.7, Math.min(1.5, settings.speed));
  const pitch = Math.max(0.7, Math.min(1.3, settings.pitch));
  const needsTimePitch =
    Math.abs(speed - 1.0) >= 0.005 || Math.abs(pitch - 1.0) >= 0.005;

  let renderSourceBuffer: AudioBuffer = sourceBuffer;
  let renderStartOffset = startSec;
  let renderSegDuration = segDuration;
  let renderPlaybackRate = 1.0;

  if (needsTimePitch) {
    // Extract trimmed mono slice at source sample rate
    const sr = sourceBuffer.sampleRate;
    const startIdx = Math.max(0, Math.floor(startSec * sr));
    const endIdx = Math.min(sourceBuffer.length, Math.ceil(rawEnd * sr));
    const sliceLen = Math.max(1, endIdx - startIdx);
    const monoSlice = new Float32Array(sliceLen);
    const numCh = sourceBuffer.numberOfChannels;
    const invCh = 1 / Math.max(1, numCh);
    for (let c = 0; c < numCh; c++) {
      const chData = sourceBuffer.getChannelData(c);
      for (let i = 0; i < sliceLen; i++) {
        monoSlice[i] += chData[startIdx + i] * invCh;
      }
    }

    // Step 1: WSOLA time-stretch by (pitch / speed) while preserving pitch = 1.0
    const timeScale = pitch / speed;
    const stretched = timeStretchWSOLA(monoSlice, sr, timeScale);

    // Step 2: Feed into OfflineAudioContext at playbackRate = pitch
    // Final duration = (segDuration * pitch / speed) / pitch = segDuration / speed (exact independent speed!)
    // Final pitch = pitch (exact independent pitch!)
    const stretchedBuf = new AudioBuffer({
      length: stretched.length,
      numberOfChannels: 1,
      sampleRate: sr,
    });
    stretchedBuf.copyToChannel(new Float32Array(stretched), 0);

    renderSourceBuffer = stretchedBuf;
    renderStartOffset = 0;
    renderSegDuration = stretchedBuf.duration;
    renderPlaybackRate = pitch;
  }

  const outDuration = Math.max(0.3, segDuration / speed);
  const outLength = Math.ceil(outDuration * targetSampleRate);

  const offline = new OfflineAudioContext(1, outLength, targetSampleRate);
  const src = offline.createBufferSource();
  src.buffer = renderSourceBuffer;
  src.playbackRate.value = renderPlaybackRate;

  // Apply master volume inside offline chain when loudnessNormalize is off;
  // when loudnessNormalize is on, applyNoiseGateAndLeveling handles final LUFS * volume cleanly.
  const chainSettings: StudioMasteringSettings = settings.loudnessNormalize
    ? { ...settings, volume: 1.0 }
    : settings;

  connectStudioChain(offline, src, offline.destination, chainSettings);
  src.start(0, renderStartOffset, renderSegDuration);

  const rendered = await offline.startRendering();
  const mono = applyNoiseGateAndLeveling(
    rendered.getChannelData(0),
    targetSampleRate,
    settings.noiseLevel,
    settings.loudnessNormalize,
    settings.volume ?? 1.0
  );

  // Copy leveled samples back to compute accurate peaks
  const finalBuf = new AudioBuffer({
    length: mono.length,
    numberOfChannels: 1,
    sampleRate: targetSampleRate,
  });
  finalBuf.copyToChannel(new Float32Array(mono), 0);

  return {
    blob: encodeMonoWav(mono, targetSampleRate),
    durationSec: Math.max(1, Math.round(outDuration)),
    peaks: extractBufferWaveform(finalBuf, 72),
  };
}
