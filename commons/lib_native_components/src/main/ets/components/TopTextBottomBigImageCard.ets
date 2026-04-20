/**
 * Top text bottom big image card
 */
@Preview
@Component
export struct TopTextBottomBigImageCard {
  @Prop title: string = 'News Title';
  @Prop summary: string = '';
  @Prop imageUrl: string = '';
  @Prop authorName: string = '';
  onCardClick?: () => void;

  build() {
    Column() {
      Text(this.title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .padding({ left: 12, right: 12, top: 12 })
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      if (this.summary) {
        Text(this.summary)
          .fontSize(14)
          .fontColor('#666666')
          .width('100%')
          .padding({ left: 12, right: 12, top: 4, bottom: 8 })
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }

      if (this.imageUrl) {
        Image(this.imageUrl)
          .width('100%')
          .height(200)
          .objectFit(ImageFit.Cover)
      }

      if (this.authorName) {
        Text(this.authorName)
          .fontSize(12)
          .fontColor('#999999')
          .width('100%')
          .padding(12)
      }
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
    .onClick(() => {
      if (this.onCardClick) {
        this.onCardClick();
      }
    })
  }
}
