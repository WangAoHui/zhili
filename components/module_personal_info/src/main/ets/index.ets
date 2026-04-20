/**
 * 个人信息组件
 * 用于展示和编辑用户个人信息
 */

export interface UserPersonalInfo {
  userId: string;
  nickname: string;
  avatar: string;
  bio: string;
  gender: string;
  birthday: string;
  location: string;
  level: number;
  points: number;
  followCount: number;
  followerCount: number;
  postCount: number;
}

@Component
export struct PersonalInfoCard {
  @State info: UserPersonalInfo = {
    userId: "",
    nickname: "新闻用户",
    avatar: "",
    bio: "这个人很懒，什么都没写",
    gender: "未知",
    birthday: "",
    location: "",
    level: 1,
    points: 0,
    followCount: 0,
    followerCount: 0,
    postCount: 0
  };

  onEdit?: () => void;

  build() {
    Column() {
      Row() {
        Image(this.info.avatar)
          .width(64)
          .height(64)
          .borderRadius(32)
          .margin({ right: 16 })

        Column() {
          Row() {
            Text(this.info.nickname)
              .fontSize(20)
              .fontWeight(FontWeight.Bold)

            Text(`Lv.${this.info.level}`)
              .fontSize(12)
              .fontColor("#FFD700")
              .backgroundColor("#FFF3E0")
              .padding({ left: 6, right: 6, top: 2, bottom: 2 })
              .borderRadius(4)
              .margin({ left: 8 })
          }

          Text(this.info.bio)
            .fontSize(14)
            .fontColor("#666666")
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Text("编辑资料")
          .fontSize(14)
          .fontColor("#007DFF")
          .onClick(() => {
            if (this.onEdit) {
              this.onEdit();
            }
          })
      }
      .width("100%")
      .padding(16)

      Row() {
        Column() {
          Text(`${this.info.followCount}`)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
          Text("关注")
            .fontSize(12)
            .fontColor("#999999")
            .margin({ top: 4 })
        }
        .layoutWeight(1)

        Column() {
          Text(`${this.info.followerCount}`)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
          Text("粉丝")
            .fontSize(12)
            .fontColor("#999999")
            .margin({ top: 4 })
        }
        .layoutWeight(1)

        Column() {
          Text(`${this.info.postCount}`)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
          Text("动态")
            .fontSize(12)
            .fontColor("#999999")
            .margin({ top: 4 })
        }
        .layoutWeight(1)
      }
      .width("100%")
      .padding({ left: 16, right: 16, bottom: 16 })
    }
    .backgroundColor(Color.White)
    .borderRadius(12)
    .margin(12)
  }
}

@Component
export struct ProfilePage {
  @State info: UserPersonalInfo = {
    userId: "user_001",
    nickname: "新闻用户",
    avatar: "",
    bio: "这个人很懒，什么都没写",
    gender: "未知",
    birthday: "",
    location: "",
    level: 5,
    points: 1280,
    followCount: 45,
    followerCount: 128,
    postCount: 23
  };

  build() {
    Column() {
      PersonalInfoCard({
        info: this.info,
        onEdit: () => {
          console.info("Edit profile");
        }
      })

      List() {
        ListItem() {
          this.buildMenuItem("我的收藏", "📚")
        }
        ListItem() {
          this.buildMenuItem("浏览历史", "🕐")
        }
        ListItem() {
          this.buildMenuItem("我的评论", "💬")
        }
        ListItem() {
          this.buildMenuItem("签到中心", "📅")
        }
      }
      .width("100%")
      .layoutWeight(1)
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#F5F5F5")
  }

  @Builder
  buildMenuItem(title: string, icon: string) {
    Row() {
      Text(icon)
        .fontSize(20)
        .margin({ right: 12 })

      Text(title)
        .fontSize(16)
        .layoutWeight(1)

      Text("→")
        .fontSize(16)
        .fontColor("#CCCCCC")
    }
    .width("100%")
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor(Color.White)
  }
}
