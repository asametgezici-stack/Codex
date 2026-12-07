import Image from "next/image";

export default function Loading() {
  return (
    <div className="min-h-[65vh] flex flex-col items-center justify-center px-6 py-16">
      <div className="relative flex flex-col items-center gap-4">
        <div className="relative h-16 w-16 rounded-[20px] border border-coral/30 bg-card flex items-center justify-center shadow-lg">
          <div className="absolute inset-0 rounded-[20px] border-2 border-coral/35 animate-ping [animation-duration:1.8s]" />
          <Image
            src="/logo.png"
            alt="Codex"
            width={36}
            height={36}
            unoptimized
            className="h-9 w-9 object-contain relative z-10"
          />
        </div>
        <div className="w-32 h-1 rounded-full bg-border-subtle overflow-hidden">
          <div className="h-full w-1/2 rounded-full bg-gradient-to-r from-[var(--signal-coral)] to-[var(--petrol-teal)] animate-pulse" />
        </div>
      </div>
    </div>
  );
}
