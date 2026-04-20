@Component
export struct LivestreamCard {
  @Prop streamer: string = '';
  @Prop title: string = '';
  @Prop viewers: number = 0;
  @Prop thumbnail: string = '';
  onClick?: () => void;

  build() {
    Column() {
      Column()
        .width('100%')
        .height(150)
        .backgroundColor('#222222')
        .borderRadius(8)

      Row() {
        Circle()
          .width(24)
          .height(24)
          .fill('#FF6B35')
        Text(this.streamer)
          .fontSize(12)
          .fontColor('#FFFFFF')
          .margin({ left: 6 })
        Blank()
        Text('👁 ' + this.viewers)
          .fontSize(11)
          .fontColor('#FFFFFF')
      }
      .width('100%')
      .margin({ top: 6 })

      Text(this.title)
        .fontSize(13)
        .fontColor('#FFFFFF')
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .margin({ top: 4 })
    }
    .width('100%')
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
  }
}
