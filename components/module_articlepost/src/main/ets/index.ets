/**
 * 富文本发帖组件
 * 用于创建和预览文章帖子
 */

export interface ArticleData {
  title: string;
  content: string;
  images: string[];
  tags: string[];
  publishTime?: number;
  authorName?: string;
}

@Component
export struct ArticleEditor {
  @State title: string = "";
  @State content: string = "";
  @State imageUrls: string[] = [];
  @State tags: string[] = [];
  @State tagInput: string = "";

  onSubmit?: (article: ArticleData) => void;

  private addTag() {
    if (this.tagInput.trim().length > 0) {
      this.tags.push(this.tagInput.trim());
      this.tagInput = "";
    }
  }

  private removeTag(index: number) {
    this.tags.splice(index, 1);
  }

  build() {
    Column() {
      Text("发布文章")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")

      TextInput({ placeholder: "请输入标题" })
        .width("100%")
        .height(48)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .margin({ left: 16, right: 16, top: 8 })
        .onChange((value: string) => {
          this.title = value;
        })

      TextInput({ placeholder: "请输入内容..." })
        .width("100%")
        .height(200)
        .fontSize(16)
        .margin({ left: 16, right: 16, top: 8 })
        .textAlign(TextAlign.Start)
        .onChange((value: string) => {
          this.content = value;
        })

      Row() {
        Text("添加图片")
          .fontSize(14)
          .fontColor("#007DFF")
        Text("+")
          .fontSize(20)
          .fontColor("#007DFF")
          .margin({ left: 4 })
      }
      .padding(12)
      .margin({ left: 16, right: 16, top: 8 })
      .backgroundColor("#F5F5F5")
      .borderRadius(8)

      if (this.tags.length > 0) {
        Flex({ wrap: FlexWrap.Wrap }) {
          ForEach(this.tags, (tag: string, index: number) => {
            Row() {
              Text(tag)
                .fontSize(12)
                .fontColor("#007DFF")
                .padding({ left: 8, right: 4, top: 4, bottom: 4 })
              Text("×")
                .fontSize(14)
                .fontColor("#007DFF")
                .padding({ right: 8, top: 4, bottom: 4 })
                .onClick(() => this.removeTag(index))
            }
            .margin(4)
            .backgroundColor("#E8F4FF")
            .borderRadius(12)
          }, (tag: string, index: number) => `${tag}_${index}`)
        }
        .padding({ left: 16, right: 16 })
      }

      Row() {
        TextInput({ text: this.tagInput, placeholder: "输入标签" })
          .layoutWeight(1)
          .height(36)
          .fontSize(14)
          .onChange((value: string) => {
            this.tagInput = value;
          })

        Button("添加")
          .fontSize(14)
          .height(36)
          .margin({ left: 8 })
          .onClick(() => this.addTag())
      }
      .padding({ left: 16, right: 16, top: 8 })

      Blank()

      Button("发布")
        .width("100%")
        .height(48)
        .fontSize(16)
        .margin({ left: 16, right: 16, bottom: 16 })
        .onClick(() => {
          if (this.onSubmit) {
            this.onSubmit({
              title: this.title,
              content: this.content,
              images: this.imageUrls,
              tags: [...this.tags],
              publishTime: Date.now()
            });
          }
        })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}

@Component
export struct ArticlePreview {
  @Prop article: ArticleData = { title: "", content: "", images: [], tags: [] };

  build() {
    Scroll() {
      Column() {
        Text(this.article.title)
          .fontSize(24)
          .fontWeight(FontWeight.Bold)
          .padding({ left: 16, right: 16, top: 16, bottom: 8 })

        if (this.article.authorName) {
          Text(this.article.authorName)
            .fontSize(14)
            .fontColor("#666666")
            .padding({ left: 16, right: 16, bottom: 16 })
        }

        if (this.article.images.length > 0) {
          List({ space: 8 }) {
            ForEach(this.article.images, (img: string) => {
              ListItem() {
                Image(img)
                  .width("100%")
                  .height(200)
                  .objectFit(ImageFit.Cover)
                  .borderRadius(8)
              }
            }, (img: string) => img)
          }
          .padding({ left: 16, right: 16, bottom: 16 })
        }

        Text(this.article.content)
          .fontSize(16)
          .lineHeight(28)
          .padding({ left: 16, right: 16, bottom: 16 })

        if (this.article.tags.length > 0) {
          Flex({ wrap: FlexWrap.Wrap }) {
            ForEach(this.article.tags, (tag: string) => {
              Text(`#${tag}`)
                .fontSize(14)
                .fontColor("#007DFF")
                .margin(4)
            }, (tag: string) => tag)
          }
          .padding({ left: 16, right: 16, bottom: 16 })
        }
      }
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
