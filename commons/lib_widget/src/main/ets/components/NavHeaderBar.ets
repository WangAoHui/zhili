/**
 * Navigation header bar component
 */
@Preview
@Component
export struct NavHeaderBar {
  @Prop title: string = '';
  @Prop showBack: boolean = true;
  @Prop backgroundColor: string = '#FFFFFF';
  @Prop titleColor: string = '#333333';
  @Prop height: number = 48;
  onBack?: () => void;
  @BuilderParam rightContent?: () => void;

  build() {
    Row() {
      // Back button
      if (this.showBack) {
        Text('←')
          .fontSize(20)
          .fontColor(this.titleColor)
          .width(40)
          .height(this.height)
          .textAlign(TextAlign.Center)
          .onClick(() => {
            if (this.onBack) {
              this.onBack();
            }
          })
      }

      // Title
      Text(this.title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.titleColor)
        .layoutWeight(1)
        .textAlign(TextAlign.Center)

      // Right content
      if (this.rightContent) {
        this.rightContent()
      } else {
        Blank().width(40)
      }
    }
    .width('100%')
    .height(this.height)
    .backgroundColor(this.backgroundColor)
  }
}
