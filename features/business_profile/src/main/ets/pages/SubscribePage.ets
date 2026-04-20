import router from '@ohos.router';

@Entry
@Component
struct SubscribePage {
  @State subscriptions: SubscribeItem[] = [];

  aboutToAppear() {
    this.subscriptions = [
      { id: 1, name: '订阅者A', bio: '关注者', avatar: '' },
      { id: 2, name: '订阅者B', bio: '读者', avatar: '' },
      { id: 3, name: '订阅者C', bio: '观众', avatar: '' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('订阅')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 1 }) {
        ForEach(this.subscriptions, (item: SubscribeItem) => {
          ListItem() {
            AuthorItem({ name: item.name, bio: item.bio })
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

interface SubscribeItem {
  id: number;
  name: string;
  bio: string;
  avatar: string;
}
