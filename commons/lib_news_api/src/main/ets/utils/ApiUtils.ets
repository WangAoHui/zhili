/**
 * API utility functions
 */
import { ApiConstants } from '../constants/ApiConstants';

export class ApiUtils {
  /**
   * Build full URL from path
   */
  static buildUrl(path: string): string {
    if (path.startsWith('http')) {
      return path;
    }
    const baseUrl = ApiConstants.BASE_URL;
    if (baseUrl.endsWith('/') && path.startsWith('/')) {
      return baseUrl + path.substring(1);
    }
    return baseUrl + path;
  }

  /**
   * Build query string from params
   */
  static buildQueryString(params: Record<string, string | number | boolean>): string {
    return Object.entries(params)
      .filter(([, value]) => value !== undefined && value !== null && value !== '')
      .map(([key, value]) => `${encodeURIComponent(key)}=${encodeURIComponent(String(value))}`)
      .join('&');
  }

  /**
   * Format date for API
   */
  static formatDateForApi(date: Date): string {
    return date.toISOString();
  }

  /**
   * Parse API response
   */
  static parseResponse<T>(raw: string): T {
    try {
      return JSON.parse(raw) as T;
    } catch (e) {
      console.error('Failed to parse response: ' + e);
      throw new Error('Invalid response format');
    }
  }

  /**
   * Generate cache key
   */
  static generateCacheKey(prefix: string, params: Record<string, unknown>): string {
    const paramString = JSON.stringify(params);
    return prefix + '_' + btoa(paramString);
  }
}
