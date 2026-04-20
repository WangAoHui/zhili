/**
 * 数字报纸组件
 * 用于展示数字版报纸内容
 */

export interface NewspaperPage {
  pageNum: number;
  title: string;
  imageUrl: string;
  date: string;
}

export interface NewspaperIssue {
  id: string;
  date: string;
  title: string;
  pages: NewspaperPage[];
}

@Component
export struct NewspaperPageView {
  @Prop page: NewspaperPage = { pageNum: 1, title: "", imageUrl: "", date: "" };

  build() {
    Column() {
      Text(this.page.title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .padding(16)

      Image(this.page.imageUrl)
        .width("100%")
        .height("100%")
        .objectFit(ImageFit.Contain)
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#FFF8E1")
  }
}

@Component
export struct DigitalNewspaper {
  @State currentIssue: NewspaperIssue = {
    id: "issue_001",
    date: "2024-01-15",
    title: "今日早报",
    pages: [
      { pageNum: 1, title: "头版头条", imageUrl: "", date: "2024-01-15" },
      { pageNum: 2, title: "国内新闻", imageUrl: "", date: "2024-01-15" },
      { pageNum: 3, title: "国际新闻", imageUrl: "", date: "2024-01-15" },
      { pageNum: 4, title: "财经报道", imageUrl: "", date: "2024-01-15" }
    ]
  };
  @State currentPageIndex: number = 0;

  build() {
    Column() {
      Row() {
        Text(this.currentIssue.date)
          .fontSize(14)
          .fontColor("#666666")
        Blank()
        Text(`第 ${this.currentPageIndex + 1}/${this.currentIssue.pages.length} 页`)
          .fontSize(14)
          .fontColor("#666666")
      }
      .width("100%")
      .padding(12)
      .backgroundColor("#FFF8E1")

      Swiper() {
        ForEach(this.currentIssue.pages, (page: NewspaperPage) => {
          NewspaperPageView({ page: page })
        }, (page: NewspaperPage) => page.pageNum.toString())
      }
      .width("100%")
      .layoutWeight(1)
      .indicator(true)
      .loop(false)
      .onChange((index: number) => {
        this.currentPageIndex = index;
      })

      Row() {
        Button("上一页")
          .fontSize(14)
          .enabled(this.currentPageIndex > 0)
          .onClick(() => {
            if (this.currentPageIndex > 0) {
              this.currentPageIndex--;
            }
          })

        Blank()

        Button("下一页")
          .fontSize(14)
          .enabled(this.currentPageIndex < this.currentIssue.pages.length - 1)
          .onClick(() => {
            if (this.currentPageIndex < this.currentIssue.pages.length - 1) {
              this.currentPageIndex++;
            }
          })
      }
      .width("100%")
      .padding(12)
      .backgroundColor("#FFF8E1")
    }
    .width("100%")
    .height("100%")
  }
}

@Component
export struct NewspaperList {
  @State issues: NewspaperIssue[] = [];

  aboutToAppear() {
    this.issues = [
      { id: "issue_001", date: "2024-01-15", title: "今日早报", pages: [] },
      { id: "issue_002", date: "2024-01-14", title: "昨日晚报", pages: [] },
      { id: "issue_003", date: "2024-01-13", title: "周末特刊", pages: [] }
    ];
  }

  build() {
    Column() {
      Text("数字报纸")
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .padding(16)
        .width("100%")

      List() {
        ForEach(this.issues, (issue: NewspaperIssue) => {
          ListItem() {
            Row() {
              Column() {
                Text(issue.title)
                  .fontSize(16)
                  .fontWeight(FontWeight.Medium)
                Text(issue.date)
                  .fontSize(12)
                  .fontColor("#999999")
                  .margin({ top: 4 })
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text("→")
                .fontSize(20)
                .fontColor("#CCCCCC")
            }
            .width("100%")
            .height(64)
            .padding({ left: 16, right: 16 })
            .backgroundColor(Color.White)
            .onClick(() => {
              console.info(`Open issue: ${issue.id}`);
            })
          }
        }, (issue: NewspaperIssue) => issue.id)
      }
      .width("100%")
      .layoutWeight(1)
    }
    .width("100%")
    .height("100%")
    .backgroundColor("#F5F5F5")
  }
}
