import { TicketParams,OrderItem } from '../../models/OrderModel';
import { HttpUtil } from '../../common/utils/HttpUtil'; // 👇 引入网络请求工具
import { promptAction } from '@kit.ArkUI'; // 👇 新增引入弹窗模块
@Component
export struct Checkout {
  @Consume('pageStack') pageStack: NavPathStack;

  // 引入全局状态，用于支付完成后跳转控制
  @Consume('appTabIndex') appTabIndex: number;
  @Consume('orderFilter') orderFilter: string;

  // 模拟当前活动的基础信息
  @State showtimeId: string = '';
  @State seats: string = '';
  @State totalPrice: number = 0;
  @State eventTitle: string = '';
  @State timeStr: string = '';
  @State venueStr: string = '';
  @State realSeatIds: string = ''; // 👇 新增状态
  @State posterUrl: Resource | string = $r('app.media.ohos_ic_public_user');

  aboutToAppear() {
    let params = this.pageStack.getParamByName('Checkout')[0] as TicketParams;
    if (params) {
      this.seats = params.selectedSeats || '';
      this.showtimeId = params.showtimeId || '';
      this.eventTitle = params.movieTitle || '';
      this.timeStr = params.timeStr || '';
      this.venueStr = params.venueStr || '';
      this.posterUrl = params.posterUrl || $r('app.media.ohos_ic_public_user');
      this.realSeatIds = params.realSeatIds || ''; // 👇 读取真实的 ID 字符串 ("1,2")
      let unitPrice = params.price || 59;
      let seatCount = this.seats.split(',').length;
      this.totalPrice = seatCount * unitPrice;
    }
  }

  // 核心改造：将同步的假数据推入，改成异步请求后端并发下单接口
  async processOrder(targetStatus: 'upcoming' | 'unpaid') {
    let currentUser = AppStorage.get<Record<string, Object>>('currentUser');
    let currentUserId = currentUser && currentUser['userId'] ? (currentUser['userId'] as number) : 1;

    // 👇 核心修复：解析真实数据库 ID ("1,2")，而不是解析 UI 排号 ("5-2")
    let seatIdArray = this.realSeatIds.split(',').filter(s => s.trim() !== '').map(id => Number(id));

    let payload: Record<string, Object> = {
      'userId': currentUserId,
      'showId': Number(this.showtimeId) || 1,
      'seatIds': seatIdArray, // 完美传入数字数组 [1, 2]
      'attendeeId': 1,
      'totalAmount': this.totalPrice,
      'status': targetStatus === 'upcoming' ? 1 : 0,
      'eventTitle': this.eventTitle,
      'seatsInfo': this.seats.split(',').map(s => {
        let parts = s.split('-');
        return parts.length === 2 ? `${parts[0]}排${parts[1]}座` : `座位:${s}`;
      }).join(' ')
    };

    // 直接调用 postJson，去掉恶心的 as Object as Record 强转！
    let res = await HttpUtil.postJson<OrderItem>('/api/order/create', payload);
    // 👇 2. 判断如果后端明确返回成功 (200)，才执行跳转
    if (res.code === 200) {
      this.pageStack.clear();
      this.orderFilter = targetStatus;
      this.appTabIndex = 2;
      promptAction.showToast({ message: '下单成功！' });
    } else {
      // 👇 3. 如果失败，拦截跳转，并把后端的错误信息弹窗显示出来！
      promptAction.showToast({ message: '下单失败: ' + res.msg });
      console.error("【大麦下单错误】", JSON.stringify(res));
    }
  }

  // 👇 3. 按钮点击事件改为 async
  async handlePayment() {
    await this.processOrder('upcoming');
  }

  async handleCancelPayment() {
    await this.processOrder('unpaid');
  }

  build() {
    NavDestination() {
      Column() {
        // ================= 1. 顶部导航栏 =================
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor('#333').onClick(() => this.pageStack.pop())
          Text('确认订单').fontSize(18).fontWeight(FontWeight.Bold).layoutWeight(1).textAlign(TextAlign.Center)
          Text('客服').fontSize(14).fontColor('#666')
        }.width('100%').padding({ left: 16, right: 16, top: 16, bottom: 16 })

        Scroll() {
          Column({ space: 16 }) {

            // ================= 2. 活动信息卡片 (上半部分) =================
            Column({ space: 12 }) {
              Row({ space: 12 }) {
                Image(this.posterUrl).width(70).height(95).borderRadius(6).backgroundColor('#E5E5E5')
                Column({ space: 6 }) {
                  Text(this.eventTitle).fontSize(16).fontWeight(FontWeight.Bold).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis })
                  Text(this.timeStr).fontSize(12).fontColor('#666')
                  Text(this.venueStr).fontSize(12).fontColor('#666')
                }.alignItems(HorizontalAlign.Start).layoutWeight(1)
              }.width('100%')
            }.width('100%').padding(16).backgroundColor(Color.White).borderRadius(12)

            // ================= 3. 购票信息卡片 (下半部分) =================
            Column() {
              Row() {
                Text('座位信息').fontSize(14).fontColor('#666')
                Blank()
                // 👇 4. 容错处理：兼容后端的座位ID和前端的排号格式
                Text(this.seats.split(',').map(s => {
                  let parts = s.split('-');
                  return parts.length === 2 ? `${parts[0]}排${parts[1]}座` : `座位:${s}`;
                }).join('  ')).fontSize(14).fontWeight(FontWeight.Bold)
              }.width('100%').padding({ top: 16, bottom: 16 })

              Line().width('100%').height(0.5).backgroundColor('#EEE')

              Row() {
                Text('手机号码').fontSize(14).fontColor('#666')
                Blank()
                // 👇 5. 移除了被删掉的 MockCurrentUser 假数据，用脱敏字符串兜底
                Text('138****5678').fontSize(14).fontWeight(FontWeight.Bold)
              }.width('100%').padding({ top: 16, bottom: 16 })
            }.width('100%').padding({ left: 16, right: 16 }).backgroundColor(Color.White).borderRadius(12)

            // ================= 4. 支付方式 =================
            Column() {
              Row() {
                Image($r('app.media.ohos_ic_public_user')).width(24).height(24).fillColor('#1684FC')
                Text(' 支付宝支付').fontSize(14).layoutWeight(1).margin({ left: 8 })
                Radio({ value: 'alipay', group: 'pay' }).checked(true)
              }.width('100%').padding(16)
            }.width('100%').backgroundColor(Color.White).borderRadius(12)

          }.padding({ left: 16, right: 16 })
          .height('100%')
          .justifyContent(FlexAlign.Start)
        }.layoutWeight(1).scrollBar(BarState.Off).align(Alignment.Top)

        // ================= 5. 底部支付栏 =================
        Row() {
          Column() {
            Text('应付总额').fontSize(12).fontColor('#666')
            Row() { Text('￥').fontSize(14).fontColor('#FF1268'); Text(this.totalPrice.toString()).fontSize(24).fontColor('#FF1268').fontWeight(FontWeight.Bold) }
          }.alignItems(HorizontalAlign.Start)

          Blank()

          Row({ space: 10 }) {
            Button('取消支付')
              .backgroundColor(Color.White)
              .fontColor('#666')
              .border({ width: 1, color: '#DDD' })
              .height(44)
              .width(80)
              .onClick(async () => { await this.handleCancelPayment() }) // 👇 加上 async

            Button('确认支付')
              .backgroundColor('#FF1268')
              .fontColor(Color.White)
              .height(44)
              .width(110)
              .onClick(async () => { await this.handlePayment() }) // 👇 加上 async
          }
        }
        .width('100%').padding({ left: 16, right: 16, top: 12, bottom: 24 }).backgroundColor(Color.White)
        .shadow({ radius: 10, color: 'rgba(0,0,0,0.05)', offsetY: -5 })
      }
      .width('100%').height('100%').backgroundColor('#F2F3F5')
    }
    .hideTitleBar(true)
  }
}