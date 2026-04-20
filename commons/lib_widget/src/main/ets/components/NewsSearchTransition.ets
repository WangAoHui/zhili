/**
 * News search transition component
 */
@Preview
@Component
export struct NewsSearchTransition {
  @State searchText: string = '';
  @State isSearching: boolean = false;
  @State hotKeywords: string[] = ['Breaking News', 'Technology', 'Sports', 'Politics'];
  onSearch?: (keyword: string) => void;
  onCancel?: () => void;

  build() {
    Column() {
      // Search bar
      Row() {
        TextInput({ placeholder: 'Search news...', text: this.searchText })
          .layoutWeight(1)
          .height(36)
          .backgroundColor('#F0F0F0')
          .borderRadius(18)
          .padding({ left: 16, right: 16 })
          .onChange((value: string) => {
            this.searchText = value;
          })

        if (this.isSearching) {
          Text('Cancel')
            .fontSize(14)
            .fontColor('#666666')
            .margin({ left: 12 })
            .onClick(() => {
              this.isSearching = false;
              this.searchText = '';
              if (this.onCancel) {
                this.onCancel();
              }
            })
        }
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 8, bottom: 8 })

      // Hot keywords
      if (this.searchText.length === 0) {
        Column() {
          Text('Hot Searches')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .width('100%')
            .padding({ left: 16, top: 16, bottom: 12 })

          Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start }) {
            ForEach(this.hotKeywords, (keyword: string) => {
              Text(keyword)
                .fontSize(14)
                .fontColor('#333333')
                .backgroundColor('#F5F5F5')
                .padding({ left: 12, right: 12, top: 6, bottom: 6 })
                .borderRadius(16)
                .margin({ right: 8, bottom: 8 })
                .onClick(() => {
                  this.searchText = keyword;
                  this.isSearching = true;
                  if (this.onSearch) {
                    this.onSearch(keyword);
                  }
                })
            })
          }
          .width('100%')
          .padding({ left: 16, right: 16 })
        }
      }
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }
}
