/**
 * Top text bottom video card
 */
@Preview
@Component
export struct TopTextBottomVideoCard {
  @Prop title: string = 'Video Title';
  @Prop videoUrl: string = '';
  @Prop coverUrl: string = '';
  @Prop duration: string = '00:00';
  @State isPlaying: boolean = false;
  onCardClick?: () => void;

  build() {
    Column() {
      Text(this.title)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .width('100%')
        .padding({ left: 12, right: 12, top: 12 })

      Stack() {
        if (this.coverUrl) {
          Image(this.coverUrl)
            .width('100%')
            .height(200)
            .objectFit(ImageFit.Cover)
        }

        // Play button overlay
        Column() {
          Text('▶')
            .fontSize(32)
            .fontColor('#FFFFFF')
          Text(this.duration)
            .fontSize(12)
            .fontColor('#FFFFFF')
            .margin({ top: 4 })
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .backgroundColor('rgba(0,0,0,0.3)')
      }
      .width('100%')
      .height(200)
      .margin({ top: 8 })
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
