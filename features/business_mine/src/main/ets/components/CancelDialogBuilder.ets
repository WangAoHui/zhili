import promptAction from '@ohos.promptAction';

@Component
export struct CancelDialogBuilder {
  @State isShow: boolean = false;
  @Prop title: string = '确认取消';
  @Prop message: string = '确定要取消吗？';
  onConfirm?: () => void;

  build() {
    if (this.isShow) {
      Column() {
        Text(this.title)
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ bottom: 8 })
        Text(this.message)
          .fontSize(14)
          .fontColor('#666666')
          .margin({ bottom: 16 })
        Row() {
          Button('取消')
            .type(ButtonType.Normal)
            .backgroundColor('#EEEEEE')
            .fontColor('#333333')
            .layoutWeight(1)
            .margin({ right: 8 })
            .onClick(() => { this.isShow = false; })
          Button('确认')
            .type(ButtonType.Normal)
            .backgroundColor('#FF3B30')
            .fontColor('#FFFFFF')
            .layoutWeight(1)
            .margin({ left: 8 })
            .onClick(() => {
              this.isShow = false;
              if (this.onConfirm) {
                this.onConfirm();
              }
            })
        }
        .width('100%')
      }
      .padding(20)
      .backgroundColor('#FFFFFF')
      .borderRadius(12)
      .width('80%')
    }
  }

  show() {
    this.isShow = true;
  }
}
