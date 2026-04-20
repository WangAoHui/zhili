@Component
export struct CommentRoot {
  @Prop userName: string = '';
  @Prop content: string = '';
  @Prop time: string = '';
  @Prop likeCount: number = 0;
  @State isLiked: boolean = false;

  build() {
    Column() {
      Row() {
        Circle()
          .width(32)
          .height(32)
          .fill('#FF6B35')
        Text('👤')
          .fontSize(16)
          .position({ x: 8, y: 8 })

        Column() {
          Text(this.userName)
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
          Text(this.content)
            .fontSize(14)
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Start)
        .margin({ left: 8 })
        .layoutWeight(1)
      }

      Row() {
        Text(this.time)
          .fontSize(12)
          .fontColor('#999999')
        Blank()
        Row() {
          Text(this.isLiked ? '👍' : '👍')
            .fontSize(12)
          Text((this.isLiked ? this.likeCount + 1 : this.likeCount).toString())
            .fontSize(12)
            .fontColor('#666666')
            .margin({ left: 4 })
        }
        .onClick(() => {
          this.isLiked = !this.isLiked;
        })
      }
      .width('100%')
      .margin({ top: 8 })
    }
    .width('100%')
    .padding({ bottom: 12 })
  }
}
