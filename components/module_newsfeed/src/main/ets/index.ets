/**
 * 动态卡片组件
 * 用于展示新闻feed流中的各种卡片
 */

export interface FeedItem {
  id: string;
  type: "article" | "video" | "image" | "text" | "link";
  title: string;
  summary: string;
  coverUrl: string;
  imageUrls: string[];
  author: string;
  authorAvatar: string;
  source: string;
  publishTime: number;
  likeCount: number;
  commentCount: number;
  shareCount: number;
  isLiked: boolean;
  isCollected: boolean;
  tags: string[];
}

@Component
export struct FeedCard {
  @State item: FeedItem = {
    id: "",
    type: "article",
    title: "",
    summary: "",
    coverUrl: "",
    imageUrls: [],
    author: "",
    authorAvatar: "",
    source: "",
    publishTime: 0,
    likeCount: 0,
    commentCount: 0,
    shareCount: 0,
    isLiked: false,
    isCollected: false,
    tags: []
  };

  onLike?: (id: string) => void;
  onCollect?: (id: string) => void;
  onShare?: (id: string) => void;

  build() {
    Column() {
      Row() {
        Row() {
          Image(this.item.authorAvatar)
            .width(32)
            .height(32)
            .borderRadius(16)
            .margin({ right: 8 })

          Column() {
            Text(this.item.author)
              .fontSize(14)
              .fontWeight(FontWeight.Medium)

            Text(this.item.source)
              .fontSize(12)
              .fontColor("#999999")
          }
          .alignItems(HorizontalAlign.Start)
        }
        .layoutWeight(1)

        Text(this.formatTime(this.item.publishTime))
          .fontSize(12)
          .fontColor("#999999")

        Text("...")
          .fontSize(18)
          .fontColor("#999999")
          .padding({ left: 12 })
      }
      .width("100%")
      .padding({ top: 12, left: 12, right: 12 })

      Text(this.item.title)
        .fontSize(17)
        .fontWeight(FontWeight.Medium)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .padding({ left: 12, right: 12, top: 8 })

      if (this.item.type === "video") {
        Stack() {
          Image(this.item.coverUrl)
            .width("100%")
            .height(180)
            .objectFit(ImageFit.Cover)
            .margin({ top: 8 })

          Text("▶")
            .fontSize(48)
            .fontColor("#FFFFFF")
            .opacity(0.8)
        }
      } else if (this.item.imageUrls.length === 1) {
        Row() {
          Text(this.item.summary)
            .fontSize(14)
            .fontColor("#666666")
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .layoutWeight(1)
            .margin({ right: 12 })

          Image(this.item.imageUrls[0])
            .width(120)
            .height(80)
            .objectFit(ImageFit.Cover)
            .borderRadius(4)
        }
        .padding({ left: 12, right: 12, top: 8 })
      } else if (this.item.imageUrls.length === 3) {
        Row() {
          ForEach(this.item.imageUrls, (url: string) => {
            Image(url)
              .width("31%")
              .height(100)
              .objectFit(ImageFit.Cover)
              .borderRadius(4)
              .margin({ right: 8 })
          }, (url: string) => url)
        }
        .padding({ left: 12, right: 12, top: 8 })
      } else if (this.item.summary) {
        Text(this.item.summary)
          .fontSize(14)
          .fontColor("#666666")
          .maxLines(3)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .padding({ left: 12, right: 12, top: 8 })
      }

      if (this.item.tags.length > 0) {
        Row() {
          ForEach(this.item.tags, (tag: string) => {
            Text(`#${tag}`)
              .fontSize(12)
              .fontColor("#007DFF")
              .margin({ right: 8 })
          }, (tag: string) => tag)
        }
        .padding({ left: 12, right: 12, top: 8 })
      }

      Row() {
        Row() {
          Text(this.item.isLiked ? "❤️" : "🤍")
            .fontSize(16)
            .margin({ right: 4 })
            .onClick(() => {
              this.item.isLiked = !this.item.isLiked;
              this.item.likeCount += this.item.isLiked ? 1 : -1;
              if (this.onLike) {
                this.onLike(this.item.id);
              }
            })
          Text(`${this.item.likeCount}`)
            .fontSize(12)
            .fontColor("#666666")
        }

        Row() {
          Text("💬")
            .fontSize(16)
            .margin({ right: 4 })
          Text(`${this.item.commentCount}`)
            .fontSize(12)
            .fontColor("#666666")
        }
        .margin({ left: 32 })

        Row() {
          Text("↗️")
            .fontSize(16)
            .margin({ right: 4 })
          Text(`${this.item.shareCount}`)
            .fontSize(12)
            .fontColor("#666666")
        }
        .margin({ left: 32 })

        Blank()

        Text(this.item.isCollected ? "⭐" : "☆")
          .fontSize(16)
          .onClick(() => {
            this.item.isCollected = !this.item.isCollected;
            if (this.onCollect) {
              this.onCollect(this.item.id);
            }
          })
      }
      .width("100%")
      .padding({ left: 12, right: 12, bottom: 12 })

      Divider().margin({ top: 0 })
    }
    .width("100%")
    .backgroundColor(Color.White)
  }

  private formatTime(timestamp: number): string {
    const now = Date.now();
    const diff = now - timestamp;
    if (diff < 3600000) return `${Math.floor(diff / 60000)}分钟前`;
    if (diff < 86400000) return `${Math.floor(diff / 3600000)}小时前`;
    return `${Math.floor(diff / 86400000)}天前`;
  }
}

@Component
export struct FeedList {
  @State feedItems: FeedItem[] = [];

  aboutToAppear() {
    this.feedItems = [
      {
        id: "feed_001",
        type: "article",
        title: "科技巨头发布最新AI模型，性能大幅提升",
        summary: "该模型在多项基准测试中表现优异，有望推动AI技术在更多领域的应用...",
        coverUrl: "",
        imageUrls: ["", "", ""],
        author: "科技频道",
        authorAvatar: "",
        source: "科技日报",
        publishTime: Date.now() - 3600000,
        likeCount: 234,
        commentCount: 45,
        shareCount: 12,
        isLiked: false,
        isCollected: false,
        tags: ["AI", "科技"]
      },
      {
        id: "feed_002",
        type: "video",
        title: "直击现场：重大新闻发布会",
        summary: "",
        coverUrl: "",
        imageUrls: [],
        author: "新闻直播间",
        authorAvatar: "",
        source: "央视新闻",
        publishTime: Date.now() - 7200000,
        likeCount: 567,
        commentCount: 89,
        shareCount: 34,
        isLiked: true,
        isCollected: false,
        tags: ["直播"]
      }
    ];
  }

  build() {
    Column() {
      Text("资讯")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")
        .backgroundColor("#F5F5F5")

      List() {
        ForEach(this.feedItems, (item: FeedItem) => {
          ListItem() {
            FeedCard({
              item: item,
              onLike: (id: string) => console.info(`Like: ${id}`),
              onCollect: (id: string) => console.info(`Collect: ${id}`)
            })
          }
        }, (item: FeedItem) => item.id)
      }
      .width("100%")
      .layoutWeight(1)
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#F5F5F5")
  }
}
