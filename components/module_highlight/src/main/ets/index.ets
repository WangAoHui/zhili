/**
 * 高亮组件
 * 用于在文本中高亮显示关键词
 */

export interface HighlightConfig {
  keywords: string[];
  highlightColor: string;
  backgroundColor: string;
  borderRadius: number;
}

@Component
export struct HighlightText {
  @Prop text: string = "";
  @State config: HighlightConfig = {
    keywords: [],
    highlightColor: "#007DFF",
    backgroundColor: "#E8F4FF",
    borderRadius: 4
  };

  build() {
    Flex({ wrap: FlexWrap.Wrap }) {
      ForEach(this.parseText(), (segment: TextSegment) => {
        if (segment.isHighlighted) {
          Text(segment.text)
            .fontSize(14)
            .fontColor(this.config.highlightColor)
            .backgroundColor(this.config.backgroundColor)
            .borderRadius(this.config.borderRadius)
            .padding({ left: 4, right: 4, top: 2, bottom: 2 })
            .margin({ right: 2 })
        } else {
          Text(segment.text)
            .fontSize(14)
            .fontColor("#333333")
        }
      }, (segment: TextSegment) => segment.text + (segment.isHighlighted ? "_hl" : "_plain"))
    }
  }

  private parseText(): TextSegment[] {
    if (!this.text || this.config.keywords.length === 0) {
      return [{ text: this.text, isHighlighted: false }];
    }

    const segments: TextSegment[] = [];
    let remaining = this.text;

    while (remaining.length > 0) {
      let earliestIndex = -1;
      let matchedKeyword = "";

      for (const keyword of this.config.keywords) {
        const index = remaining.indexOf(keyword);
        if (index !== -1 && (earliestIndex === -1 || index < earliestIndex)) {
          earliestIndex = index;
          matchedKeyword = keyword;
        }
      }

      if (earliestIndex === -1) {
        segments.push({ text: remaining, isHighlighted: false });
        break;
      }

      if (earliestIndex > 0) {
        segments.push({ text: remaining.substring(0, earliestIndex), isHighlighted: false });
      }

      segments.push({ text: matchedKeyword, isHighlighted: true });
      remaining = remaining.substring(earliestIndex + matchedKeyword.length);
    }

    return segments;
  }
}

export interface TextSegment {
  text: string;
  isHighlighted: boolean;
}

@Component
export struct HighlightSearch {
  @State searchText: string = "";
  @State sourceText: string = "HarmonyOS 6.0带来了全新的分布式能力，支持多设备协同工作。方舟编译器性能大幅提升，用户体验更加流畅。";
  @State keywords: string[] = [];

  build() {
    Column() {
      Text("关键词高亮")
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .padding(16)

      Row() {
        TextInput({ placeholder: "输入关键词" })
          .layoutWeight(1)
          .height(40)
          .onChange((value: string) => {
            this.searchText = value;
          })

        Button("搜索")
          .height(40)
          .margin({ left: 8 })
          .onClick(() => {
            if (this.searchText.trim()) {
              this.keywords = this.searchText.trim().split(/\s+/);
            }
          })
      }
      .padding({ left: 16, right: 16, bottom: 16 })

      Divider().margin({ bottom: 16 })

      Text("原文：")
        .fontSize(14)
        .fontColor("#666666")
        .padding({ left: 16, right: 16 })

      Text(this.sourceText)
        .fontSize(14)
        .padding({ left: 16, right: 16, bottom: 16 })

      Text("高亮结果：")
        .fontSize(14)
        .fontColor("#666666")
        .padding({ left: 16, right: 16 })

      HighlightText({
        text: this.sourceText,
        config: {
          keywords: this.keywords,
          highlightColor: "#007DFF",
          backgroundColor: "#E8F4FF",
          borderRadius: 4
        }
      })
      .padding({ left: 16, right: 16, bottom: 16 })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
