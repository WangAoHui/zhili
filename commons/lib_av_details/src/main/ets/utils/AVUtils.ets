/**
 * AV utility functions
 */
export class AVUtils {
  /**
   * Format duration from seconds to readable string
   */
  static formatDuration(seconds: number): string {
    const hrs = Math.floor(seconds / 3600);
    const mins = Math.floor((seconds % 3600) / 60);
    const secs = Math.floor(seconds % 60);

    if (hrs > 0) {
      return `${hrs}:${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
    }
    return `${mins}:${secs.toString().padStart(2, '0')}`;
  }

  /**
   * Format view count for display
   */
  static formatViewCount(count: number): string {
    if (count >= 10000) {
      return (count / 10000).toFixed(1) + '万';
    }
    if (count >= 1000) {
      return (count / 1000).toFixed(1) + 'K';
    }
    return count.toString();
  }

  /**
   * Check if URL is a valid video URL
   */
  static isValidVideoUrl(url: string): boolean {
    const videoExtensions = ['.mp4', '.m3u8', '.flv', '.webm', '.mov'];
    return videoExtensions.some(ext => url.toLowerCase().endsWith(ext)) ||
           url.includes('.m3u8') || url.includes('video');
  }

  /**
   * Check if URL is a valid audio URL
   */
  static isValidAudioUrl(url: string): boolean {
    const audioExtensions = ['.mp3', '.aac', '.wav', '.flac', '.ogg'];
    return audioExtensions.some(ext => url.toLowerCase().endsWith(ext)) ||
           url.includes('audio');
  }
}
