/**
 * 音频播放组件
 * 用于播放新闻音频内容
 */

export interface AudioInfo {
  id: string;
  title: string;
  author: string;
  coverUrl: string;
  duration: number;
  audioUrl: string;
}

@Component
export struct MiniAudioPlayer {
  @State audioInfo: AudioInfo = {
    id: "",
    title: "",
    author: "",
    coverUrl: "",
    duration: 0,
    audioUrl: ""
  };
  @State isPlaying: boolean = false;
  @State progress: number = 0;

  build() {
    Row() {
      Image(this.audioInfo.coverUrl)
        .width(48)
        .height(48)
        .borderRadius(8)
        .objectFit(ImageFit.Cover)
        .margin({ right: 12 })

      Column() {
        Text(this.audioInfo.title)
          .fontSize(14)
          .fontWeight(FontWeight.Medium)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(this.audioInfo.author)
          .fontSize(12)
          .fontColor("#666666")
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Row() {
        Text(this.formatTime(this.progress))
          .fontSize(12)
          .fontColor("#999999")

        if (this.isPlaying) {
          Text("⏸")
            .fontSize(28)
            .onClick(() => {
              this.isPlaying = false;
            })
        } else {
          Text("▶")
            .fontSize(28)
            .onClick(() => {
              this.isPlaying = true;
            })
        }
      }
      .padding({ left: 12 })
    }
    .width("100%")
    .height(64)
    .padding(8)
    .backgroundColor("#F8F8F8")
    .border({ width: { top: 1 }, color: "#EEEEEE" })
  }

  private formatTime(seconds: number): string {
    const mins = Math.floor(seconds / 60);
    const secs = Math.floor(seconds % 60);
    return `${mins.toString().padStart(2, "0")}:${secs.toString().padStart(2, "0")}`;
  }
}

@Component
export struct FullAudioPlayer {
  @State audioInfo: AudioInfo = {
    id: "audio_001",
    title: "今日新闻播报",
    author: "新闻频道",
    coverUrl: "",
    duration: 300,
    audioUrl: ""
  };
  @State isPlaying: boolean = false;
  @State progress: number = 0;
  @State playbackRate: number = 1.0;

  build() {
    Column() {
      Text("正在播放")
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")

      Image(this.audioInfo.coverUrl)
        .width(200)
        .height(200)
        .borderRadius(100)
        .objectFit(ImageFit.Cover)
        .margin({ top: 40, bottom: 32 })
        .shadow({ radius: 16, color: "#1A000000" })

      Text(this.audioInfo.title)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)

      Text(this.audioInfo.author)
        .fontSize(14)
        .fontColor("#666666")
        .margin({ top: 8, bottom: 32 })

      Slider({
        value: this.progress,
        min: 0,
        max: this.audioInfo.duration,
        step: 1,
        style: SliderStyle.OutSet
      })
        .width("80%")
        .trackThickness(4)
        .selectedColor("#007DFF")
        .onChange((value: number) => {
          this.progress = value;
        })

      Row() {
        Text(this.formatTime(this.progress))
          .fontSize(12)
          .fontColor("#999999")
        Text(this.formatTime(this.audioInfo.duration))
          .fontSize(12)
          .fontColor("#999999")
      }
      .width("80%")
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ top: 8 })

      Row() {
        Text("⏮")
          .fontSize(32)
          .onClick(() => {
            this.progress = 0;
          })

        Text("⏪")
          .fontSize(36)
          .margin({ left: 32 })

        if (this.isPlaying) {
          Text("⏸")
            .fontSize(48)
            .margin({ left: 32 })
            .onClick(() => {
              this.isPlaying = false;
            })
        } else {
          Text("▶")
            .fontSize(48)
            .margin({ left: 32 })
            .onClick(() => {
              this.isPlaying = true;
            })
        }

        Text("⏩")
          .fontSize(36)
          .margin({ left: 32 })

        Text(`${this.playbackRate}x`)
          .fontSize(14)
          .fontColor("#007DFF")
          .margin({ left: 32 })
          .onClick(() => {
            if (this.playbackRate === 1.0) {
              this.playbackRate = 1.5;
            } else if (this.playbackRate === 1.5) {
              this.playbackRate = 2.0;
            } else {
              this.playbackRate = 1.0;
            }
          })
      }
      .justifyContent(FlexAlign.Center)
      .margin({ top: 32 })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }

  private formatTime(seconds: number): string {
    const mins = Math.floor(seconds / 60);
    const secs = Math.floor(seconds % 60);
    return `${mins.toString().padStart(2, "0")}:${secs.toString().padStart(2, "0")}`;
  }
}
