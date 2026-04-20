/**
 * General utility functions for native components
 */
export class NativeComponentUtils {
  /**
   * Calculate aspect ratio height
   */
  static getAspectRatioHeight(width: number, ratio: number): number {
    return width / ratio;
  }

  /**
   * Truncate text with ellipsis
   */
  static truncateText(text: string, maxLength: number): string {
    if (text.length <= maxLength) {
      return text;
    }
    return text.substring(0, maxLength) + '...';
  }

  /**
   * Format image URL for different densities
   */
  static formatImageUrl(url: string, width: number): string {
    if (url.includes('?')) {
      return url + `&w=${width}`;
    }
    return url + `?w=${width}`;
  }

  /**
   * Generate placeholder color based on string
   */
  static generatePlaceholderColor(str: string): string {
    let hash = 0;
    for (let i = 0; i < str.length; i++) {
      hash = str.charCodeAt(i) + ((hash << 5) - hash);
    }
    const r = (hash & 0xFF0000) >> 16;
    const g = (hash & 0x00FF00) >> 8;
    const b = hash & 0x0000FF;
    return `rgb(${r % 256}, ${g % 256}, ${b % 256})`;
  }

  /**
   * Check if network image is valid
   */
  static isValidNetworkImage(url: string): boolean {
    if (!url || url.trim().length === 0) {
      return false;
    }
    return url.startsWith('http://') || url.startsWith('https://') || url.startsWith('$');
  }
}
