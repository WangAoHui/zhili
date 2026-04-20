import router from '@ohos.router';

@Entry
@Component
struct SettingFont {
  @State fontSize: number = 16;
  @State fontOptions: number[] = [12, 14, 16, 18, 20];
  @State selectedIndex: number = 2;

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('字体设置')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Column() {
        Text('预览文字')
          .fontSize(this.fontSize)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 24 })

        Text('调整字体大小以获得最佳阅读体验')
          .fontSize(14)
          .fontColor('#666666')
          .margin({ bottom: 24 })

        ForEach(this.fontOptions, (size: number, index: number) => {
          Row() {
            Text(size + 'px')
              .fontSize(size)
              .fontColor(this.selectedIndex === index ? '#FF6B35' : '#333333')
              .fontWeight(this.selectedIndex === index ? FontWeight.Bold : FontWeight.Normal)
            Blank()
            if (this.selectedIndex === index) {
              Text('✓')
                .fontSize(18)
                .fontColor('#FF6B35')
            }
          }
          .width('100%')
          .height(48)
          .padding({ left: 16, right: 16 })
          .backgroundColor('#FFFFFF')
          .onClick(() => {
            this.selectedIndex = index;
            this.fontSize = size;
          })
        })
      }
      .padding({ left: 16, right: 16 })
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
