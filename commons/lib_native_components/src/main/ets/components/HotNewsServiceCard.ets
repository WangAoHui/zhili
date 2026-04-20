/**
 * Hot news service card
 */
@Preview
@Component
export struct HotNewsServiceCard {
  @State newsItems: HotNewsItem[] = [
    { id: '1', title: 'Breaking News: Technology Updates', hotScore: 98 },
    { id: '2', title: 'Sports Championship Results', hotScore: 85 },
    { id: '3', title: 'Economic Market Analysis', hotScore: 72 }
  ];

  build() {
    Column() {
      Row() {
        Text('Hot News')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        Text('More')
          .fontSize(14)
          .fontColor('#666666')
          .margin({ left: 'auto' })
      }
      .width('100%')
      .padding(16)

      List() {
        ForEach(this.newsItems, (item: HotNewsItem, index: number) => {
          ListItem() {
            Row() {
              Text((index + 1).toString())
                .fontSize(14)
                .fontWeight(FontWeight.Bold)
                .fontColor(index < 3 ? '#FF0000' : '#666666')
                .width(24)
                .textAlign(TextAlign.Center)

              Text(item.title)
                .fontSize(14)
                .fontColor('#333333')
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .layoutWeight(1)
                .margin({ left: 12 })

              Text(item.hotScore.toString())
                .fontSize(12)
                .fontColor('#FF6666')
            }
            .width('100%')
            .padding({ left: 16, right: 16, top: 8, bottom: 8 })
          }
        })
      }
      .width('100%')
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }
}

export interface HotNewsItem {
  id: string;
  title: string;
  hotScore: number;
}
