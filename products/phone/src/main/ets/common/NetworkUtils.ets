import http from '@ohos.net.http';
import { Constants } from './Constants';

export class NetworkUtils {
  private static httpInstance: http.HttpRequest = http.createHttp();

  static async get<T>(url: string, params?: Record<string, string>): Promise<T> {
    let fullUrl = Constants.BASE_URL + url;
    if (params) {
      const query = Object.entries(params)
        .map(([key, value]) => `${key}=${encodeURIComponent(value)}`)
        .join('&');
      fullUrl += '?' + query;
    }

    const response = await this.httpInstance.request(fullUrl, {
      method: http.RequestMethod.GET,
      header: {
        'Content-Type': 'application/json'
      },
      connectTimeout: Constants.TIMEOUT,
      readTimeout: Constants.TIMEOUT
    });

    if (response.responseCode === 200) {
      return JSON.parse(response.result as string) as T;
    } else {
      throw new Error('Request failed: ' + response.responseCode);
    }
  }

  static async post<T>(url: string, data?: Record<string, Object>): Promise<T> {
    const response = await this.httpInstance.request(Constants.BASE_URL + url, {
      method: http.RequestMethod.POST,
      header: {
        'Content-Type': 'application/json'
      },
      extraData: data,
      connectTimeout: Constants.TIMEOUT,
      readTimeout: Constants.TIMEOUT
    });

    if (response.responseCode === 200) {
      return JSON.parse(response.result as string) as T;
    } else {
      throw new Error('Request failed: ' + response.responseCode);
    }
  }

  static destroy(): void {
    this.httpInstance.destroy();
  }
}
