import router from '@ohos.router';

interface SearchResult {
  id: number;
  title: string;
  summary: string;
  category: string;
}

@Entry
@Component
struct NewsSearch {
  @State searchText: string = '';
  @State hotSearches: string[] = ['人工智能', '新能源汽车', '智能手机', '5G网络', '元宇宙', '区块链'];
  @State searchResults: SearchResult[] = [];
  @State isSearching: boolean = false;

  performSearch() {
    if (this.searchText.length === 0) {
      this.searchResults = [];
      return;
    }
    this.isSearching = true;
    this.searchResults = [
      { id: 1, title: '人工智能最新发展趋势', summary: 'AI技术在各个领域的最新应用和发展方向', category: '科技' },
      { id: 2, title: '人工智能与教育融合', summary: 'AI如何改变传统教育模式', category: '教育' },
      { id: 3, title: '智能驾驶技术突破', summary: '自动驾驶技术取得新进展', category: '汽车' }
    ];
    this.isSearching = false;
  }

  build() {
    Column() {
      Row() {
        TextInput({ text: this.searchText, placeholder: '搜索新闻...' })
          .layoutWeight(1)
          .height(36)
          .backgroundColor('#F5F5F5')
          .borderRadius(18)
          .padding({ left: 12 })
          .onChange((value: string) => {
            this.searchText = value;
          })
          .onSubmit(() => {
            this.performSearch();
          })

        Button('搜索')
          .type(ButtonType.Normal)
          .backgroundColor('#FF6B35')
          .borderRadius(18)
          .margin({ left: 8 })
          .onClick(() => {
            this.performSearch();
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => { router.back(); })
        Blank()
      }
      .width('100%')
      .padding({ left: 16 })
      .margin({ top: -40 })

      if (this.searchResults.length === 0 && !this.isSearching) {
        Column() {
          Text('热门搜索')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .margin({ bottom: 12 })
            .alignSelf(ItemAlign.Start)
            .margin({ left: 16 })

          Flex({ wrap: FlexWrap.Wrap }) {
            ForEach(this.hotSearches, (tag: string) => {
              Text(tag)
                .fontSize(14)
                .fontColor('#666666')
                .backgroundColor('#FFFFFF')
                .padding({ left: 12, right: 12, top: 8, bottom: 8 })
                .borderRadius(16)
                .margin({ right: 8, bottom: 8 })
                .onClick(() => {
                  this.searchText = tag;
                  this.performSearch();
                })
            })
          }
          .width('100%')
          .padding({ left: 16, right: 16 })
        }
        .alignItems(HorizontalAlign.Start)
      } else {
        List({ space: 8 }) {
          ForEach(this.searchResults, (item: SearchResult) => {
            ListItem() {
              Column() {
                Text(item.title)
                  .fontSize(15)
                  .fontWeight(FontWeight.Bold)
                  .margin({ bottom: 4 })
                Text(item.summary)
                  .fontSize(13)
                  .fontColor('#666666')
              }
              .alignItems(HorizontalAlign.Start)
              .padding(12)
              .backgroundColor('#FFFFFF')
              .borderRadius(8)
              .onClick(() => {
                router.pushUrl({ url: 'pages/NewsPost', params: { newsId: item.id, title: item.title } });
              })
            }
          })
        }
        .width('100%')
        .padding({ left: 16, right: 16 })
        .layoutWeight(1)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
