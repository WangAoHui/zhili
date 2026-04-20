import router from '@ohos.router';

@Component
export struct LivestreamPageView {
  @State livestreams: LiveItem[] = [];

  aboutToAppear() {
    this.livestreams = [
      { id: 1, title: '游戏直播', streamer: '主播A', viewers: 5600 },
      { id: 2, title: '唱歌直播', streamer: '主播B', viewers: 3200 },
      { id: 3, title: '聊天直播', streamer: '主播C', viewers: 1800 }
    ];
  }

  build() {
    List({ space: 12 }) {
      ForEach(this.livestreams, (item: LiveItem) => {
        ListItem() {
          Column() {
            Row() {
              Circle()
                .width(40)
                .height(40)
                .fill('#FF6B35')
              Text('👤')
                .fontSize(20)
                .position({ x: 10, y: 10 })
              Column() {
                Text(item.streamer)
                  .fontSize(14)
                  .fontWeight(FontWeight.Bold)
                  .fontColor('#FFFFFF')
                Text(item.viewers + '观看')
                  .fontSize(12)
                  .fontColor('#999999')
              }
              .alignItems(HorizontalAlign.Start)
              .margin({ left: 8 })
              Blank()
              Text('LIVE')
                .fontSize(12)
                .fontColor('#FFFFFF')
                .backgroundColor('#FF3B30')
                .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                .borderRadius(4)
            }
            .width('100%')
            .margin({ bottom: 8 })

            Column()
              .width('100%')
              .height(150)
              .backgroundColor('#222222')
              .borderRadius(8)

            Text(item.title)
              .fontSize(14)
              .fontColor('#FFFFFF')
              .margin({ top: 8 })
          }
          .padding(8)
          .onClick(() => {
            router.pushUrl({ url: 'pages/LivestreamDetailPage', params: { livestreamId: item.id } });
          })
        }
      })
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}

interface LiveItem {
  id: number;
  title: string;
  streamer: string;
  viewers: number;
}
