@Component
export struct BroadcastLikeView {
  @State likeCount: number = 0;
  @State isLiked: boolean = false;

  build() {
    Column() {
      Text(this.isLiked ? '❤️' : '🤍')
        .fontSize(32)
        .onClick(() => {
          this.isLiked = !this.isLiked;
          this.likeCount += this.isLiked ? 1 : -1;
        })
      Text(this.likeCount.toString())
        .fontSize(12)
        .fontColor('#FFFFFF')
        .margin({ top: 4 })
    }
  }
}
