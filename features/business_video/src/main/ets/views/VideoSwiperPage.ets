import router from '@ohos.router';

@Component
export struct VideoSwiperPage {
  @State currentIndex: number = 0;
  @State videos: VideoSwiperItem[] = [
    { id: 1, title: '视频1', author: '作者A' },
    { id: 2, title: '视频2', author: '作者B' },
    { id: 3, title: '视频3', author: '作者C' }
  ];

  build() {
    Column() {
      Swiper() {
        ForEach(this.videos, (video: VideoSwiperItem, index: number) => {
          Column() {
            Column()
              .width('100%')
              .height('100%')
              .backgroundColor('#111111')
            Text('🎬')
              .fontSize(60)
              .position({ x: '50%', y: '40%' })
              .markAnchor({ x: '50%', y: '50%' })

            Column() {
              Text(video.title)
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor('#FFFFFF')
              Text(video.author)
                .fontSize(14)
                .fontColor('#999999')
                .margin({ top: 4 })
            }
            .alignItems(HorizontalAlign.Start)
            .padding(16)
            .position({ x: 0, y: '80%' })
          }
          .width('100%')
          .height('100%')
          .onClick(() => {
            router.pushUrl({ url: 'pages/VideoDetailPage', params: { videoId: video.id } });
          })
        })
      }
      .width('100%')
      .height('100%')
      .index(this.currentIndex)
      .autoPlay(false)
      .indicator(false)
      .loop(true)
      .onChange((index: number) => {
        this.currentIndex = index;
      })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
  }
}

interface VideoSwiperItem {
  id: number;
  title: string;
  author: string;
}
