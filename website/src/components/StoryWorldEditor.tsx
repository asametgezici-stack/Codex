"use client";

import React from "react";
import { StoryWorldWorkspace } from "./StoryWorldWorkspace";

interface Props {
  storyId: string;
  storyTitle?: string;
  authorId?: string;
  coAuthorIds?: string[];
  initialWorldMapUrl?: string;
  mainCharacters?: string[];
}

export function StoryWorldEditor({
  storyId,
  storyTitle = "",
  authorId = "",
  coAuthorIds = [],
  initialWorldMapUrl = "",
  mainCharacters = [],
}: Props) {
  return (
    <StoryWorldWorkspace
      storyId={storyId}
      storyTitle={storyTitle}
      authorId={authorId}
      coAuthorIds={coAuthorIds}
      initialWorldMapUrl={initialWorldMapUrl}
      mainCharacters={mainCharacters}
      mode="editor"
    />
  );
}
