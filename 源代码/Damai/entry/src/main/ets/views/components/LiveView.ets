import { ColorConstants } from '../../common/constants/ColorConstants';
import { PublicEventItem } from '../../models/PublicEventModel';
import { LiveViewModel } from '../../viewmodels/LiveViewModel';

@Component
export struct LiveView {
  @Consume('pageStack') pageStack: NavPathStack;

  private viewModel: LiveViewModel = new LiveViewModel();
  @Watch('onFilterChange') @Consume('liveCategory') currentCategory: string;
  @Watch('onFilterChange') @Consume('liveCity') currentCity: string;
  @Watch('onFilterChange') @Consume('searchKeyword') currentKeyword: string;

  // 👇 1. 核心改造：转为异步方法
  async onFilterChange() {
    this.currentEventList = await this.viewModel.getFilteredEvents(this.currentCategory, this.currentCity, this.currentKeyword);
  }

  private categories: string[] = ['全部', '演唱会', '话剧音乐剧', '电影', '体育', '音乐节', '舞蹈舞剧', '展览', '脱口秀', '相声曲艺'];

  // 👇 2. 核心改造：将同步数组改为异步响应式状态
  @State cities: string[] = ['全国'];
  @State currentEventList: PublicEventItem[] = [];

  // 👇 3. 核心改造：初始化异步数据
  async aboutToAppear() {
    this.cities = await this.viewModel.getAvailableCities();
    this.currentEventList = await this.viewModel.getFilteredEvents(this.currentCategory, this.currentCity);
  }

  @Builder
  CityMenuBuilder() {
    Menu() {
      ForEach(this.cities, (city: string) => {
        MenuItem({ content: city })
          .onClick(async () => { // 加上 async
            this.currentCity = city;
            this.currentEventList = await this.viewModel.getFilteredEvents(this.currentCategory, this.currentCity, this.currentKeyword);
          })
      })
    }
  }

  // UI 结构保持绝对原样，只替换对应的变量名
  build() {
    NavDestination() {
      Column() {
        // ================= 1. 顶部：城市选择与搜索框 =================
        Row({ space: 12 }) {
          Image($r('sys.media.ohos_ic_public_arrow_left'))
            .width(24).height(24)
            .fillColor(ColorConstants.TEXT_PRIMARY)
            .onClick(() => this.pageStack.pop())
          Row({ space: 4 }) {
            Text(this.currentCity)
              .fontSize(16).fontWeight(FontWeight.Medium).fontColor(ColorConstants.TEXT_PRIMARY)
            Image($r('sys.media.ohos_ic_public_arrow_down'))
              .width(16).height(16).fillColor(ColorConstants.TEXT_PRIMARY)
          }
          .bindMenu(this.CityMenuBuilder())
          Row() {
            Image($r('app.media.ohos_ic_public_search'))
              .width(16)
              .height(16)
              .fillColor(ColorConstants.TEXT_SECONDARY)
              .margin({ left: 12, right: 8 })

            TextInput({ placeholder: '搜索明星、演出、场馆', text: this.currentKeyword })
              .fontSize(14)
              .placeholderColor(ColorConstants.TEXT_SECONDARY)
              .backgroundColor(Color.Transparent)
              .layoutWeight(1)
              .padding({ left: 0, right: 12 })
              .onChange(async (value: string) => { // 加上 async
                this.currentKeyword = value;
                this.currentEventList = await this.viewModel.getFilteredEvents(this.currentCategory, this.currentCity, this.currentKeyword);
              })
          }
          .layoutWeight(1)
          .height(36)
          .backgroundColor(ColorConstants.BORDER_LIGHT)
          .borderRadius(ColorConstants.PILL_BORDER_RADIUS)
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 12, bottom: 12 })
        .backgroundColor(Color.White)

        // ================= 2. 筛选区：横向滚动的胶囊 Tab =================
        List({ space: 12 }) {
          ForEach(this.categories, (item: string) => {
            ListItem() {
              Text(item)
                .fontSize(14)
                .fontColor(this.currentCategory === item ? ColorConstants.TEXT_WHITE : ColorConstants.TEXT_PRIMARY)
                .padding({ left: 16, right: 16, top: 6, bottom: 6 })
                .backgroundColor(this.currentCategory === item ? ColorConstants.PRIMARY_RED : ColorConstants.BACKGROUND_LIGHT)
                .borderRadius(ColorConstants.PILL_BORDER_RADIUS)
                .onClick(async () => { // 加上 async
                  this.currentCategory = item;
                  this.currentEventList = await this.viewModel.getFilteredEvents(this.currentCategory, this.currentCity, this.currentKeyword);
                })
            }
          })
        }
        .listDirection(Axis.Horizontal)
        .height(50)
        .scrollBar(BarState.Off)
        .width('100%')
        .padding({ left: 16, right: 16, bottom: 12 })
        .backgroundColor(Color.White)

        // ================= 3. 演出列表区 =================
        List({ space: 16 }) {
          ForEach(this.currentEventList, (event: PublicEventItem) => {
            ListItem() {
              Row({ space: 12 }) {
                // 👇 4. 字段对齐：由于 Model 里变成了 coverImage，这里需要同步修改
                Image(event.coverImage || $r('app.media.icon'))
                  .width(80)
                  .height(110)
                  .borderRadius(8)
                  .objectFit(ImageFit.Cover)

                Column() {
                  Text(event.title)
                    .fontSize(16)
                    .fontWeight(FontWeight.Bold)
                    .fontColor(ColorConstants.TEXT_PRIMARY)
                    .maxLines(2)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })

                  Blank()

                  Text(event.startTime || '时间待定').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                  Text(`${event.city} | ${event.venue || '场馆待定'}`)
                    .fontSize(12)
                    .fontColor(ColorConstants.TEXT_SECONDARY)
                    .margin({ top: 4 })

                  Row() {
                    Text('￥').fontSize(12).fontColor(Color.Red)
                    Text(event.minPrice ? event.minPrice.toString() : '0').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.Red)
                    Text(' 起').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)

                    Blank()

                    if (event.tags && event.tags.length > 0) {
                      // 👇 核心修复：先判断它是不是字符串。如果是，就解析成数组再取第 0 项！
                      Text(typeof event.tags === 'string' ? JSON.parse(event.tags || '[]')[0] : event.tags[0])
                        .fontSize(10)
                        .fontColor(ColorConstants.PRIMARY_RED)
                        .padding({ left: 4, right: 4, top: 2, bottom: 2 })
                        .border({ width: 0.5, color: ColorConstants.PRIMARY_RED })
                        .borderRadius(4)
                    }
                  }.margin({ top: 8 }).width('100%')
                }
                .layoutWeight(1).height(110).alignItems(HorizontalAlign.Start)
              }
              .width('100%').padding({ left: 16, right: 16 })
              .onClick(() => {
                // 👇 5. 字段对齐：跳转传递的参数名称对齐后端的 eventId
                let params: Record<string, string> = { 'eventId': event.eventId };
                this.pageStack.pushPathByName('EventDetail', params);
              })
            }
          })
        }
        .layoutWeight(1).padding({ top: 12 }).width('100%').height('80%').scrollBar(BarState.Off)
      }
      .width('100%').height('100%').backgroundColor(ColorConstants.BACKGROUND_LIGHT)
    }.hideTitleBar(true)
  }
}