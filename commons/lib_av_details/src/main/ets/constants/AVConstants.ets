/**
 * AV module constants
 */
export const AVConstants = {
  VIDEO_QUALITY_OPTIONS: ['auto', '360p', '480p', '720p', '1080p'],
  PLAYBACK_SPEED_OPTIONS: [0.5, 0.75, 1.0, 1.25, 1.5, 2.0],
  DEFAULT_PLAYBACK_SPEED: 1.0,
  DEFAULT_QUALITY: 'auto',
  AUTO_PLAY_NEXT: true,
  BUFFER_TIME: 2,
  MAX_RETRY_COUNT: 3
} as const;

export enum MediaType {
  VIDEO = 'video',
  AUDIO = 'audio',
  LIVE = 'live'
}

export enum VideoQuality {
  AUTO = 'auto',
  SD_360P = '360p',
  SD_480P = '480p',
  HD_720P = '720p',
  FHD_1080P = '1080p'
}
