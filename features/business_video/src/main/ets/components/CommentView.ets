interface CommentData {
  user: string;
  content: string;
  time: string;
}

@Component
export struct CommentViewComponent {
  @Prop comments: CommentData[] = [];

  build() {
    Column() {
      ForEach(this.comments, (comment: CommentData) => {
        Row() {
          Text(comment.user + ': ')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor('#FF6B35')
          Text(comment.content)
            .fontSize(13)
            .fontColor('#FFFFFF')
        }
        .width('100%')
        .padding({ left: 8, right: 8, top: 2, bottom: 2 })
      })
    }
  }
}
