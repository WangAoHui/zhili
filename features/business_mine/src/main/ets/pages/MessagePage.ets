import router from '@ohos.router';

@Entry
@Component
struct MessagePage {
  @State unreadCount: number = 5;
  @State fanCount: number = 12;
  @State commentCount: number = 8;
  @State systemCount: number = 3;

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('消息')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 1 }) {
        this.msgItem('💬', '评论和@', this.commentCount, 'pages/MessageSingleCommentList')
        this.msgItem('👥', '新增粉丝', this.fanCount, 'pages/MessageFansPage')
        this.msgItem('📢', '系统通知', this.systemCount, 'pages/MessageSystemPage')
        this.msgItem('✉️', '私信', this.unreadCount, 'pages/MessageIMListPage')
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  msgItem(icon: string, title: string, count: number, url: string) {
    ListItem() {
      Row() {
        Text(icon)
          .fontSize(24)
        Text(title)
          .fontSize(16)
          .margin({ left: 12 })
        Blank()
        if (count > 0) {
          Text(count.toString())
            .fontSize(12)
            .fontColor('#FFFFFF')
            .backgroundColor('#FF3B30')
            .borderRadius(10)
            .width(20)
            .height(20)
            .textAlign(TextAlign.Center)
            .margin({ right: 4 })
        }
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
