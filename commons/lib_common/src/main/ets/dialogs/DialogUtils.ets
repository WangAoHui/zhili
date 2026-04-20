/**
 * Common dialog utilities
 */
export class DialogUtils {
  /**
   * Show a simple toast message
   */
  static showToast(message: string): void {
    // Toast prompt implementation
    console.info('Toast: ' + message);
  }

  /**
   * Show a confirmation dialog
   */
  static showConfirmDialog(title: string, message: string, onConfirm: () => void, onCancel?: () => void): void {
    console.info(`Confirm Dialog: ${title} - ${message}`);
    onConfirm();
  }

  /**
   * Show a loading dialog
   */
  static showLoadingDialog(message: string = 'Loading...'): void {
    console.info('Loading: ' + message);
  }

  /**
   * Hide loading dialog
   */
  static hideLoadingDialog(): void {
    console.info('Loading dialog hidden');
  }

  /**
   * Show error dialog
   */
  static showErrorDialog(message: string, onRetry?: () => void): void {
    console.info('Error Dialog: ' + message);
  }
}
