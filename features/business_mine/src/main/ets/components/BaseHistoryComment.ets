@Component
export struct BaseHistoryComment {
  @Prop title: string = '';
  @Prop time: string = '';
  @Prop content: string = '';

  build() {
    Column() {
      Text(this.title)
        .fontSize(15)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 4 })
      Text(this.content)
        .fontSize(13)
        .fontColor('#666666')
        .margin({ bottom: 4 })
      Text(this.time)
        .fontSize(12)
        .fontColor('#999999')
    }
    .alignItems(HorizontalAlign.Start)
    .padding(12)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }
}
