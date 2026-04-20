@Component
export struct FeaturedPage {
  @State featuredVideos: FeaturedVideo[] = [];

  aboutToAppear() {
    this.featuredVideos = [
      { id: 1, title: '精选视频1', author: '创作者A', views: 50000 },
      { id: 2, title: '精选视频2', author: '创作者B', views: 32000 },
      { id: 3, title: '精选视频3', author: '创作者C', views: 28000 }
    ];
  }

  build() {
    List({ space: 12 }) {
      ForEach(this.featuredVideos, (item: FeaturedVideo) => {
        ListItem() {
          Column() {
            Column()
              .width('100%')
              .height(180)
              .backgroundColor('#333333')
              .borderRadius(8)
            Text(item.title)
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 8 })
            Row() {
              Text(item.author)
                .fontSize(12)
                .fontColor('#999999')
              Text(item.views + '播放')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ left: 12 })
            }
            .margin({ top: 4 })
          }
          .padding(8)
        }
      })
    }
    .width('100%')
  }
}

interface FeaturedVideo {
  id: number;
  title: string;
  author: string;
  views: number;
}
