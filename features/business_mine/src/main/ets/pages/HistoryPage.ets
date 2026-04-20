import router from '@ohos.router';

@Entry
@Component
struct HistoryPage {
  @State historyItems: HistoryItem[] = [];

  aboutToAppear() {
    this.historyItems = [
      { id: 1, title: '人工智能最新发展', coverUrl: '', browseTime: '10分钟前' },
      { id: 2, title: '新能源汽车市场分析', coverUrl: '', browseTime: '30分钟前' },
      { id: 3, title: '5G技术应用前景', coverUrl: '', browseTime: '1小时前' },
      { id: 4, title: '智慧城市建设方案', coverUrl: '', browseTime: '2小时前' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('浏览历史')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
        Text('清空')
          .fontSize(14)
          .fontColor('#FF6B35')
          .onClick(() => { this.historyItems = []; })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 8 }) {
        ForEach(this.historyItems, (item: HistoryItem) => {
          ListItem() {
            Row() {
              Column() {
                Text(item.title)
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                  .margin({ bottom: 4 })
                Text(item.browseTime)
                  .fontSize(12)
                  .fontColor('#999999')
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)
            }
            .padding(12)
            .backgroundColor('#FFFFFF')
            .borderRadius(8)
          }
        })
      }
      .width('100%')
      .padding({ left: 12, right: 12 })
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

interface HistoryItem {
  id: number;
  title: string;
  coverUrl: string;
  browseTime: string;
}
