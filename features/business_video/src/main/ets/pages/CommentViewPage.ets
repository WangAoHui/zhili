import router from '@ohos.router';

@Entry
@Component
struct CommentViewPage {
  @State comments: CommentItem[] = [];
  @State inputText: string = '';

  aboutToAppear() {
    this.comments = [
      { id: 1, user: '用户A', content: '视频拍得真好！', likes: 12, time: '2小时前', replies: [
        { user: '作者', content: '谢谢支持！' }
      ]},
      { id: 2, user: '用户B', content: '学到了新知识', likes: 8, time: '5小时前', replies: [] },
      { id: 3, user: '用户C', content: '期待下一期', likes: 5, time: '1天前', replies: [] }
    ];
  }

  build() {
    Column() {
      Row() {
        Text('评论')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
        Text(this.comments.length + '条评论')
          .fontSize(14)
          .fontColor('#666666')
          .margin({ right: 12 })
      }
      .width('100%')
      .padding({ left: 16, top: 12, bottom: 12 })

      List({ space: 8 }) {
        ForEach(this.comments, (comment: CommentItem) => {
          ListItem() {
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
                  Text(comment.user)
                    .fontSize(14)
                    .fontWeight(FontWeight.Bold)
                  Text(comment.content)
                    .fontSize(14)
                    .margin({ top: 4 })
                }
                .alignItems(HorizontalAlign.Start)
                .margin({ left: 8 })
                .layoutWeight(1)

                Column() {
                  Text('👍')
                    .fontSize(14)
                  Text(comment.likes.toString())
                    .fontSize(11)
                    .fontColor('#666666')
                }
              }

              ForEach(comment.replies, (reply: ReplyItem) => {
                Row() {
                  Text(reply.user + ': ')
                    .fontSize(13)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#FF6B35')
                  Text(reply.content)
                    .fontSize(13)
                }
                .width('90%')
                .margin({ left: 40, top: 8 })
              })

              Text(comment.time)
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 8 })
                .alignSelf(ItemAlign.Start)
            }
            .width('100%')
            .padding({ left: 12, right: 12, top: 8, bottom: 8 })
          }
        })
      }
      .width('100%')
      .layoutWeight(1)

      // Input bar
      Row() {
        TextInput({ text: this.inputText, placeholder: '发表评论...' })
          .layoutWeight(1)
          .height(40)
          .backgroundColor('#F5F5F5')
          .borderRadius(20)
          .onChange((value: string) => { this.inputText = value; })
        Button('发送')
          .type(ButtonType.Normal)
          .backgroundColor(this.inputText.length > 0 ? '#FF6B35' : '#CCCCCC')
          .borderRadius(20)
          .margin({ left: 8 })
          .onClick(() => {
            if (this.inputText.length > 0) {
              this.comments.push({
                id: Date.now(),
                user: '我',
                content: this.inputText,
                likes: 0,
                time: '刚刚',
                replies: []
              });
              this.inputText = '';
            }
          })
      }
      .width('100%')
      .padding(12)
      .backgroundColor('#FFFFFF')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

interface CommentItem {
  id: number;
  user: string;
  content: string;
  likes: number;
  time: string;
  replies: ReplyItem[];
}

interface ReplyItem {
  user: string;
  content: string;
}
