import router from '@ohos.router';

@Entry
@Component
struct LivestreamDetailPage {
  @State streamer: string = '主播';
  @State viewers: number = 5600;
  @State comments: LiveComment[] = [];
  @State inputText: string = '';
  @State isLiked: boolean = false;
  @State giftCount: number = 0;

  aboutToAppear() {
    this.comments = [
      { id: 1, user: '用户A', content: '主播好棒！' },
      { id: 2, user: '用户B', content: '666' },
      { id: 3, user: '用户C', content: '太厉害了' }
    ];
  }

  build() {
    Column() {
      // Live video area
      Stack() {
        Column()
          .width('100%')
          .height('100%')
          .backgroundColor('#111111')

        // Top bar
        Row() {
          Image($r('app.media.ic_back'))
            .width(24)
            .height(24)
            .onClick(() => { router.back(); })
          Circle()
            .width(32)
            .height(32)
            .fill('#FF6B35')
          Text('👤')
            .fontSize(16)
            .position({ x: 44, y: 4 })
          Text(this.streamer)
            .fontSize(14)
            .fontColor('#FFFFFF')
            .margin({ left: 40 })
          Blank()
          Text('👁 ' + this.viewers)
            .fontSize(12)
            .fontColor('#FFFFFF')
            .margin({ right: 12 })
          Text('LIVE')
            .fontSize(12)
            .fontColor('#FFFFFF')
            .backgroundColor('#FF3B30')
            .padding({ left: 6, right: 6, top: 2, bottom: 2 })
            .borderRadius(4)
        }
        .width('100%')
        .padding({ left: 12, right: 12, top: 40 })
        .align(Alignment.Top)

        // Comments area
        Column() {
          List({ space: 4 }) {
            ForEach(this.comments, (comment: LiveComment) => {
              ListItem() {
                Row() {
                  Text(comment.user)
                    .fontSize(13)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#FF6B35')
                  Text(comment.content)
                    .fontSize(13)
                    .fontColor('#FFFFFF')
                    .margin({ left: 6 })
                }
                .width('80%')
                .padding({ left: 8, right: 8, top: 2, bottom: 2 })
                .backgroundColor('rgba(0,0,0,0.5)')
                .borderRadius(12)
              }
            })
          }
          .width('100%')
          .layoutWeight(1)

          // Input bar
          Row() {
            TextInput({ text: this.inputText, placeholder: '说点什么...' })
              .layoutWeight(1)
              .height(36)
              .backgroundColor('rgba(255,255,255,0.2)')
              .borderRadius(18)
              .fontColor('#FFFFFF')
              .placeholderColor('#999999')
              .onChange((value: string) => { this.inputText = value; })
            Button('发送')
              .type(ButtonType.Normal)
              .backgroundColor('#FF6B35')
              .borderRadius(18)
              .height(36)
              .margin({ left: 8 })
              .onClick(() => {
                if (this.inputText.length > 0) {
                  this.comments.push({ id: Date.now(), user: '我', content: this.inputText });
                  this.inputText = '';
                }
              })
          }
          .width('100%')
          .padding({ left: 12, right: 12, bottom: 12 })
        }
        .align(Alignment.Bottom)
        .layoutWeight(1)

        // Right side actions
        Column() {
          this.liveActionBtn('❤️', this.isLiked.toString(), () => { this.isLiked = !this.isLiked; })
          this.liveActionBtn('🎁', this.giftCount.toString(), () => { this.giftCount++; })
          this.liveActionBtn('↗️', '分享', () => {})
        }
        .align(Alignment.End)
        .layoutWeight(1)
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
  }

  @Builder
  liveActionBtn(icon: string, label: string, onClick: () => void) {
    Column() {
      Text(icon)
        .fontSize(28)
      Text(label)
        .fontSize(10)
        .fontColor('#FFFFFF')
        .margin({ top: 4 })
    }
    .margin({ bottom: 16 })
    .onClick(onClick)
  }
}

interface LiveComment {
  id: number;
  user: string;
  content: string;
}
