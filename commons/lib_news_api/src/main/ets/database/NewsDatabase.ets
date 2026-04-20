/**
 * Database utility for local data caching
 */
export class NewsDatabase {
  private static instance: NewsDatabase | null = null;
  private cache: Map<string, CacheEntry> = new Map();

  static getInstance(): NewsDatabase {
    if (!NewsDatabase.instance) {
      NewsDatabase.instance = new NewsDatabase();
    }
    return NewsDatabase.instance;
  }

  /**
   * Get cached data
   */
  get<T>(key: string): T | null {
    const entry = this.cache.get(key);
    if (!entry) {
      return null;
    }
    if (Date.now() - entry.timestamp > entry.ttl) {
      this.cache.delete(key);
      return null;
    }
    return entry.data as T;
  }

  /**
   * Set cached data
   */
  set<T>(key: string, data: T, ttl: number = 300000): void {
    this.cache.set(key, {
      data: data,
      timestamp: Date.now(),
      ttl: ttl
    });
  }

  /**
   * Remove cached data
   */
  remove(key: string): void {
    this.cache.delete(key);
  }

  /**
   * Clear all cached data
   */
  clear(): void {
    this.cache.clear();
  }

  /**
   * Check if key exists and is not expired
   */
  has(key: string): boolean {
    return this.get(key) !== null;
  }
}

export interface CacheEntry {
  data: unknown;
  timestamp: number;
  ttl: number;
}
