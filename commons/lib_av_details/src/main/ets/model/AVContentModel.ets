/**
 * AV content data model
 */
export interface AVContent {
  id: string;
  title: string;
  description: string;
  coverUrl: string;
  mediaUrl: string;
  mediaType: string;
  duration: number;
  authorId: string;
  authorName: string;
  authorAvatar: string;
  publishTime: number;
  viewCount: number;
  likeCount: number;
  commentCount: number;
  shareCount: number;
  tags: string[];
}

export interface AVChapter {
  id: string;
  title: string;
  startTime: number;
  endTime: number;
}

export interface AVPlaybackState {
  isPlaying: boolean;
  currentTime: number;
  duration: number;
  playbackSpeed: number;
  volume: number;
  quality: string;
  isBuffering: boolean;
  hasError: boolean;
  errorMessage: string;
}
