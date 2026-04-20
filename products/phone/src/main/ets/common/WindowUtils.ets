import window from '@ohos.window';

export class WindowUtils {
  static async setStatusBarColor(color: number): Promise<void> {
    try {
      const windowStage = AppStorage.get<window.WindowStage>('windowStage');
      if (windowStage) {
        const mainWindow = windowStage.getMainWindowSync();
        await mainWindow.setWindowSystemBarProperties({
          statusBarColor: color,
          statusBarContentColor: '#000000'
        });
      }
    } catch (e) {
      console.error('Set status bar color failed: ' + JSON.stringify(e));
    }
  }

  static async setNavigationBarColor(color: number): Promise<void> {
    try {
      const windowStage = AppStorage.get<window.WindowStage>('windowStage');
      if (windowStage) {
        const mainWindow = windowStage.getMainWindowSync();
        await mainWindow.setWindowSystemBarProperties({
          navigationBarColor: color,
          navigationBarContentColor: '#000000'
        });
      }
    } catch (e) {
      console.error('Set navigation bar color failed: ' + JSON.stringify(e));
    }
  }

  static async setFullScreen(isFullScreen: boolean): Promise<void> {
    try {
      const windowStage = AppStorage.get<window.WindowStage>('windowStage');
      if (windowStage) {
        const mainWindow = windowStage.getMainWindowSync();
        if (isFullScreen) {
          mainWindow.setWindowLayoutFullScreen(true);
        } else {
          mainWindow.setWindowLayoutFullScreen(false);
        }
      }
    } catch (e) {
      console.error('Set full screen failed: ' + JSON.stringify(e));
    }
  }
}
