@Component
export struct SetReadIcon {
  @State isRead: boolean = false;
  onClick?: () => void;

  build() {
    Text(this.isRead ? '✓' : '○')
      .fontSize(16)
      .fontColor(this.isRead ? '#FF6B35' : '#999999')
      .onClick(() => {
        this.isRead = !this.isRead;
        if (this.onClick) {
          this.onClick();
        }
      })
  }
}
