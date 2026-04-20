/**
 * 字体大小调节组件
 * 用于调节新闻内容的字体大小
 */

export type FontSizeLevel = "small" | "medium" | "large" | "xlarge" | "xxlarge";

export interface FontSizeConfig {
  level: FontSizeLevel;
  titleSize: number;
  bodySize: number;
  subtitleSize: number;
  lineHeight: number;
}

const FONT_SIZE_CONFIGS: Record<FontSizeLevel, FontSizeConfig> = {
  small: { level: "small", titleSize: 16, bodySize: 13, subtitleSize: 11, lineHeight: 22 },
  medium: { level: "medium", titleSize: 18, bodySize: 15, subtitleSize: 12, lineHeight: 24 },
  large: { level: "large", titleSize: 20, bodySize: 16, subtitleSize: 14, lineHeight: 26 },
  xlarge: { level: "xlarge", titleSize: 22, bodySize: 18, subtitleSize: 15, lineHeight: 28 },
  xxlarge: { level: "xxlarge", titleSize: 24, bodySize: 20, subtitleSize: 16, lineHeight: 30 }
};

@Component
export struct FontSizePreview {
  @Prop config: FontSizeConfig = FONT_SIZE_CONFIGS.medium;

  build() {
    Column() {
      Text("这是一篇新闻文章的标题示例")
        .fontSize(this.config.titleSize)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 12 })

      Text("发布时间：2024-01-15 10:30")
        .fontSize(this.config.subtitleSize)
        .fontColor("#999999")
        .margin({ bottom: 16 })

      Text("这是新闻正文内容的示例。通过调节字体大小，用户可以找到最适合自己的阅读体验。较大的字体适合视力不佳的用户，较小的字体可以在屏幕上显示更多内容。")
        .fontSize(this.config.bodySize)
        .lineHeight(this.config.lineHeight)
        .margin({ bottom: 16 })

      Text("段落二：新闻应用应该充分考虑不同用户的需求，提供灵活的字体大小调节功能。这是无障碍设计的重要组成部分，也是提升用户体验的有效手段。")
        .fontSize(this.config.bodySize)
        .lineHeight(this.config.lineHeight)
    }
    .width("100%")
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(8)
  }
}

@Component
export struct FontSizeAdjuster {
  @State currentLevel: FontSizeLevel = "medium";
  @State currentConfig: FontSizeConfig = FONT_SIZE_CONFIGS.medium;

  aboutToAppear() {
    this.updateConfig();
  }

  private updateConfig() {
    this.currentConfig = FONT_SIZE_CONFIGS[this.currentLevel];
  }

  private setLevel(level: FontSizeLevel) {
    this.currentLevel = level;
    this.updateConfig();
  }

  build() {
    Column() {
      Text("字体大小调节")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")
        .backgroundColor("#F5F5F5")

      Row() {
        Text("A")
          .fontSize(12)
          .fontColor("#666666")

        Slider({
          value: this.getLevelIndex(this.currentLevel),
          min: 0,
          max: 4,
          step: 1,
          style: SliderStyle.OutSet
        })
          .layoutWeight(1)
          .trackThickness(6)
          .selectedColor("#007DFF")
          .onChange((value: number) => {
            const levels: FontSizeLevel[] = ["small", "medium", "large", "xlarge", "xxlarge"];
            this.setLevel(levels[value]);
          })

        Text("A")
          .fontSize(20)
          .fontColor("#666666")
      }
      .padding({ left: 24, right: 24, top: 16, bottom: 16 })
      .backgroundColor(Color.White)

      Text("当前大小：")
        .fontSize(14)
        .fontColor("#666666")
        .padding({ left: 16, top: 16, bottom: 4 })

      Text(this.getLevelName(this.currentLevel))
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .padding({ left: 16, bottom: 8 })

      FontSizePreview({ config: this.currentConfig })
        .margin({ left: 16, right: 16, top: 8, bottom: 16 })

      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Center }) {
        ForEach(["small", "medium", "large", "xlarge", "xxlarge"], (level: string) => {
          Button(this.getLevelName(level as FontSizeLevel))
            .fontSize(14)
            .backgroundColor(this.currentLevel === level ? "#007DFF" : "#F5F5F5")
            .fontColor(this.currentLevel === level ? Color.White : "#333333")
            .margin(4)
            .onClick(() => {
              this.setLevel(level as FontSizeLevel);
            })
        }, (level: string) => level)
      }
      .padding({ left: 16, right: 16, bottom: 16 })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }

  private getLevelIndex(level: FontSizeLevel): number {
    const levels: FontSizeLevel[] = ["small", "medium", "large", "xlarge", "xxlarge"];
    return levels.indexOf(level);
  }

  private getLevelName(level: FontSizeLevel): string {
    const names: Record<FontSizeLevel, string> = {
      small: "小",
      medium: "标准",
      large: "大",
      xlarge: "特大",
      xxlarge: "超大"
    };
    return names[level];
  }
}
