/**
 * Article feed details page
 */
@Entry
@Component
export struct ArticleFeedDetailsPage {
  @State title: string = 'Article Title';
  @State authorName: string = '';
  @State publishTime: number = 0;
  @State content: string = 'Article content goes here...';
  @State images: string[] = [];
  @State likeCount: number = 100;
  @State commentCount: number = 50;
  @State viewCount: number = 1000;
  @State isLiked: boolean = false;

  build() {
    Column() {
      // Header
      Row() {
        Text('Back')
          .fontSize(16)
          .onClick(() => {
            // Navigate back
          })

        Blank()

        Text('Share')
          .fontSize(16)
          .onClick(() => {
            // Share action
          })
      }
      .width('100%')
      .height(48)
      .padding({ left: 16, right: 16 })
      .backgroundColor('#FFFFFF')

      // Article info
      Column() {
        Text(this.title)
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .width('100%')
          .padding({ left: 16, right: 16, top: 16, bottom: 8 })

        Row() {
          Text(this.authorName || 'Anonymous')
            .fontSize(14)
            .fontColor('#666666')
          Text(this.viewCount + ' views')
            .fontSize(12)
            .fontColor('#999999')
            .margin({ left: 16 })
        }
        .width('100%')
        .padding({ left: 16, right: 16, bottom: 8 })

        Divider()
          .color('#EEEEEE')
      }
      .width('100%')
      .backgroundColor('#FFFFFF')

      // Scrollable content
      Scroll() {
        Column() {
          // News content
          Text(this.content)
            .fontSize(16)
            .lineHeight(26)
            .fontColor('#333333')
            .width('100%')
            .padding(16)

          // Images
          if (this.images.length > 0) {
            ForEach(this.images, (img: string) => {
              Image(img)
                .width('100%')
                .height(200)
                .objectFit(ImageFit.Cover)
                .margin({ bottom: 8 })
            })
          }

          // Recommendation area
          Column() {
            Text('Recommended')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
              .width('100%')
              .padding(16)

            ForEach([1, 2, 3], (_: number, index: number) => {
              Row() {
                Text('Related article ' + (index + 1))
                  .fontSize(14)
                  .layoutWeight(1)
                  .margin({ right: 12 })
                Column()
                  .width(100)
                  .height(70)
                  .backgroundColor('#F0F0F0')
                  .borderRadius(4)
              }
              .width('100%')
              .padding(12)

              Divider().color('#F0F0F0')
            })
          }
          .width('100%')
          .backgroundColor('#FFFFFF')
          .margin({ top: 8 })
        }
      }
      .layoutWeight(1)
      .backgroundColor('#F5F5F5')

      // Footer bar
      Row() {
        Text(this.isLiked ? 'Liked' : 'Like')
          .fontSize(14)
          .fontColor(this.isLiked ? '#FF0000' : '#666666')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .onClick(() => {
            this.isLiked = !this.isLiked;
          })

        Text('Comment')
          .fontSize(14)
          .fontColor('#666666')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Text('Share')
          .fontSize(14)
          .fontColor('#666666')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
      }
      .width('100%')
      .height(50)
      .backgroundColor('#FFFFFF')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
