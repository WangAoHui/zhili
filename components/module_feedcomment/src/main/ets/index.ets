/**
 * 评论组件
 * 用于展示和提交新闻评论
 */

export interface CommentData {
  id: string;
  userId: string;
  userName: string;
  userAvatar: string;
  content: string;
  likeCount: number;
  replyCount: number;
  timestamp: number;
  isLiked: boolean;
  replies?: CommentData[];
}

@Component
export struct CommentItem {
  @State comment: CommentData = {
    id: "",
    userId: "",
    userName: "",
    userAvatar: "",
    content: "",
    likeCount: 0,
    replyCount: 0,
    timestamp: 0,
    isLiked: false
  };

  @State showReplies: boolean = false;

  onLike?: (id: string) => void;
  onReply?: (id: string) => void;

  build() {
    Column() {
      Row() {
        Image(this.comment.userAvatar)
          .width(36)
          .height(36)
          .borderRadius(18)
          .margin({ right: 12 })

        Column() {
          Row() {
            Text(this.comment.userName)
              .fontSize(14)
              .fontWeight(FontWeight.Medium)

            Text(this.formatTime(this.comment.timestamp))
              .fontSize(12)
              .fontColor("#999999")
              .margin({ left: 12 })
          }
          .width("100%")

          Text(this.comment.content)
            .fontSize(14)
            .lineHeight(22)
            .margin({ top: 4 })

          Row() {
            Row() {
              Text(this.comment.isLiked ? "❤️" : "🤍")
                .fontSize(14)
                .margin({ right: 4 })
                .onClick(() => {
                  if (this.onLike) {
                    this.onLike(this.comment.id);
                  }
                  this.comment.isLiked = !this.comment.isLiked;
                  this.comment.likeCount += this.comment.isLiked ? 1 : -1;
                })
              Text(`${this.comment.likeCount}`)
                .fontSize(12)
                .fontColor("#666666")
            }
            .margin({ right: 24 })

            Row() {
              Text("💬")
                .fontSize(14)
                .margin({ right: 4 })
                .onClick(() => {
                  if (this.onReply) {
                    this.onReply(this.comment.id);
                  }
                })
              Text(`${this.comment.replyCount}`)
                .fontSize(12)
                .fontColor("#666666")
            }
          }
          .margin({ top: 8 })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width("100%")
      .padding({ top: 12, bottom: 12 })

      if (this.comment.replies && this.comment.replies.length > 0) {
        Column() {
          Text(this.showReplies ? "收起回复" : "展开回复")
            .fontSize(13)
            .fontColor("#007DFF")
            .onClick(() => {
              this.showReplies = !this.showReplies;
            })

          if (this.showReplies) {
            ForEach(this.comment.replies, (reply: CommentData) => {
              CommentItem({ comment: reply })
            }, (reply: CommentData) => reply.id)
          }
        }
        .padding({ left: 48, top: 8, bottom: 8 })
        .backgroundColor("#F8F8F8")
        .borderRadius(8)
      }

      Divider().margin({ top: 8 })
    }
    .width("100%")
    .padding({ left: 12, right: 12 })
  }

  private formatTime(timestamp: number): string {
    const now = Date.now();
    const diff = now - timestamp;
    if (diff < 60000) return "刚刚";
    if (diff < 3600000) return `${Math.floor(diff / 60000)}分钟前`;
    if (diff < 86400000) return `${Math.floor(diff / 3600000)}小时前`;
    return `${Math.floor(diff / 86400000)}天前`;
  }
}

@Component
export struct CommentSection {
  @State comments: CommentData[] = [];
  @State newComment: string = "";
  @State showInput: boolean = false;

  aboutToAppear() {
    this.loadComments();
  }

  private loadComments() {
    this.comments = [
      {
        id: "c1",
        userId: "u1",
        userName: "张三",
        userAvatar: "",
        content: "这是一条很有价值的新闻，感谢分享！",
        likeCount: 24,
        replyCount: 2,
        timestamp: Date.now() - 3600000,
        isLiked: false,
        replies: [
          {
            id: "c1r1",
            userId: "u2",
            userName: "李四",
            userAvatar: "",
            content: "同意，确实很有意义",
            likeCount: 5,
            replyCount: 0,
            timestamp: Date.now() - 1800000,
            isLiked: false
          }
        ]
      },
      {
        id: "c2",
        userId: "u3",
        userName: "王五",
        userAvatar: "",
        content: "希望能有更多类似的深度报道",
        likeCount: 12,
        replyCount: 0,
        timestamp: Date.now() - 7200000,
        isLiked: false
      }
    ];
  }

  build() {
    Column() {
      Row() {
        Text(`评论 (${this.comments.length})`)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)

        Blank()

        Button("写评论")
          .fontSize(12)
          .height(28)
          .onClick(() => {
            this.showInput = true;
          })
      }
      .width("100%")
      .padding(12)
      .backgroundColor("#F5F5F5")

      List() {
        ForEach(this.comments, (comment: CommentData) => {
          ListItem() {
            CommentItem({
              comment: comment,
              onLike: (id: string) => {
                console.info(`Like comment: ${id}`);
              },
              onReply: (id: string) => {
                console.info(`Reply to comment: ${id}`);
              }
            })
          }
        }, (comment: CommentData) => comment.id)
      }
      .width("100%")
      .layoutWeight(1)

      if (this.showInput) {
        Row() {
          TextInput({ placeholder: "写下你的评论..." })
            .layoutWeight(1)
            .height(40)
            .margin({ right: 8 })
            .onChange((value: string) => {
              this.newComment = value;
            })

          Button("发送")
            .fontSize(14)
            .height(40)
            .onClick(() => {
              if (this.newComment.trim().length > 0) {
                this.comments.unshift({
                  id: `c_${Date.now()}`,
                  userId: "me",
                  userName: "我",
                  userAvatar: "",
                  content: this.newComment,
                  likeCount: 0,
                  replyCount: 0,
                  timestamp: Date.now(),
                  isLiked: false
                });
                this.newComment = "";
                this.showInput = false;
              }
            })
        }
        .width("100%")
        .padding(12)
        .backgroundColor(Color.White)
        .border({ width: { top: 1 }, color: "#EEEEEE" })
      }
    }
    .width("100%")
    .height("100%")
    .backgroundColor(Color.White)
  }
}
