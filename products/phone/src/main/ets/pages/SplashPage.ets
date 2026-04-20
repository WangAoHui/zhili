import router from '@ohos.router';
import common from '@ohos.app.ability.common';
import { PrivacyConsentUtils } from '../common/PrivacyConsentUtils';

@Entry
@Component
struct SplashPage {
  @State isAccepted: boolean = false;
  @State showPrivacy: boolean = false;

  build() {
    Column() {
      // Logo area
      Column() {
        Text('📰')
          .fontSize(80)
          .margin({ bottom: 16 })
        Text('智慧新闻')
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
        Text('发现世界，分享精彩')
          .fontSize(14)
          .fontColor('#666666')
          .margin({ top: 8 })
      }
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)

      // Privacy agreement
      if (this.showPrivacy) {
        Column() {
          Text('隐私政策与用户协议')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 12 })

          Scroll() {
            Text(PrivacyConsentUtils.getPrivacyContent())
              .fontSize(14)
              .lineHeight(22)
          }
          .width('100%')
          .height(200)
          .backgroundColor('#F5F5F5')
          .borderRadius(8)
          .margin({ bottom: 16 })

          Row() {
            Checkbox({ name: 'agree', group: 'privacy' })
              .select(this.isAccepted)
              .onChange((value: boolean) => {
                this.isAccepted = value;
              })
            Text('我已阅读并同意')
              .fontSize(14)
              .margin({ left: 8 })
            Text('《隐私政策》')
              .fontSize(14)
              .fontColor('#FF6B35')
            Text('和')
              .fontSize(14)
            Text('《用户协议》')
              .fontSize(14)
              .fontColor('#FF6B35')
          }
          .width('100%')
          .margin({ bottom: 16 })

          Button('同意并继续')
            .width('100%')
            .height(44)
            .backgroundColor(this.isAccepted ? '#FF6B35' : '#CCCCCC')
            .fontColor('#FFFFFF')
            .borderRadius(22)
            .enabled(this.isAccepted)
            .onClick(async () => {
              if (this.isAccepted) {
                const context = this.getUIContext().getHostContext() as common.UIAbilityContext;
                await PrivacyConsentUtils.acceptPrivacy(context);
                router.replaceUrl({ url: 'pages/IndexPage' });
              }
            })
        }
        .padding(20)
        .backgroundColor('#FFFFFF')
        .borderRadius({ topLeft: 16, topRight: 16 })
      } else {
        Button('开始使用')
          .width('80%')
          .height(44)
          .backgroundColor('#FF6B35')
          .fontColor('#FFFFFF')
          .borderRadius(22)
          .margin({ bottom: 50 })
          .onClick(() => {
            this.showPrivacy = true;
          })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}
