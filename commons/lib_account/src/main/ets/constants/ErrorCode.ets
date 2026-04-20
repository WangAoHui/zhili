/**
 * Error codes for account operations
 */
export enum ErrorCode {
  SUCCESS = 0,
  NETWORK_ERROR = 1001,
  INVALID_PHONE = 1002,
  INVALID_PASSWORD = 1003,
  ACCOUNT_NOT_FOUND = 1004,
  ACCOUNT_ALREADY_EXISTS = 1005,
  VERIFICATION_CODE_EXPIRED = 1006,
  VERIFICATION_CODE_INVALID = 1007,
  LOGIN_FAILED = 1008,
  TOKEN_EXPIRED = 1009,
  SERVER_ERROR = 1010
}

/**
 * Get error message by error code
 */
export function getErrorMessage(code: ErrorCode): string {
  switch (code) {
    case ErrorCode.SUCCESS:
      return 'Operation successful';
    case ErrorCode.NETWORK_ERROR:
      return 'Network error, please check your connection';
    case ErrorCode.INVALID_PHONE:
      return 'Invalid phone number format';
    case ErrorCode.INVALID_PASSWORD:
      return 'Invalid password format';
    case ErrorCode.ACCOUNT_NOT_FOUND:
      return 'Account not found';
    case ErrorCode.ACCOUNT_ALREADY_EXISTS:
      return 'Account already exists';
    case ErrorCode.VERIFICATION_CODE_EXPIRED:
      return 'Verification code has expired';
    case ErrorCode.VERIFICATION_CODE_INVALID:
      return 'Invalid verification code';
    case ErrorCode.LOGIN_FAILED:
      return 'Login failed, please try again';
    case ErrorCode.TOKEN_EXPIRED:
      return 'Login expired, please login again';
    case ErrorCode.SERVER_ERROR:
      return 'Server error, please try again later';
    default:
      return 'Unknown error';
  }
}
