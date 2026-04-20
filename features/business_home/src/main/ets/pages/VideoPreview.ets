import router from '@ohos.router';

@Entry
@Component
struct VideoPreview {
  @State videoTitle: string = '';
  @State videoDescription: string = '';
  @State isUploading: boolean = false;
  @State uploadProgress: number = 0;

  build() {
    Column() {
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Text('视频预览')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      // Video placeholder
      Stack() {
        Rect()
          .width('100%')
          .height(200)
          .fill('#333333')
          .borderRadius(8)

        Text('🎬')
          .fontSize(48)
      }
      .width('100%')
      .height(200)
      .margin({ bottom: 16 })

      Column() {
        TextInput({ text: this.videoTitle, placeholder: '视频标题' })
          .width('100%')
          .height(44)
          .backgroundColor('#F5F5F5')
          .borderRadius(8)
          .margin({ bottom: 12 })
          .onChange((value: string) => { this.videoTitle = value; })

        TextArea({ text: this.videoDescription, placeholder: '视频描述...' })
          .width('100%')
          .height(100)
          .backgroundColor('#F5F5F5')
          .borderRadius(8)
          .margin({ bottom: 16 })
          .onChange((value: string) => { this.videoDescription = value; })

        if (this.isUploading) {
          Column() {
            Progress({ value: this.uploadProgress, total: 100, type: ProgressType.Linear })
              .width('100%')
              .height(8)
              .margin({ bottom: 8 })
            Text('上传中 ' + this.uploadProgress + '%')
              .fontSize(14)
              .fontColor('#666666')
          }
          .margin({ bottom: 16 })
        }

        Button('发布视频')
          .width('100%')
          .height(44)
          .backgroundColor('#FF6B35')
          .borderRadius(22)
          .onClick(() => {
            this.isUploading = true;
            this.uploadProgress = 0;
            const timer = setInterval(() => {
              this.uploadProgress += 10;
              if (this.uploadProgress >= 100) {
                clearInterval(timer);
                this.isUploading = false;
                router.back();
              }
            }, 300);
          })
      }
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}
