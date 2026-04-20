/**
 * Audio player component
 */
@Preview
@Component
export struct AudioPlayer {
  @Prop audioUrl: string = '';
  @Prop title: string = '';
  @Prop author: string = '';
  @State isPlaying: boolean = false;
  @State progress: number = 0;

  build() {
    Row() {
      Image($r('app.media.app_icon'))
        .width(48)
        .height(48)
        .borderRadius(24)
        .backgroundColor('#E0E0E0')

      Column() {
        Text(this.title)
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        if (this.author) {
          Text(this.author)
            .fontSize(12)
            .fontColor('#999999')
            .margin({ top: 2 })
        }

        Progress({ value: this.progress, total: 100, type: ProgressType.Linear })
          .width('100%')
          .height(4)
          .margin({ top: 8 })
          .borderRadius(2)
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)
      .margin({ left: 12 })

      Button(this.isPlaying ? 'Pause' : 'Play')
        .fontSize(12)
        .width(60)
        .height(30)
        .onClick(() => {
          this.isPlaying = !this.isPlaying;
        })
    }
    .width('100%')
    .padding(12)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
  }
}
