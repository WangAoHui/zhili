import router from '@ohos.router';
import { ENewsPage } from './ENewsPage';

@Entry
@Component
struct HomePage {
  @State currentIndex: number = 0;
  @State tabTitles: string[] = ['推荐', '热点', '视频', '关注'];

  build() {
    Column() {
      // Header
      Row() {
        Text('首页')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')

        Blank()

        Text('🔍')
          .fontSize(20)
          .onClick(() => {
            router.pushUrl({ url: 'pages/NewsSearch' });
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 8 })

      // Tab bar
      Tabs({ barPosition: BarPosition.Start, index: this.currentIndex }) {
        ForEach(this.tabTitles, (title: string, index: number) => {
          TabContent() {
            ENewsPage({ tabTitle: title })
          }
          .tabBar(this.buildTabBar(title, index))
        })
      }
      .barMode(BarMode.Scrollable)
      .barHeight(44)
      .onChange((index: number) => {
        this.currentIndex = index;
      })
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  @Builder
  buildTabBar(title: string, index: number) {
    Column() {
      Text(title)
        .fontSize(15)
        .fontColor(index === this.currentIndex ? '#333333' : '#999999')
        .fontWeight(index === this.currentIndex ? FontWeight.Bold : FontWeight.Normal)
      Divider()
        .width(30)
        .height(2)
        .color('#FF6B35')
        .visibility(index === this.currentIndex ? Visibility.Visible : Visibility.Hidden)
    }
    .height(44)
    .justifyContent(FlexAlign.Center)
  }
}
