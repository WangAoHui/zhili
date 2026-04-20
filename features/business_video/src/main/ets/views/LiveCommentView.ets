interface LiveComment {
  user: string;
  content: string;
}

@Component
export struct LiveCommentView {
  @Prop comments: LiveComment[] = [];

  build() {
    List({ space: 4 }) {
      ForEach(this.comments, (comment: LiveComment) => {
        ListItem() {
          Row() {
            Text(comment.user + ': ')
              .fontSize(13)
              .fontWeight(FontWeight.Bold)
              .fontColor('#FF6B35')
            Text(comment.content)
              .fontSize(13)
              .fontColor('#FFFFFF')
          }
          .width('80%')
          .padding({ left: 8, right: 8, top: 2, bottom: 2 })
          .backgroundColor('rgba(0,0,0,0.5)')
          .borderRadius(12)
        }
      })
    }
    .width('100%')
    .edgeEffect(EdgeEffect.Spring)
  }
}
