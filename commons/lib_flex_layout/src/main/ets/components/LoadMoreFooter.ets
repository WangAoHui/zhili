/**
 * Load more footer component
 */
@Preview
@Component
export struct LoadMoreFooter {
  @State isLoading: boolean = false;
  @State hasMore: boolean = true;
  @State isEnd: boolean = false;
  private onLoadMore?: () => void;

  build() {
    Row() {
      if (this.isEnd) {
        Text('-- No more content --')
          .fontSize(14)
          .fontColor('#999999')
      } else if (this.isLoading) {
        LoadingProgress()
          .width(24)
          .height(24)
          .color('#666666')
        Text('Loading...')
          .fontSize(14)
          .fontColor('#666666')
          .margin({ left: 8 })
      } else {
        Text('Pull up to load more')
          .fontSize(14)
          .fontColor('#999999')
      }
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      if (!this.isLoading && this.hasMore && this.onLoadMore) {
        this.isLoading = true;
        this.onLoadMore();
      }
    })
  }
}
