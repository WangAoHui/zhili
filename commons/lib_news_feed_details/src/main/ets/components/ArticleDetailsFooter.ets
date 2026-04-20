/**
 * Article details footer component
 */
@Preview
@Component
export struct ArticleDetailsFooter {
  @State likeCount: number = 0;
  @State commentCount: number = 0;
  @State shareCount: number = 0;
  @State isLiked: boolean = false;
  onLike?: () => void;
  onComment?: () => void;
  onShare?: () => void;

  build() {
    Row() {
      // Like button
      Column() {
        Image('')
          .width(24)
          .height(24)
          .fillColor(this.isLiked ? '#FF0000' : '#666666')

        Text(this.isLiked ? (this.likeCount + 1).toString() : this.likeCount.toString())
          .fontSize(12)
          .fontColor(this.isLiked ? '#FF0000' : '#666666')
          .margin({ top: 4 })
      }
      .width('25%')
      .onClick(() => {
        this.isLiked = !this.isLiked;
        if (this.onLike) {
          this.onLike();
        }
      })

      // Comment button
      Column() {
        Text('💬')
          .fontSize(24)

        Text(this.commentCount.toString())
          .fontSize(12)
          .fontColor('#666666')
          .margin({ top: 4 })
      }
      .width('25%')
      .onClick(() => {
        if (this.onComment) {
          this.onComment();
        }
      })

      // Share button
      Column() {
        Text('↗')
          .fontSize(24)
          .fontColor('#666666')

        Text(this.shareCount.toString())
          .fontSize(12)
          .fontColor('#666666')
          .margin({ top: 4 })
      }
      .width('25%')
      .onClick(() => {
        if (this.onShare) {
          this.onShare();
        }
      })

      // More button
      Column() {
        Text('•••')
          .fontSize(24)
          .fontColor('#666666')

        Text('More')
          .fontSize(12)
          .fontColor('#666666')
          .margin({ top: 4 })
      }
      .width('25%')
    }
    .width('100%')
    .height(60)
    .backgroundColor('#FFFFFF')
  }
}
