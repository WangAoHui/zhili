@Component
export struct TopBar {
  @Prop title: string = '';
  @Prop showBack: boolean = false;
  onBack?: () => void;

  build() {
    Row() {
      if (this.showBack) {
        Text('←')
          .fontSize(20)
          .onClick(() => {
            if (this.onBack) {
              this.onBack();
            }
          })
      }
      Text(this.title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .margin({ left: this.showBack ? 12 : 0 })
    }
    .width('100%')
    .height(48)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }
}
