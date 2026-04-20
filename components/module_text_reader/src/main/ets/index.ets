/**
 * 朗读组件
 * 用于将文本内容转换为语音朗读
 */

export interface TextReaderConfig {
  speed: number;
  pitch: number;
  volume: number;
  voice: string;
}

export interface ReaderState {
  isPlaying: boolean;
  isPaused: boolean;
  currentProgress: number;
  totalLength: number;
}

@Component
export struct TextReader {
  @State text: string = "";
  @State config: TextReaderConfig = {
    speed: 1.0,
    pitch: 1.0,
    volume: 1.0,
    voice: "default"
  };
  @State state: ReaderState = {
    isPlaying: false,
    isPaused: false,
    currentProgress: 0,
    totalLength: 0
  };

  @State availableVoices: string[] = ["男声-标准", "女声-标准", "男声-磁性", "女声-温柔"];
  @State selectedVoiceIndex: number = 0;

  private play() {
    this.state.isPlaying = true;
    this.state.isPaused = false;
    this.state.totalLength = this.text.length;
    this.startReading();
  }

  private pause() {
    this.state.isPaused = true;
  }

  private resume() {
    this.state.isPaused = false;
    this.startReading();
  }

  private stop() {
    this.state.isPlaying = false;
    this.state.isPaused = false;
    this.state.currentProgress = 0;
  }

  private startReading() {
    console.info(`Reading text with speed: ${this.config.speed}, voice: ${this.availableVoices[this.selectedVoiceIndex]}`);
  }

  build() {
    Column() {
      Text("文字朗读")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")
        .backgroundColor("#F5F5F5")

      if (this.state.isPlaying) {
        Row() {
          Text("🔊 正在朗读...")
            .fontSize(14)
            .fontColor("#007DFF")

          Blank()

          Text(`${this.state.currentProgress}/${this.state.totalLength}`)
            .fontSize(12)
            .fontColor("#999999")
        }
        .width("100%")
        .padding(12)
        .backgroundColor("#E8F4FF")
      }

      Text(this.text || "请在下方输入要朗读的文字内容，或选择一篇新闻文章开始朗读。")
        .fontSize(16)
        .lineHeight(28)
        .padding(16)
        .layoutWeight(1)

      Row() {
        if (!this.state.isPlaying) {
          Button("▶ 开始朗读")
            .fontSize(16)
            .layoutWeight(1)
            .onClick(() => {
              this.play();
            })
        } else if (this.state.isPaused) {
          Button("▶ 继续")
            .fontSize(16)
            .layoutWeight(1)
            .onClick(() => {
              this.resume();
            })

          Button("⏹ 停止")
            .fontSize(16)
            .backgroundColor("#F5F5F5")
            .fontColor("#666666")
            .layoutWeight(1)
            .margin({ left: 8 })
            .onClick(() => {
              this.stop();
            })
        } else {
          Button("⏸ 暂停")
            .fontSize(16)
            .layoutWeight(1)
            .onClick(() => {
              this.pause();
            })

          Button("⏹ 停止")
            .fontSize(16)
            .backgroundColor("#F5F5F5")
            .fontColor("#666666")
            .layoutWeight(1)
            .margin({ left: 8 })
            .onClick(() => {
              this.stop();
            })
        }
      }
      .width("100%")
      .padding(16)
      .backgroundColor(Color.White)
      .border({ width: { top: 1 }, color: "#EEEEEE" })

      Row() {
        Text("语速")
          .fontSize(14)
          .width(60)

        Slider({
          value: this.config.speed * 10,
          min: 5,
          max: 20,
          step: 1,
          style: SliderStyle.OutSet
        })
          .layoutWeight(1)
          .selectedColor("#007DFF")
          .onChange((value: number) => {
            this.config.speed = value / 10;
          })

        Text(`${this.config.speed.toFixed(1)}x`)
          .fontSize(14)
          .width(40)
          .textAlign(TextAlign.End)
      }
      .width("100%")
      .padding({ left: 16, right: 16, top: 8, bottom: 8 })

      Row() {
        Text("音调")
          .fontSize(14)
          .width(60)

        Slider({
          value: this.config.pitch * 10,
          min: 5,
          max: 20,
          step: 1,
          style: SliderStyle.OutSet
        })
          .layoutWeight(1)
          .selectedColor("#007DFF")
          .onChange((value: number) => {
            this.config.pitch = value / 10;
          })

        Text(`${this.config.pitch.toFixed(1)}`)
          .fontSize(14)
          .width(40)
          .textAlign(TextAlign.End)
      }
      .width("100%")
      .padding({ left: 16, right: 16, bottom: 8 })

      Row() {
        Text("声音")
          .fontSize(14)
          .width(60)

        Row() {
          ForEach(this.availableVoices, (voice: string, index: number) => {
            Text(voice.split("-")[0])
              .fontSize(12)
              .padding({ left: 8, right: 8, top: 4, bottom: 4 })
              .backgroundColor(this.selectedVoiceIndex === index ? "#007DFF" : "#F5F5F5")
              .fontColor(this.selectedVoiceIndex === index ? Color.White : "#666666")
              .borderRadius(4)
              .margin({ right: 4 })
              .onClick(() => {
                this.selectedVoiceIndex = index;
              })
          }, (voice: string, index: number) => `${voice}_${index}`)
        }
        .layoutWeight(1)
      }
      .width("100%")
      .padding({ left: 16, right: 16, bottom: 16 })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
