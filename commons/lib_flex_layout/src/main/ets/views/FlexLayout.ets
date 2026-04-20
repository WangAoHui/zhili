/**
 * FlexLayout view - main entry point for flexible layout rendering
 */
@Preview
@Component
export struct FlexLayout {
  @State layoutData: FlexLayoutData[] = [];
  @State isLoading: boolean = false;

  build() {
    Column() {
      if (this.layoutData.length === 0 && !this.isLoading) {
        this.buildEmptyView()
      } else {
        this.buildContentView()
      }
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  buildEmptyView() {
    Column() {
      Text('No content available')
        .fontSize(16)
        .fontColor('#999999')
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }

  @Builder
  buildContentView() {
    List() {
      ForEach(this.layoutData, (item: FlexLayoutData, index: number) => {
        ListItem() {
          this.renderCard(item)
        }
      })
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  renderCard(item: FlexLayoutData) {
    Column() {
      Text(item.title)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .padding(16)
      Divider()
        .color('#EEEEEE')
    }
    .width('100%')
    .backgroundColor('#FFFFFF')
  }
}

export interface FlexLayoutData {
  id: string;
  type: string;
  title: string;
  content?: string;
  imageUrl?: string;
}
