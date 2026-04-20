/**
 * 登录组件
 * 用于用户登录注册
 */

export interface UserProfile {
  id: string;
  username: string;
  nickname: string;
  avatar: string;
  phone?: string;
  email?: string;
}

@Component
export struct LoginForm {
  @State username: string = "";
  @State password: string = "";
  @State showPassword: boolean = false;
  @State isLoading: boolean = false;
  @State errorMessage: string = "";
  @State loginMethod: "phone" | "password" | "sms" = "password";
  @State smsCode: string = "";
  @State phone: string = "";
  @State countdown: number = 0;

  onLoginSuccess?: (user: UserProfile) => void;

  private handleLogin() {
    this.isLoading = true;
    this.errorMessage = "";

    // Mock login
    setTimeout(() => {
      if (this.username && this.password) {
        this.isLoading = false;
        if (this.onLoginSuccess) {
          this.onLoginSuccess({
            id: "user_001",
            username: this.username,
            nickname: "新闻用户",
            avatar: ""
          });
        }
      } else {
        this.isLoading = false;
        this.errorMessage = "请输入用户名和密码";
      }
    }, 1000);
  }

  private sendSmsCode() {
    this.countdown = 60;
    this.startCountdown();
  }

  private startCountdown() {
    if (this.countdown > 0) {
      setTimeout(() => {
        this.countdown--;
        this.startCountdown();
      }, 1000);
    }
  }

  build() {
    Column() {
      Text("登录")
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 60, bottom: 40 })

      Row() {
        Button("密码登录")
          .fontSize(14)
          .backgroundColor(this.loginMethod === "password" ? "#007DFF" : Color.Transparent)
          .fontColor(this.loginMethod === "password" ? Color.White : "#666666")
          .onClick(() => { this.loginMethod = "password"; })

        Button("验证码登录")
          .fontSize(14)
          .backgroundColor(this.loginMethod === "sms" ? "#007DFF" : Color.Transparent)
          .fontColor(this.loginMethod === "sms" ? Color.White : "#666666")
          .margin({ left: 24 })
          .onClick(() => { this.loginMethod = "sms"; })
      }
      .margin({ bottom: 32 })

      if (this.loginMethod === "password") {
        TextInput({ placeholder: "请输入用户名/手机号" })
          .width("85%")
          .height(48)
          .margin({ bottom: 16 })
          .onChange((value: string) => { this.username = value; })

        TextInput({ placeholder: "请输入密码" })
          .width("85%")
          .height(48)
          .type(InputType.Password)
          .margin({ bottom: 8 })
          .onChange((value: string) => { this.password = value; })

        Text("忘记密码？")
          .fontSize(14)
          .fontColor("#007DFF")
          .alignSelf(ItemAlign.End)
          .margin({ right: 30, bottom: 32 })
      } else {
        Row() {
          TextInput({ placeholder: "请输入手机号" })
            .layoutWeight(1)
            .height(48)
            .margin({ right: 8 })
            .onChange((value: string) => { this.phone = value; })

          Button(this.countdown > 0 ? `${this.countdown}s` : "获取验证码")
            .fontSize(14)
            .height(48)
            .enabled(this.countdown === 0)
            .onClick(() => { this.sendSmsCode(); })
        }
        .width("85%")
        .margin({ bottom: 16 })

        TextInput({ placeholder: "请输入验证码" })
          .width("85%")
          .height(48)
          .margin({ bottom: 32 })
          .onChange((value: string) => { this.smsCode = value; })
      }

      if (this.errorMessage) {
        Text(this.errorMessage)
          .fontSize(14)
          .fontColor("#FF4444")
          .margin({ bottom: 16 })
      }

      Button(this.isLoading ? "登录中..." : "登录")
        .width("85%")
        .height(48)
        .fontSize(16)
        .enabled(!this.isLoading)
        .onClick(() => { this.handleLogin(); })

      Row() {
        Text("其他方式登录")
          .fontSize(12)
          .fontColor("#999999")
          .margin({ right: 16 })

        Text("微信")
          .fontSize(14)
          .fontColor("#07C160")
          .margin({ right: 16 })

        Text("QQ")
          .fontSize(14)
          .fontColor("#12B7F5")
      }
      .margin({ top: 32 })

      Text("注册新账号")
        .fontSize(14)
        .fontColor("#007DFF")
        .margin({ top: 24 })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
