@Component
export struct CommentSub {
  @Prop userName: string = '';
  @Prop replyTo: string = '';
  @Prop content: string = '';
  @Prop time: string = '';

  build() {
    Column() {
      Row() {
        Text(this.userName)
          .fontSize(13)
          .fontWeight(FontWeight.Bold)
        if (this.replyTo) {
          Text(' 回复 ')
            .fontSize(13)
            .fontColor('#666666')
          Text(this.replyTo)
            .fontSize(13)
            .fontColor('#FF6B35')
        }
      }
      Text(this.content)
        .fontSize(13)
        .margin({ top: 4 })
      Text(this.time)
        .fontSize(11)
        .fontColor('#999999')
        .margin({ top: 4 })
    }
    .width('100%')
    .padding({ left: 40, bottom: 8 })
  }
}
