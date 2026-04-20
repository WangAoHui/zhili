import router from '@ohos.router';

@Entry
@Component
struct NewsPost {
  @State title: string = '';
  @State content: string = '';
  @State author: string = '';
  @State publishTime: string = '';
  @State viewCount: number = 0;
  @State isLiked: boolean = false;
  @State likeCount: number = 0;
  @State isBookmarked: boolean = false;

  aboutToAppear() {
    const params = router.getParams() as Record<string, Object>;
    if (params) {
      this.title = (params['title'] as string) || '新闻详情';
      this.content = '这是一篇关于' + this.title + '的详细报道。文章内容包含了最新的信息和深度分析，为读者提供了全面的视角。近年来，该领域发展迅速，吸引了众多关注。专家们认为，未来的趋势将继续向好，更多创新成果将不断涌现。\n\n据悉，相关机构和部门已经采取了一系列措施来推动该领域的发展。这些措施包括加大投入、优化政策环境、培养专业人才等。业界普遍对这些举措表示欢迎，认为它们将为行业发展注入新的动力。\n\n分析人士指出，随着技术的不断进步和市场需求的持续增长，该领域有望在未来几年内实现更大的突破。同时，相关产业链的完善也将为更多企业提供发展机遇。';
      this.author = '新闻编辑部';
      this.publishTime = '2024-01-15';
      this.viewCount = 12580;
      this.likeCount = 326;
    }
  }

  build() {
    Column() {
      // Navigation
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
          .onClick(() => {
            router.back();
          })
        Text('新闻详情')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .margin({ left: 12 })
        Blank()
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Scroll() {
        Column() {
          // Article title
          Text(this.title)
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .lineHeight(32)
            .width('100%')
            .margin({ bottom: 12 })

          // Author info
          Row() {
            Text(this.author)
              .fontSize(14)
              .fontColor('#666666')
            Text(this.publishTime)
              .fontSize(12)
              .fontColor('#999999')
              .margin({ left: 12 })
            Blank()
            Text('浏览 ' + this.viewCount)
              .fontSize(12)
              .fontColor('#999999')
          }
          .width('100%')
          .margin({ bottom: 16 })

          Divider().margin({ bottom: 16 })

          // Content
          Text(this.content)
            .fontSize(16)
            .lineHeight(28)
            .width('100%')
            .textAlign(TextAlign.Justify)

          Divider()
            .margin({ top: 24, bottom: 16 })

          // Action bar
          Row() {
            Button(this.isLiked ? '已点赞' : '点赞')
              .type(ButtonType.Normal)
              .backgroundColor(this.isLiked ? '#FF6B35' : '#EEEEEE')
              .fontColor(this.isLiked ? '#FFFFFF' : '#666666')
              .borderRadius(20)
              .onClick(() => {
                this.isLiked = !this.isLiked;
                this.likeCount += this.isLiked ? 1 : -1;
              })
            Text(this.likeCount.toString())
              .fontSize(14)
              .fontColor('#666666')
              .margin({ left: 4 })

            Blank()

            Button(this.isBookmarked ? '已收藏' : '收藏')
              .type(ButtonType.Normal)
              .backgroundColor(this.isBookmarked ? '#FF6B35' : '#EEEEEE')
              .fontColor(this.isBookmarked ? '#FFFFFF' : '#666666')
              .borderRadius(20)
              .onClick(() => {
                this.isBookmarked = !this.isBookmarked;
              })
          }
          .width('100%')
          .justifyContent(FlexAlign.Center)
          .padding({ bottom: 24 })
        }
        .padding({ left: 16, right: 16 })
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }
}
