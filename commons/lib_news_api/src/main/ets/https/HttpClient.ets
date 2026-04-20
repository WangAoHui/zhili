/**
 * HTTPS client for API requests
 */
import { HttpErrorCode } from './HttpTypes';

export interface HttpRequestConfig {
  url: string;
  method: 'GET' | 'POST' | 'PUT' | 'DELETE';
  headers?: Record<string, string>;
  body?: string;
  timeout?: number;
}

export interface HttpResponse<T> {
  code: number;
  data: T;
  message: string;
}

export class HttpClient {
  private static instance: HttpClient | null = null;
  private baseUrl: string = '';
  private defaultHeaders: Record<string, string> = {};
  private token: string = '';

  static getInstance(): HttpClient {
    if (!HttpClient.instance) {
      HttpClient.instance = new HttpClient();
    }
    return HttpClient.instance;
  }

  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }

  setToken(token: string): void {
    this.token = token;
    this.defaultHeaders['Authorization'] = 'Bearer ' + token;
  }

  async get<T>(url: string, params?: Record<string, string>): Promise<HttpResponse<T>> {
    const fullUrl = params ? this.buildUrl(url, params) : url;
    return this.request<T>({
      url: this.baseUrl + fullUrl,
      method: 'GET',
      headers: this.defaultHeaders
    });
  }

  async post<T>(url: string, body?: unknown): Promise<HttpResponse<T>> {
    return this.request<T>({
      url: this.baseUrl + url,
      method: 'POST',
      headers: { ...this.defaultHeaders, 'Content-Type': 'application/json' },
      body: body ? JSON.stringify(body) : undefined
    });
  }

  async put<T>(url: string, body?: unknown): Promise<HttpResponse<T>> {
    return this.request<T>({
      url: this.baseUrl + url,
      method: 'PUT',
      headers: { ...this.defaultHeaders, 'Content-Type': 'application/json' },
      body: body ? JSON.stringify(body) : undefined
    });
  }

  async delete<T>(url: string): Promise<HttpResponse<T>> {
    return this.request<T>({
      url: this.baseUrl + url,
      method: 'DELETE',
      headers: this.defaultHeaders
    });
  }

  private async request<T>(config: HttpRequestConfig): Promise<HttpResponse<T>> {
    // Mock HTTP request
    console.info(`HTTP ${config.method}: ${config.url}`);
    return {
      code: 0,
      data: {} as T,
      message: 'success'
    };
  }

  private buildUrl(url: string, params: Record<string, string>): string {
    const queryString = Object.entries(params)
      .map(([key, value]) => `${encodeURIComponent(key)}=${encodeURIComponent(value)}`)
      .join('&');
    return queryString ? url + '?' + queryString : url;
  }
}
