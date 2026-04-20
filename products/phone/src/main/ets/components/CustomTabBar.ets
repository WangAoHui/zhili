@Component
export struct CustomTabBar {
  @Link currentIndex: number;
  onTabChange?: (index: number) => void;

  tabItems: TabItem[] = [
    { icon: '🏠', label: '首页' },
    { icon: '🎬', label: '视频' },
    { icon: '💬', label: '互动' },
    { icon: '👤', label: '我的' }
  ];

  build() {
    Row() {
      ForEach(this.tabItems, (item: TabItem, index: number) => {
        Column() {
          Text(item.icon)
            .fontSize(24)
          Text(item.label)
            .fontSize(11)
            .fontColor(this.currentIndex === index ? '#FF6B35' : '#999999')
            .margin({ top: 4 })
        }
        .layoutWeight(1)
        .height(56)
        .justifyContent(FlexAlign.Center)
        .onClick(() => {
          this.currentIndex = index;
          if (this.onTabChange) {
            this.onTabChange(index);
          }
        })
      })
    }
    .width('100%')
    .height(56)
    .backgroundColor('#FFFFFF')
    .border({ width: { top: 1 }, color: '#E0E0E0' })
  }
}

interface TabItem {
  icon: string;
  label: string;
}
