import router from '@ohos.router';

@Entry
@Component
struct MarkPage {
  @State markedItems: MarkedItem[] = [];

  aboutToAppear() {
    this.markedItems = [
      { id: 1, title: '编程学习指南', author: '技术博主', markTime: '1小时前' },
      { id: 2, title: '摄影技巧分享', author: '摄影师', markTime: '3小时前' },
      { id: 3, title: '理财知识入门', author: '理财专家', markTime: '1天前' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('我的收藏')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      if (this.markedItems.length === 0) {
        Column() {
          Text('⭐')
            .fontSize(48)
            .margin({ bottom: 12 })
          Text('暂无收藏内容')
            .fontSize(14)
            .fontColor('#999999')
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else {
        List({ space: 8 }) {
          ForEach(this.markedItems, (item: MarkedItem) => {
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
                  Text(item.markTime)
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

interface MarkedItem {
  id: number;
  title: string;
  author: string;
  markTime: string;
}
