interface VideoInfo {
  id: number;
  title: string;
  thumbnail: string;
  duration: string;
  views: number;
}

@Component
export struct VideoPost {
  @Prop videoInfo: VideoInfo = { id: 0, title: '', thumbnail: '', duration: '0:00', views: 0 };
  @State isPlaying: boolean = false;

  build() {
    Column() {
      Stack() {
        Column() {
          if (this.videoInfo.thumbnail) {
            Image(this.videoInfo.thumbnail)
              .width('100%')
              .height(180)
              .objectFit(ImageFit.Cover)
              .borderRadius(8)
          } else {
            Column() {
              Text('🎬')
                .fontSize(48)
            }
            .width('100%')
            .height(180)
            .backgroundColor('#333333')
            .borderRadius(8)
            .justifyContent(FlexAlign.Center)
          }

          if (this.isPlaying) {
            Text('⏸')
              .fontSize(40)
              .fontColor('#FFFFFF')
              .position({ x: '50%', y: '50%' })
              .markAnchor({ x: '50%', y: '50%' })
          } else {
            Text('▶')
              .fontSize(40)
              .fontColor('#FFFFFF')
              .position({ x: '50%', y: '50%' })
              .markAnchor({ x: '50%', y: '50%' })
          }
        }
        .width('100%')

        Text(this.videoInfo.duration)
          .fontSize(12)
          .fontColor('#FFFFFF')
          .backgroundColor('rgba(0,0,0,0.6)')
          .padding({ left: 6, right: 6, top: 2, bottom: 2 })
          .borderRadius(4)
          .align(Alignment.BottomEnd)
          .margin({ right: 8, bottom: 8 })
      }
      .width('100%')
      .height(180)
      .onClick(() => {
        this.isPlaying = !this.isPlaying;
      })

      Text(this.videoInfo.title)
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .margin({ top: 8 })

      Text(this.videoInfo.views + '次观看')
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 4 })
    }
    .width('100%')
    .padding({ right: 12 })
  }
}
