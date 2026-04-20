/**
 * 应用内设置组件
 * 用于管理应用各项设置
 */

export interface SettingItem {
  id: string;
  title: string;
  subtitle?: string;
  icon?: string;
  type: "toggle" | "switch" | "nav" | "select";
  value?: boolean | string;
  enabled?: boolean;
}

@Component
export struct SettingItemView {
  @Prop item: SettingItem = { id: "", title: "", type: "nav" };
  @State toggleValue: boolean = false;
  onToggle?: (value: boolean) => void;
  onClick?: () => void;

  build() {
    Row() {
      if (this.item.icon) {
        Image(this.item.icon)
          .width(24)
          .height(24)
          .margin({ right: 12 })
      }

      Column() {
        Text(this.item.title)
          .fontSize(16)
          .fontColor("#1A1A1A")
        if (this.item.subtitle) {
          Text(this.item.subtitle)
            .fontSize(12)
            .fontColor("#999999")
            .margin({ top: 2 })
        }
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      if (this.item.type === "toggle") {
        Toggle({ type: ToggleType.Switch, isOn: this.toggleValue })
          .selectedColor("#007DFF")
          .onChange((isOn: boolean) => {
            this.toggleValue = isOn;
            if (this.onToggle) {
              this.onToggle(isOn);
            }
          })
      } else if (this.item.type === "nav") {
        Text(">")
          .fontSize(16)
          .fontColor("#CCCCCC")
      }
    }
    .width("100%")
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor(Color.White)
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
  }
}

@Component
export struct SettingsPanel {
  @State settings: SettingItem[] = [
    { id: "night_mode", title: "夜间模式", type: "toggle", value: false },
    { id: "notification", title: "消息推送", type: "toggle", value: true },
    { id: "auto_play", title: "自动播放视频", type: "toggle", value: true },
    { id: "cache", title: "清除缓存", subtitle: "已缓存 128MB", type: "nav" },
    { id: "about", title: "关于我们", type: "nav" },
    { id: "privacy", title: "隐私政策", type: "nav" }
  ];

  build() {
    Column() {
      Text("设置")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")
        .backgroundColor("#F5F5F5")

      List() {
        ForEach(this.settings, (item: SettingItem) => {
          ListItem() {
            SettingItemView({
              item: item,
              onToggle: (val: boolean) => {
                console.info(`Setting ${item.id} toggled: ${val}`);
              }
            })
          }
        }, (item: SettingItem) => item.id)
      }
      .width("100%")
      .layoutWeight(1)
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#F5F5F5")
  }
}
