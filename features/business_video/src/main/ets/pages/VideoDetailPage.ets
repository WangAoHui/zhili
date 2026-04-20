import router from '@ohos.router';

@Entry
@Component
struct VideoDetailPage {
  @State videoTitle: string = '视频标题';
  @State author: string = '创作者';
  @State likes: number = 1200;
  @State comments: number = 89;
  @State shares: number = 45;
  @State isLiked: boolean = false;
  @State isFollowed: boolean = false;

  aboutToAppear() {
    const params = router.getParams() as Record<string, Object>;
    if (params && params['videoId']) {
      // Load video data based on ID
    }
  }

  build() {
    Column() {
      Stack() {
        Column()
          .width('100%')
          .layoutWeight(1)
          .backgroundColor('#000000')
        Text('🎬')
          .fontSize(60)
      }
      .width('100%')
      .layoutWeight(1)

      // Video info
      Column() {
        Row() {
          Circle()
            .width(40)
            .height(40)
            .fill('#FF6B35')
          Text('👤')
            .fontSize(20)
            .position({ x: 10, y: 10 })
          Text(this.author)
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
            .margin({ left: 8 })
          Blank()
          Button(this.isFollowed ? '已关注' : '关注')
            .type(ButtonType.Normal)
            .backgroundColor(this.isFollowed ? '#333333' : '#FF6B35')
            .fontColor('#FFFFFF')
            .fontSize(13)
            .borderRadius(16)
            .height(30)
            .onClick(() => { this.isFollowed = !this.isFollowed; })
        }
        .width('100%')
        .margin({ bottom: 12 })

        Text(this.videoTitle)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
          .margin({ bottom: 8 })

        // Action bar
        Row() {
          this.actionButton(this.isLiked ? '❤️' : '🤍', this.likes.toString(), () => {
            this.isLiked = !this.isLiked;
            this.likes += this.isLiked ? 1 : -1;
          })
          this.actionButton('💬', this.comments.toString(), () => {
            router.pushUrl({ url: 'pages/CommentViewPage' });
          })
          this.actionButton('↗️', this.shares.toString(), () => {})
          this.actionButton('⭐', '收藏', () => {})
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceAround)
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 20 })
      .backgroundColor('#111111')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
  }

  @Builder
  actionButton(icon: string, label: string, onClick: () => void) {
    Column() {
      Text(icon)
        .fontSize(24)
      Text(label)
        .fontSize(11)
        .fontColor('#999999')
        .margin({ top: 4 })
    }
    .onClick(onClick)
  }
}
