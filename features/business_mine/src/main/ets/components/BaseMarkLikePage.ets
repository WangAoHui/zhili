@Component
export struct BaseMarkLikePage {
  @Prop pageTitle: string = '';
  @Prop emptyText: string = '暂无内容';
  @Prop emptyIcon: string = '📭';

  build() {
    Column() {
      Text(this.emptyIcon)
        .fontSize(48)
        .margin({ bottom: 12 })
      Text(this.emptyText)
        .fontSize(14)
        .fontColor('#999999')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
