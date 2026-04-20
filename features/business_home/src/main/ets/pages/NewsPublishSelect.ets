import router from '@ohos.router';

@Entry
@Component
struct NewsPublishSelect {
  @State publishOptions: string[] = ['发布文章', '发布视频', '发布图片', '发起投票'];
  @State optionIcons: string[] = ['📝', '🎬', '📷', '📊'];

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('发布内容')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Grid() {
        ForEach(this.publishOptions, (option: string, index: number) => {
          GridItem() {
            Column() {
              Text(this.optionIcons[index])
                .fontSize(32)
                .margin({ bottom: 8 })
              Text(option)
                .fontSize(14)
                .fontColor('#333333')
            }
            .width('100%')
            .height(100)
            .backgroundColor('#FFFFFF')
            .borderRadius(12)
            .justifyContent(FlexAlign.Center)
            .onClick(() => {
              if (index === 0) {
                router.pushUrl({ url: 'pages/NewsPost' });
              } else if (index === 1) {
                router.pushUrl({ url: 'pages/VideoPreview' });
              }
            })
          }
        })
      }
      .columnsTemplate('1fr 1fr')
      .rowsGap(12)
      .columnsGap(12)
      .padding({ left: 16, right: 16 })
      .height(250)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
