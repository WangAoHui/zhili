/**
 * 分享组件
 * 用于分享新闻内容到不同平台
 */

export interface ShareTarget {
  id: string;
  name: string;
  icon: string;
  color: string;
}

export interface ShareContent {
  title: string;
  content: string;
  imageUrl: string;
  linkUrl: string;
}

@Component
export struct SharePanel {
  @State showPanel: boolean = false;
  @State shareContent: ShareContent = {
    title: "",
    content: "",
    imageUrl: "",
    linkUrl: ""
  };

  private shareTargets: ShareTarget[] = [
    { id: "wechat", name: "微信", icon: "💬", color: "#07C160" },
    { id: "wechat_moments", name: "朋友圈", icon: "📱", color: "#07C160" },
    { id: "weibo", name: "微博", icon: "📢", color: "#E6162D" },
    { id: "qq", name: "QQ", icon: "💜", color: "#12B7F5" },
    { id: "copy", name: "复制链接", icon: "🔗", color: "#666666" },
    { id: "more", name: "更多", icon: "⋯", color: "#999999" }
  ];

  onShareSuccess?: (targetId: string) => void;
  onShareFail?: (targetId: string, error: string) => void;

  show(content: ShareContent) {
    this.shareContent = content;
    this.showPanel = true;
  }

  hide() {
    this.showPanel = false;
  }

  private handleShare(target: ShareTarget) {
    console.info(`Share to ${target.name}`);
    this.hide();
    if (this.onShareSuccess) {
      this.onShareSuccess(target.id);
    }
  }

  build() {
    if (this.showPanel) {
      Stack() {
        Column()
          .width("100%")
          .height("100%")
          .backgroundColor("rgba(0,0,0,0.5)")
          .onClick(() => {
            this.hide();
          })

        Column() {
          Text("分享到")
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .padding(16)
            .width("100%")

          Grid() {
            ForEach(this.shareTargets, (target: ShareTarget) => {
              GridItem() {
                Column() {
                  Text(target.icon)
                    .fontSize(32)

                  Text(target.name)
                    .fontSize(12)
                    .margin({ top: 8 })
                }
                .width("100%")
                .padding(12)
                .onClick(() => {
                  this.handleShare(target);
                })
              }
            }, (target: ShareTarget) => target.id)
          }
          .columnsTemplate("1fr 1fr 1fr 1fr")
          .rowsGap(16)

          Button("取消")
            .width("100%")
            .height(48)
            .fontSize(16)
            .margin({ top: 24, bottom: 16 })
            .backgroundColor("#F5F5F5")
            .fontColor("#666666")
            .onClick(() => {
              this.hide();
            })
        }
        .width("100%")
        .backgroundColor(Color.White)
        .borderRadius({ topLeft: 16, topRight: 16 })
        .align(Alignment.Bottom)
      }
      .width("100%")
      .height("100%")
      .zIndex(1000)
    }
  }
}

@Component
export struct ShareButton {
  @State shareCount: number = 0;

  shareContent: ShareContent = {
    title: "",
    content: "",
    imageUrl: "",
    linkUrl: ""
  };

  private sharePanel: SharePanel = new SharePanel();

  build() {
    Column() {
      Row() {
        Text("↗️")
          .fontSize(18)
          .margin({ right: 4 })
        Text(`${this.shareCount}`)
          .fontSize(12)
          .fontColor("#666666")
      }
      .padding(8)
      .onClick(() => {
        this.sharePanel.show(this.shareContent);
      })

      this.sharePanel
    }
  }
}
