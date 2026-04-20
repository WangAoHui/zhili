export class AppTheme {
  static readonly PRIMARY_COLOR: string = '#FF6B35';
  static readonly TEXT_PRIMARY: string = '#333333';
  static readonly TEXT_SECONDARY: string = '#666666';
  static readonly TEXT_HINT: string = '#999999';
  static readonly BACKGROUND: string = '#F5F5F5';
  static readonly WHITE: string = '#FFFFFF';
  static readonly BLACK: string = '#000000';
  static readonly BORDER_COLOR: string = '#E0E0E0';
  static readonly SUCCESS_COLOR: string = '#4CAF50';
  static readonly WARNING_COLOR: string = '#FF9800';
  static readonly ERROR_COLOR: string = '#FF3B30';

  static getPrimaryTextStyle(): TextStyle {
    return {
      fontSize: 16,
      fontWeight: FontWeight.Bold,
      color: AppTheme.TEXT_PRIMARY
    };
  }

  static getSecondaryTextStyle(): TextStyle {
    return {
      fontSize: 14,
      color: AppTheme.TEXT_SECONDARY
    };
  }

  static getHintTextStyle(): TextStyle {
    return {
      fontSize: 12,
      color: AppTheme.TEXT_HINT
    };
  }
}
