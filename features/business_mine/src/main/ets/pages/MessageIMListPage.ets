import router from '@ohos.router';

@Entry
@Component
struct MessageIMListPage {
  @State chatList: IMChatItem[] = [];

  aboutToAppear() {
    this.chatList = [
      { id: 1, name: '张三', lastMsg: '最近好吗？', time: '10:30', unread: 2 },
      { id: 2, name: '李四', lastMsg: '收到，谢谢', time: '09:15', unread: 0 },
      { id: 3, name: '王五', lastMsg: '明天见', time: '昨天', unread: 1 }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('私信')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 1 }) {
        ForEach(this.chatList, (item: IMChatItem) => {
          ListItem() {
            Row() {
              Circle()
                .width(48)
                .height(48)
                .fill('#FF6B35')
              Text('👤')
                .fontSize(20)
                .position({ x: 14, y: 14 })

              Column() {
                Text(item.name)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                Text(item.lastMsg)
                  .fontSize(13)
                  .fontColor('#666666')
                  .margin({ top: 4 })
              }
              .alignItems(HorizontalAlign.Start)
              .margin({ left: 12 })
              .layoutWeight(1)

              Column() {
                Text(item.time)
                  .fontSize(12)
                  .fontColor('#999999')
                if (item.unread > 0) {
                  Text(item.unread.toString())
                    .fontSize(10)
                    .fontColor('#FFFFFF')
                    .backgroundColor('#FF3B30')
                    .borderRadius(8)
                    .width(16)
                    .height(16)
                    .textAlign(TextAlign.Center)
                    .margin({ top: 4 })
                }
              }
              .alignItems(HorizontalAlign.End)
            }
            .width('100%')
            .height(64)
            .padding({ left: 16, right: 16 })
            .backgroundColor('#FFFFFF')
            .onClick(() => {
              router.pushUrl({ url: 'pages/MessageIMChatPage' });
            })
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

interface IMChatItem {
  id: number;
  name: string;
  lastMsg: string;
  time: string;
  unread: number;
}
