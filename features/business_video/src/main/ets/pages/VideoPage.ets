import router from '@ohos.router';

@Entry
@Component
struct VideoPage {
  @State currentTab: number = 0;
  @State tabNames: string[] = ['推荐', '关注', '直播', '电视'];

  build() {
    Column() {
      Row() {
        Text('视频')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        Blank()
        Image($r('app.media.ic_search'))
          .width(24)
          .height(24)
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 8 })

      Tabs({ index: this.currentTab }) {
        TabContent() {
          RecommendPage()
        }
        .tabBar(this.buildTab(this.tabNames[0], 0))

        TabContent() {
          FollowPage()
        }
        .tabBar(this.buildTab(this.tabNames[1], 1))

        TabContent() {
          LivestreamPage()
        }
        .tabBar(this.buildTab(this.tabNames[2], 2))

        TabContent() {
          TelevisionPage()
        }
        .tabBar(this.buildTab(this.tabNames[3], 3))
      }
      .barMode(BarMode.Fixed)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
  }

  @Builder
  buildTab(name: string, index: number) {
    Text(name)
      .fontSize(15)
      .fontColor(this.currentTab === index ? '#FFFFFF' : '#999999')
      .fontWeight(this.currentTab === index ? FontWeight.Bold : FontWeight.Normal)
  }
}

// RecommendPage view
@Component
struct RecommendPage {
  @State videos: VideoItem[] = [];

  aboutToAppear() {
    this.videos = [
      { id: 1, title: '精彩科技展示', author: '科技频道', likes: 1200, comments: 89, thumbnail: '', duration: '03:45' },
      { id: 2, title: '美食制作教程', author: '美食达人', likes: 890, comments: 56, thumbnail: '', duration: '05:20' },
      { id: 3, title: '旅行Vlog', author: '旅行者', likes: 2100, comments: 145, thumbnail: '', duration: '08:30' },
      { id: 4, title: '健身教学', author: '健身教练', likes: 670, comments: 34, thumbnail: '', duration: '12:00' }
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
              .maxLines(2)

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
    .padding({ left: 12, right: 12, top: 8 })
    .edgeEffect(EdgeEffect.Spring)
  }
}

// FollowPage view
@Component
struct FollowPage {
  build() {
    Column() {
      Text('关注')
        .fontSize(16)
        .fontColor('#FFFFFF')
        .margin({ top: 50 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}

// LivestreamPage view
@Component
struct LivestreamPage {
  @State livestreams: LivestreamItem[] = [];

  aboutToAppear() {
    this.livestreams = [
      { id: 1, title: '游戏直播', streamer: '主播A', viewers: 5600, isLive: true },
      { id: 2, title: '唱歌直播', streamer: '主播B', viewers: 3200, isLive: true },
      { id: 3, title: '聊天直播', streamer: '主播C', viewers: 1800, isLive: true }
    ];
  }

  build() {
    List({ space: 12 }) {
      ForEach(this.livestreams, (item: LivestreamItem) => {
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
    .padding({ left: 12, right: 12, top: 8 })
  }
}

// TelevisionPage view
@Component
struct TelevisionPage {
  build() {
    Column() {
      Text('电视节目')
        .fontSize(16)
        .fontColor('#FFFFFF')
        .margin({ top: 50 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}

interface VideoItem {
  id: number;
  title: string;
  author: string;
  likes: number;
  comments: number;
  thumbnail: string;
  duration: string;
}

interface LivestreamItem {
  id: number;
  title: string;
  streamer: string;
  viewers: number;
  isLive: boolean;
}
