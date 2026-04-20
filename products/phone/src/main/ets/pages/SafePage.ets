import router from '@ohos.router';

@Entry
@Component
struct SafePage {
  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('安全中心')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 1 }) {
        this.safeItem('🔒', '账号安全')
        this.safeItem('📱', '设备管理')
        this.safeItem('🔑', '密码修改')
        this.safeItem('🛡️', '隐私保护')
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  safeItem(icon: string, title: string) {
    ListItem() {
      Row() {
        Text(icon)
          .fontSize(20)
        Text(title)
          .fontSize(16)
          .margin({ left: 12 })
        Blank()
        Text('>')
          .fontSize(16)
          .fontColor('#CCCCCC')
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .backgroundColor('#FFFFFF')
    }
  }
}
