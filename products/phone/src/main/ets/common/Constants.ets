export class Constants {
  // App info
  static readonly APP_NAME: string = '智慧新闻';
  static readonly APP_VERSION: string = '1.0.0';
  static readonly BUNDLE_NAME: string = 'com.zhili.news';

  // API
  static readonly BASE_URL: string = 'https://api.zhili.com';
  static readonly API_VERSION: string = 'v1';
  static readonly TIMEOUT: number = 30000;

  // Storage keys
  static readonly KEY_TOKEN: string = 'auth_token';
  static readonly KEY_USER_INFO: string = 'user_info';
  static readonly KEY_THEME: string = 'app_theme';
  static readonly KEY_FONT_SIZE: string = 'font_size';
  static readonly KEY_PRIVACY: string = 'privacy_accepted';

  // Pagination
  static readonly PAGE_SIZE: number = 20;
  static readonly MAX_PAGE: number = 100;

  // Tab indices
  static readonly TAB_HOME: number = 0;
  static readonly TAB_VIDEO: number = 1;
  static readonly TAB_INTERACTION: number = 2;
  static readonly TAB_MINE: number = 3;

  // Image
  static readonly DEFAULT_AVATAR: string = '';
  static readonly MAX_IMAGE_SIZE: number = 5 * 1024 * 1024; // 5MB

  // Video
  static readonly VIDEO_QUALITY_OPTIONS: string[] = ['流畅', '标清', '高清', '超清', '自动'];
  static readonly DEFAULT_VIDEO_QUALITY: string = '自动';
}
