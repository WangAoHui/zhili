import router from '@ohos.router';

@Entry
@Component
struct LikePage {
  @State likedItems: LikedItem[] = [];

  aboutToAppear() {
    this.likedItems = [
      { id: 1, title: '科技改变生活', author: '科技日报', likeTime: '2小时前' },
      { id: 2, title: '美食推荐合集', author: '美食达人', likeTime: '5小时前' },
      { id: 3, title: '旅行攻略分享', author: '旅行者', likeTime: '1天前' },
      { id: 4, title: '读书笔记', author: '读书人', likeTime: '2天前' },
      { id: 5, title: '运动健身指南', author: '健身教练', likeTime: '3天前' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('我的点赞')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      if (this.likedItems.length === 0) {
        Column() {
          Text('👍')
            .fontSize(48)
            .margin({ bottom: 12 })
          Text('暂无点赞内容')
            .fontSize(14)
            .fontColor('#999999')
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else {
        List({ space: 8 }) {
          ForEach(this.likedItems, (item: LikedItem) => {
            ListItem() {
              Column() {
                Text(item.title)
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                  .margin({ bottom: 4 })
                Row() {
                  Text(item.author)
                    .fontSize(12)
                    .fontColor('#666666')
                  Text(item.likeTime)
                    .fontSize(12)
                    .fontColor('#999999')
                    .margin({ left: 12 })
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
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

interface LikedItem {
  id: number;
  title: string;
  author: string;
  likeTime: string;
}
