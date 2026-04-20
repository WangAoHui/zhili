@Component
export struct IMItem {
  @Prop name: string = '';
  @Prop lastMsg: string = '';
  @Prop time: string = '';
  @Prop unread: number = 0;
  onClick?: () => void;

  build() {
    Row() {
      Circle()
        .width(48)
        .height(48)
        .fill('#FF6B35')
      Text('👤')
        .fontSize(20)
        .position({ x: 14, y: 14 })

      Column() {
        Text(this.name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
        Text(this.lastMsg)
          .fontSize(13)
          .fontColor('#666666')
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 12 })
      .layoutWeight(1)

      Column() {
        Text(this.time)
          .fontSize(12)
          .fontColor('#999999')
        if (this.unread > 0) {
          Text(this.unread.toString())
            .fontSize(10)
            .fontColor('#FFFFFF')
            .backgroundColor('#FF3B30')
            .borderRadius(8)
            .width(16)
            .height(16)
            .textAlign(TextAlign.Center)
            .margin({ top: 4 })
        }
      }
      .alignItems(HorizontalAlign.End)
    }
    .width('100%')
    .height(64)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
  }
}
