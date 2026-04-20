/**
 * Recommend area component for related news
 */
@Preview
@Component
export struct RecommendArea {
  @State title: string = 'Recommended';
  @State recommendItems: RecommendItem[] = [
    { id: '1', title: 'Related news article one', coverUrl: '' },
    { id: '2', title: 'Related news article two', coverUrl: '' },
    { id: '3', title: 'Related news article three', coverUrl: '' }
  ];
  onItemClick?: (id: string) => void;

  build() {
    Column() {
      Text(this.title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .padding(16)

      Divider()
        .color('#EEEEEE')
        .width('100%')

      List() {
        ForEach(this.recommendItems, (item: RecommendItem) => {
          ListItem() {
            Row() {
              Text(item.title)
                .fontSize(14)
                .fontColor('#333333')
                .maxLines(2)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
                .layoutWeight(1)
                .margin({ right: 12 })

              if (item.coverUrl) {
                Image(item.coverUrl)
                  .width(100)
                  .height(70)
                  .borderRadius(4)
                  .objectFit(ImageFit.Cover)
              } else {
                Column()
                  .width(100)
                  .height(70)
                  .backgroundColor('#F0F0F0')
                  .borderRadius(4)
              }
            }
            .width('100%')
            .padding(12)
            .onClick(() => {
              if (this.onItemClick) {
                this.onItemClick(item.id);
              }
            })

            Divider()
              .color('#F0F0F0')
              .width('100%')
          }
        })
      }
      .width('100%')
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }
}

export interface RecommendItem {
  id: string;
  title: string;
  coverUrl?: string;
}
