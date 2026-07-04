import { TicketParams } from '../../models/OrderModel';
import { OrderViewModel } from '../../viewmodels/OrderViewModel';

@Component
export struct RateView {
  @Consume('pageStack') pageStack: NavPathStack;

  private viewModel: OrderViewModel = new OrderViewModel();

  @State orderId: string = '';
  @State rating: number = 5;
  @State comment: string = '';

  aboutToAppear() {
    let params = this.pageStack.getParamByName('RateView')[0] as TicketParams;
    if (params && params.orderId) {
      this.orderId = params.orderId;
    }
  }

  build() {
    NavDestination() {
      Column() {
        // 顶部导航
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor('#333')
            .onClick(() => this.pageStack.pop())

          Text('发表评价').fontSize(18).fontWeight(FontWeight.Bold).layoutWeight(1).textAlign(TextAlign.Center)

          Text('发布')
            .fontSize(16)
            .fontColor(this.rating > 0 && this.comment.length > 0 ? '#FF1268' : '#999')
            .onClick(async () => { // 👇 1. 核心修复：加上 async
              if (this.rating > 0 && this.comment.length > 0) {
                // 👇 2. 核心修复：加上 await，并将字符串 orderId 转为后端需要的 Number 类型
                await this.viewModel.completeOrder(Number(this.orderId));

                // 模拟发布成功并退回
                this.pageStack.pop();
              }
            })
        }.width('100%').padding(16).backgroundColor(Color.White)

        Column({ space: 20 }) {
          Row({ space: 12 }) {
            Text('综合评分').fontSize(16).fontWeight(FontWeight.Medium)
            Rating({ rating: this.rating, indicator: false }).stars(5).stepSize(1)
              .onChange((value: number) => { this.rating = value })
          }.width('100%').justifyContent(FlexAlign.Start)

          TextArea({ placeholder: '演出满足你的期待吗？说说你的真实感受吧...' })
            .height(150).backgroundColor('#F5F6F8').fontSize(14)
            .onChange((val: string) => { this.comment = val })

          Row({ space: 12 }) {
            Text('# 舞台绝美').fontSize(12).padding(8).backgroundColor('#FFE5E5').fontColor('#FF1268').borderRadius(16)
            Text('# 氛围超棒').fontSize(12).padding(8).backgroundColor('#FFE5E5').fontColor('#FF1268').borderRadius(16)
          }.width('100%').justifyContent(FlexAlign.Start)

        }.padding(20).backgroundColor(Color.White).margin({ top: 12 })
      }
      .width('100%').height('100%').backgroundColor('#F2F3F5')
    }
    .hideTitleBar(true)
  }
}