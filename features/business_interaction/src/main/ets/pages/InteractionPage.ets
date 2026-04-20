import router from '@ohos.router';
import { InterActionTabContentView } from '../components/InterActionTabContent';

@Entry
@Component
struct InteractionPage {
  @State currentTab: number = 0;
  @State tabNames: string[] = ['推荐', '关注', '热榜'];

  build() {
    Column() {
      // Header
      Row() {
        Text('互动')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        Blank()
        Button('+')
          .type(ButtonType.Circle)
          .width(32)
          .height(32)
          .backgroundColor('#FF6B35')
          .fontColor('#FFFFFF')
          .onClick(() => {
            router.pushUrl({ url: 'pages/PublishPostPage' });
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 8 })

      // Tabs
      Tabs({ index: this.currentTab }) {
        ForEach(this.tabNames, (name: string, index: number) => {
          TabContent() {
            InterActionTabContentView({ tabName: name })
          }
          .tabBar(this.buildTab(name, index))
        })
      }
      .barMode(BarMode.Fixed)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  buildTab(name: string, index: number) {
    Text(name)
      .fontSize(15)
      .fontColor(this.currentTab === index ? '#FF6B35' : '#666666')
      .fontWeight(this.currentTab === index ? FontWeight.Bold : FontWeight.Normal)
  }
}
