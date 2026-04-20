import router from '@ohos.router';

@Entry
@Component
struct SettingPrivacy {
  @State profileVisible: boolean = true;
  @State allowSearch: boolean = true;
  @State showOnline: boolean = false;
  @State allowStrangerMsg: boolean = false;

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('隐私设置')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Column() {
        Row() {
          Text('个人主页可见')
            .fontSize(16)
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.profileVisible })
            .selectedColor('#FF6B35')
            .onChange((isOn: boolean) => { this.profileVisible = isOn; })
        }
        .width('100%')
        .height(56)
        .padding({ left: 16, right: 16 })
        .backgroundColor('#FFFFFF')

        Row() {
          Text('允许通过手机号找到我')
            .fontSize(16)
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.allowSearch })
            .selectedColor('#FF6B35')
            .onChange((isOn: boolean) => { this.allowSearch = isOn; })
        }
        .width('100%')
        .height(56)
        .padding({ left: 16, right: 16 })
        .backgroundColor('#FFFFFF')

        Row() {
          Text('展示在线状态')
            .fontSize(16)
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.showOnline })
            .selectedColor('#FF6B35')
            .onChange((isOn: boolean) => { this.showOnline = isOn; })
        }
        .width('100%')
        .height(56)
        .padding({ left: 16, right: 16 })
        .backgroundColor('#FFFFFF')

        Row() {
          Text('允许陌生人私信')
            .fontSize(16)
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.allowStrangerMsg })
            .selectedColor('#FF6B35')
            .onChange((isOn: boolean) => { this.allowStrangerMsg = isOn; })
        }
        .width('100%')
        .height(56)
        .padding({ left: 16, right: 16 })
        .backgroundColor('#FFFFFF')
      }
      .padding({ left: 16, right: 16, top: 8 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
