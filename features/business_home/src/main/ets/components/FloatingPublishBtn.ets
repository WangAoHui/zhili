@Component
export struct FloatingPublishBtn {
  @State isVisible: boolean = true;
  onPublish?: () => void;

  build() {
    if (this.isVisible) {
      Button() {
        Text('+')
          .fontSize(28)
          .fontColor('#FFFFFF')
          .fontWeight(FontWeight.Bold)
      }
      .width(56)
      .height(56)
      .backgroundColor('#FF6B35')
      .borderRadius(28)
      .shadow({ radius: 8, color: '#33000000', offsetY: 4 })
      .onClick(() => {
        if (this.onPublish) {
          this.onPublish();
        }
      })
    }
  }
}
