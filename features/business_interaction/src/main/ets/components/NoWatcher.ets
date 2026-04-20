@Component
export struct NoWatcher {
  @Prop text: string = '暂无内容';
  @Prop icon: string = '📭';

  build() {
    Column() {
      Text(this.icon)
        .fontSize(48)
        .margin({ bottom: 12 })
      Text(this.text)
        .fontSize(14)
        .fontColor('#999999')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
