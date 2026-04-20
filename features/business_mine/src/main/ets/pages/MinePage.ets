import router from '@ohos.router';

@Entry
@Component
struct MinePage {
  @State userName: string = '智慧用户';
  @State userBio: string = '探索世界，分享精彩';
  @State followers: number = 1286;
  @State following: number = 356;
  @State likes: number = 8920;

  build() {
    Column() {
      // User header
      Column() {
        Row() {
          Circle()
            .width(64)
            .height(64)
            .fill('#FF6B35')
            .alignItems(VerticalAlign.Center)
            .justifyContent(FlexAlign.Center)

          Text('👤')
            .fontSize(32)
            .position({ x: 16, y: 16 })

          Column() {
            Text(this.userName)
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FFFFFF')
            Text(this.userBio)
              .fontSize(13)
              .fontColor('#FFFFFF')
              .opacity(0.8)
              .margin({ top: 4 })
          }
          .alignItems(HorizontalAlign.Start)
          .margin({ left: 12 })

          Blank()

          Image($r('app.media.ic_setting'))
            .width(24)
            .height(24)
            .onClick(() => {
              router.pushUrl({ url: 'pages/SettingPage' });
            })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 20, bottom: 16 })

        Row() {
          this.statItem('关注', this.following.toString())
          this.statItem('粉丝', this.followers.toString())
          this.statItem('获赞', this.likes.toString())
        }
        .width('100%')
        .padding({ left: 16, right: 16, bottom: 16 })
      }
      .width('100%')
      .backgroundColor('#FF6B35')

      // Menu items
      List({ space: 1 }) {
        this.menuItem('📝', '我的发布', 'pages/HistoryPage')
        this.menuItem('👍', '我的点赞', 'pages/LikePage')
        this.menuItem('⭐', '我的收藏', 'pages/MarkPage')
        this.menuItem('📖', '浏览历史', 'pages/HistoryPage')
        this.menuItem('💬', '我的评论', 'pages/CommentPage')
        this.menuItem('📬', '消息中心', 'pages/MessagePage')
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  statItem(label: string, value: string) {
    Column() {
      Text(value)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
      Text(label)
        .fontSize(12)
        .fontColor('#FFFFFF')
        .opacity(0.8)
    }
    .layoutWeight(1)
  }

  @Builder
  menuItem(icon: string, title: string, url: string) {
    ListItem() {
      Row() {
        Text(icon)
          .fontSize(20)
        Text(title)
          .fontSize(16)
          .margin({ left: 12 })
        Blank()
        Text('>')
          .fontSize(16)
          .fontColor('#CCCCCC')
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .backgroundColor('#FFFFFF')
      .onClick(() => {
        router.pushUrl({ url: url });
      })
    }
  }
}
