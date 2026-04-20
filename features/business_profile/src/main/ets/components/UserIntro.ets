@Component
export struct UserIntro {
  @State intro: string = '这是一个创作者的个人简介页面。在这里可以看到创作者的动态和更新。';

  build() {
    Column() {
      Text(this.intro)
        .fontSize(15)
        .lineHeight(24)
        .padding(16)
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }
}
