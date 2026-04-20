import window from '@ohos.window';
import router from '@ohos.router';
import common from '@ohos.app.ability.common';
import { PrivacyConsentUtils } from '../common/PrivacyConsentUtils';
import { Constants } from '../common/Constants';

@Entry
@Component
struct Index {
  @State isPrivacyAccepted: boolean = false;
  @State isLoading: boolean = true;

  async aboutToAppear() {
    try {
      const context = this.getUIContext().getHostContext() as common.UIAbilityContext;
      const accepted = await PrivacyConsentUtils.isPrivacyAccepted(context);
      this.isPrivacyAccepted = accepted;
    } catch (e) {
      console.error('Check privacy failed: ' + JSON.stringify(e));
    }
    this.isLoading = false;
  }

  build() {
    Column() {
      if (this.isLoading) {
        Column() {
          LoadingProgress()
            .width(40)
            .height(40)
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
      } else if (!this.isPrivacyAccepted) {
        SplashPage()
      } else {
        IndexPage()
      }
    }
    .width('100%')
    .height('100%')
  }
}
