/**
 * Left text right image card component
 */
@Preview
@Component
export struct LeftTextRightImageCard {
  @Prop title: string = 'News Title';
  @Prop summary: string = '';
  @Prop imageUrl: string = '';
  onCardClick?: () => void;

  build() {
    Row() {
      Column() {
        Text(this.title)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        if (this.summary) {
          Text(this.summary)
            .fontSize(14)
            .fontColor('#666666')
            .margin({ top: 4 })
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
      .margin({ right: 12 })

      if (this.imageUrl) {
        Image(this.imageUrl)
          .width(120)
          .height(80)
          .borderRadius(8)
          .objectFit(ImageFit.Cover)
      }
    }
    .width('100%')
    .padding(12)
    .onClick(() => {
      if (this.onCardClick) {
        this.onCardClick();
      }
    })
  }
}
