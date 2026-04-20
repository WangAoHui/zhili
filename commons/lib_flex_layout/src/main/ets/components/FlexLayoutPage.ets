/**
 * Flex layout page - main dynamic layout container
 */
@Preview
@Component
export struct FlexLayoutPage {
  @State pageTitle: string = 'News Feed';
  @State isLoading: boolean = true;
  @State errorMessage: string = '';

  build() {
    Column() {
      // Header
      Text(this.pageTitle)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .padding(16)
        .backgroundColor('#FFFFFF')

      if (this.isLoading) {
        Column() {
          LoadingProgress()
            .width(40)
            .height(40)
          Text('Loading...')
            .fontSize(14)
            .fontColor('#999999')
            .margin({ top: 12 })
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else if (this.errorMessage) {
        Column() {
          Text(this.errorMessage)
            .fontSize(16)
            .fontColor('#F44336')
          Button('Retry')
            .margin({ top: 16 })
        }
        .width('100%')
        .layoutWeight(1)
        .justifyContent(FlexAlign.Center)
      } else {
        Column()
          .width('100%')
          .layoutWeight(1)
          .backgroundColor('#F5F5F5')
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
