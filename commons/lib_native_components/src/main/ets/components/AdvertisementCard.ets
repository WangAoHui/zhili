/**
 * Advertisement card component
 */
@Preview
@Component
export struct AdvertisementCard {
  @Prop adTitle: string = 'Advertisement';
  @Prop adImageUrl: string = '';
  @Prop adLink: string = '';
  @State isDismissed: boolean = false;

  build() {
    if (!this.isDismissed) {
      Column() {
        Row() {
          Text('Ad')
            .fontSize(10)
            .fontColor('#999999')
            .padding({ left: 8, top: 4 })
          Blank()
          Text('Close')
            .fontSize(12)
            .fontColor('#999999')
            .padding({ right: 8, top: 4 })
            .onClick(() => {
              this.isDismissed = true;
            })
        }
        .width('100%')

        if (this.adImageUrl) {
          Image(this.adImageUrl)
            .width('100%')
            .height(150)
            .objectFit(ImageFit.Cover)
        } else {
          Column()
            .width('100%')
            .height(150)
            .backgroundColor('#F0F0F0')
            .justifyContent(FlexAlign.Center)

          Text(this.adTitle)
            .fontSize(16)
            .fontColor('#666666')
        }

        Text(this.adTitle)
          .fontSize(14)
          .fontColor('#333333')
          .width('100%')
          .padding({ left: 8, right: 8, bottom: 8 })
      }
      .width('100%')
      .backgroundColor('#FFFFFF')
    }
  }
}
