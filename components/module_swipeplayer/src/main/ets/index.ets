/**
 * 视频滑动播放组件
 * 用于全屏滑动播放新闻视频，类似短视频体验
 */

export interface VideoItem {
  id: string;
  title: string;
  videoUrl: string;
  coverUrl: string;
  author: string;
  authorAvatar: string;
  description: string;
  likeCount: number;
  commentCount: number;
  shareCount: number;
  duration: number;
  tags: string[];
}

@Component
export struct VideoPlayerView {
  @State video: VideoItem = {
    id: "",
    title: "",
    videoUrl: "",
    coverUrl: "",
    author: "",
    authorAvatar: "",
    description: "",
    likeCount: 0,
    commentCount: 0,
    shareCount: 0,
    duration: 0,
    tags: []
  };

  @State isPlaying: boolean = true;
  @State showControls: boolean = false;
  @State isLiked: boolean = false;
  @State progress: number = 0;

  build() {
    Stack() {
      Image(this.video.coverUrl)
        .width("100%")
        .height("100%")
        .objectFit(ImageFit.Cover)

      if (!this.isPlaying) {
        Text("▶")
          .fontSize(64)
          .fontColor("#FFFFFF")
          .opacity(0.8)
          .onClick(() => {
            this.isPlaying = true;
          })
      }

      Column() {
        Column() {
          Text(this.video.description)
            .fontSize(16)
            .fontColor(Color.White)
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .margin({ bottom: 8 })

          Text(this.video.title)
            .fontSize(14)
            .fontColor("#CCCCCC")
            .maxLines(1)

          if (this.video.tags.length > 0) {
            Row() {
              ForEach(this.video.tags, (tag: string) => {
                Text(`#${tag}`)
                  .fontSize(12)
                  .fontColor("#4FC3F7")
                  .margin({ right: 8 })
              }, (tag: string) => tag)
            }
            .margin({ top: 8 })
          }
        }
        .alignItems(HorizontalAlign.Start)
        .width("70%")
        .padding({ left: 16 })

        Blank()

        Row() {
          Image(this.video.authorAvatar)
            .width(40)
            .height(40)
            .borderRadius(20)

          Text(this.video.author)
            .fontSize(14)
            .fontColor(Color.White)
            .margin({ left: 8 })

          Button("+ 关注")
            .fontSize(12)
            .height(28)
            .margin({ left: 8 })
        }
        .padding({ left: 16, bottom: 16 })
      }
      .width("100%")
      .height("100%")
      .justifyContent(FlexAlign.End)

      Column() {
        Blank()

        Column() {
          Column() {
            Text(this.isLiked ? "❤️" : "🤍")
              .fontSize(32)
              .onClick(() => {
                this.isLiked = !this.isLiked;
              })
            Text(`${this.isLiked ? this.video.likeCount + 1 : this.video.likeCount}`)
              .fontSize(12)
              .fontColor(Color.White)
              .margin({ top: 4 })
          }

          Column() {
            Text("💬")
              .fontSize(32)
            Text(`${this.video.commentCount}`)
              .fontSize(12)
              .fontColor(Color.White)
              .margin({ top: 4 })
          }
          .margin({ top: 24 })

          Column() {
            Text("↗️")
              .fontSize(32)
            Text(`${this.video.shareCount}`)
              .fontSize(12)
              .fontColor(Color.White)
              .margin({ top: 4 })
          }
          .margin({ top: 24 })
        }
        .width("60")
        .padding({ right: 8 })
      }
      .width("100%")
      .height("100%")
      .justifyContent(FlexAlign.End)
      .alignItems(HorizontalAlign.End)
    }
    .width("100%")
    .height("100%")
    .onClick(() => {
      this.showControls = !this.showControls;
      if (this.showControls) {
        setTimeout(() => {
          this.showControls = false;
        }, 3000);
      }
    })
  }
}

@Component
export struct SwipeVideoPlayer {
  @State videos: VideoItem[] = [];
  @State currentIndex: number = 0;

  aboutToAppear() {
    this.videos = [
      {
        id: "v1",
        title: "今日新闻速递",
        videoUrl: "",
        coverUrl: "",
        author: "新闻频道",
        authorAvatar: "",
        description: "今日重大新闻回顾，带你了解最新时事动态",
        likeCount: 1234,
        commentCount: 89,
        shareCount: 45,
        duration: 60,
        tags: ["新闻", "热点"]
      },
      {
        id: "v2",
        title: "科技前沿报道",
        videoUrl: "",
        coverUrl: "",
        author: "科技频道",
        authorAvatar: "",
        description: "AI技术最新突破，改变生活的无限可能",
        likeCount: 2345,
        commentCount: 156,
        shareCount: 89,
        duration: 90,
        tags: ["科技", "AI"]
      },
      {
        id: "v3",
        title: "体育赛事集锦",
        videoUrl: "",
        coverUrl: "",
        author: "体育频道",
        authorAvatar: "",
        description: "精彩进球瞬间，不容错过的体育盛宴",
        likeCount: 3456,
        commentCount: 234,
        shareCount: 123,
        duration: 45,
        tags: ["体育", "精彩"]
      }
    ];
  }

  build() {
    Column() {
      Swiper() {
        ForEach(this.videos, (video: VideoItem) => {
          VideoPlayerView({ video: video })
        }, (video: VideoItem) => video.id)
      }
      .width("100%")
      .height("100%")
      .vertical(true)
      .indicator(false)
      .loop(true)
      .onChange((index: number) => {
        this.currentIndex = index;
        console.info(`Current video: ${index}`);
      })
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#000000")
  }
}
