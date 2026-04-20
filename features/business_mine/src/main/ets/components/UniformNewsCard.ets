@Component
export struct UniformNewsCard {
  @Prop title: string = '';
  @Prop summary: string = '';
  @Prop author: string = '';
  @Prop time: string = '';
  @Prop viewCount: number = 0;
  onClick?: () => void;

  build() {
    Column() {
      Text(this.title)
        .fontSize(15)
        .fontWeight(FontWeight.Bold)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .margin({ bottom: 6 })

      Text(this.summary)
        .fontSize(13)
        .fontColor('#666666')
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .margin({ bottom: 8 })

      Row() {
        Text(this.author)
          .fontSize(12)
          .fontColor('#999999')
        Text(this.time)
          .fontSize(12)
          .fontColor('#999999')
          .margin({ left: 12 })
        Blank()
        Text(this.viewCount + '浏览')
          .fontSize(12)
          .fontColor('#999999')
      }
    }
    .width('100%')
    .padding(12)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
  }
}
