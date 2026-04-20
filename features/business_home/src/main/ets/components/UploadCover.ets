@Component
export struct UploadCover {
  @State coverUrl: string = '';
  @State isUploading: boolean = false;
  onCoverSelected?: (url: string) => void;

  build() {
    Column() {
      if (this.coverUrl) {
        Stack() {
          Image(this.coverUrl)
            .width('100%')
            .height(160)
            .objectFit(ImageFit.Cover)
            .borderRadius(8)

          Button('更换封面')
            .type(ButtonType.Normal)
            .backgroundColor('rgba(0,0,0,0.6)')
            .fontColor('#FFFFFF')
            .fontSize(14)
            .borderRadius(16)
            .onClick(() => {
              this.selectCover();
            })
        }
        .width('100%')
        .height(160)
      } else {
        Column() {
          Text('📷')
            .fontSize(40)
            .margin({ bottom: 8 })
          Text('点击上传封面')
            .fontSize(14)
            .fontColor('#999999')
        }
        .width('100%')
        .height(160)
        .backgroundColor('#F5F5F5')
        .borderRadius(8)
        .justifyContent(FlexAlign.Center)
        .border({ width: 1, color: '#E0E0E0', style: BorderStyle.Dashed })
        .onClick(() => {
          this.selectCover();
        })
      }
    }
    .width('100%')
  }

  selectCover() {
    this.isUploading = true;
    setTimeout(() => {
      this.coverUrl = 'mock_cover_url_' + Date.now();
      this.isUploading = false;
      if (this.onCoverSelected) {
        this.onCoverSelected(this.coverUrl);
      }
    }, 1000);
  }
}
