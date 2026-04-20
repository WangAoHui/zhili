/**
 * News tab content component
 */
@Preview
@Component
export struct NewsTabContent {
  @State tabItems: string[] = ['Recommend', 'Hot', 'Latest', 'Follow'];
  @State currentIndex: number = 0;
  @State tabOffsetX: number = 0;

  build() {
    Column() {
      // Tab bar
      Row() {
        ForEach(this.tabItems, (item: string, index: number) => {
          Column() {
            Text(item)
              .fontSize(16)
              .fontWeight(this.currentIndex === index ? FontWeight.Bold : FontWeight.Normal)
              .fontColor(this.currentIndex === index ? '#FF0000' : '#666666')

            if (this.currentIndex === index) {
              Divider()
                .color('#FF0000')
                .height(3)
                .width(30)
                .margin({ top: 4 })
            }
          }
          .layoutWeight(1)
          .onClick(() => {
            this.currentIndex = index;
          })
        })
      }
      .width('100%')
      .height(44)
      .backgroundColor('#FFFFFF')
    }
  }
}
