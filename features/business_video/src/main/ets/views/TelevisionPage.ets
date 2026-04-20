@Component
export struct TelevisionPageView {
  @State channels: Channel[] = [
    { id: 1, name: 'CCTV-1', program: '新闻联播' },
    { id: 2, name: 'CCTV-2', program: '财经新闻' },
    { id: 3, name: 'CCTV-3', program: '综艺节目' },
    { id: 4, name: 'CCTV-5', program: '体育赛事' },
    { id: 5, name: '湖南卫视', program: '快乐大本营' }
  ];

  build() {
    List({ space: 8 }) {
      ForEach(this.channels, (channel: Channel) => {
        ListItem() {
          Row() {
            Text(channel.name)
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .width(80)
            Text(channel.program)
              .fontSize(14)
              .margin({ left: 12 })
          }
          .width('100%')
          .padding(12)
          .backgroundColor('#FFFFFF')
          .borderRadius(8)
        }
      })
    }
    .width('100%')
    .padding({ left: 12, right: 12 })
  }
}

interface Channel {
  id: number;
  name: string;
  program: string;
}
