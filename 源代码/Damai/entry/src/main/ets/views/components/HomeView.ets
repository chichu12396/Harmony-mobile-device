import { PublicEventItem } from '../../models/PublicEventModel';
import { LiveViewModel } from '../../viewmodels/LiveViewModel';
import { ColorConstants } from '../../common/constants/ColorConstants';

interface CategoryItem {
  name: string;
  color: string;
  icon: Resource;
}

@Component
export struct HomeView {
  @Consume('pageStack') pageStack: NavPathStack;
  @Consume('appTabIndex') appTabIndex: number;
  @Consume('liveCategory') liveCategory: string;
  @Consume('liveCity') currentCity: string;
  @Consume('searchKeyword') currentKeyword: string;

  private viewModel: LiveViewModel = new LiveViewModel();

  // 👇 1. 核心改造：将同步数组改为异步获取的 @State 变量
  @State cities: string[] = ['全国'];

  @State broadcastEvent: PublicEventItem | undefined = undefined;
  @State flashSaleEvent: PublicEventItem | undefined = undefined;
  @State allEvents: PublicEventItem[] = [];
  @State movieEvents: PublicEventItem[] = [];

  // 金刚区 10 个分类图标配置 (不变)
  private categoryGrid: CategoryItem[] = [
    { name: '演唱会', color: '#FF4D8F', icon: $r('app.media.yan') },
    { name: '话剧音乐剧', color: '#B366FF', icon: $r('app.media.hua') },
    { name: '电影', color: '#FFA500', icon: $r('app.media.dian') },
    { name: '体育', color: '#00BFFF', icon: $r('app.media.ti') },
    { name: '音乐节', color: '#FF3366', icon: $r('app.media.yin') },
    { name: '相声曲艺', color: '#FF8C00', icon: $r('app.media.xiang') },
    { name: '舞蹈舞剧', color: '#00CED1', icon: $r('app.media.wu') },
    { name: '展览', color: '#32CD32', icon: $r('app.media.zhan') },
    { name: '脱口秀', color: '#FF1493', icon: $r('app.media.tuo') },
    { name: '全部', color: '#A9A9A9', icon: $r('app.media.quan') }
  ];

  // 👇 2. 核心改造：组件挂载时，用 async/await 异步拉取字典数据和首屏列表
  async aboutToAppear() {

    this.cities = await this.viewModel.getAvailableCities();
    await this.refreshData();
  }

  doSearchJump() {
    this.liveCategory = '全部';
    this.pageStack.pushPathByName('LiveView', null);
  }

  // 👇 3. 核心改造：将数据刷新方法异步化
  async refreshData() {
    // 必看演出：取全部非电影数据
    let allData = await this.viewModel.getFilteredEvents('全部', this.currentCity);
    this.allEvents = allData.filter(e => e.category !== 'Movie');
    // 热映电影：只取电影数据
    this.movieEvents = await this.viewModel.getFilteredEvents('电影', '全国');

    this.broadcastEvent = await this.viewModel.getBroadcastEvent(this.currentCity);
    this.flashSaleEvent = await this.viewModel.getFlashSaleEvent(this.currentCity);
  }

  jumpToLive(categoryName: string) {
    this.liveCategory = categoryName === 'Livehouse' ? '音乐节' : categoryName;
    this.pageStack.pushPathByName('LiveView', null);
  }

  @Builder CityMenuBuilder() {
    Menu() {
      ForEach(this.cities, (city: string) => {
        MenuItem({ content: city }).onClick(async () => { // 加上 async
          this.currentCity = city;
          await this.refreshData(); // 加上 await
        })
      })
    }
  }

  build() {
    Scroll() {
      Column({ space: 15 }) {
        // ================= 1. 顶部：带地区选择的大麦风格搜索栏 =================
        Row({ space: 12 }) {
          Row({ space: 4 }) {
            Text(this.currentCity).fontSize(16).fontWeight(FontWeight.Bold).fontColor('#000')
            Image($r('sys.media.ohos_ic_public_arrow_down')).width(14).height(14).fillColor('#000')
          }.bindMenu(this.CityMenuBuilder())

          Row() {
            Image($r('app.media.ohos_ic_public_search')).width(16).height(16).fillColor('#999').margin({ left: 12, right: 8 })
            TextInput({ placeholder: '搜索明星、演出、场馆', text: this.currentKeyword })
              .fontSize(14).backgroundColor(Color.Transparent).layoutWeight(1).padding({ left: 0, right: 12 })
              .onChange((value: string) => {
                this.currentKeyword = value;
              })
              .onSubmit(() => {
                this.doSearchJump();
              })
          }
          .layoutWeight(1).height(38).backgroundColor(Color.White)
          .border({ width: 2, color: ColorConstants.PRIMARY_RED }).borderRadius(20)

          Button('搜索').backgroundColor(ColorConstants.PRIMARY_RED).height(38).borderRadius(20).fontColor(Color.White)
            .onClick(() => {
              this.doSearchJump();
            })
        }
        .width('100%').padding({ left: 16, right: 16, top: 10 })

        // ================= 2. 分类金刚区 =================
        Grid() {
          ForEach(this.categoryGrid, (item: CategoryItem) => {
            GridItem() {
              Column({ space: 6 }) {
                Column() {
                  Image(item.icon).width(24).height(24).fillColor(Color.White)
                }.width(48).height(48).backgroundColor(item.color).borderRadius(24).justifyContent(FlexAlign.Center)

                Text(item.name).fontSize(12).fontColor('#333').fontWeight(FontWeight.Medium)
              }
              .width('100%')
              .onClick(() => this.jumpToLive(item.name))
            }
          })
        }
        .columnsTemplate('1fr 1fr 1fr 1fr 1fr')
        .rowsTemplate('1fr 1fr')
        .height(160).width('100%').padding({ left: 10, right: 10 })

        // ================= 3. 抢票播报站 & 今日秒杀 =================
        Row({ space: 10 }) {
          // 左侧：抢票播报站
          if (this.broadcastEvent) {
            Column({ space: 8 }) {
              Text('抢票播报站').fontSize(16).fontWeight(FontWeight.Bold).fontStyle(FontStyle.Italic)
              Row({ space: 8 }) {
                // 👇 4. 字段对齐：posterUrl 改为 coverImage
                Image(this.broadcastEvent.coverImage || $r('app.media.icon')).width(50).height(65).borderRadius(6).backgroundColor('#CCC')
                Column({ space: 4 }) {
                  Text(this.broadcastEvent.title).fontSize(13).fontWeight(FontWeight.Bold).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis })
                  Text((this.broadcastEvent.tags && this.broadcastEvent.tags.length > 0) ?
                    (typeof this.broadcastEvent.tags === 'string' ? JSON.parse(this.broadcastEvent.tags || '[]')[0] : this.broadcastEvent.tags[0])
                    : '火热预约中')
                    .fontSize(10).fontColor(ColorConstants.PRIMARY_RED).padding(2).backgroundColor('#FFE5E5').borderRadius(4)
                }.alignItems(HorizontalAlign.Start).layoutWeight(1)
              }
            }
            .layoutWeight(1).height(105)
            .padding(12).backgroundColor(Color.White).borderRadius(12).alignItems(HorizontalAlign.Start)
            .onClick(() => {
              // 👇 5. 字段对齐：传递的参数改为 eventId
              let param: Record<string, string> = { 'eventId': this.broadcastEvent!.eventId };
              this.pageStack.pushPathByName('EventDetail', param);
            })
          }

          // 右侧：今日秒杀
          if (this.flashSaleEvent) {
            Column({ space: 8 }) {
              Text('今日秒杀').fontSize(16).fontWeight(FontWeight.Bold)
              Row({ space: 8 }) {
                // 👇 4. 字段对齐：posterUrl 改为 coverImage
                Image(this.flashSaleEvent.coverImage || $r('app.media.icon')).width(50).height(65).borderRadius(6).backgroundColor('#CCC')
                Column({ space: 4 }) {
                  Text(this.flashSaleEvent.title).fontSize(13).fontWeight(FontWeight.Bold).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis })
                  Row() {
                    Text(`￥${this.flashSaleEvent.minPrice}`).fontSize(14).fontColor(ColorConstants.PRIMARY_RED).fontWeight(FontWeight.Bold)
                    if (this.flashSaleEvent.originalPrice) {
                      Text(`￥${this.flashSaleEvent.originalPrice}`).fontSize(10).fontColor('#999').decoration({ type: TextDecorationType.LineThrough }).margin({ left: 2 })
                    }
                  }
                }.alignItems(HorizontalAlign.Start).layoutWeight(1)
              }
            }
            .layoutWeight(1).height(105)
            .padding(12).backgroundColor(Color.White).borderRadius(12).alignItems(HorizontalAlign.Start)
            .onClick(() => {
              // 👇 5. 字段对齐：传递的参数改为 eventId
              let param: Record<string, string> = { 'eventId': this.flashSaleEvent!.eventId };
              this.pageStack.pushPathByName('EventDetail', param);
            })
          }
        }
        .width('100%').padding({ left: 16, right: 16 })

        // ================= 4. 必看演出 (横向滚动列表) =================
        Column() {
          Row() {
            Text('必看演出').fontSize(18).fontWeight(FontWeight.Bold)
            Row() { Text('全部').fontSize(12).fontColor('#666'); Image($r('sys.media.ohos_ic_public_arrow_right')).width(12).height(12).fillColor('#666') }
            .onClick(() => this.jumpToLive('全部'))
          }.width('100%').justifyContent(FlexAlign.SpaceBetween).padding({ bottom: 12 })

          List({ space: 12 }) {
            ForEach(this.allEvents, (event: PublicEventItem) => {
              ListItem() {
                Column() {
                  Stack({ alignContent: Alignment.TopStart }) {
                    // 👇 4. 字段对齐
                    Image(event.coverImage || $r('app.media.icon')).width(110).height(150).borderRadius(8).backgroundColor('#E5E5E5')
                    Text(this.getCategoryName(event.category)).fontSize(10).fontColor(Color.White).backgroundColor('rgba(0,0,0,0.6)').padding(4).borderRadius({ topLeft: 8, bottomRight: 8 })
                  }
                  Text(event.title).fontSize(13).fontWeight(FontWeight.Medium).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }).margin({ top: 6, bottom: 4 }).width(110)
                  Text(`￥${event.minPrice} 起`).fontSize(14).fontColor(ColorConstants.PRIMARY_RED).fontWeight(FontWeight.Bold)
                }.alignItems(HorizontalAlign.Start).width(110)
                .onClick(() => {
                  // 👇 5. 字段对齐
                  let param: Record<string, string> = { 'eventId': event.eventId };
                  this.pageStack.pushPathByName('EventDetail', param);
                })
              }
            })
          }.listDirection(Axis.Horizontal).scrollBar(BarState.Off).width('100%').height(230)
        }.width('100%').padding(16).backgroundColor(Color.White).borderRadius({ topLeft: 16, topRight: 16 })

        // ================= 5. 热映电影 (横向滚动列表) =================
        Column() {
          Row() {
            Text('热映电影').fontSize(18).fontWeight(FontWeight.Bold)
            Row() { Text('全部').fontSize(12).fontColor('#666'); Image($r('sys.media.ohos_ic_public_arrow_right')).width(12).height(12).fillColor('#666') }
            .onClick(() => this.jumpToLive('电影'))
          }.width('100%').justifyContent(FlexAlign.SpaceBetween).padding({ bottom: 12 })

          List({ space: 12 }) {
            ForEach(this.movieEvents, (event: PublicEventItem) => {
              ListItem() {
                Column() {
                  Stack({ alignContent: Alignment.BottomStart }) {
                    // 👇 4. 字段对齐
                    Image(event.coverImage || $r('app.media.icon')).width(110).height(150).borderRadius(8).backgroundColor('#E5E5E5')
                    if (event.score) {
                      Text(`${event.score}分`).fontSize(14).fontColor('#FFB000').fontWeight(FontWeight.Bold).margin({ left: 6, bottom: 6 }).shadow({ radius: 2, color: '#000' })
                    }
                  }
                  Text(event.title).fontSize(13).fontWeight(FontWeight.Medium).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis }).margin({ top: 6, bottom: 8 }).width(110)
                  Button('购票').backgroundColor(ColorConstants.PRIMARY_ORANGE).fontColor(Color.White).width(90).height(28).fontSize(12).borderRadius(14)
                }.alignItems(HorizontalAlign.Center).width(110)
                .onClick(() => {
                  // 👇 5. 字段对齐
                  let param: Record<string, string> = { 'eventId': event.eventId };
                  this.pageStack.pushPathByName('EventDetail', param);
                })
              }
            })
          }.listDirection(Axis.Horizontal).scrollBar(BarState.Off).width('100%').height(230)
        }.width('100%').padding({ left: 16, right: 16, bottom: 40 }).backgroundColor(Color.White)
      }
    }.width('100%').height('100%').backgroundColor(ColorConstants.BACKGROUND_LIGHT).scrollBar(BarState.Off)
  }

  getCategoryName(engCat: string): string {
    const map: Record<string, string> = { 'Concert':'演唱会', 'Drama':'话剧', 'Movie':'电影', 'Sports':'体育', 'MusicFest':'音乐节', 'TalkShow':'脱口秀' };
    return map[engCat] || '演出';
  }
}