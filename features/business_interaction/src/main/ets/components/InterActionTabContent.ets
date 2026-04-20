import { InteractionFeedCard } from './InteractionFeedCard';

interface PostItem {
  id: number;
  author: string;
  content: string;
  likes: number;
  comments: number;
  shares: number;
  time: string;
}

@Component
export struct InterActionTabContentView {
  @Prop tabName: string = '推荐';

  build() {
    Column() {
      if (this.tabName === '推荐') {
        List({ space: 8 }) {
          ForEach(this.getMockPosts(), (post: PostItem) => {
            ListItem() {
              InteractionFeedCard({
                author: post.author,
                content: post.content,
                likes: post.likes,
                comments: post.comments,
                shares: post.shares,
                time: post.time
              })
            }
          })
        }
        .width('100%')
        .padding({ left: 12, right: 12 })
      } else {
        NoWatcher({ text: '暂无' + this.tabName + '内容' })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  getMockPosts(): PostItem[] {
    return [
      { id: 1, author: '科技达人', content: '今天分享一个有趣的技术话题：AI如何改变我们的日常生活？', likes: 256, comments: 42, shares: 18, time: '2小时前' },
      { id: 2, author: '摄影爱好者', content: '周末去郊外拍了一组风景照，分享给大家看看~', likes: 512, comments: 89, shares: 34, time: '4小时前' },
      { id: 3, author: '美食家', content: '今天尝试做了一道新菜，味道还不错！', likes: 189, comments: 23, shares: 12, time: '6小时前' }
    ];
  }
}
