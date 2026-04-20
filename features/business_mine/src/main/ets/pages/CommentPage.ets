import router from '@ohos.router';

@Entry
@Component
struct CommentPage {
  @State comments: CommentItem[] = [];

  aboutToAppear() {
    this.comments = [
      { id: 1, content: '这篇文章写得很好，受益匪浅！', articleTitle: '科技发展趋势', time: '2小时前', replyCount: 2 },
      { id: 2, content: '支持作者，期待更多更新', articleTitle: '新能源汽车市场分析', time: '5小时前', replyCount: 0 },
      { id: 3, content: '观点独特，值得深思', articleTitle: '人工智能与未来', time: '1天前', replyCount: 5 }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('我的评论')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 8 }) {
        ForEach(this.comments, (item: CommentItem) => {
          ListItem() {
            Column() {
              Text(item.articleTitle)
                .fontSize(14)
                .fontColor('#666666')
                .margin({ bottom: 4 })
              Text(item.content)
                .fontSize(15)
                .margin({ bottom: 4 })
              Row() {
                Text(item.time)
                  .fontSize(12)
                  .fontColor('#999999')
                if (item.replyCount > 0) {
                  Text(item.replyCount + '条回复')
                    .fontSize(12)
                    .fontColor('#FF6B35')
                    .margin({ left: 12 })
                }
              }
            }
            .alignItems(HorizontalAlign.Start)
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

interface CommentItem {
  id: number;
  content: string;
  articleTitle: string;
  time: string;
  replyCount: number;
}
