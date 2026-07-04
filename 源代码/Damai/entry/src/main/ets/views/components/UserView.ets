import { ColorConstants } from '../../common/constants/ColorConstants';
// 👇 1. 移除了所有 Mock 假数据的导入
import { UserProfile } from '../../models/UserModel';
import { UserViewModel } from '../../viewmodels/UserViewModel';

@Component
export struct UserView {
  @Watch('refreshStats') @Consume('appTabIndex') appTabIndex: number;
  @Consume('orderFilter') orderFilter: string;
  @Consume('pageStack') pageStack: NavPathStack;

  private viewModel: UserViewModel = new UserViewModel();

  // 👇 2. 核心改造：由于变成了异步请求，初始化时给个默认值（骨架数据），防止加载出来前白屏报错
  @State userInfo: UserProfile = {
    userId: 1,
    nickname: '加载中...',
    memberType: '普通会员',
    avatarUrl: $r('app.media.icon') // 随便给个默认头像资源兜底
  };

  @State countWantToSee: number = 0;
  @State countSeen: number = 0;
  @State countFollowing: number = 0;

  private timerId: number = -1;

  aboutToAppear() {
    this.refreshStats();
    this.timerId = setInterval(() => {
      this.refreshStats();
    }, 500); // 💡 温馨提示：真实网络请求的话，500ms轮询可能对后端压力较大，后续可考虑改成2000ms
  }

  aboutToDisappear() {
    clearInterval(this.timerId);
  }

  // 👇 3. 核心改造：加上 async/await，处理后端的真实异步数据
  async refreshStats() {
    // 👇 1. 直接从内存中读取刚登录成功的用户信息，拒绝网络延迟！
    let user = AppStorage.get<Record<string, Object>>('currentUser');
    if (user) {
      this.userInfo = {
        userId: user['userId'] as number,
        nickname: (user['nickname'] as string) || '大麦用户',
        avatarUrl: (user['avatar'] as string) || $r('app.media.icon'),
        memberType: '普通会员'
      } as UserProfile;
    }

    // 👇 2. 这里的网络请求因为 HttpUtil 已经加上了 Token，再也不会报 401 了！
    this.countWantToSee = await this.viewModel.getWantToSeeCount();
    this.countFollowing = await this.viewModel.getFollowingCount();
    this.countSeen = await this.viewModel.getSeenCount();
  }

  // ==========================================
  // 下方的 UI 构建代码完全保持原样，一个字都没动！
  // ==========================================
  build() {
    Scroll() {
      Column() {
        // ================= 1. 沉浸式头部背景与用户信息 =================
        Stack({ alignContent: Alignment.Top }) {
          // 顶部飞书蓝背景块
          Column()
            .width('100%')
            .height(260)
            .linearGradient({
              direction: GradientDirection.RightBottom,
              colors: [[ColorConstants.PRIMARY_RED, 0.0], ['#4080FF', 1.0]]
            })

          // 用户玻璃拟态卡片
          Column() {
            Row({ space: 16 }) {
              // 3. 使用模型中的头像
              Image(this.userInfo.avatarUrl)
                .width(64).height(64).borderRadius(32)
                .backgroundColor(Color.White).padding(8)

              Column({ space: 4 }) {
                // 4. 使用模型中的昵称和会员状态
                Text(this.userInfo.nickname)
                  .fontSize(20).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY)

                Text(this.userInfo.memberType)
                  .fontSize(12).fontColor(Color.White)
                  .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                  .backgroundColor('#333333').borderRadius(ColorConstants.PILL_BORDER_RADIUS)
              }
              .alignItems(HorizontalAlign.Start)
            }
            .width('100%').padding(20)

            Row() {
              Column({ space: 4 }) { Text(this.countWantToSee.toString()).fontSize(18).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY); Text('想看').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY) }
              Column({ space: 4 }) { Text(this.countSeen.toString()).fontSize(18).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY); Text('看过').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY) }
              Column({ space: 4 }) { Text(this.countFollowing.toString()).fontSize(18).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY); Text('关注').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY) }
            }
            .width('100%').justifyContent(FlexAlign.SpaceAround).padding({ bottom: 15 })
          }
          .width('90%')
          .margin({ top: 100 }) // 稍微向下偏移，露出顶部颜色
          .backgroundColor(ColorConstants.GLASS_BG_COLOR)
          .backdropBlur(ColorConstants.GLASS_BLUR_RADIUS)
          .borderRadius(24)
          .border({ width: 1, color: ColorConstants.GLASS_BORDER_COLOR })
          .shadow({ radius: 20, color: 'rgba(0,0,0,0.1)', offsetY: 10 })
        }
        .width('100%')

        // ================= 2. 订单管理区域 (大圆角卡片) =================
        Column() {
          Row() {
            Text('我的订单').fontSize(16).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY)
            Text('全部 >').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
              .onClick(() => {
                // 设置状态为全部，并瞬间切到第 3 个 Tab（索引为2）
                this.orderFilter = 'all';
                this.appTabIndex = 2;
              })
          }
          .width('100%').justifyContent(FlexAlign.SpaceBetween).padding({ bottom: 20 })

          Row() {
            // 2. 调用 Builder 并传入对应的数量和跳转参数
            this.OrderItemBuilder('待付款', $r('app.media.ohos_ic_public_cards'), 'unpaid')
            this.OrderItemBuilder('待观演', $r('app.media.ohos_ic_public_calendar'), 'upcoming')
            this.OrderItemBuilder('待评价', $r('app.media.ohos_ic_public_comments'), 'unrated')
            // 将退换改成了已评价
            this.OrderItemBuilder('已评价', $r('app.media.ohos_ic_public_help'), 'finished')
          }
          .width('100%').justifyContent(FlexAlign.SpaceAround)
        }
        .width('92%')
        .margin({ top: 20 })
        .padding(20)
        .backgroundColor(Color.White)
        .borderRadius(20)

        // ================= 3. 常用功能列表 (大圆角卡片) =================
        Column() {
          this.ListItemBuilder('常用观演人', $r('app.media.ohos_ic_public_community_messages'), 'AttendeeList')
          Divider().color(ColorConstants.BACKGROUND_LIGHT).margin({ left: 40 })
          this.ListItemBuilder('收货地址', $r('app.media.ohos_ic_public_location'), 'AddressList')
          Divider().color(ColorConstants.BACKGROUND_LIGHT).margin({ left: 40 })
          this.ListItemBuilder('在线客服', $r('sys.media.ohos_ic_public_phone'), 'CustomerService')
          Divider().color(ColorConstants.BACKGROUND_LIGHT).margin({ left: 40 })
          this.ListItemBuilder('关于大麦', $r('app.media.ohos_ic_public_info'), 'About')
        }
        .width('92%')
        .margin({ top: 16, bottom: 100 })
        .backgroundColor(Color.White)
        .borderRadius(20)
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor(ColorConstants.BACKGROUND_LIGHT)
    .scrollBar(BarState.Off)
  }

  @Builder CountItemBuilder(count: string, label: string) {
    Column({ space: 4 }) {
      Text(count).fontSize(18).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY)
      Text(label).fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
    }
  }

  @Builder OrderItemBuilder(label: string, icon: Resource, statusType: string) {
    Stack({ alignContent: Alignment.TopEnd }) {
      Column({ space: 8 }) {
        Image(icon).width(28).height(28).fillColor(ColorConstants.PRIMARY_RED)
        Text(label).fontSize(12).fontColor(ColorConstants.TEXT_PRIMARY)
      }
      .width(70)
      .onClick(() => {
        // 点击跳转到订单列表页，并携带状态类型参数
        this.orderFilter = statusType;
        this.appTabIndex = 2;
      })
    }
  }

  @Builder ListItemBuilder(label: string, icon: Resource, targetRoute: string) {
    Row() {
      Image(icon).width(22).height(22).fillColor(ColorConstants.TEXT_SECONDARY).margin({ right: 12 })
      Text(label).fontSize(15).fontColor(ColorConstants.TEXT_PRIMARY).layoutWeight(1)
      Image($r('sys.media.ohos_ic_public_arrow_right')).width(18).height(18).fillColor('#C0C0C0')
    }
    .width('100%')
    .padding({ top: 16, bottom: 16, left: 16, right: 16 })
    .onClick(() => {
      this.pageStack.pushPathByName(targetRoute, null);
    })
  }
}