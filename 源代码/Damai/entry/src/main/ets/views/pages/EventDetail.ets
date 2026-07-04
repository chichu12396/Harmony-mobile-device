import { PublicEventItem } from '../../models/PublicEventModel';
import { TicketParams } from '../../models/OrderModel';
import { HttpUtil } from '../../common/utils/HttpUtil'; // 👇 引入真实的 HttpUtil

@Component
export struct EventDetail {
  @Consume('pageStack') pageStack: NavPathStack;
  @Consume('appTabIndex') appTabIndex: number;

  @State eventInfo: PublicEventItem | undefined = undefined;
  @State isWantToSee: boolean = false;

  // 👇 1. 用局部状态控制想看，不依赖报错的 Mock
  @State localWantToSeeIds: string[] = [];

  // 👇 2. 核心改造：使用 HttpUtil 异步获取演出详情
  async aboutToAppear() {
    let params = this.pageStack.getParamByName('EventDetail')[0] as Record<string, string>;
    if (params && params.eventId) {
      // 通过后端接口获取该演出的具体信息
      let res = await HttpUtil.get<PublicEventItem>('/api/event/detail', { 'eventId': params.eventId } as Record<string, string>);
      if (res.code === 200 && res.data) {
        this.eventInfo = res.data;
        this.isWantToSee = this.localWantToSeeIds.includes(this.eventInfo.eventId);
      }
    }
  }

  build() {
    NavDestination() {
      Column({ space: 20 }) {

        // 模拟占位图 (动态展示海报)
        if (this.eventInfo) {
          // 👇 3. 字段对齐：改为 coverImage
          Image(this.eventInfo.coverImage || $r('app.media.icon')).width('100%').height(300).objectFit(ImageFit.Cover)
          Text(this.eventInfo.title).fontSize(20).fontWeight(FontWeight.Bold).padding({ left: 16, right: 16 })
        } else {
          Row().width('100%').height(200).backgroundColor(Color.Pink)
        }

        // 👇 核心替换：使用 Scroll 包裹真实数据，防止长文本溢出
        Scroll() {
          Text(this.eventInfo?.description || '暂无详细活动介绍...')
            .fontSize(36)
            .fontColor('#666')
            .lineHeight(24) // 增加行高，阅读体验更好
            .padding(16)
        }
        .layoutWeight(1) // 让滚动区域霸占中间所有的剩余空间
        .width('100%')
        .align(Alignment.TopStart) // 文字从左上角开始排布

        Row({ space: 20 }) {
          Button('返回首页').backgroundColor(Color.Gray).onClick(() => { this.pageStack.pop(); })
          Column({ space: 4 }) {
            Image($r('app.media.heart')).width(24).height(24).fillColor(this.isWantToSee ? '#FF1268' : '#333')
            Text(this.isWantToSee ? '已想看' : '想看').fontSize(12).fontColor(this.isWantToSee ? '#FF1268' : '#333')
          }
          .width(50).justifyContent(FlexAlign.Center)
          .onClick(() => {
            this.isWantToSee = !this.isWantToSee;
            if (this.eventInfo) {
              if (this.isWantToSee) {
                this.localWantToSeeIds.push(this.eventInfo.eventId);
              } else {
                this.localWantToSeeIds.splice(this.localWantToSeeIds.indexOf(this.eventInfo.eventId), 1);
              }
            }
          })

          if (this.eventInfo?.category === 'Movie') {
            Button('立即购票 (选影院)')
              .backgroundColor('#FF5400')
              .onClick(() => {
                this.pageStack.clear();
                this.appTabIndex = 1;
              })
          } else {
            Button('去选座')
              .backgroundColor('#FF1268').fontColor(Color.White)
              .height(44)
              .onClick(() => {
                let params: TicketParams = {
                  // 👇 4. 字段对齐，将上下文数据传给选座页
                  showtimeId: '1', // 演出项目一般后端排了默认场次 ID 为 1
                  movieTitle: this.eventInfo?.title,
                  timeStr: this.eventInfo?.startTime || '时间待定',
                  venueStr: this.eventInfo?.venue || '场馆待定',
                  price: this.eventInfo?.minPrice || 0,
                  posterUrl: this.eventInfo?.coverImage
                };
                this.pageStack.pushPathByName('SeatSelect', params);
              })
          }
        }
        .padding({ bottom: 30 })
      }
      .width('100%').height('100%').backgroundColor('#F2F3F5')
    }
    .hideTitleBar(true)
  }
}