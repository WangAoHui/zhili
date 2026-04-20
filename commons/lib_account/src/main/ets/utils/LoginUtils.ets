/**
 * Login utility functions
 */
export class LoginUtils {
  /**
   * Validate phone number format
   */
  static isValidPhone(phone: string): boolean {
    const phoneRegex = /^1[3-9]\d{9}$/;
    return phoneRegex.test(phone);
  }

  /**
   * Validate password format
   */
  static isValidPassword(password: string): boolean {
    if (password.length < 6 || password.length > 20) {
      return false;
    }
    return true;
  }

  /**
   * Validate verification code format
   */
  static isValidVerificationCode(code: string): boolean {
    const codeRegex = /^\d{4,6}$/;
    return codeRegex.test(code);
  }

  /**
   * Format phone number for display
   */
  static formatPhone(phone: string): string {
    if (phone.length === 11) {
      return phone.substring(0, 3) + '****' + phone.substring(7);
    }
    return phone;
  }

  /**
   * Check if all required protocols are agreed
   */
  static checkProtocolAgreed(agreedProtocols: string[], requiredProtocols: string[]): boolean {
    return requiredProtocols.every(protocol => agreedProtocols.includes(protocol));
  }

  /**
   * Generate device ID for login
   */
  static generateDeviceId(): string {
    return 'device_' + Date.now().toString(36) + Math.random().toString(36).substring(2, 8);
  }
}
