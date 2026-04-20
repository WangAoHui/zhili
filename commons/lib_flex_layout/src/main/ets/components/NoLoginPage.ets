/**
 * No login page component
 */
@Preview
@Component
export struct NoLoginPage {
  @State title: string = 'Please login to continue';
  @State subtitle: string = 'Login to access personalized content';
  onLogin?: () => void;
  onSkip?: () => void;

  build() {
    Column() {
      Column() {
        Text('Login Required')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 12 })

        Text(this.title)
          .fontSize(16)
          .fontColor('#666666')
          .margin({ bottom: 8 })

        Text(this.subtitle)
          .fontSize(14)
          .fontColor('#999999')
          .margin({ bottom: 40 })

        Button('Login Now')
          .width('80%')
          .height(44)
          .fontSize(16)
          .onClick(() => {
            if (this.onLogin) {
              this.onLogin();
            }
          })

        Text('Skip for now')
          .fontSize(14)
          .fontColor('#999999')
          .margin({ top: 16 })
          .onClick(() => {
            if (this.onSkip) {
              this.onSkip();
            }
          })
      }
      .padding(32)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor('#FFFFFF')
  }
}
