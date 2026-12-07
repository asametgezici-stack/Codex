import { SITE_URL } from "@/lib/firebase-config";

export async function GET() {
  const xml = `<?xml version="1.0" encoding="UTF-8"?>
<OpenSearchDescription xmlns="http://a9.com/-/spec/opensearch/1.1/">
  <ShortName>Codex</ShortName>
  <Description>Search stories, novels, authors, and tags on Codex</Description>
  <Tags>stories novels fiction reading writing books</Tags>
  <InputEncoding>UTF-8</InputEncoding>
  <OutputEncoding>UTF-8</OutputEncoding>
  <Image width="64" height="64" type="image/png">${SITE_URL}/favicon.png</Image>
  <Url type="text/html" method="get" template="${SITE_URL}/explore?q={searchTerms}" />
  <Url type="application/rss+xml" template="${SITE_URL}/feed.xml" />
  <Query role="example" searchTerms="fantastik" />
</OpenSearchDescription>`;

  return new Response(xml, {
    headers: {
      "Content-Type": "application/opensearchdescription+xml; charset=utf-8",
      "Cache-Control": "public, max-age=86400",
    },
  });
}
