@Component
export struct UniformNews {
  @State newsList: NewsItem[] = [];

  aboutToAppear() {
    this.newsList = [
      { id: 1, title: '作品1', summary: '这是第一个作品', views: 1200, time: '2天前' },
      { id: 2, title: '作品2', summary: '这是第二个作品', views: 890, time: '5天前' },
      { id: 3, title: '作品3', summary: '这是第三个作品', views: 2100, time: '1周前' }
    ];
  }

  build() {
    List({ space: 8 }) {
      ForEach(this.newsList, (item: NewsItem) => {
        ListItem() {
          Column() {
            Text(item.title)
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .margin({ bottom: 4 })
            Text(item.summary)
              .fontSize(13)
              .fontColor('#666666')
              .margin({ bottom: 4 })
            Row() {
              Text(item.views + '浏览')
                .fontSize(12)
                .fontColor('#999999')
              Text(item.time)
                .fontSize(12)
                .fontColor('#999999')
                .margin({ left: 12 })
            }
          }
          .alignItems(HorizontalAlign.Start)
          .padding(12)
          .backgroundColor('#FFFFFF')
          .borderRadius(8)
        }
      })
    }
    .width('100%')
    .padding({ left: 12, right: 12, top: 8 })
    .edgeEffect(EdgeEffect.Spring)
  }
}

interface NewsItem {
  id: number;
  title: string;
  summary: string;
  views: number;
  time: string;
}
