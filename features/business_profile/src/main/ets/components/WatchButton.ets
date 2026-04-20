@Component
export struct WatchButton {
  @Prop isWatched: boolean = false;
  @Prop label: string = '观看';
  onClick?: () => void;

  build() {
    Button(this.label)
      .type(ButtonType.Normal)
      .backgroundColor(this.isWatched ? '#EEEEEE' : '#FF6B35')
      .fontColor(this.isWatched ? '#666666' : '#FFFFFF')
      .fontSize(14)
      .borderRadius(16)
      .height(32)
      .onClick(() => {
        if (this.onClick) {
          this.onClick();
        }
      })
  }
}
