import dataPreferences from '@ohos.data.preferences';
import common from '@ohos.app.ability.common';
import { Constants } from './Constants';

export class PrivacyConsentUtils {
  static async isPrivacyAccepted(context: common.Context): Promise<boolean> {
    const prefs = await dataPreferences.getPreferences(context, 'app_prefs');
    return await prefs.get(Constants.KEY_PRIVACY, false) as boolean;
  }

  static async acceptPrivacy(context: common.Context): Promise<void> {
    const prefs = await dataPreferences.getPreferences(context, 'app_prefs');
    await prefs.put(Constants.KEY_PRIVACY, true);
    await prefs.flush();
  }

  static getPrivacyContent(): string {
    return '欢迎使用智慧新闻。在您使用本应用前，请仔细阅读并同意我们的隐私政策。\n\n' +
           '我们收集的信息包括：\n' +
           '1. 设备信息\n' +
           '2. 使用数据\n' +
           '3. 位置信息（可选）\n\n' +
           '我们承诺保护您的个人信息安全。';
  }

  static getUserAgreement(): string {
    return '用户服务协议\n\n' +
           '1. 服务说明\n' +
           '2. 用户权利与义务\n' +
           '3. 隐私保护\n' +
           '4. 免责声明\n' +
           '5. 协议变更';
  }
}
