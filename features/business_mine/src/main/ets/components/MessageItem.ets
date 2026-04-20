@Component
export struct MessageItemView {
  @Prop icon: string = '';
  @Prop title: string = '';
  @Prop count: number = 0;
  onClick?: () => void;

  build() {
    Row() {
      Text(this.icon)
        .fontSize(24)
      Text(this.title)
        .fontSize(16)
        .margin({ left: 12 })
      Blank()
      if (this.count > 0) {
        Text(this.count.toString())
          .fontSize(12)
          .fontColor('#FFFFFF')
          .backgroundColor('#FF3B30')
          .borderRadius(10)
          .width(20)
          .height(20)
          .textAlign(TextAlign.Center)
          .margin({ right: 4 })
      }
      Text('>')
        .fontSize(16)
        .fontColor('#CCCCCC')
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
  }
}
