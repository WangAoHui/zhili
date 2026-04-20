/**
 * Account API service definitions
 */
export interface LoginRequest {
  phone: string;
  password?: string;
  verificationCode?: string;
  loginType: LoginType;
}

export interface LoginResponse {
  token: string;
  userId: string;
  nickname: string;
  avatar: string;
  expiresIn: number;
}

export interface VerificationCodeRequest {
  phone: string;
  type: VerificationCodeType;
}

export enum LoginType {
  PASSWORD = 'password',
  SMS = 'sms',
  THIRD_PARTY = 'third_party'
}

export enum VerificationCodeType {
  LOGIN = 'login',
  REGISTER = 'register',
  RESET_PASSWORD = 'reset_password'
}

/**
 * Mock Account API service
 */
export class AccountApi {
  private static instance: AccountApi | null = null;

  static getInstance(): AccountApi {
    if (!AccountApi.instance) {
      AccountApi.instance = new AccountApi();
    }
    return AccountApi.instance;
  }

  async login(request: LoginRequest): Promise<LoginResponse> {
    // Mock login response
    return new Promise((resolve) => {
      setTimeout(() => {
        resolve({
          token: 'mock_token_' + Date.now(),
          userId: 'user_001',
          nickname: 'Zhili User',
          avatar: '',
          expiresIn: 7200
        });
      }, 500);
    });
  }

  async sendVerificationCode(request: VerificationCodeRequest): Promise<boolean> {
    // Mock send verification code
    return new Promise((resolve) => {
      setTimeout(() => {
        resolve(true);
      }, 300);
    });
  }

  async logout(): Promise<boolean> {
    return new Promise((resolve) => {
      setTimeout(() => {
        resolve(true);
      }, 200);
    });
  }

  async refreshToken(refreshToken: string): Promise<string> {
    return new Promise((resolve) => {
      setTimeout(() => {
        resolve('new_token_' + Date.now());
      }, 400);
    });
  }
}
