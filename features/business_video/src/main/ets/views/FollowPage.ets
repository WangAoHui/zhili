@Component
export struct FollowPageView {
  build() {
    Column() {
      Text('关注')
        .fontSize(16)
        .fontColor('#666666')
        .margin({ top: 50 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}
