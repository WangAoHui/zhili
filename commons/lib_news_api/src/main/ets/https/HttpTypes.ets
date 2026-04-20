/**
 * HTTP error types
 */
export enum HttpErrorCode {
  SUCCESS = 0,
  NETWORK_ERROR = -1,
  TIMEOUT = -2,
  PARSE_ERROR = -3,
  UNAUTHORIZED = 401,
  FORBIDDEN = 403,
  NOT_FOUND = 404,
  SERVER_ERROR = 500,
  BAD_REQUEST = 400
}

export class HttpError extends Error {
  code: number;
  message: string;

  constructor(code: number, message: string) {
    super(message);
    this.code = code;
    this.message = message;
    this.name = 'HttpError';
  }
}

export function getHttpErrorMessage(code: number): string {
  switch (code) {
    case HttpErrorCode.NETWORK_ERROR:
      return 'Network error';
    case HttpErrorCode.TIMEOUT:
      return 'Request timeout';
    case HttpErrorCode.UNAUTHORIZED:
      return 'Unauthorized';
    case HttpErrorCode.FORBIDDEN:
      return 'Access forbidden';
    case HttpErrorCode.NOT_FOUND:
      return 'Resource not found';
    case HttpErrorCode.SERVER_ERROR:
      return 'Server error';
    default:
      return 'Unknown error';
  }
}
