interface VideoProgram {
  id: number;
  title: string;
  duration: string;
  views: number;
}

@Component
export struct VideoProgramBuilder {
  @Prop programs: VideoProgram[] = [];

  build() {
    List({ space: 8 }) {
      ForEach(this.programs, (program: VideoProgram) => {
        ListItem() {
          Row() {
            Column()
              .width(120)
              .height(70)
              .backgroundColor('#333333')
              .borderRadius(4)
            Text(program.title)
              .fontSize(14)
              .margin({ left: 8 })
              .layoutWeight(1)
            Text(program.duration)
              .fontSize(12)
              .fontColor('#999999')
          }
          .width('100%')
          .padding(8)
        }
      })
    }
    .width('100%')
  }
}
