/**
 * Network exception view component
 */
@Preview
@Component
export struct NetworkExceptionView {
  @Prop message: string = 'Network connection failed';
  @Prop showRetry: boolean = true;
  @State isRetrying: boolean = false;
  onRetry?: () => void;

  build() {
    Column() {
      // Error icon
      Column() {
        Text('📡')
          .fontSize(64)
          .margin({ bottom: 16 })

        Text(this.message)
          .fontSize(16)
          .fontColor('#666666')
          .margin({ bottom: 8 })

        Text('Please check your network settings and try again')
          .fontSize(14)
          .fontColor('#999999')
          .margin({ bottom: 24 })
      }
      .padding(16)

      // Retry button
      if (this.showRetry) {
        Button('Retry')
          .fontSize(14)
          .width(120)
          .height(40)
          .loading(this.isRetrying)
          .onClick(() => {
            this.isRetrying = true;
            if (this.onRetry) {
              this.onRetry();
            }
            this.isRetrying = false;
          })
      }
    }
    .width('100%')
    .padding(32)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}
