/**
 * News content rendering component
 */
@Preview
@Component
export struct NewsContent {
  @Prop content: string = '';
  @Prop images: string[] = [];

  build() {
    Column() {
      // Text content
      Text(this.content)
        .fontSize(16)
        .lineHeight(26)
        .fontColor('#333333')
        .width('100%')
        .padding({ left: 16, right: 16, bottom: 12 })

      // Image gallery
      if (this.images.length > 0) {
        Grid() {
          ForEach(this.images, (imageUrl: string, index: number) => {
            GridItem() {
              Image(imageUrl)
                .width('100%')
                .aspectRatio(1.5)
                .objectFit(ImageFit.Cover)
                .borderRadius(4)
            }
          })
        }
        .columnsTemplate('1fr 1fr')
        .rowsGap(8)
        .columnsGap(8)
        .width('100%')
        .padding({ left: 16, right: 16, bottom: 16 })
      }
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }
}
