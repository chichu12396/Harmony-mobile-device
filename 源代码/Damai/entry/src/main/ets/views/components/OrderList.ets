import { ColorConstants } from '../../common/constants/ColorConstants';
import { OrderItem } from '../../models/OrderModel';
import { OrderViewModel } from '../../viewmodels/OrderViewModel';
interface FilterTab {
  name: string;
  value: string;
}

@Component
export struct OrderList {
  @Consume('pageStack') pageStack: NavPathStack;
  @Watch('onFilterChange') @Consume('orderFilter') currentFilter: string;
  @Watch('onTabSwitch') @Consume('appTabIndex') appTabIndex: number;

  private viewModel: OrderViewModel = new OrderViewModel();
  @State displayList: OrderItem[] = [];

  private tabs: FilterTab[] = [
    { name: '全部', value: 'all' },
    { name: '待付款', value: 'unpaid' },
    { name: '待观演', value: 'upcoming' },
    { name: '待评价', value: 'unrated' },
    { name: '已评价', value: 'finished' }
  ];

  private timerId: number = -1;

  aboutToAppear() {
    this.filterData();
    this.timerId = setInterval(() => {
      this.filterData();
    }, 1500); // 稍微调低了一点轮询频率，减轻后端压力
  }

  aboutToDisappear() {
    clearInterval(this.timerId);
  }

  onTabSwitch() {
    if (this.appTabIndex === 2) {
      this.filterData();
    }
  }

  onFilterChange() {
    this.filterData();
  }

  // 👇 1. 核心改造：组装数据，坚决不改下方的 UI 结构！
  async filterData() {
    // 👇 1. 从全局状态读取当前登录用户信息
    let currentUser = AppStorage.get<Record<string, Object>>('currentUser');

    // 2. 如果没登录，清空列表并拦截
    if (!currentUser || !currentUser['userId']) {
      this.displayList = [];

      // 👇 核心修复：防止定时器在后台疯狂无限弹登录页！
      // 获取当前路由栈里所有的页面名字
      let paths = this.pageStack.getAllPathName();
      // 只有当最顶层的页面不是 LoginView 时，才执行跳转
      if (paths[paths.length - 1] !== 'LoginView') {
        this.pageStack.pushPathByName('LoginView', null);
      }

      return; // 结束执行，不发后续网络请求
    }

    let currentUserId = currentUser['userId'] as number;

    // 👇 3. 将动态获取的 userId 传给 ViewModel
    let rawList = await this.viewModel.getFilteredOrders(this.currentFilter, currentUserId);

    rawList.forEach((item: OrderItem) => {
      if (item.orderStatus === 0) { item.status = 'unpaid'; }
      else if (item.orderStatus === 1) { item.status = 'upcoming'; }
      else if (item.orderStatus === 2) { item.status = 'refund'; }
      else { item.status = 'finished'; }

      item.eventTitle = item.eventTitle || '大麦优选演出项目(含票明细)';
      item.location = item.seatsInfo || '具体场馆及座位详见票夹信息';
      item.time = item.createTime || '请留意场次时间，提前入场';
      item.price = item.totalAmount || item.price || 0;
      item.posterUrl = item.posterUrl || $r('app.media.icon');
    });

    this.displayList = rawList;
  }

  build() {
    Stack({ alignContent: Alignment.Top }) {
      Column()
        .width('100%').height('100%')
        .linearGradient({
          direction: GradientDirection.RightBottom,
          colors: [['#F5F6F8', 0.0], ['#F5F6F8', 1.0]]
        })

      Column() {
        Row() {
          Text('订单与票夹').fontSize(24).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY)
        }
        .width('100%').padding({ left: 20, top: 40, bottom: 10 })

        List({ space: 12 }) {
          ForEach(this.tabs, (tab: FilterTab) => {
            ListItem() {
              Text(tab.name)
                .fontSize(14)
                .fontColor(this.currentFilter === tab.value ? ColorConstants.TEXT_WHITE : ColorConstants.TEXT_PRIMARY)
                .padding({ left: 16, right: 16, top: 6, bottom: 6 })
                .backgroundColor(this.currentFilter === tab.value ? ColorConstants.PRIMARY_RED : ColorConstants.GLASS_BG_COLOR)
                .borderRadius(ColorConstants.PILL_BORDER_RADIUS)
                .onClick(() => {
                  this.currentFilter = tab.value;
                })
            }
          })
        }
        .listDirection(Axis.Horizontal).scrollBar(BarState.Off).width('100%').height(50).padding({ left: 20, right: 20, bottom: 10 })

        if (this.displayList.length === 0) {
          Column() {
            Text('暂无对应状态的订单/票卡').fontSize(16).fontColor(ColorConstants.TEXT_SECONDARY).margin({ top: 100 })
          }.width('100%').layoutWeight(1)
        } else {
          // 👇 2. 加上了一个唯一键，防止列表重绘时串行
          List({ space: 20 }) {
            ForEach(this.displayList, (item: OrderItem) => {
              ListItem() {
                this.GlassTicketCard(item)
              }
            }, (item: OrderItem) => item.orderId.toString())
          }
          .width('100%').layoutWeight(1).padding({ left: 20, right: 20, bottom: 40 }).scrollBar(BarState.Off)
        }
      }
      .width('100%').height('100%')
    }
  }

  // ================= 玻璃拟态卡片 Builder (毫无改动！) =================
  @Builder
  GlassTicketCard(item: OrderItem) {
    Column() {
      Column({ space: 8 }) {
        Row() {
          Text(item.eventTitle).fontSize(16).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY).layoutWeight(1).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
          Text(this.getStatusText(item.status || 'finished')).fontSize(14).fontColor(item.status === 'unpaid' ? Color.Red : ColorConstants.PRIMARY_RED).fontWeight(FontWeight.Medium)
        }.width('100%').justifyContent(FlexAlign.SpaceBetween)

        Text(item.time).fontSize(13).fontColor(ColorConstants.TEXT_SECONDARY).margin({ top: 4 })
        Text(item.location).fontSize(13).fontColor(ColorConstants.TEXT_SECONDARY)
      }
      .width('100%').alignItems(HorizontalAlign.Start).padding(20)

      Row() {
        Line().width('100%').height(1).strokeDashArray([5, 5]).stroke(ColorConstants.GLASS_BORDER_COLOR)
      }.width('100%').padding({ left: 16, right: 16 })

      Row() {
        if (item.status === 'upcoming') {
          Column() { Image($r('app.media.ohos_ic_public_qr_code')).width(40).height(40).fillColor('#1D2129') }
          .width(60).height(60).backgroundColor(Color.White).borderRadius(8).justifyContent(FlexAlign.Center)

          Column({ space: 4 }) {
            Text('检票状态：待入场').fontSize(14).fontColor(ColorConstants.PRIMARY_RED).fontWeight(FontWeight.Medium)
            Text('入场请出示此动态二维码').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
          }.margin({ left: 16 }).alignItems(HorizontalAlign.Start).layoutWeight(1)
        } else {
          Column() {
            Text(`总价：￥${item.price}`).fontSize(14).fontColor(ColorConstants.TEXT_PRIMARY).fontWeight(FontWeight.Medium)
          }.alignItems(HorizontalAlign.Start).layoutWeight(1)

          Row({ space: 10 }) {
            if (item.status === 'unpaid') {
              Button('取消订单').backgroundColor(Color.Transparent).fontColor(ColorConstants.TEXT_SECONDARY).border({ width: 1, color: ColorConstants.BORDER_LIGHT }).height(32).fontSize(12)
                .onClick(async () => { // 加上 async
                  // 👇 触发真实的事务删除！
                  await this.viewModel.cancelOrder(item.orderId);
                  this.filterData();
                })
              Button('立即支付').backgroundColor(ColorConstants.PRIMARY_RED).fontColor(Color.White).height(32).fontSize(12)
                .onClick(async () => { // 加上 async
                  await this.viewModel.payOrder(item.orderId);
                  this.filterData();
                })
            } else if (item.status === 'unrated') {
              Button('去评价').backgroundColor(ColorConstants.PRIMARY_RED).fontColor(Color.White).height(32).fontSize(12)
                .onClick(() => {
                  let param: Record<string, string> = { 'orderId': item.orderId.toString() };
                  this.pageStack.pushPathByName('RateView', param);
                })
            }
          }
        }
      }
      .width('100%').padding(20).alignItems(VerticalAlign.Center)
    }
    .width('100%')
    .backgroundColor(ColorConstants.GLASS_BG_COLOR)
    .backdropBlur(ColorConstants.GLASS_BLUR_RADIUS)
    .border({ width: 1.5, color: ColorConstants.GLASS_BORDER_COLOR })
    .borderRadius(24)
    .shadow({ radius: 25, color: 'rgba(0, 0, 0, 0.08)', offsetY: 12 })
  }

  getStatusText(status: string): string {
    switch(status) {
      case 'unpaid': return '待付款';
      case 'upcoming': return '待观演';
      case 'unrated': return '待评价';
      case 'finished': return '已评价';
      default: return '已完成';
    }
  }
}