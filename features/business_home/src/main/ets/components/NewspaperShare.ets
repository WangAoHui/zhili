interface ShareItem {
  name: string;
  icon: string;
}

@Component
export struct NewspaperShare {
  @State isShow: boolean = false;
  shareItems: ShareItem[] = [
    { name: '微信', icon: '💬' },
    { name: '朋友圈', icon: '📱' },
    { name: '微博', icon: '🌐' },
    { name: '复制链接', icon: '🔗' },
    { name: '更多', icon: '⋯' }
  ];

  build() {
    if (this.isShow) {
      Column() {
        Text('分享到')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .width('100%')
          .textAlign(TextAlign.Center)
          .margin({ bottom: 16 })

        Row() {
          ForEach(this.shareItems, (item: ShareItem) => {
            Column() {
              Text(item.icon)
                .fontSize(28)
              Text(item.name)
                .fontSize(12)
                .fontColor('#666666')
                .margin({ top: 4 })
            }
            .layoutWeight(1)
            .onClick(() => {
              this.isShow = false;
            })
          })
        }
        .width('100%')

        Button('取消')
          .width('100%')
          .height(44)
          .margin({ top: 16 })
          .backgroundColor('#EEEEEE')
          .fontColor('#333333')
          .onClick(() => { this.isShow = false; })
      }
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius({ topLeft: 16, topRight: 16 })
      .position({ x: 0, y: '100%' })
      .markAnchor({ x: 0, y: '100%' })
      .translate({ y: this.isShow ? 0 : 1 })
      .animation({ duration: 300 })
    }
  }

  show() {
    this.isShow = true;
  }
}
