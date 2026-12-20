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
  initialReaderChapterProgress?: number;
  onMapUrlChanged?: (url: string) => void;
}

export function StoryWorldEditor({
  storyId,
  storyTitle = "",
  authorId = "",
  coAuthorIds = [],
  initialWorldMapUrl = "",
  mainCharacters = [],
  initialReaderChapterProgress,
  onMapUrlChanged,
}: Props) {
  return (
    <StoryWorldWorkspace
      storyId={storyId}
      storyTitle={storyTitle}
      authorId={authorId}
      coAuthorIds={coAuthorIds}
      initialWorldMapUrl={initialWorldMapUrl}
      mainCharacters={mainCharacters}
      initialReaderChapterProgress={initialReaderChapterProgress}
      onMapUrlChanged={onMapUrlChanged}
      mode="editor"
    />
  );
}
