import router from '@ohos.router';

@Entry
@Component
struct SettingPersonal {
  @State nickname: string = '智慧用户';
  @State gender: string = '未设置';
  @State birthday: string = '未设置';
  @State region: string = '未设置';

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('个人资料')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Column() {
        this.profileItem('头像', '', true)
        this.profileItem('昵称', this.nickname)
        this.profileItem('性别', this.gender)
        this.profileItem('生日', this.birthday)
        this.profileItem('地区', this.region)
      }
      .padding({ left: 16, right: 16, top: 8 })

      Button('保存')
        .width('90%')
        .height(44)
        .backgroundColor('#FF6B35')
        .fontColor('#FFFFFF')
        .borderRadius(22)
        .margin({ top: 30 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  profileItem(label: string, value: string, isAvatar: boolean = false) {
    Row() {
      Text(label)
        .fontSize(16)
      Blank()
      if (isAvatar) {
        Circle()
          .width(32)
          .height(32)
          .fill('#FF6B35')
        Text('👤')
          .fontSize(16)
          .position({ x: -4, y: -4 })
      } else {
        Text(value || '未设置')
          .fontSize(14)
          .fontColor('#999999')
        Text('>')
          .fontSize(16)
          .fontColor('#CCCCCC')
          .margin({ left: 4 })
      }
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }
}
