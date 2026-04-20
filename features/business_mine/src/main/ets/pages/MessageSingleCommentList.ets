import router from '@ohos.router';

@Entry
@Component
struct MessageSingleCommentList {
  @State comments: CommentMsgItem[] = [];

  aboutToAppear() {
    this.comments = [
      { id: 1, user: '用户A', content: '写得真好！', time: '2小时前', articleTitle: '科技趋势' },
      { id: 2, user: '用户B', content: '学习了', time: '5小时前', articleTitle: '新能源' },
      { id: 3, user: '用户C', content: '期待更新', time: '1天前', articleTitle: 'AI发展' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('评论和@')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 8 }) {
        ForEach(this.comments, (item: CommentMsgItem) => {
          ListItem() {
            Row() {
              Circle()
                .width(40)
                .height(40)
                .fill('#FF6B35')
              Text('👤')
                .fontSize(18)
                .position({ x: 12, y: 10 })

              Column() {
                Row() {
                  Text(item.user)
                    .fontSize(14)
                    .fontWeight(FontWeight.Bold)
                  Text(item.time)
                    .fontSize(12)
                    .fontColor('#999999')
                    .margin({ left: 8 })
                }
                Text(item.content)
                  .fontSize(14)
                  .margin({ top: 4, bottom: 4 })
                Text('来自: ' + item.articleTitle)
                  .fontSize(12)
                  .fontColor('#666666')
              }
              .alignItems(HorizontalAlign.Start)
              .margin({ left: 8 })
              .layoutWeight(1)
            }
            .padding(12)
            .backgroundColor('#FFFFFF')
            .borderRadius(8)
          }
        })
      }
      .width('100%')
      .padding({ left: 12, right: 12 })
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

interface CommentMsgItem {
  id: number;
  user: string;
  content: string;
  time: string;
  articleTitle: string;
}
