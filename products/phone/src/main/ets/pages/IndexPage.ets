import router from '@ohos.router';
import { CustomTabBar } from '../components/CustomTabBar';

@Entry
@Component
struct IndexPage {
  @State currentIndex: number = 0;

  build() {
    Column() {
      // Main content area
      Tabs({ barPosition: BarPosition.End, index: this.currentIndex }) {
        // Home tab
        TabContent() {
          Column() {
            Text('🏠')
              .fontSize(48)
              .margin({ bottom: 12 })
            Text('首页')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
            Text('欢迎来到智慧新闻')
              .fontSize(14)
              .fontColor('#666666')
              .margin({ top: 8 })
          }
          .width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Center)
        }
        .tabBar('')

        // Video tab
        TabContent() {
          Column() {
            Text('🎬')
              .fontSize(48)
              .margin({ bottom: 12 })
            Text('视频')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
            Text('精彩内容，尽在视频')
              .fontSize(14)
              .fontColor('#666666')
              .margin({ top: 8 })
          }
          .width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Center)
        }
        .tabBar('')

        // Interaction tab
        TabContent() {
          Column() {
            Text('💬')
              .fontSize(48)
              .margin({ bottom: 12 })
            Text('互动')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
            Text('分享你的想法')
              .fontSize(14)
              .fontColor('#666666')
              .margin({ top: 8 })
          }
          .width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Center)
        }
        .tabBar('')

        // Mine tab
        TabContent() {
          Column() {
            Text('👤')
              .fontSize(48)
              .margin({ bottom: 12 })
            Text('我的')
              .fontSize(18)
              .fontWeight(FontWeight.Bold)
            Text('个人中心')
              .fontSize(14)
              .fontColor('#666666')
              .margin({ top: 8 })
          }
          .width('100%')
          .height('100%')
          .justifyContent(FlexAlign.Center)
        }
        .tabBar('')
      }
      .barMode(BarMode.Fixed)
      .barHeight(0)
      .onChange((index: number) => {
        this.currentIndex = index;
      })
      .layoutWeight(1)

      // Custom tab bar
      CustomTabBar({ currentIndex: $$this.currentIndex })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
