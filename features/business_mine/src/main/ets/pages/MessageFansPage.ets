import router from '@ohos.router';

@Entry
@Component
struct MessageFansPage {
  @State fans: FanItem[] = [];

  aboutToAppear() {
    this.fans = [
      { id: 1, name: '用户A', bio: '科技爱好者', followTime: '2小时前', isFollowed: false },
      { id: 2, name: '用户B', bio: '摄影师', followTime: '5小时前', isFollowed: true },
      { id: 3, name: '用户C', bio: '旅行者', followTime: '1天前', isFollowed: false }
    ];
  }

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('新增粉丝')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      List({ space: 1 }) {
        ForEach(this.fans, (fan: FanItem) => {
          ListItem() {
            Row() {
              Circle()
                .width(44)
                .height(44)
                .fill('#FF6B35')

              Text('👤')
                .fontSize(20)
                .position({ x: 12, y: 12 })

              Column() {
                Text(fan.name)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)
                Text(fan.bio)
                  .fontSize(12)
                  .fontColor('#666666')
              }
              .alignItems(HorizontalAlign.Start)
              .margin({ left: 12 })

              Blank()

              Button(fan.isFollowed ? '已关注' : '关注')
                .type(ButtonType.Normal)
                .backgroundColor(fan.isFollowed ? '#EEEEEE' : '#FF6B35')
                .fontColor(fan.isFollowed ? '#666666' : '#FFFFFF')
                .fontSize(13)
                .borderRadius(16)
                .height(32)
                .onClick(() => {
                  fan.isFollowed = !fan.isFollowed;
                })
            }
            .width('100%')
            .height(60)
            .padding({ left: 16, right: 16 })
            .backgroundColor('#FFFFFF')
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

interface FanItem {
  id: number;
  name: string;
  bio: string;
  followTime: string;
  isFollowed: boolean;
}
