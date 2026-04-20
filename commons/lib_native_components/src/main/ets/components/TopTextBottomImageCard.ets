/**
 * Top text bottom image card (smaller)
 */
@Preview
@Component
export struct TopTextBottomImageCard {
  @Prop title: string = 'News Title';
  @Prop imageUrl: string = '';
  @Prop viewCount: number = 0;
  onCardClick?: () => void;

  build() {
    Column() {
      Text(this.title)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .width('100%')
        .padding({ left: 12, right: 12, top: 12 })
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      if (this.imageUrl) {
        Image(this.imageUrl)
          .width('100%')
          .height(150)
          .objectFit(ImageFit.Cover)
          .margin({ top: 8 })
      }

      Row() {
        Text(this.viewCount + ' views')
          .fontSize(12)
          .fontColor('#999999')
      }
      .width('100%')
      .padding({ left: 12, right: 12, bottom: 12 })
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
