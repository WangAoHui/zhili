/**
 * 会员组件
 * 用于展示会员权益和订阅管理
 */

export interface MembershipPlan {
  id: string;
  name: string;
  price: number;
  originalPrice: number;
  duration: string;
  features: string[];
  isPopular: boolean;
}

export interface MembershipStatus {
  isVip: boolean;
  expireTime: number;
  level: number;
  points: number;
}

@Component
export struct MembershipCard {
  @Prop status: MembershipStatus = {
    isVip: false,
    expireTime: 0,
    level: 0,
    points: 0
  };

  build() {
    Column() {
      Row() {
        Column() {
          if (this.status.isVip) {
            Text("VIP会员")
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor("#FFD700")

            Text(`到期时间：${this.formatDate(this.status.expireTime)}`)
              .fontSize(12)
              .fontColor("#FFD700")
              .margin({ top: 8 })
          } else {
            Text("开通会员")
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor("#FFFFFF")

            Text("享受专属权益")
              .fontSize(14)
              .fontColor("#FFFFFF")
              .margin({ top: 8 })
          }
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Text(`积分: ${this.status.points}`)
          .fontSize(14)
          .fontColor("#FFD700")
      }
      .width("100%")
    }
    .width("100%")
    .padding(20)
    .linearGradient({
      direction: GradientDirection.Right,
      colors: this.status.isVip
        ? [["#FFD700", 0], ["#FFA500", 1]]
        : [["#333333", 0], ["#666666", 1]]
    })
    .borderRadius(16)
  }

  private formatDate(timestamp: number): string {
    const date = new Date(timestamp);
    return `${date.getFullYear()}-${(date.getMonth() + 1).toString().padStart(2, "0")}-${date.getDate().toString().padStart(2, "0")}`;
  }
}

@Component
export struct MembershipPlans {
  @State plans: MembershipPlan[] = [
    {
      id: "monthly",
      name: "月度会员",
      price: 15,
      originalPrice: 25,
      duration: "30天",
      features: ["免广告", "专属内容", "高清视频"],
      isPopular: false
    },
    {
      id: "yearly",
      name: "年度会员",
      price: 128,
      originalPrice: 300,
      duration: "365天",
      features: ["免广告", "专属内容", "高清视频", "离线下载", "优先客服"],
      isPopular: true
    },
    {
      id: "quarterly",
      name: "季度会员",
      price: 45,
      originalPrice: 75,
      duration: "90天",
      features: ["免广告", "专属内容", "高清视频"],
      isPopular: false
    }
  ];
  @State selectedPlan: string = "yearly";

  build() {
    Column() {
      Text("选择会员套餐")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)

      List() {
        ForEach(this.plans, (plan: MembershipPlan) => {
          ListItem() {
            Row() {
              Column() {
                Row() {
                  Text(plan.name)
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)

                  if (plan.isPopular) {
                    Text("热门")
                      .fontSize(10)
                      .fontColor(Color.White)
                      .backgroundColor("#FF4444")
                      .padding({ left: 4, right: 4, top: 2, bottom: 2 })
                      .borderRadius(4)
                      .margin({ left: 8 })
                  }
                }

                Text(`¥${plan.price} / ${plan.duration}`)
                  .fontSize(20)
                  .fontWeight(FontWeight.Bold)
                  .fontColor("#FF4444")
                  .margin({ top: 8 })

                Text(`原价 ¥${plan.originalPrice}`)
                  .fontSize(12)
                  .fontColor("#999999")
                  .textDecoration({ type: TextDecorationType.LineThrough })

                Column() {
                  ForEach(plan.features, (feature: string) => {
                    Text(`✓ ${feature}`)
                      .fontSize(12)
                      .fontColor("#4CAF50")
                  }, (feature: string) => feature)
                }
                .alignItems(HorizontalAlign.Start)
                .margin({ top: 8 })
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Radio({ value: plan.id, group: "plan" })
                .checked(this.selectedPlan === plan.id)
                .onChange((isChecked: boolean) => {
                  if (isChecked) {
                    this.selectedPlan = plan.id;
                  }
                })
            }
            .width("100%")
            .padding(16)
            .backgroundColor(this.selectedPlan === plan.id ? "#F0F8FF" : Color.White)
            .borderRadius(12)
            .onClick(() => {
              this.selectedPlan = plan.id;
            })
          }
        }, (plan: MembershipPlan) => plan.id)
      }
      .width("100%")
      .layoutWeight(1)

      Button("立即开通")
        .width("90%")
        .height(48)
        .fontSize(16)
        .margin({ bottom: 16 })
        .onClick(() => {
          console.info(`Selected plan: ${this.selectedPlan}`);
        })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
