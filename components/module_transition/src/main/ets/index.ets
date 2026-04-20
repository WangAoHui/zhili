/**
 * 一镜到底组件
 * 用于实现页面间的流畅过渡动画
 */

export interface TransitionConfig {
  type: "slide" | "fade" | "scale" | "shared";
  duration: number;
  curve: string;
  delay?: number;
}

export interface SharedElement {
  id: string;
  fromRect: TransitionRect;
  toRect: TransitionRect;
}

export interface TransitionRect {
  x: number;
  y: number;
  width: number;
  height: number;
}

@Component
export struct TransitionAnimation {
  @State isAnimating: boolean = false;
  @State animationProgress: number = 0;
  @State config: TransitionConfig = {
    type: "slide",
    duration: 400,
    curve: "curveEaseInOut"
  };

  @State showContent: boolean = false;
  @State slideOffset: number = 0;
  @State fadeOpacity: number = 1;
  @State scaleValue: number = 1;

  private slideIn() {
    this.config = { type: "slide", duration: 400, curve: "curveEaseInOut" };
    this.isAnimating = true;
    this.animate(0, 1, () => {
      this.showContent = true;
      this.isAnimating = false;
    });
  }

  private slideOut() {
    this.config = { type: "slide", duration: 300, curve: "curveEaseInOut" };
    this.isAnimating = true;
    this.animate(1, 0, () => {
      this.showContent = false;
      this.isAnimating = false;
    });
  }

  private animate(from: number, to: number, onComplete: () => void) {
    const duration = this.config.duration;
    const startTime = Date.now();

    const step = () => {
      const elapsed = Date.now() - startTime;
      const progress = Math.min(elapsed / duration, 1);

      this.animationProgress = from + (to - from) * progress;

      if (progress < 1) {
        setTimeout(step, 16);
      } else {
        onComplete();
      }
    };

    step();
  }

  build() {
    Column() {
      Text("一镜到底动画")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")
        .backgroundColor("#F5F5F5")

      Row() {
        Button("滑入")
          .fontSize(14)
          .onClick(() => { this.slideIn(); })

        Button("滑出")
          .fontSize(14)
          .backgroundColor("#F5F5F5")
          .fontColor("#666666")
          .margin({ left: 12 })
          .onClick(() => { this.slideOut(); })
      }
      .padding(16)

      Divider()

      Column() {
        if (this.config.type === "slide") {
          Row() {
            Column() {
              Text("新闻标题")
                .fontSize(20)
                .fontWeight(FontWeight.Bold)

              Text("这是一条新闻内容的预览文本，用于展示过渡动画效果。")
                .fontSize(14)
                .fontColor("#666666")
                .margin({ top: 8 })

              Image("")
                .width("100%")
                .height(200)
                .objectFit(ImageFit.Cover)
                .borderRadius(8)
                .margin({ top: 16 })
            }
            .width("100%")
            .padding(16)
          }
          .translate({ x: (1 - this.animationProgress) * 300 })
          .opacity(this.animationProgress)
        } else if (this.config.type === "fade") {
          Column() {
            Text("渐入效果")
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .opacity(this.animationProgress)
          }
          .width("100%")
          .padding(16)
        } else if (this.config.type === "scale") {
          Column() {
            Text("缩放效果")
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .scale({ x: this.animationProgress, y: this.animationProgress })
          }
          .width("100%")
          .padding(16)
          .justifyContent(FlexAlign.Center)
        }
      }
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)

      Text(`动画进度: ${Math.round(this.animationProgress * 100)}%`)
        .fontSize(12)
        .fontColor("#999999")
        .padding(16)
        .textAlign(TextAlign.Center)
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}

@Component
export struct SharedElementTransition {
  @State selectedImage: string = "";
  @State showPreview: boolean = false;
  @State previewScale: number = 0;

  private images: string[] = ["", "", "", "", "", ""];

  build() {
    Column() {
      Text("共享元素过渡")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")
        .backgroundColor("#F5F5F5")

      if (!this.showPreview) {
        Grid() {
          ForEach(this.images, (img: string, index: number) => {
            GridItem() {
              Image(img)
                .width("100%")
                .height(120)
                .objectFit(ImageFit.Cover)
                .borderRadius(8)
                .onClick(() => {
                  this.selectedImage = img;
                  this.showPreview = true;
                  this.animateIn();
                })
            }
          }, (img: string, index: number) => `${img}_${index}`)
        }
        .columnsTemplate("1fr 1fr 1fr")
        .rowsGap(8)
        .columnsGap(8)
        .padding(16)
      } else {
        Stack() {
          Column()
            .width("100%")
            .height("100%")
            .backgroundColor("#000000")
            .onClick(() => {
              this.animateOut();
            })

          Image(this.selectedImage)
            .width(300)
            .height(300)
            .objectFit(ImageFit.Contain)
            .scale({ x: this.previewScale, y: this.previewScale })
        }
        .width("100%")
        .height("100%")
        .zIndex(100)
      }

      Text("点击图片查看过渡效果")
        .fontSize(12)
        .fontColor("#999999")
        .padding(16)
        .textAlign(TextAlign.Center)
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }

  private animateIn() {
    this.previewScale = 0;
    const duration = 400;
    const startTime = Date.now();

    const step = () => {
      const elapsed = Date.now() - startTime;
      const progress = Math.min(elapsed / duration, 1);
      this.previewScale = progress;
      if (progress < 1) {
        setTimeout(step, 16);
      }
    };
    step();
  }

  private animateOut() {
    const duration = 300;
    const startScale = this.previewScale;
    const startTime = Date.now();

    const step = () => {
      const elapsed = Date.now() - startTime;
      const progress = Math.min(elapsed / duration, 1);
      this.previewScale = startScale * (1 - progress);
      if (progress < 1) {
        setTimeout(step, 16);
      } else {
        this.showPreview = false;
      }
    };
    step();
  }
}
