/**
 * 意见反馈组件
 * 用于用户提交反馈和建议
 */

export interface FeedbackData {
  type: string;
  content: string;
  images: string[];
  contact?: string;
  timestamp: number;
}

@Component
export struct FeedbackForm {
  @State feedbackType: string = "功能建议";
  @State content: string = "";
  @State images: string[] = [];
  @State contact: string = "";
  @State submitted: boolean = false;

  private feedbackTypes: string[] = ["功能建议", "Bug反馈", "内容投诉", "其他"];

  build() {
    if (this.submitted) {
      Column() {
        Text("✓")
          .fontSize(64)
          .fontColor("#4CAF50")

        Text("感谢您的反馈")
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 16 })

        Text("我们会尽快处理您的反馈")
          .fontSize(14)
          .fontColor("#666666")
          .margin({ top: 8 })

        Button("返回")
          .margin({ top: 32 })
          .onClick(() => {
            this.submitted = false;
            this.content = "";
            this.images = [];
            this.contact = "";
          })
      }
      .width("100%")
      .height("100%")
      .justifyContent(FlexAlign.Center)
      .backgroundColor(Color.White)
    } else {
      Column() {
        Text("意见反馈")
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .padding(16)
          .width("100%")

        Text("反馈类型")
          .fontSize(14)
          .fontColor("#666666")
          .padding({ left: 16, top: 16, bottom: 8 })

        Flex({ wrap: FlexWrap.Wrap }) {
          ForEach(this.feedbackTypes, (type: string) => {
            Button(type)
              .fontSize(14)
              .backgroundColor(this.feedbackType === type ? "#007DFF" : "#F5F5F5")
              .fontColor(this.feedbackType === type ? Color.White : "#333333")
              .margin(4)
              .onClick(() => {
                this.feedbackType = type;
              })
          }, (type: string) => type)
        }
        .padding({ left: 16, right: 16 })

        Text("反馈内容")
          .fontSize(14)
          .fontColor("#666666")
          .padding({ left: 16, top: 16, bottom: 8 })

        TextInput({ placeholder: "请详细描述您遇到的问题或建议..." })
          .width("100%")
          .height(150)
          .fontSize(16)
          .textAlign(TextAlign.Start)
          .margin({ left: 16, right: 16 })
          .onChange((value: string) => {
            this.content = value;
          })

        Text("联系方式（选填）")
          .fontSize(14)
          .fontColor("#666666")
          .padding({ left: 16, top: 16, bottom: 8 })

        TextInput({ placeholder: "手机号或邮箱" })
          .width("100%")
          .height(48)
          .margin({ left: 16, right: 16 })
          .onChange((value: string) => {
            this.contact = value;
          })

        Blank()

        Button("提交反馈")
          .width("100%")
          .height(48)
          .fontSize(16)
          .margin({ left: 16, right: 16, bottom: 16 })
          .onClick(() => {
            this.submitted = true;
            console.info("Feedback submitted");
          })
      }
      .width("100%")
      .height("100%")
      .backgroundColor(Color.White)
    }
  }
}
