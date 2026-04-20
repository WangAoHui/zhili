@Component
export struct AuthorItem {
  @Prop name: string = '';
  @Prop bio: string = '';
  @Prop isFollowed: boolean = false;
  @State followState: boolean = false;

  aboutToAppear() {
    this.followState = this.isFollowed;
  }

  build() {
    Row() {
      Circle()
        .width(44)
        .height(44)
        .fill('#FF6B35')
      Text('👤')
        .fontSize(20)
        .position({ x: 12, y: 12 })

      Column() {
        Text(this.name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
        Text(this.bio)
          .fontSize(12)
          .fontColor('#666666')
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 12 })
      .layoutWeight(1)

      Button(this.followState ? '已关注' : '关注')
        .type(ButtonType.Normal)
        .backgroundColor(this.followState ? '#EEEEEE' : '#FF6B35')
        .fontColor(this.followState ? '#666666' : '#FFFFFF')
        .fontSize(13)
        .borderRadius(16)
        .height(32)
        .onClick(() => {
          this.followState = !this.followState;
        })
    }
    .width('100%')
    .height(60)
    .padding({ left: 16, right: 16 })
    .backgroundColor('#FFFFFF')
  }
}
