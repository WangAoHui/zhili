import router from '@ohos.router';

@Entry
@Component
struct MessageSystemPage {
  @State messages: SystemMsgItem[] = [];

  aboutToAppear() {
    this.messages = [
      { id: 1, title: '系统通知', content: '您的账号已验证成功', time: '1小时前' },
      { id: 2, title: '活动通知', content: '新用户专享活动进行中', time: '1天前' },
      { id: 3, title: '版本更新', content: '应用已更新至最新版本', time: '3天前' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('系统通知')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 8 }) {
        ForEach(this.messages, (item: SystemMsgItem) => {
          ListItem() {
            Column() {
              Text(item.title)
                .fontSize(15)
                .fontWeight(FontWeight.Bold)
                .margin({ bottom: 4 })
              Text(item.content)
                .fontSize(13)
                .fontColor('#666666')
                .margin({ bottom: 4 })
              Text(item.time)
                .fontSize(12)
                .fontColor('#999999')
            }
            .alignItems(HorizontalAlign.Start)
            .padding(12)
            .backgroundColor('#FFFFFF')
            .borderRadius(8)
          }
        })
      }
      .width('100%')
      .padding({ left: 12, right: 12 })
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}

interface SystemMsgItem {
  id: number;
  title: string;
  content: string;
  time: string;
}
