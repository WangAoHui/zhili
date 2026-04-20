/**
 * Custom badge component
 */
@Preview
@Component
export struct CustomBadge {
  @Prop count: number = 0;
  @Prop maxCount: number = 99;
  @Prop badgeColor: string = '#FF0000';
  @Prop textColor: string = '#FFFFFF';
  @Prop dotMode: boolean = false;
  @State visible: boolean = true;

  build() {
    if (!this.visible) {
      EmptyBuilder()
    } else if (this.dotMode) {
      Circle()
        .width(8)
        .height(8)
        .fill(this.badgeColor)
    } else if (this.count > 0) {
      Text(this.count > this.maxCount ? this.maxCount + '+' : this.count.toString())
        .fontSize(10)
        .fontColor(this.textColor)
        .backgroundColor(this.badgeColor)
        .padding({ left: 5, right: 5, top: 2, bottom: 2 })
        .borderRadius(10)
        .textAlign(TextAlign.Center)
    }
  }
}

@Builder
function EmptyBuilder() {
  Text('')
    .width(0)
    .height(0)
}
