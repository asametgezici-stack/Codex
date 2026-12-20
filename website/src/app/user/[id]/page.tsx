import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { OfficialCodexProfileClient } from "@/components/OfficialCodexProfileClient";
import { UserProfileHeader } from "@/components/UserProfileClient";
import { UserProfileExtraTabs } from "@/components/UserProfileTabsClient";
import { SITE_URL } from "@/lib/firebase-config";
import { createServerTranslator, getRequestLocaleAndDict } from "@/lib/i18n/server";
import { getPublicAuthorBundle } from "@/lib/public-data";
import {
  buildBreadcrumbJsonLd,
  buildOpenGraph,
  buildTwitterCard,
  safeJsonLd,
} from "@/lib/seo";

export const revalidate = 600;

export async function generateMetadata({
  params,
}: {
  params: Promise<{ id: string }>;
}): Promise<Metadata> {
  const [{ id }, { locale, dict }] = await Promise.all([
    params,
    getRequestLocaleAndDict(),
  ]);
  const t = createServerTranslator(dict);
  const loaded = await getPublicAuthorBundle(id);
  if (!loaded) {
    return {
      title: t("webNotFoundTitle", "Page Not Found"),
      robots: { index: false, follow: false },
    };
  }
  const profile = loaded;

  const handle = profile.username
    ? profile.username.startsWith("@")
      ? profile.username
      : `@${profile.username}`
    : "";
  const title = handle ? `${profile.name} (${handle})` : profile.name;
  const desc = (
    profile.bio ||
    t("webAuthorProfileMeta", "{name} — {count} stories & Codex profile.", {
      name: profile.name,
      count: profile.storiesCount,
    })
  ).slice(0, 160);
  const canonical = `${SITE_URL}/user/${profile.uid}`;

  return {
    title,
    description: desc,
    alternates: { canonical },
    robots: { index: true, follow: true },
    openGraph: buildOpenGraph({
      type: "profile",
      title,
      description: desc,
      url: canonical,
      image: profile.profilePic,
      imageAlt: profile.name,
      locale,
    }),
    twitter: buildTwitterCard({
      title,
      description: desc,
      image: profile.profilePic,
    }),
  };
}

export default async function PublicProfilePage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const [{ id }, { dict }] = await Promise.all([params, getRequestLocaleAndDict()]);
  const t = createServerTranslator(dict);
  if (!id || id.length < 4) {
    notFound();
  }
  const loaded = await getPublicAuthorBundle(id);
  if (!loaded) {
    notFound();
  }
  const profile = loaded;

  const handle = profile.username
    ? profile.username.startsWith("@")
      ? profile.username
      : `@${profile.username}`
    : "";

  const profileJsonLd = {
    "@context": "https://schema.org",
    "@type": "ProfilePage",
    mainEntity: {
      "@type": "Person",
      name: profile.name,
      ...(handle ? { alternateName: handle } : {}),
      ...(profile.bio ? { description: profile.bio } : {}),
      url: `${SITE_URL}/user/${profile.uid}`,
      ...(profile.profilePic ? { image: profile.profilePic } : {}),
      interactionStatistic: [
        {
          "@type": "InteractionCounter",
          interactionType: "https://schema.org/FollowAction",
          userInteractionCount: profile.followersCount || 0,
        },
        {
          "@type": "InteractionCounter",
          interactionType: "https://schema.org/WriteAction",
          userInteractionCount: profile.storiesCount || 0,
        },
      ],
    },
  };

  const breadcrumbJsonLd = buildBreadcrumbJsonLd([
    { name: t("home", "Home"), url: "/" },
    { name: profile.name, url: `/user/${profile.uid}` },
  ]);

  const isOfficialCodex =
    profile.uid === "codex_library_official" ||
    handle.toLowerCase() === "@codex";

  return (
    <div className="mx-auto max-w-[1300px] px-4 py-8 sm:px-6 lg:px-8 space-y-8">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: safeJsonLd([profileJsonLd, breadcrumbJsonLd]),
        }}
      />

      {isOfficialCodex ? (
        <OfficialCodexProfileClient profile={profile} />
      ) : (
        <>
          {/* Unified Synced Bento Profile Header */}
          <UserProfileHeader initialProfile={profile} />

          {/* Mobile-Synced 6-Tab Profile Workspace (Hikayeler | Panolar | Tartışmalar | Koleksiyonlar | Abonelikleri | Başarımlar) */}
          <UserProfileExtraTabs
            targetUid={profile.uid}
            stories={profile.stories}
            discussions={profile.discussions}
            initialStats={profile.stats}
            isFounder={profile.isFounder}
            isFoundingAuthor={profile.isFoundingAuthor}
            foundingAuthorNumber={profile.foundingAuthorNumber}
            joinIndex={profile.joinIndex}
            followersCount={profile.followersCount}
            totalLikes={profile.totalLikes}
          />
        </>
      )}
    </div>
  );
}
