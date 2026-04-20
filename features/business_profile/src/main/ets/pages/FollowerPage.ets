import router from '@ohos.router';

@Entry
@Component
struct FollowerPage {
  @State followers: FollowerItem[] = [];

  aboutToAppear() {
    this.followers = [
      { id: 1, name: '粉丝A', bio: '科技爱好者', avatar: '' },
      { id: 2, name: '粉丝B', bio: '摄影师', avatar: '' },
      { id: 3, name: '粉丝C', bio: '旅行者', avatar: '' },
      { id: 4, name: '粉丝D', bio: '美食家', avatar: '' }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('粉丝')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 1 }) {
        ForEach(this.followers, (item: FollowerItem) => {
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

interface FollowerItem {
  id: number;
  name: string;
  bio: string;
  avatar: string;
}
