/**
 * Vertical big image card
 */
@Preview
@Component
export struct VerticalBigImageCard {
  @Prop title: string = '';
  @Prop imageUrl: string = '';
  @Prop tags: string[] = [];
  onCardClick?: () => void;

  build() {
    Column() {
      Stack() {
        if (this.imageUrl) {
          Image(this.imageUrl)
            .width('100%')
            .height(240)
            .objectFit(ImageFit.Cover)
        }

        // Title overlay
        Column() {
          if (this.tags.length > 0) {
            Row() {
              ForEach(this.tags.slice(0, 2), (tag: string) => {
                Text(tag)
                  .fontSize(10)
                  .fontColor('#FFFFFF')
                  .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                  .backgroundColor('rgba(255,0,0,0.7)')
                  .borderRadius(4)
                  .margin({ right: 4 })
              })
            }
            .width('100%')
            .padding({ left: 12, top: 12 })
          }

          Blank()

          Text(this.title)
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FFFFFF')
            .width('100%')
            .padding(12)
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .linearGradient({
              direction: GradientDirection.Bottom,
              colors: [['rgba(0,0,0,0.7)', 0], ['rgba(0,0,0,0)', 1]]
            })
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.End)
      }
      .width('100%')
      .height(240)
    }
    .width('100%')
    .onClick(() => {
      if (this.onCardClick) {
        this.onCardClick();
      }
    })
  }
}
