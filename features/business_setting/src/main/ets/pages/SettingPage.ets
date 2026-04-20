import router from '@ohos.router';

@Entry
@Component
struct SettingPage {
  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('设置')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 1 }) {
        this.settingItem('👤', '个人资料', 'pages/SettingPersonal')
        this.settingItem('🔒', '隐私设置', 'pages/SettingPrivacy')
        this.settingItem('📶', '网络设置', 'pages/SettingNetwork')
        this.settingItem('🔤', '字体设置', 'pages/SettingFont')
        this.settingItem('🔔', '通知设置', '')
        this.settingItem('💾', '缓存清理', '')
        this.settingItem('ℹ️', '关于我们', '')
      }
      .width('100%')
      .layoutWeight(1)

      Button('退出登录')
        .width('90%')
        .height(44)
        .backgroundColor('#FF3B30')
        .fontColor('#FFFFFF')
        .borderRadius(22)
        .margin({ bottom: 30 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  settingItem(icon: string, title: string, url: string) {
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
      .onClick(() => {
        if (url) {
          router.pushUrl({ url: url });
        }
      })
    }
  }
}
