/**
 * AV details page
 */
@Entry
@Component
export struct AVDetailsPage {
  @State title: string = 'AV Details';
  @State mediaUrl: string = '';
  @State coverUrl: string = '';
  @State description: string = '';
  @State authorName: string = '';
  @State viewCount: number = 0;
  @State likeCount: number = 0;
  @State commentCount: number = 0;
  @State isLiked: boolean = false;

  build() {
    Column() {
      // Header
      Row() {
        Text('Back')
          .fontSize(16)
          .fontColor('#333333')
          .onClick(() => {
            // Navigate back
          })
        Text(this.title)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Text('Share')
          .fontSize(16)
          .fontColor('#333333')
      }
      .width('100%')
      .height(48)
      .padding({ left: 16, right: 16 })
      .backgroundColor('#FFFFFF')

      // Content scroll
      Scroll() {
        Column() {
          // Media player placeholder
          Column()
            .width('100%')
            .height(220)
            .backgroundColor('#000000')
            .justifyContent(FlexAlign.Center)
            .alignItems(HorizontalAlign.Center)

          // Info section
          Column() {
            Text(this.title)
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .width('100%')
              .margin({ top: 12 })

            Row() {
              Text(this.authorName)
                .fontSize(14)
                .fontColor('#666666')
              Text(this.viewCount + ' views')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ left: 16 })
            }
            .width('100%')
            .margin({ top: 8 })

            Text(this.description)
              .fontSize(14)
              .fontColor('#333333')
              .width('100%')
              .margin({ top: 12 })
              .lineHeight(22)
          }
          .padding(16)

          // Action buttons
          Row() {
            Button('Like')
              .fontSize(14)
              .backgroundColor(this.isLiked ? '#FF4444' : '#F0F0F0')
              .fontColor(this.isLiked ? '#FFFFFF' : '#333333')
              .onClick(() => {
                this.isLiked = !this.isLiked;
              })
            Button('Comment')
              .fontSize(14)
              .backgroundColor('#F0F0F0')
              .fontColor('#333333')
              .margin({ left: 12 })
            Button('Share')
              .fontSize(14)
              .backgroundColor('#F0F0F0')
              .fontColor('#333333')
              .margin({ left: 12 })
          }
          .width('100%')
          .padding({ left: 16, right: 16, bottom: 16 })
        }
      }
      .layoutWeight(1)
      .backgroundColor('#F5F5F5')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
