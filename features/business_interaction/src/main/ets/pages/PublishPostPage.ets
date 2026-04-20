import router from '@ohos.router';

@Entry
@Component
struct PublishPostPage {
  @State postContent: string = '';
  @State selectedImages: string[] = [];
  @State isPublishing: boolean = false;

  build() {
    Column() {
      Row() {
        Text('取消')
          .fontSize(16)
          .fontColor('#666666')
          .onClick(() => { router.back(); })
        Blank()
        Text('发布动态')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        Blank()
        Button('发布')
          .type(ButtonType.Normal)
          .backgroundColor(this.postContent.length > 0 ? '#FF6B35' : '#CCCCCC')
          .fontColor(this.postContent.length > 0 ? '#FFFFFF' : '#999999')
          .fontSize(14)
          .borderRadius(16)
          .enabled(this.postContent.length > 0)
          .onClick(() => {
            this.publishPost();
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      TextArea({ text: this.postContent, placeholder: '分享你的想法...' })
        .width('100%')
        .height(150)
        .margin({ bottom: 16 })
        .onChange((value: string) => {
          this.postContent = value;
        })

      Text('添加图片')
        .fontSize(14)
        .fontColor('#666666')
        .alignSelf(ItemAlign.Start)
        .margin({ bottom: 8 })

      Grid() {
        GridItem() {
          Column() {
            Text('+')
              .fontSize(32)
              .fontColor('#CCCCCC')
            Text('添加')
              .fontSize(12)
              .fontColor('#999999')
          }
          .width(80)
          .height(80)
          .backgroundColor('#F5F5F5')
          .borderRadius(8)
          .justifyContent(FlexAlign.Center)
          .border({ width: 1, color: '#E0E0E0', style: BorderStyle.Dashed })
        }
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
      .rowsGap(8)
      .columnsGap(8)

      Blank()

      if (this.isPublishing) {
        Row() {
          LoadingProgress()
            .width(20)
            .height(20)
          Text('发布中...')
            .fontSize(14)
            .fontColor('#666666')
            .margin({ left: 8 })
        }
        .justifyContent(FlexAlign.Center)
        .padding({ bottom: 20 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }

  publishPost() {
    this.isPublishing = true;
    setTimeout(() => {
      this.isPublishing = false;
      router.back();
    }, 1500);
  }
}
