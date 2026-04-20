/**
 * API constants
 */
export const ApiConstants = {
  BASE_URL: 'https://api.zhili.com/v1',
  TIMEOUT: 10000,
  MAX_RETRY: 3,
  PAGE_SIZE: 20,
  CACHE_KEY_PREFIX: 'news_api_',
  TOKEN_HEADER: 'Authorization',
  CONTENT_TYPE: 'application/json'
} as const;

export enum HttpMethod {
  GET = 'GET',
  POST = 'POST',
  PUT = 'PUT',
  DELETE = 'DELETE'
}

export enum ApiErrorCode {
  SUCCESS = 0,
  NETWORK_ERROR = -1,
  TIMEOUT = -2,
  UNAUTHORIZED = 401,
  FORBIDDEN = 403,
  NOT_FOUND = 404,
  SERVER_ERROR = 500
}
