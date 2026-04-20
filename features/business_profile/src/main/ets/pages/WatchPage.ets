import router from '@ohos.router';

@Entry
@Component
struct WatchPage {
  @State watchedVideos: WatchedItem[] = [];

  aboutToAppear() {
    this.watchedVideos = [
      { id: 1, title: '科技趋势分析', duration: '12:34', watchedTime: '2小时前' },
      { id: 2, title: '美食制作教程', duration: '08:20', watchedTime: '5小时前' },
      { id: 3, title: '旅行Vlog', duration: '15:45', watchedTime: '1天前' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('看过')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 8 }) {
        ForEach(this.watchedVideos, (item: WatchedItem) => {
          ListItem() {
            Row() {
              Column() {
                Text(item.title)
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                Text(item.duration + ' · ' + item.watchedTime)
                  .fontSize(12)
                  .fontColor('#999999')
                  .margin({ top: 4 })
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Button('再看')
                .type(ButtonType.Normal)
                .backgroundColor('#FF6B35')
                .fontColor('#FFFFFF')
                .fontSize(12)
                .borderRadius(12)
                .height(28)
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

interface WatchedItem {
  id: number;
  title: string;
  duration: string;
  watchedTime: string;
}
