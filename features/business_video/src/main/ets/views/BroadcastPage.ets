import router from '@ohos.router';

@Component
export struct BroadcastPage {
  @State broadcasts: BroadcastItem[] = [];

  aboutToAppear() {
    this.broadcasts = [
      { id: 1, title: '游戏直播', streamer: '游戏主播', viewers: 12000 },
      { id: 2, title: '才艺表演', streamer: '才艺达人', viewers: 8500 },
      { id: 3, title: '户外直播', streamer: '户外博主', viewers: 5600 }
    ];
  }

  build() {
    Column() {
      Text('直播')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 12 })

      List({ space: 12 }) {
        ForEach(this.broadcasts, (item: BroadcastItem) => {
          ListItem() {
            Column() {
              Column()
                .width('100%')
                .height(160)
                .backgroundColor('#222222')
                .borderRadius(8)
              Row() {
                Text(item.streamer)
                  .fontSize(14)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FFFFFF')
                Blank()
                Text('LIVE')
                  .fontSize(11)
                  .fontColor('#FFFFFF')
                  .backgroundColor('#FF3B30')
                  .padding({ left: 4, right: 4, top: 2, bottom: 2 })
                  .borderRadius(4)
              }
              .width('100%')
              .margin({ top: 8 })
              Text(item.viewers + '人观看')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 4 })
            }
            .padding(8)
            .onClick(() => {
              router.pushUrl({ url: 'pages/LivestreamDetailPage', params: { livestreamId: item.id } });
            })
          }
        })
      }
      .width('100%')
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}

interface BroadcastItem {
  id: number;
  title: string;
  streamer: string;
  viewers: number;
}
