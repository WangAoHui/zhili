/**
 * 发帖组件
 * 用于快速发布动态和短文
 */

export interface PostData {
  id: string;
  content: string;
  images: string[];
  location?: string;
  topic?: string;
  publishTime: number;
  visibility: "public" | "friends" | "private";
}

@Component
export struct PostComposer {
  @State content: string = "";
  @State images: string[] = [];
  @State location: string = "";
  @State topic: string = "";
  @State visibility: "public" | "friends" | "private" = "public";
  @State showTopicPicker: boolean = false;
  @State showLocationPicker: boolean = false;

  @State availableTopics: string[] = ["今日热点", "科技前沿", "生活分享", "观点讨论", "求助问答"];

  onPost?: (post: PostData) => void;

  private handlePost() {
    if (this.content.trim().length > 0 || this.images.length > 0) {
      if (this.onPost) {
        this.onPost({
          id: `post_${Date.now()}`,
          content: this.content,
          images: [...this.images],
          location: this.location,
          topic: this.topic,
          publishTime: Date.now(),
          visibility: this.visibility
        });
      }
      this.content = "";
      this.images = [];
      this.location = "";
      this.topic = "";
    }
  }

  build() {
    Column() {
      Row() {
        Text("取消")
          .fontSize(16)
          .fontColor("#666666")
          .onClick(() => {
            console.info("Cancel post");
          })

        Blank()

        Text("发布")
          .fontSize(16)
          .fontColor(this.content || this.images.length > 0 ? "#007DFF" : "#CCCCCC")
          .onClick(() => {
            this.handlePost();
          })
      }
      .width("100%")
      .height(48)
      .padding({ left: 16, right: 16 })
      .border({ width: { bottom: 1 }, color: "#EEEEEE" })

      Row() {
        Text("公开")
          .fontSize(14)
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor(this.visibility === "public" ? "#E8F4FF" : "#F5F5F5")
          .borderRadius(4)
          .onClick(() => { this.visibility = "public"; })

        Text("好友可见")
          .fontSize(14)
          .margin({ left: 8 })
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor(this.visibility === "friends" ? "#E8F4FF" : "#F5F5F5")
          .borderRadius(4)
          .onClick(() => { this.visibility = "friends"; })

        Text("私密")
          .fontSize(14)
          .margin({ left: 8 })
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor(this.visibility === "private" ? "#E8F4FF" : "#F5F5F5")
          .borderRadius(4)
          .onClick(() => { this.visibility = "private"; })
      }
      .padding({ left: 16, top: 8 })

      TextInput({ placeholder: "分享新鲜事..." })
        .width("100%")
        .height(150)
        .fontSize(16)
        .textAlign(TextAlign.Start)
        .margin({ top: 8 })
        .onChange((value: string) => {
          this.content = value;
        })

      if (this.images.length > 0) {
        Flex({ wrap: FlexWrap.Wrap }) {
          ForEach(this.images, (img: string, index: number) => {
            Stack() {
              Image(img)
                .width(100)
                .height(100)
                .objectFit(ImageFit.Cover)
                .borderRadius(8)
                .margin(4)

              Text("×")
                .fontSize(14)
                .fontColor(Color.White)
                .backgroundColor("rgba(0,0,0,0.5)")
                .width(20)
                .height(20)
                .borderRadius(10)
                .textAlign(TextAlign.Center)
                .align(Alignment.TopEnd)
                .margin(4)
                .onClick(() => {
                  this.images.splice(index, 1);
                })
            }
          }, (img: string, index: number) => `${img}_${index}`)
        }
        .padding(8)
      }

      Flex({ wrap: FlexWrap.Wrap }) {
        Button("+ 添加图片")
          .fontSize(12)
          .backgroundColor("#F5F5F5")
          .fontColor("#666666")
          .margin(4)

        if (this.topic) {
          Button(`#${this.topic}`)
            .fontSize(12)
            .backgroundColor("#E8F4FF")
            .fontColor("#007DFF")
            .margin(4)
        } else {
          Button("+ 添加话题")
            .fontSize(12)
            .backgroundColor("#F5F5F5")
            .fontColor("#666666")
            .margin(4)
            .onClick(() => {
              this.showTopicPicker = true;
            })
        }

        if (this.location) {
          Button(`📍 ${this.location}`)
            .fontSize(12)
            .backgroundColor("#F5F5F5")
            .fontColor("#666666")
            .margin(4)
        } else {
          Button("📍 添加位置")
            .fontSize(12)
            .backgroundColor("#F5F5F5")
            .fontColor("#666666")
            .margin(4)
            .onClick(() => {
              this.showLocationPicker = true;
            })
        }
      }
      .padding(8)

      if (this.showTopicPicker) {
        Column() {
          Text("选择话题")
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .padding(16)

          ForEach(this.availableTopics, (topic: string) => {
            Text(topic)
              .fontSize(14)
              .padding(12)
              .onClick(() => {
                this.topic = topic;
                this.showTopicPicker = false;
              })
          }, (topic: string) => topic)
        }
        .backgroundColor(Color.White)
        .border({ width: { top: 1 }, color: "#EEEEEE" })
      }
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}

@Component
export struct PostList {
  @State posts: PostData[] = [];

  aboutToAppear() {
    this.posts = [
      {
        id: "post_001",
        content: "今天的新闻真精彩！科技行业又有了重大突破。",
        images: [],
        location: "北京",
        topic: "科技前沿",
        publishTime: Date.now() - 3600000,
        visibility: "public"
      }
    ];
  }

  build() {
    Column() {
      Text("我的动态")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)

      List() {
        ForEach(this.posts, (post: PostData) => {
          ListItem() {
            Column() {
              Text(post.content)
                .fontSize(16)
                .padding({ left: 16, right: 16, top: 12 })

              if (post.topic) {
                Text(`#${post.topic}`)
                  .fontSize(14)
                  .fontColor("#007DFF")
                  .padding({ left: 16, top: 4 })
              }

              if (post.location) {
                Text(`📍 ${post.location}`)
                  .fontSize(12)
                  .fontColor("#999999")
                  .padding({ left: 16, top: 4 })
              }

              Text(this.formatTime(post.publishTime))
                .fontSize(12)
                .fontColor("#CCCCCC")
                .padding({ left: 16, top: 8, bottom: 12 })
            }
            .width("100%")
            .backgroundColor(Color.White)
          }
        }, (post: PostData) => post.id)
      }
      .width("100%")
      .layoutWeight(1)
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#F5F5F5")
  }

  private formatTime(timestamp: number): string {
    const diff = Date.now() - timestamp;
    if (diff < 3600000) return `${Math.floor(diff / 60000)}分钟前`;
    if (diff < 86400000) return `${Math.floor(diff / 3600000)}小时前`;
    return `${Math.floor(diff / 86400000)}天前`;
  }
}
