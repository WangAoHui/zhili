/**
 * Empty state view component
 */
@Preview
@Component
export struct EmptyBuilder {
  @Prop title: string = 'No data available';
  @Prop subtitle: string = '';
  @Prop iconSize: number = 80;
  @Prop showButton: boolean = false;
  @Prop buttonText: string = 'Refresh';
  @State isLoading: boolean = false;
  onRefresh?: () => void;

  build() {
    Column() {
      // Icon
      Text('📭')
        .fontSize(this.iconSize)
        .margin({ bottom: 16 })

      // Title
      Text(this.title)
        .fontSize(16)
        .fontColor('#666666')
        .margin({ bottom: 8 })

      // Subtitle
      if (this.subtitle) {
        Text(this.subtitle)
          .fontSize(14)
          .fontColor('#999999')
          .margin({ bottom: 24 })
      }

      // Refresh button
      if (this.showButton) {
        Button(this.buttonText)
          .fontSize(14)
          .width(120)
          .height(36)
          .loading(this.isLoading)
          .onClick(() => {
            if (this.onRefresh) {
              this.isLoading = true;
              this.onRefresh();
              this.isLoading = false;
            }
          })
      }
    }
    .width('100%')
    .padding(32)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}
