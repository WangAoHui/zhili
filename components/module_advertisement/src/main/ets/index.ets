/**
 * 广告卡片组件
 * 用于展示新闻应用中的广告内容
 */

export interface AdCardData {
  id: string;
  title: string;
  imageUrl: string;
  linkUrl: string;
  expireTime: number;
  isClosed: boolean;
}

@Component
export struct AdCard {
  @State adData: AdCardData = {
    id: "ad_001",
    title: "热点新闻推荐",
    imageUrl: "",
    linkUrl: "",
    expireTime: Date.now() + 86400000,
    isClosed: false
  };

  @State private isVisible: boolean = true;

  build() {
    if (this.isVisible) {
      Stack({ alignContent: Alignment.TopEnd }) {
        Column() {
          Image(this.adData.imageUrl)
            .width("100%")
            .height(180)
            .objectFit(ImageFit.Cover)
            .borderRadius(8)

          Text(this.adData.title)
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .margin({ top: 8 })

          Text("广告")
            .fontSize(10)
            .fontColor(Color.Gray)
            .margin({ top: 4 })
        }
        .width("100%")
        .padding(12)
        .backgroundColor(Color.White)
        .borderRadius(8)
        .shadow({ radius: 8, color: "#1A000000", offsetY: 4 })

        Button("×")
          .width(24)
          .height(24)
          .fontSize(12)
          .backgroundColor("#33000000")
          .fontColor(Color.White)
          .onClick(() => {
            this.isVisible = false;
          })
      }
      .width("100%")
      .padding({ left: 12, right: 12, bottom: 8 })
      .animation({ duration: 300 })
    }
  }
}

@Component
export struct AdCardList {
  @State adList: AdCardData[] = [];
  private adLoadCallback?: (ads: AdCardData[]) => void;

  aboutToAppear() {
    this.loadAds();
  }

  private loadAds() {
    this.adList = [
      {
        id: "ad_001",
        title: "今日热点新闻",
        imageUrl: "",
        linkUrl: "https://example.com/news",
        expireTime: Date.now() + 86400000,
        isClosed: false
      },
      {
        id: "ad_002",
        title: "精选内容推荐",
        imageUrl: "",
        linkUrl: "https://example.com/featured",
        expireTime: Date.now() + 86400000,
        isClosed: false
      }
    ];
    if (this.adLoadCallback) {
      this.adLoadCallback(this.adList);
    }
  }

  build() {
    List() {
      ForEach(this.adList.filter(ad => !ad.isClosed), (ad: AdCardData) => {
        ListItem() {
          AdCard({ adData: ad })
        }
      }, (ad: AdCardData) => ad.id)
    }
    .width("100%")
    .scrollBar(BarState.Off)
  }
}
