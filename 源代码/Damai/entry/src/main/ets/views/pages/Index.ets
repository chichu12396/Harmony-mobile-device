// 1. 退两层回到 ets 目录，再进入 common
import { ColorConstants } from '../../common/constants/ColorConstants';

// 2. 退一层回到 views 目录，再进入 components
import { HomeView } from '../components/HomeView';
import { LiveView } from '../components/LiveView';
import { OrderList } from '../components/OrderList';
import { UserView } from '../components/UserView';
import { VenueView } from '../components/VenueView';
// 3. 都在 pages 目录下，是同级兄弟文件，直接用 ./ (当前目录)
import { EventDetail } from './EventDetail';
import { SeatSelect } from './SeatSelect';
import { Checkout } from './Checkout';
import { AttendeeList } from './AttendeeList';
import { AddressList } from './AddressList';
import { CustomerService } from './CustomerService';
import { About } from './About';
import { CinemaDetail } from './CinemaDetail';
import { RateView } from './RateView';
import { AddAttendee } from './AddAttendee';
import { AddAddress } from './AddAddress';
import { LoginView } from './LoginView';
@Entry
@Component
struct Index {
  @Provide('pageStack') pageStack: NavPathStack = new NavPathStack();
  // 👇 1. 新增：全局共享的 Tab 索引，0是首页，2是票夹
  @Provide('appTabIndex') appTabIndex: number = 0;
  // 👇 2. 新增：全局共享的订单过滤状态，默认看'全部'
  @Provide('orderFilter') orderFilter: string = 'all';
  // 👇 新增：全局共享的现场分类状态
  @Provide('liveCategory') liveCategory: string = '全部';
  @State currentIndex: number = 0;
  // 👇 新增这两个全局状态，让首页和现场页共享数据
  @Provide('liveCity') liveCity: string = '全国';
  @Provide('searchKeyword') searchKeyword: string = '';
  @Builder TabBuilder(title: string, targetIndex: number, icon: Resource) {
    Column() {
      Image(icon)
        .width(24).height(24)
        .fillColor(this.appTabIndex === targetIndex ? ColorConstants.PRIMARY_RED : ColorConstants.TEXT_SECONDARY)
      Text(title)
        .fontColor(this.appTabIndex === targetIndex ? ColorConstants.PRIMARY_RED : ColorConstants.TEXT_SECONDARY)
        .fontSize(10).margin({ top: 4 })
    }
    .width('100%').height('100%').justifyContent(FlexAlign.Center)
    .backgroundColor(this.appTabIndex === targetIndex ? '#1A165DFF' : 'transparent')
    .borderRadius(ColorConstants.PILL_BORDER_RADIUS)
    .padding({ top: 6, bottom: 6 })
  }

  // 全局路由映射表：告诉 Navigation 组件名字对应哪个页面
  @Builder
  PageMap(name: string, param?: object) {
    if (name === 'EventDetail') {
      EventDetail()
    } else if (name === 'SeatSelect') {
      SeatSelect()
    } else if (name === 'Checkout') {
      Checkout()
    }
    else if (name === 'AttendeeList') {
      AttendeeList()
    } else if (name === 'AddressList') {
      AddressList()
    } else if (name === 'CustomerService') {
      CustomerService()
    } else if (name === 'About') {
      About()
    }
    else if (name === 'LiveView') {
      LiveView()
    }
    else if (name === 'CinemaDetail') {
      CinemaDetail()
    }
    else if (name === 'RateView') { // 👇 注册评价页
      RateView()
    }
    else if (name === 'AddAttendee') { AddAttendee() }
    else if (name === 'AddAddress') { AddAddress() }
    else if (name === 'LoginView') {
      LoginView()
    }
  }

  build() {
    Navigation(this.pageStack) {
      Tabs({ barPosition: BarPosition.End, index: this.appTabIndex }) {
        TabContent() { HomeView() }.tabBar(this.TabBuilder('首页', 0, $r('app.media.home')))
        TabContent() { VenueView() }.tabBar(this.TabBuilder('影院·场馆', 1, $r('app.media.changguan')))
        // Tab 3 直接渲染 OrderList
        TabContent() { OrderList() }.tabBar(this.TabBuilder('票夹', 2, $r('app.media.ticket')))
        TabContent() { UserView() }.tabBar(this.TabBuilder('我的', 3, $r('app.media.my')))
      }
      .onChange((index: number) => { this.appTabIndex = index; })
      .backgroundColor(ColorConstants.BACKGROUND_LIGHT)
    }
    .hideTitleBar(true)
    .hideBackButton(true)
    .mode(NavigationMode.Stack)
    .navDestination(this.PageMap) // 绑定路由表
    .width('100%').height('100%')
  }
}
