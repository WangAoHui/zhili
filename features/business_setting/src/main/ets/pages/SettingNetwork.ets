import router from '@ohos.router';

@Entry
@Component
struct SettingNetwork {
  @State wifiOnly: boolean = false;
  @State autoPlay: boolean = true;
  @State videoQuality: string = '自动';
  @State qualityOptions: string[] = ['流畅', '标清', '高清', '超清', '自动'];

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('网络设置')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Column() {
        // WiFi only mode
        Row() {
          Text('仅WiFi下播放视频')
            .fontSize(16)
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.wifiOnly })
            .selectedColor('#FF6B35')
            .onChange((isOn: boolean) => {
              this.wifiOnly = isOn;
            })
        }
        .width('100%')
        .height(56)
        .padding({ left: 16, right: 16 })
        .backgroundColor('#FFFFFF')

        // Auto play
        Row() {
          Text('自动播放')
            .fontSize(16)
          Blank()
          Toggle({ type: ToggleType.Switch, isOn: this.autoPlay })
            .selectedColor('#FF6B35')
            .onChange((isOn: boolean) => {
              this.autoPlay = isOn;
            })
        }
        .width('100%')
        .height(56)
        .padding({ left: 16, right: 16 })
        .backgroundColor('#FFFFFF')

        // Video quality
        Row() {
          Text('默认清晰度')
            .fontSize(16)
          Blank()
          Text(this.videoQuality)
            .fontSize(14)
            .fontColor('#999999')
          Text('>')
            .fontSize(16)
            .fontColor('#CCCCCC')
            .margin({ left: 4 })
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
