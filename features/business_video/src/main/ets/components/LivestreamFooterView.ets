@Component
export struct LivestreamFooterView {
  @State inputText: string = '';
  onSend?: (text: string) => void;

  build() {
    Row() {
      TextInput({ text: this.inputText, placeholder: '说点什么...' })
        .layoutWeight(1)
        .height(36)
        .backgroundColor('rgba(255,255,255,0.2)')
        .borderRadius(18)
        .fontColor('#FFFFFF')
        .placeholderColor('#999999')
        .onChange((value: string) => { this.inputText = value; })

      Button('发送')
        .type(ButtonType.Normal)
        .backgroundColor('#FF6B35')
        .borderRadius(18)
        .height(36)
        .margin({ left: 8 })
        .onClick(() => {
          if (this.inputText.length > 0 && this.onSend) {
            this.onSend(this.inputText);
            this.inputText = '';
          }
        })
    }
    .width('100%')
    .padding({ left: 12, right: 12, top: 8, bottom: 8 })
  }
}
