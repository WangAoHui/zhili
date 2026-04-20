@Component
export struct TabBarView {
  @Prop tabs: string[] = [];
  @Prop currentIndex: number = 0;
  onTabChange?: (index: number) => void;

  build() {
    Row() {
      ForEach(this.tabs, (tab: string, index: number) => {
        Text(tab)
          .fontSize(15)
          .fontColor(this.currentIndex === index ? '#333333' : '#999999')
          .fontWeight(this.currentIndex === index ? FontWeight.Bold : FontWeight.Normal)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .onClick(() => {
            if (this.onTabChange) {
              this.onTabChange(index);
            }
          })
      })
    }
    .width('100%')
    .height(44)
    .backgroundColor('#FFFFFF')
  }
}
