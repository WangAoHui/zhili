/**
 * Feed details card component
 */
@Preview
@Component
export struct FeedDetailsCard {
  @Prop title: string = 'Feed Title';
  @Prop summary: string = '';
  @Prop coverUrl: string = '';
  @Prop authorName: string = '';
  @Prop authorAvatar: string = '';
  @Prop viewCount: number = 0;
  @Prop commentCount: number = 0;
  @Prop publishTime: number = 0;
  onCardClick?: () => void;

  build() {
    Column() {
      Row() {
        // Author info
        Row() {
          if (this.authorAvatar) {
            Image(this.authorAvatar)
              .width(32)
              .height(32)
              .borderRadius(16)
          }
          Text(this.authorName)
            .fontSize(14)
            .fontColor('#333333')
            .margin({ left: 8 })
        }

        Blank()

        Text(this.formatTime(this.publishTime))
          .fontSize(12)
          .fontColor('#999999')
      }
      .width('100%')
      .padding(12)

      // Title
      Text(this.title)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .width('100%')
        .padding({ left: 12, right: 12 })
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      // Summary
      if (this.summary) {
        Text(this.summary)
          .fontSize(14)
          .fontColor('#666666')
          .width('100%')
          .padding({ left: 12, right: 12, top: 4 })
          .maxLines(3)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }

      // Cover image
      if (this.coverUrl) {
        Image(this.coverUrl)
          .width('100%')
          .height(180)
          .objectFit(ImageFit.Cover)
          .margin({ top: 8 })
      }

      // Stats bar
      Row() {
        Text(this.viewCount + ' views')
          .fontSize(12)
          .fontColor('#999999')
        Text(this.commentCount + ' comments')
          .fontSize(12)
          .fontColor('#999999')
          .margin({ left: 16 })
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

  private formatTime(timestamp: number): string {
    if (timestamp === 0) return '';
    const diff = Date.now() - timestamp;
    const hours = Math.floor(diff / 3600000);
    if (hours < 1) return 'Just now';
    if (hours < 24) return hours + 'h ago';
    const days = Math.floor(hours / 24);
    return days + 'd ago';
  }
}
