@Component
export struct Sidebar {
  @State items: SidebarItem[] = [
    { icon: '🏠', label: '首页', page: 'pages/HomePage' },
    { icon: '🎬', label: '视频', page: 'pages/VideoPage' },
    { icon: '👤', label: '我的', page: 'pages/MinePage' },
    { icon: '⚙️', label: '设置', page: 'pages/SettingPage' }
  ];
  @State currentIndex: number = 0;

  build() {
    Column() {
      ForEach(this.items, (item: SidebarItem, index: number) => {
        Row() {
          Text(item.icon)
            .fontSize(24)
          Text(item.label)
            .fontSize(14)
            .fontColor(this.currentIndex === index ? '#FF6B35' : '#666666')
            .margin({ left: 12 })
        }
        .width('100%')
        .height(48)
        .padding({ left: 16 })
        .backgroundColor(this.currentIndex === index ? 'rgba(255,107,53,0.1)' : 'transparent')
        .onClick(() => {
          this.currentIndex = index;
        })
      })
    }
    .width(200)
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}

interface SidebarItem {
  icon: string;
  label: string;
  page: string;
}
