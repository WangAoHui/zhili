import dataPreferences from '@ohos.data.preferences';
import common from '@ohos.app.ability.common';

export class AppUtils {
  private static prefs: dataPreferences.Preferences | null = null;

  static async getPreferences(context: common.Context): Promise<dataPreferences.Preferences> {
    if (!this.prefs) {
      this.prefs = await dataPreferences.getPreferences(context, 'app_prefs');
    }
    return this.prefs;
  }

  static async saveString(context: common.Context, key: string, value: string): Promise<void> {
    const prefs = await this.getPreferences(context);
    await prefs.put(key, value);
    await prefs.flush();
  }

  static async getString(context: common.Context, key: string, defaultValue: string = ''): Promise<string> {
    const prefs = await this.getPreferences(context);
    return await prefs.get(key, defaultValue) as string;
  }

  static formatCount(count: number): string {
    if (count >= 10000) {
      return (count / 10000).toFixed(1) + 'w';
    } else if (count >= 1000) {
      return (count / 1000).toFixed(1) + 'k';
    }
    return count.toString();
  }

  static formatTime(time: number): string {
    const date = new Date(time);
    const now = new Date();
    const diff = now.getTime() - date.getTime();
    
    if (diff < 60000) {
      return '刚刚';
    } else if (diff < 3600000) {
      return Math.floor(diff / 60000) + '分钟前';
    } else if (diff < 86400000) {
      return Math.floor(diff / 3600000) + '小时前';
    } else {
      return date.toLocaleDateString();
    }
  }
}
