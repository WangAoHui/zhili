@Component
export struct LiveHighlightsView {
  @State highlights: string[] = ['精彩瞬间', '高光时刻', '名场面'];

  build() {
    Flex({ wrap: FlexWrap.Wrap }) {
      ForEach(this.highlights, (tag: string) => {
        Text(tag)
          .fontSize(12)
          .fontColor('#FFFFFF')
          .backgroundColor('rgba(255,107,53,0.8)')
          .padding({ left: 10, right: 10, top: 4, bottom: 4 })
          .borderRadius(12)
          .margin({ right: 8, bottom: 8 })
      })
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}
