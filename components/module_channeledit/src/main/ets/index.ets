/**
 * 频道编辑组件
 * 用于管理新闻频道排序和可见性
 */

export interface Channel {
  id: string;
  name: string;
  icon?: string;
  isPinned: boolean;
  isVisible: boolean;
}

@Component
export struct ChannelItem {
  @Prop channel: Channel = { id: "", name: "", isPinned: false, isVisible: true };
  @State isEditing: boolean = false;
  onToggleVisible?: (id: string) => void;
  onTogglePin?: (id: string) => void;

  build() {
    Row() {
      Column() {
        if (this.channel.icon) {
          Image(this.channel.icon)
            .width(32)
            .height(32)
            .borderRadius(16)
        }
        Text(this.channel.name)
          .fontSize(14)
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Center)

      if (this.isEditing) {
        if (this.channel.isPinned) {
          Text("📌")
            .fontSize(18)
            .margin({ left: 8 })
        } else {
          Row() {
            Text("👁")
              .fontSize(18)
              .onClick(() => {
                if (this.onToggleVisible) {
                  this.onToggleVisible(this.channel.id);
                }
              })
            Text("📌")
              .fontSize(18)
              .margin({ left: 8 })
              .onClick(() => {
                if (this.onTogglePin) {
                  this.onTogglePin(this.channel.id);
                }
              })
          }
          .margin({ left: 8 })
        }
      }
    }
    .padding({ left: 12, right: 12, top: 8, bottom: 8 })
    .margin(4)
    .backgroundColor(this.channel.isVisible ? "#F5F5F5" : "#EEEEEE")
    .borderRadius(8)
  }
}

@Component
export struct ChannelEditPanel {
  @State channels: Channel[] = [
    { id: "c1", name: "推荐", isPinned: true, isVisible: true },
    { id: "c2", name: "热点", isPinned: true, isVisible: true },
    { id: "c3", name: "科技", isPinned: false, isVisible: true },
    { id: "c4", name: "财经", isPinned: false, isVisible: true },
    { id: "c5", name: "体育", isPinned: false, isVisible: true },
    { id: "c6", name: "娱乐", isPinned: false, isVisible: true },
    { id: "c7", name: "军事", isPinned: false, isVisible: false },
    { id: "c8", name: "国际", isPinned: false, isVisible: true },
    { id: "c9", name: "健康", isPinned: false, isVisible: false },
    { id: "c10", name: "教育", isPinned: false, isVisible: true }
  ];
  @State isEditing: boolean = false;
  @State myChannels: Channel[] = [];
  @State moreChannels: Channel[] = [];

  aboutToAppear() {
    this.myChannels = this.channels.filter(c => c.isVisible);
    this.moreChannels = this.channels.filter(c => !c.isVisible);
  }

  build() {
    Column() {
      Row() {
        Text("频道管理")
          .fontSize(20)
          .fontWeight(FontWeight.Bold)

        Blank()

        Button(this.isEditing ? "完成" : "编辑")
          .fontSize(14)
          .backgroundColor(Color.Transparent)
          .fontColor("#007DFF")
          .onClick(() => {
            this.isEditing = !this.isEditing;
          })
      }
      .width("100%")
      .padding(16)

      Text("我的频道")
        .fontSize(14)
        .fontColor("#666666")
        .padding({ left: 16, top: 8, bottom: 4 })
        .width("100%")

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.myChannels, (channel: Channel) => {
          ChannelItem({
            channel: channel,
            isEditing: this.isEditing,
            onToggleVisible: (id: string) => {
              const ch = this.channels.find(c => c.id === id);
              if (ch) {
                ch.isVisible = false;
                this.myChannels = this.channels.filter(c => c.isVisible);
                this.moreChannels = this.channels.filter(c => !c.isVisible);
              }
            },
            onTogglePin: (id: string) => {
              const ch = this.channels.find(c => c.id === id);
              if (ch) {
                ch.isPinned = true;
              }
            }
          })
        }, (channel: Channel) => channel.id)
      }
      .padding({ left: 8, right: 8 })

      Divider().margin({ top: 16, bottom: 8 })

      Text("更多频道")
        .fontSize(14)
        .fontColor("#666666")
        .padding({ left: 16, bottom: 4 })
        .width("100%")

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.moreChannels, (channel: Channel) => {
          ChannelItem({
            channel: channel,
            isEditing: this.isEditing,
            onToggleVisible: (id: string) => {
              const ch = this.channels.find(c => c.id === id);
              if (ch) {
                ch.isVisible = true;
                this.myChannels = this.channels.filter(c => c.isVisible);
                this.moreChannels = this.channels.filter(c => !c.isVisible);
              }
            }
          })
        }, (channel: Channel) => channel.id)
      }
      .padding({ left: 8, right: 8 })
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
