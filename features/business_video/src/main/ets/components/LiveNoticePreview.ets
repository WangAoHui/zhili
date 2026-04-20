@Component
export struct LiveNoticePreview {
  @Prop notice: string = '欢迎进入直播间';
  @State isVisible: boolean = true;

  build() {
    if (this.isVisible) {
      Row() {
        Text(this.notice)
          .fontSize(12)
          .fontColor('#FFFFFF')
      }
      .width('100%')
      .height(30)
      .backgroundColor('rgba(0,0,0,0.6)')
      .justifyContent(FlexAlign.Center)
    }
  }
}
