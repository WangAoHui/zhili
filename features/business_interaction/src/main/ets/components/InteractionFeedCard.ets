@Component
export struct InteractionFeedCard {
  @Prop author: string = '';
  @Prop content: string = '';
  @Prop likes: number = 0;
  @Prop comments: number = 0;
  @Prop shares: number = 0;
  @Prop time: string = '';
  @State isLiked: boolean = false;

  build() {
    Column() {
      Row() {
        Circle()
          .width(40)
          .height(40)
          .fill('#FF6B35')
        Text('👤')
          .fontSize(20)
          .position({ x: 10, y: 10 })

        Column() {
          Text(this.author)
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
          Text(this.time)
            .fontSize(12)
            .fontColor('#999999')
        }
        .alignItems(HorizontalAlign.Start)
        .margin({ left: 10 })
        .layoutWeight(1)
      }

      Text(this.content)
        .fontSize(15)
        .margin({ top: 10, bottom: 10 })
        .width('100%')

      Divider()

      Row() {
        Row() {
          Text(this.isLiked ? '❤️' : '🤍')
            .fontSize(16)
          Text((this.isLiked ? this.likes + 1 : this.likes).toString())
            .fontSize(13)
            .fontColor('#666666')
            .margin({ left: 4 })
        }
        .onClick(() => {
          this.isLiked = !this.isLiked;
        })

        Row() {
          Text('💬')
            .fontSize(16)
          Text(this.comments.toString())
            .fontSize(13)
            .fontColor('#666666')
            .margin({ left: 4 })
        }
        .margin({ left: 24 })

        Row() {
          Text('↗️')
            .fontSize(16)
          Text(this.shares.toString())
            .fontSize(13)
            .fontColor('#666666')
            .margin({ left: 4 })
        }
        .margin({ left: 24 })
      }
      .width('100%')
      .padding({ top: 8, bottom: 8 })
    }
    .width('100%')
    .padding(12)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }
}
