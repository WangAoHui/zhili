/**
 * 隐私同意弹窗
 * 用于展示用户协议和隐私政策并获取用户同意
 */

export interface ConsentOptions {
  title: string;
  content: string;
  privacyUrl: string;
  termsUrl: string;
}

@Component
export struct ConsentDialog {
  @State showConsent: boolean = true;
  @State agreedToPrivacy: boolean = false;
  @State agreedToTerms: boolean = false;

  private consentOptions: ConsentOptions = {
    title: "用户协议与隐私政策",
    content: "欢迎您使用我们的应用。为了保护您的个人信息权益，我们制定了《隐私政策》和《用户协议》，请您仔细阅读并充分理解相关条款。",
    privacyUrl: "",
    termsUrl: ""
  };

  onAgree?: () => void;
  onDisagree?: () => void;

  build() {
    if (this.showConsent) {
      Stack() {
        Column()
          .width("100%")
          .height("100%")
          .backgroundColor("rgba(0,0,0,0.5)")
          .onClick(() => {
            // Do not allow dismiss without action
          })

        Column() {
          Text(this.consentOptions.title)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 16 })

          Text(this.consentOptions.content)
            .fontSize(14)
            .lineHeight(24)
            .fontColor("#666666")

          Row() {
            Text("《隐私政策》")
              .fontSize(14)
              .fontColor("#007DFF")
              .onClick(() => {
                console.info("Navigate to privacy policy");
              })

            Text(" 和 ")
              .fontSize(14)
              .fontColor("#666666")

            Text("《用户协议》")
              .fontSize(14)
              .fontColor("#007DFF")
              .onClick(() => {
                console.info("Navigate to terms of service");
              })
          }
          .margin({ top: 12, bottom: 16 })

          Row() {
            Checkbox({ name: "privacy", group: "consent" })
              .select(this.agreedToPrivacy)
              .onChange((value: boolean) => {
                this.agreedToPrivacy = value;
              })
              .margin({ right: 8 })

            Text("我已阅读并同意隐私政策")
              .fontSize(13)
              .fontColor("#666666")
          }

          Row() {
            Checkbox({ name: "terms", group: "consent" })
              .select(this.agreedToTerms)
              .onChange((value: boolean) => {
                this.agreedToTerms = value;
              })
              .margin({ right: 8 })

            Text("我已阅读并同意用户协议")
              .fontSize(13)
              .fontColor("#666666")
          }

          Row() {
            Button("不同意")
              .fontSize(14)
              .backgroundColor("#F5F5F5")
              .fontColor("#666666")
              .layoutWeight(1)
              .onClick(() => {
                this.showConsent = false;
                if (this.onDisagree) {
                  this.onDisagree();
                }
              })

            Button("同意并继续")
              .fontSize(14)
              .backgroundColor(this.agreedToPrivacy && this.agreedToTerms ? "#007DFF" : "#CCCCCC")
              .fontColor(Color.White)
              .layoutWeight(1)
              .margin({ left: 12 })
              .enabled(this.agreedToPrivacy && this.agreedToTerms)
              .onClick(() => {
                this.showConsent = false;
                if (this.onAgree) {
                  this.onAgree();
                }
              })
          }
          .width("100%")
          .margin({ top: 24 })
        }
        .width("85%")
        .padding(24)
        .backgroundColor(Color.White)
        .borderRadius(16)
      }
      .width("100%")
      .height("100%")
    }
  }
}

@Component
export struct ConsentManager {
  @State hasConsented: boolean = false;

  build() {
    if (this.hasConsented) {
      Column() {
        Text("欢迎使用")
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
      }
      .width("100%")
      .height("100%")
      .justifyContent(FlexAlign.Center)
      .backgroundColor(Color.White)
    } else {
      ConsentDialog({
        onAgree: () => {
          this.hasConsented = true;
        },
        onDisagree: () => {
          console.info("User disagreed with terms");
        }
      })
    }
  }
}
