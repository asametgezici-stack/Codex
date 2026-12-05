import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { UserProfileHeader } from "@/components/UserProfileClient";
import { UserProfileExtraTabs } from "@/components/UserProfileTabsClient";
import { SITE_URL } from "@/lib/firebase-config";
import { getPublicAuthorBundle } from "@/lib/public-data";

export const revalidate = 120;

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const { id } = await params;
  const loaded = await getPublicAuthorBundle(id);
  const profile = loaded || {
    uid: id,
    name: "Codex Üyesi",
    username: "",
    bio: "",
    profilePic: "",
    isVerified: false,
    isFounder: false,
    isPremium: false,
    joinIndex: undefined,
    storiesCount: 0,
    followersCount: 0,
    totalViews: 0,
    totalLikes: 0,
    stories: [],
    discussions: [],
  };

  const handle = profile.username
    ? profile.username.startsWith("@")
      ? profile.username
      : `@${profile.username}`
    : "";
  const title = handle ? `${profile.name} (${handle})` : profile.name;
  const desc =
    profile.bio ||
    `${profile.name} — ${profile.storiesCount} hikaye ve Codex profili.`;
  const canonical = `${SITE_URL}/user/${profile.uid}`;

  return {
    title,
    description: desc.slice(0, 160),
    alternates: { canonical },
    robots: loaded ? { index: true, follow: true } : { index: false, follow: true },
    openGraph: {
      type: "profile",
      title,
      description: desc.slice(0, 160),
      url: canonical,
      images: profile.profilePic
        ? [{ url: profile.profilePic, alt: profile.name }]
        : undefined,
    },
  };
}

export default async function PublicProfilePage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;
  if (!id || id.length < 4) {
    notFound();
  }
  const loaded = await getPublicAuthorBundle(id);
  const profile = loaded || {
    uid: id,
    name: "Codex Üyesi",
    username: "",
    bio: "",
    profilePic: "",
    isVerified: false,
    isFounder: false,
    isPremium: false,
    joinIndex: undefined,
    storiesCount: 0,
    followersCount: 0,
    totalViews: 0,
    totalLikes: 0,
    stories: [],
    discussions: [],
  };

  const handle = profile.username
    ? profile.username.startsWith("@")
      ? profile.username
      : `@${profile.username}`
    : "";

  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "ProfilePage",
    mainEntity: {
      "@type": "Person",
      name: profile.name,
      ...(handle ? { alternateName: handle } : {}),
      url: `${SITE_URL}/user/${profile.uid}`,
      ...(profile.profilePic ? { image: profile.profilePic } : {}),
    },
  };

  return (
    <div className="mx-auto max-w-[1300px] px-4 py-8 sm:px-6 lg:px-8 space-y-10">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }}
      />

      {/* Unified Synced Bento Profile Header */}
      <UserProfileHeader initialProfile={profile} />

      {/* Mobile-Synced 5-Tab Profile Workspace (Hikayeler | Panolar | Tartışmalar | Okuma Listeleri | Başarımlar) */}
      <UserProfileExtraTabs
        targetUid={profile.uid}
        stories={profile.stories}
        discussions={profile.discussions}
        initialStats={profile.stats}
        isFounder={profile.isFounder}
        followersCount={profile.followersCount}
        totalLikes={profile.totalLikes}
      />
    </div>
  );
}
