@Component
export struct TelevisionLikeView {
  @State programs: TVProgram[] = [
    { id: 1, name: '新闻联播', time: '19:00', channel: 'CCTV-1' },
    { id: 2, name: '焦点访谈', time: '19:38', channel: 'CCTV-1' },
    { id: 3, name: '今日说法', time: '12:35', channel: 'CCTV-1' }
  ];

  build() {
    List({ space: 8 }) {
      ForEach(this.programs, (program: TVProgram) => {
        ListItem() {
          Row() {
            Text(program.time)
              .fontSize(14)
              .fontWeight(FontWeight.Bold)
              .width(50)
            Text(program.name)
              .fontSize(14)
              .margin({ left: 12 })
            Blank()
            Text(program.channel)
              .fontSize(12)
              .fontColor('#999999')
          }
          .width('100%')
          .padding(12)
          .backgroundColor('#FFFFFF')
          .borderRadius(8)
        }
      })
    }
    .width('100%')
  }
}

interface TVProgram {
  id: number;
  name: string;
  time: string;
  channel: string;
}
