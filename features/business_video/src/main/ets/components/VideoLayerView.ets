@Component
export struct VideoLayerView {
  @Prop isPlaying: boolean = true;
  @Prop progress: number = 0;
  @Prop duration: string = '00:00';
  @Prop currentTime: string = '00:00';
  onPlayPause?: () => void;
  onSeek?: (value: number) => void;

  build() {
    Column() {
      if (!this.isPlaying) {
        Text('▶')
          .fontSize(48)
          .fontColor('#FFFFFF')
      }

      Row() {
        Text(this.currentTime)
          .fontSize(12)
          .fontColor('#FFFFFF')
        Slider({ value: this.progress, min: 0, max: 100 })
          .layoutWeight(1)
          .trackColor('rgba(255,255,255,0.3)')
          .selectedColor('#FF6B35')
          .blockSize({ width: 14, height: 14 })
          .onChange((value: number) => {
            if (this.onSeek) {
              this.onSeek(value);
            }
          })
        Text(this.duration)
          .fontSize(12)
          .fontColor('#FFFFFF')
      }
      .width('100%')
      .padding({ left: 12, right: 12, bottom: 8 })
    }
    .width('100%')
    .justifyContent(FlexAlign.End)
  }
}
