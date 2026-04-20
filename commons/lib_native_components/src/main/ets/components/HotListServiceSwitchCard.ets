/**
 * Hot list service switch card
 */
@Preview
@Component
export struct HotListServiceSwitchCard {
  @State isEnabled: boolean = true;
  onToggle?: (enabled: boolean) => void;

  build() {
    Row() {
      Column() {
        Text('Hot List Push Service')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
        Text('Receive hot news push notifications')
          .fontSize(12)
          .fontColor('#999999')
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Toggle({ type: ToggleType.Switch, isOn: this.isEnabled })
        .width(50)
        .height(28)
        .onChange((isOn: boolean) => {
          this.isEnabled = isOn;
          if (this.onToggle) {
            this.onToggle(isOn);
          }
        })
    }
    .width('100%')
    .padding(16)
    .backgroundColor('#FFFFFF')
  }
}
