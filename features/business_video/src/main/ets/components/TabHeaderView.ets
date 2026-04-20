@Component
export struct TabHeaderView {
  @Prop title: string = '';
  @Prop tabs: string[] = [];
  @Prop currentIndex: number = 0;
  onTabChange?: (index: number) => void;

  build() {
    Column() {
      Text(this.title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 8 })

      Row() {
        ForEach(this.tabs, (tab: string, index: number) => {
          Text(tab)
            .fontSize(14)
            .fontColor(this.currentIndex === index ? '#FF6B35' : '#666666')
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
      .height(36)
    }
    .width('100%')
    .padding({ bottom: 8 })
  }
}
