import router from '@ohos.router';
import { UniformNews } from '../components/UniformNews';
import { UserIntro } from '../components/UserIntro';

@Entry
@Component
struct PersonalHomePage {
  @State userName: string = '创作者';
  @State userBio: string = '分享生活中的美好瞬间';
  @State followers: number = 2580;
  @State following: number = 156;
  @State likes: number = 15600;
  @State isFollowing: boolean = false;
  @State currentTab: number = 0;

  build() {
    Column() {
      // User info header
      Column() {
        Row() {
          Image($r('app.media.ic_back'))
            .width(24)
            .height(24)
            .onClick(() => { router.back(); })
          Blank()
          Image($r('app.media.ic_more'))
            .width(24)
            .height(24)
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 12, bottom: 8 })

        Circle()
          .width(72)
          .height(72)
          .fill('#FF6B35')
          .alignItems(VerticalAlign.Center)
          .justifyContent(FlexAlign.Center)
        Text('👤')
          .fontSize(36)
          .margin({ top: -40, bottom: 8 })

        Text(this.userName)
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        Text(this.userBio)
          .fontSize(14)
          .fontColor('#666666')
          .margin({ top: 4 })

        Row() {
          this.statItem('关注', this.following.toString())
          this.statItem('粉丝', this.followers.toString())
          this.statItem('获赞', this.likes.toString())
        }
        .width('100%')
        .margin({ top: 12 })

        Button(this.isFollowing ? '已关注' : '关注')
          .width('80%')
          .height(36)
          .backgroundColor(this.isFollowing ? '#EEEEEE' : '#FF6B35')
          .fontColor(this.isFollowing ? '#666666' : '#FFFFFF')
          .borderRadius(18)
          .margin({ top: 12 })
          .onClick(() => {
            this.isFollowing = !this.isFollowing;
            this.followers += this.isFollowing ? 1 : -1;
          })
      }
      .width('100%')
      .padding({ bottom: 16 })

      // Tabs
      Tabs({ index: this.currentTab }) {
        TabContent() {
          UniformNews()
        }
        .tabBar(this.buildTab('作品', 0))

        TabContent() {
          UserIntro()
        }
        .tabBar(this.buildTab('动态', 1))
      }
      .barMode(BarMode.Fixed)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  statItem(label: string, value: string) {
    Column() {
      Text(value)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
      Text(label)
        .fontSize(12)
        .fontColor('#666666')
    }
    .layoutWeight(1)
  }

  @Builder
  buildTab(name: string, index: number) {
    Text(name)
      .fontSize(15)
      .fontColor(this.currentTab === index ? '#333333' : '#999999')
      .fontWeight(this.currentTab === index ? FontWeight.Bold : FontWeight.Normal)
  }
}
