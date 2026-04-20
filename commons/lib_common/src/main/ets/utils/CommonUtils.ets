/**
 * Common utility functions
 */
export class CommonUtils {
  /**
   * Format timestamp to readable date string
   */
  static formatDate(timestamp: number): string {
    const date = new Date(timestamp);
    const year = date.getFullYear();
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const day = date.getDate().toString().padStart(2, '0');
    return `${year}-${month}-${day}`;
  }

  /**
   * Format timestamp to relative time
   */
  static formatRelativeTime(timestamp: number): string {
    const now = Date.now();
    const diff = now - timestamp;
    const minutes = Math.floor(diff / 60000);
    const hours = Math.floor(diff / 3600000);
    const days = Math.floor(diff / 86400000);

    if (minutes < 1) return 'Just now';
    if (minutes < 60) return `${minutes} minutes ago`;
    if (hours < 24) return `${hours} hours ago`;
    if (days < 7) return `${days} days ago`;
    return this.formatDate(timestamp);
  }

  /**
   * Debounce function
   */
  static debounce<T extends (...args: unknown[]) => void>(fn: T, delay: number): T {
    let timer: number | null = null;
    return ((...args: unknown[]) => {
      if (timer) {
        clearTimeout(timer);
      }
      timer = setTimeout(() => {
        fn(...args);
      }, delay) as unknown as number;
    }) as T;
  }

  /**
   * Deep clone object
   */
  static deepClone<T>(obj: T): T {
    return JSON.parse(JSON.stringify(obj));
  }

  /**
   * Check if string is empty
   */
  static isEmpty(str: string | undefined | null): boolean {
    return !str || str.trim().length === 0;
  }

  /**
   * Generate random ID
   */
  static generateId(): string {
    return Date.now().toString(36) + Math.random().toString(36).substring(2, 9);
  }

  /**
   * Format number with commas
   */
  static formatNumber(num: number): string {
    return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ',');
  }

  /**
   * Safe JSON parse
   */
  static safeJsonParse<T>(str: string, defaultValue: T): T {
    try {
      return JSON.parse(str) as T;
    } catch (e) {
      return defaultValue;
    }
  }
}
