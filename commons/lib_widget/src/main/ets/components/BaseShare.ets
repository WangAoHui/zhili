/**
 * Base share component
 */
@Preview
@Component
export struct BaseShare {
  @Prop title: string = 'Share';
  @Prop shareUrl: string = '';
  @Prop shareImage: string = '';
  @State showSharePanel: boolean = false;
  onShare?: (platform: string) => void;

  build() {
    Column() {
      Button(this.title)
        .fontSize(14)
        .backgroundColor('#FFFFFF')
        .fontColor('#333333')
        .onClick(() => {
          this.showSharePanel = !this.showSharePanel;
        })

      if (this.showSharePanel) {
        Column() {
          Text('Share via')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .width('100%')
            .padding(16)

          Grid() {
            ForEach(['WeChat', 'Weibo', 'Copy Link', 'More'], (platform: string) => {
              GridItem() {
                Column() {
                  Text(this.getPlatformIcon(platform))
                    .fontSize(32)
                  Text(platform)
                    .fontSize(12)
                    .margin({ top: 4 })
                }
                .width('100%')
                .padding(12)
                .onClick(() => {
                  this.showSharePanel = false;
                  if (this.onShare) {
                    this.onShare(platform);
                  }
                })
              }
            })
          }
          .columnsTemplate('1fr 1fr 1fr 1fr')
          .width('100%')
          .padding({ left: 16, right: 16, bottom: 16 })
        }
        .width('100%')
        .backgroundColor('#FFFFFF')
        .borderRadius({ topLeft: 16, topRight: 16 })
      }
    }
    .width('100%')
  }

  private getPlatformIcon(platform: string): string {
    switch (platform) {
      case 'WeChat': return '💬';
      case 'Weibo': return '📱';
      case 'Copy Link': return '🔗';
      case 'More': return '•••';
      default: return '📤';
    }
  }
}
