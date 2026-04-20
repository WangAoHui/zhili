import promptAction from '@ohos.promptAction';

@Component
export struct DialogLikeNum {
  @State isShow: boolean = false;
  @State likeCount: number = 0;

  build() {
    if (this.isShow) {
      Column() {
        Text('点赞数')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 12 })
        Text(this.likeCount.toString())
          .fontSize(32)
          .fontColor('#FF6B35')
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 16 })
        Button('关闭')
          .width('100%')
          .height(40)
          .backgroundColor('#FF6B35')
          .fontColor('#FFFFFF')
          .borderRadius(20)
          .onClick(() => { this.isShow = false; })
      }
      .padding(24)
      .backgroundColor('#FFFFFF')
      .borderRadius(12)
      .width('70%')
    }
  }

  show(count: number) {
    this.likeCount = count;
    this.isShow = true;
  }
}
