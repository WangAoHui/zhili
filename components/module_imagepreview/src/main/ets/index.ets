/**
 * 图片预览组件
 * 用于全屏预览新闻图片，支持缩放和滑动
 */

export interface ImagePreviewData {
  url: string;
  description?: string;
  width?: number;
  height?: number;
}

@Component
export struct ImagePreviewViewer {
  @State images: ImagePreviewData[] = [];
  @State currentIndex: number = 0;
  @State showPreview: boolean = false;

  show(imageList: ImagePreviewData[], index: number) {
    this.images = imageList;
    this.currentIndex = index;
    this.showPreview = true;
  }

  hide() {
    this.showPreview = false;
  }

  build() {
    if (this.showPreview) {
      Stack() {
        Column()
          .width("100%")
          .height("100%")
          .backgroundColor("#000000")

        Swiper() {
          ForEach(this.images, (img: ImagePreviewData, index: number) => {
            Stack() {
              Image(img.url)
                .width("100%")
                .height("100%")
                .objectFit(ImageFit.Contain)

              if (img.description) {
                Text(img.description)
                  .fontSize(14)
                  .fontColor(Color.White)
                  .backgroundColor("rgba(0,0,0,0.6)")
                  .padding(12)
                  .align(Alignment.Bottom)
              }
            }
            .onClick(() => {
              this.hide();
            })
          }, (img: ImagePreviewData, index: number) => img.url + index)
        }
        .width("100%")
        .height("100%")
        .indicator(false)
        .loop(true)
        .index(this.currentIndex)
        .onChange((index: number) => {
          this.currentIndex = index;
        })

        Column() {
          Row() {
            Text("✕")
              .fontSize(24)
              .fontColor(Color.White)
              .padding(12)
              .onClick(() => {
                this.hide();
              })

            Blank()

            Text(`${this.currentIndex + 1}/${this.images.length}`)
              .fontSize(14)
              .fontColor(Color.White)
              .padding(12)
          }
          .width("100%")
          .padding({ top: 48, left: 16, right: 16 })

          Blank()
        }
        .width("100%")
        .height("100%")
        .onClick((event: ClickEvent) => {
          // Don't close on overlay click
        })
      }
      .width("100%")
      .height("100%")
      .zIndex(1000)
    }
  }
}

@Component
export struct ImageGallery {
  @State images: ImagePreviewData[] = [
    { url: "", description: "新闻图片1" },
    { url: "", description: "新闻图片2" },
    { url: "", description: "新闻图片3" },
    { url: "", description: "新闻图片4" }
  ];
  @State previewer: ImagePreviewViewer = new ImagePreviewViewer();

  build() {
    Column() {
      Text("图片预览")
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .padding(16)

      Grid() {
        ForEach(this.images, (img: ImagePreviewData, index: number) => {
          GridItem() {
            Image(img.url)
              .width("100%")
              .height(120)
              .objectFit(ImageFit.Cover)
              .borderRadius(8)
              .onClick(() => {
                this.previewer.show(this.images, index);
              })
          }
        }, (img: ImagePreviewData, index: number) => img.url + index)
      }
      .columnsTemplate("1fr 1fr 1fr")
      .rowsGap(8)
      .columnsGap(8)
      .padding(16)

      this.previewer
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
