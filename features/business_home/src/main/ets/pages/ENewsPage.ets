import router from '@ohos.router';

interface NewsItem {
  id: number;
  title: string;
  summary: string;
  coverUrl: string;
  author: string;
  publishTime: string;
  viewCount: number;
  likeCount: number;
  category: string;
}

@Component
export struct ENewsPage {
  @Prop tabTitle: string = '推荐';
  @State newsList: NewsItem[] = [];
  @State isLoading: boolean = false;

  aboutToAppear() {
    this.loadNewsData();
  }

  loadNewsData() {
    this.isLoading = true;
    const mockData: NewsItem[] = [
      { id: 1, title: '科技巨头发布最新人工智能芯片', summary: '新一代AI芯片性能提升显著，算力达到业界领先水平，将广泛应用于数据中心和边缘计算场景。', coverUrl: '', author: '科技日报', publishTime: '2小时前', viewCount: 12580, likeCount: 326, category: '科技' },
      { id: 2, title: '新能源汽车市场持续火爆', summary: '本月新能源汽车销量再创新高，同比增长超过50%，消费者接受度不断提高。', coverUrl: '', author: '财经周刊', publishTime: '4小时前', viewCount: 8920, likeCount: 215, category: '汽车' },
      { id: 3, title: '全球气候峰会达成重要共识', summary: '各国代表就减少碳排放达成新的协议，承诺在2030年前实现减排目标。', coverUrl: '', author: '国际新闻', publishTime: '6小时前', viewCount: 15600, likeCount: 489, category: '国际' },
      { id: 4, title: '国产手机品牌海外市场扩张', summary: '多款旗舰机型在海外市场获得好评，销量持续增长，品牌影响力不断提升。', coverUrl: '', author: '数码评测', publishTime: '8小时前', viewCount: 6780, likeCount: 178, category: '数码' },
      { id: 5, title: '智慧城市建设加速推进', summary: '多个城市启动智慧城市项目，利用大数据和物联网技术提升城市管理效率。', coverUrl: '', author: '城建资讯', publishTime: '10小时前', viewCount: 4560, likeCount: 132, category: '社会' },
      { id: 6, title: '在线教育平台推出新课程体系', summary: '结合AI技术，为不同年龄段学生提供个性化学习方案，提升教学效果。', coverUrl: '', author: '教育在线', publishTime: '12小时前', viewCount: 3210, likeCount: 98, category: '教育' },
      { id: 7, title: '体育赛事精彩回顾', summary: '本周多项体育赛事精彩纷呈，运动员表现优异，创造多项新纪录。', coverUrl: '', author: '体育频道', publishTime: '14小时前', viewCount: 22340, likeCount: 567, category: '体育' },
      { id: 8, title: '健康生活方式指南', summary: '专家建议合理安排作息，坚持运动锻炼，保持良好心态，享受健康生活。', coverUrl: '', author: '健康周刊', publishTime: '1天前', viewCount: 7890, likeCount: 245, category: '健康' }
    ];
    this.newsList = mockData;
    this.isLoading = false;
  }

  build() {
    Column() {
      if (this.isLoading) {
        LoadingProgress()
          .width(40)
          .height(40)
          .margin({ top: 50 })
      } else {
        List({ space: 10 }) {
          ForEach(this.newsList, (item: NewsItem) => {
            ListItem() {
              Row() {
                Column() {
                  Text(item.title)
                    .fontSize(16)
                    .fontWeight(FontWeight.Bold)
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .margin({ bottom: 6 })

                  Text(item.summary)
                    .fontSize(13)
                    .fontColor('#666666')
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .margin({ bottom: 8 })

                  Row() {
                    Text(item.author)
                      .fontSize(12)
                      .fontColor('#999999')
                    Text(item.publishTime)
                      .fontSize(12)
                      .fontColor('#999999')
                      .margin({ left: 12 })
                    Blank()
                    Row() {
                      Text('👁')
                        .fontSize(12)
                      Text(item.viewCount.toString())
                        .fontSize(12)
                        .fontColor('#999999')
                    }
                    Row() {
                      Text('👍')
                        .fontSize(12)
                      Text(item.likeCount.toString())
                        .fontSize(12)
                        .fontColor('#999999')
                    }
                    .margin({ left: 12 })
                  }
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Start)
                .padding({ left: 12, right: 8 })

                if (item.coverUrl) {
                  Image(item.coverUrl)
                    .width(100)
                    .height(70)
                    .borderRadius(4)
                    .objectFit(ImageFit.Cover)
                    .margin({ right: 12 })
                }
              }
              .width('100%')
              .backgroundColor('#FFFFFF')
              .borderRadius(8)
              .padding({ top: 10, bottom: 10 })
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/NewsPost',
                  params: { newsId: item.id, title: item.title }
                });
              })
            }
          })
        }
        .width('100%')
        .padding({ left: 12, right: 12, top: 8 })
        .edgeEffect(EdgeEffect.Spring)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
