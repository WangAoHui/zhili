/**
 * Video player component
 */
@Preview
@Component
export struct VideoPlayer {
  @Prop videoUrl: string = '';
  @Prop title: string = '';
  @Prop posterUrl: string = '';
  @State isPlaying: boolean = false;
  @State currentTime: number = 0;
  @State duration: number = 0;

  build() {
    Column() {
      if (this.videoUrl) {
        Video({
          src: this.videoUrl,
          previewUri: this.posterUrl
        })
          .controls(true)
          .autoPlay(false)
          .objectFit(ImageFit.Contain)
          .width('100%')
          .height(200)
          .onStart(() => {
            this.isPlaying = true;
          })
          .onPause(() => {
            this.isPlaying = false;
          })
          .onFinish(() => {
            this.isPlaying = false;
          })
      } else {
        Column() {
          Text('No video available')
            .fontSize(14)
            .fontColor('#999999')
        }
        .width('100%')
        .height(200)
        .justifyContent(FlexAlign.Center)
        .backgroundColor('#F0F0F0')
      }

      if (this.title) {
        Text(this.title)
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .margin({ top: 8 })
          .width('100%')
          .padding({ left: 12, right: 12 })
      }
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }
}
