import router from '@ohos.router';

@Component
export struct RecommendPageView {
  @State videos: VideoItem[] = [];

  aboutToAppear() {
    this.videos = [
      { id: 1, title: '精彩科技展示', author: '科技频道', likes: 1200, duration: '03:45' },
      { id: 2, title: '美食制作教程', author: '美食达人', likes: 890, duration: '05:20' },
      { id: 3, title: '旅行Vlog', author: '旅行者', likes: 2100, duration: '08:30' },
      { id: 4, title: '健身教学', author: '健身教练', likes: 670, duration: '12:00' },
      { id: 5, title: '音乐演奏', author: '音乐人', likes: 1500, duration: '06:15' }
    ];
  }

  build() {
    List({ space: 12 }) {
      ForEach(this.videos, (item: VideoItem) => {
        ListItem() {
          Column() {
            Stack() {
              Column()
                .width('100%')
                .height(200)
                .backgroundColor('#333333')
                .borderRadius(8)
              Text('🎬')
                .fontSize(40)
              Text(item.duration)
                .fontSize(12)
                .fontColor('#FFFFFF')
                .backgroundColor('rgba(0,0,0,0.6)')
                .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                .borderRadius(4)
                .align(Alignment.BottomEnd)
                .margin({ right: 8, bottom: 8 })
            }
            .width('100%')

            Text(item.title)
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
              .margin({ top: 8 })

            Row() {
              Text(item.author)
                .fontSize(12)
                .fontColor('#999999')
              Text(item.likes + '赞')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ left: 12 })
            }
            .margin({ top: 4 })
          }
          .padding(8)
          .onClick(() => {
            router.pushUrl({ url: 'pages/VideoDetailPage', params: { videoId: item.id } });
          })
        }
      })
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}

interface VideoItem {
  id: number;
  title: string;
  author: string;
  likes: number;
  duration: string;
}
