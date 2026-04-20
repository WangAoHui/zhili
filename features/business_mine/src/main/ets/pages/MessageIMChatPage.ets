import router from '@ohos.router';

interface ChatMessage {
  id: number;
  content: string;
  isSelf: boolean;
  time: string;
}

@Entry
@Component
struct MessageIMChatPage {
  @State messages: ChatMessage[] = [];
  @State inputText: string = '';
  @State chatUser: string = '好友';

  aboutToAppear() {
    this.messages = [
      { id: 1, content: '你好！', isSelf: false, time: '10:00' },
      { id: 2, content: '你好，最近怎么样？', isSelf: true, time: '10:01' },
      { id: 3, content: '还不错，你呢？', isSelf: false, time: '10:02' },
      { id: 4, content: '我也挺好的，谢谢关心', isSelf: true, time: '10:03' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text(this.chatUser)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })
      .backgroundColor('#FFFFFF')

      List({ space: 8 }) {
        ForEach(this.messages, (msg: ChatMessage) => {
          ListItem() {
            Row() {
              if (msg.isSelf) {
                Blank()
              }
              Column() {
                Text(msg.content)
                  .fontSize(15)
                  .padding({ left: 12, right: 12, top: 8, bottom: 8 })
                  .backgroundColor(msg.isSelf ? '#FF6B35' : '#EEEEEE')
                  .fontColor(msg.isSelf ? '#FFFFFF' : '#333333')
                  .borderRadius(12)
              }
              .alignItems(msg.isSelf ? HorizontalAlign.End : HorizontalAlign.Start)
              .width('70%')

              if (!msg.isSelf) {
                Blank()
              }
            }
            .width('100%')
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: 12, right: 12 })

      Row() {
        TextInput({ text: this.inputText, placeholder: '输入消息...' })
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
              this.messages.push({ id: Date.now(), content: this.inputText, isSelf: true, time: '现在' });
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
