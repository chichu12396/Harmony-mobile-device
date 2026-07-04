import { ColorConstants } from '../../common/constants/ColorConstants';
import { VenueItem } from '../../models/VenueModel';
import { PublicEventItem } from '../../models/PublicEventModel';
import { VenueViewModel } from '../../viewmodels/VenueViewModel';

@Component
export struct VenueView {
  @Consume('pageStack') pageStack: NavPathStack;

  private viewModel: VenueViewModel = new VenueViewModel();

  // 👇 1. 核心改造：由于数据是异步请求的，必须变成 @State 响应式变量，并给个初始兜底值
  @State cities: string[] = ['全国'];
  @State brands: string[] = ['全部品牌'];

  @State currentKeyword: string = '';
  @Watch('refreshData') @State currentVenueCategory: string = '全部';
  private venueCategories: string[] = ['全部', '演唱会', '话剧音乐剧', '电影', '体育', '音乐节', '舞蹈舞剧', '展览', '脱口秀', '相声曲艺'];

  @Watch('refreshData') @State currentBrand: string = '全部品牌';
  @Watch('refreshData') @Consume('liveCity') currentCity: string;
  @Watch('refreshData') @State currentTab: number = 0;

  @State recommendedBrand: VenueItem | undefined = undefined;
  @State recommendedVenue: VenueItem | undefined = undefined;
  @State displayList: VenueItem[] = [];

  // 👇 2. 替代被删掉的 MockFollowedVenueIds，在组件内部用一个本地状态来控制关注高亮
  @State localFollowedIds: string[] = [];

  @Builder BrandMenuBuilder() {
    Menu() {
      ForEach(this.brands, (brand: string) => {
        MenuItem({ content: brand })
          .onClick(() => {
            this.currentBrand = brand;
          })
      })
    }
  }

  @Builder CityMenuBuilder() {
    Menu() {
      ForEach(this.cities, (city: string) => {
        MenuItem({ content: city })
          .onClick(() => {
            this.currentCity = city;
          })
      })
    }
  }

  // 👇 3. 核心改造：组件挂载时，用 async/await 异步拉取字典数据和首屏列表
  async aboutToAppear() {
    this.cities = await this.viewModel.getAvailableCities();
    this.brands = await this.viewModel.getAvailableBrands();
    this.refreshData();
  }

  // 👇 4. 核心改造：将数据刷新方法标记为 async，并全部加上 await 等待后端响应
  async refreshData() {
    this.displayList = await this.viewModel.getFilteredVenues(this.currentCity, this.currentTab, this.currentKeyword, this.currentVenueCategory, this.currentBrand);
    this.recommendedBrand = await this.viewModel.getRecommendedBrand(this.currentCity);
    this.recommendedVenue = await this.viewModel.getRecommendedVenue(this.currentCity);
  }

  build() {
    Column() {
      // ================= 1. 顶部：带地区选择的搜索栏 =================
      Row({ space: 12 }) {
        Row({ space: 4 }) {
          Text(this.currentCity).fontSize(16).fontWeight(FontWeight.Bold).fontColor('#000')
          Image($r('sys.media.ohos_ic_public_arrow_down')).width(14).height(14).fillColor('#000')
        }
        .bindMenu(this.CityMenuBuilder())

        Row() {
          Image($r('app.media.ohos_ic_public_search')).width(16).height(16).fillColor('#999').margin({ left: 12, right: 8 })
          TextInput({ placeholder: '搜影院或场馆', text: this.currentKeyword })
            .fontSize(14).backgroundColor(Color.Transparent).layoutWeight(1).padding({ left: 0, right: 12 })
            .onChange((value: string) => {
              this.currentKeyword = value;
              this.refreshData();
            })
        }
        .layoutWeight(1).height(38).backgroundColor(Color.White)
        .border({ width: 2, color: ColorConstants.TEXT_PRIMARY }).borderRadius(20)
      }
      .width('100%').padding({ left: 16, right: 16, top: 10, bottom: 10 }).backgroundColor(ColorConstants.BACKGROUND_LIGHT)

      Scroll() {
        Column() {
          // ================= 2. 顶部双卡片：必看厂牌 & 知名场馆 =================
          Row({ space: 10 }) {
            // 左卡：必看厂牌
            if (this.recommendedBrand) {
              Column({ space: 8 }) {
                Row() { Text('必看厂牌').fontSize(16).fontWeight(FontWeight.Bold); Image($r('sys.media.ohos_ic_public_arrow_right')).width(14).height(14).fillColor(ColorConstants.TEXT_SECONDARY) }.width('100%').justifyContent(FlexAlign.SpaceBetween)
                Row({ space: 8 }) {
                  Image(this.recommendedBrand.imageUrl).width(40).height(40).borderRadius(20).backgroundColor('#FFE4E1')
                  Column() {
                    Text(this.recommendedBrand.name).fontSize(14).fontWeight(FontWeight.Bold).maxLines(1).textOverflow({overflow: TextOverflow.Ellipsis})
                    Text(`${this.recommendedBrand.events?.length || 0}场在售演出`).fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                  }.alignItems(HorizontalAlign.Start).layoutWeight(1)
                }
              }.layoutWeight(1).padding(12).backgroundColor(Color.White).borderRadius(12).alignItems(HorizontalAlign.Start)
            }

            // 右卡：知名场馆
            if (this.recommendedVenue) {
              Column({ space: 8 }) {
                Row() { Text('知名场馆').fontSize(16).fontWeight(FontWeight.Bold); Image($r('sys.media.ohos_ic_public_arrow_right')).width(14).height(14).fillColor(ColorConstants.TEXT_SECONDARY) }.width('100%').justifyContent(FlexAlign.SpaceBetween)
                Row({ space: 8 }) {
                  Image(this.recommendedVenue.imageUrl).width(40).height(40).borderRadius(8).backgroundColor('#E0F7FA')
                  Column() {
                    Text(this.recommendedVenue.name).fontSize(14).fontWeight(FontWeight.Bold).maxLines(1).textOverflow({overflow: TextOverflow.Ellipsis})
                    Text(`${this.recommendedVenue.events?.length || 0}场在售演出`).fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                  }.alignItems(HorizontalAlign.Start).layoutWeight(1)
                }
              }.layoutWeight(1).padding(12).backgroundColor(Color.White).borderRadius(12).alignItems(HorizontalAlign.Start)
            }
          }.width('100%').padding({ left: 16, right: 16, bottom: 16 })

          // ================= 3. 影院/场馆 Tab 切换头 =================
          Row({ space: 24 }) {
            Text('影院')
              .fontSize(this.currentTab === 0 ? 22 : 16).fontWeight(this.currentTab === 0 ? FontWeight.Bold : FontWeight.Normal)
              .fontColor(this.currentTab === 0 ? ColorConstants.TEXT_PRIMARY : ColorConstants.TEXT_SECONDARY)
              .onClick(() => animateTo({ duration: 300 }, () => this.currentTab = 0))

            Text('场馆')
              .fontSize(this.currentTab === 1 ? 22 : 16).fontWeight(this.currentTab === 1 ? FontWeight.Bold : FontWeight.Normal)
              .fontColor(this.currentTab === 1 ? ColorConstants.TEXT_PRIMARY : ColorConstants.TEXT_SECONDARY)
              .onClick(() => animateTo({ duration: 300 }, () => this.currentTab = 1))
          }.width('100%').padding({ left: 16, right: 16, bottom: 12 }).alignItems(VerticalAlign.Bottom)

          // ================= 4. 根据 Tab 渲染不同内容 =================
          if (this.currentTab === 0) {
            this.CinemaContentBuilder()
          } else {
            this.VenueContentBuilder()
          }
        }.width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Start)
      }.width('100%').layoutWeight(1).scrollBar(BarState.Off).align(Alignment.Top)
    }.width('100%').height('100%').backgroundColor(ColorConstants.BACKGROUND_LIGHT)
  }

  // ----------------- 影院列表构建器 -----------------
  @Builder CinemaContentBuilder() {
    Column() {
      Row({ space: 40 }) {
        Row({ space: 4 }) {
          Text(this.currentCity === '全国' ? '全国全城' : `${this.currentCity}全城`).fontSize(13).fontColor(ColorConstants.TEXT_PRIMARY)
          Image($r('sys.media.ohos_ic_public_arrow_down')).width(10).height(10).fillColor(ColorConstants.TEXT_PRIMARY)
        }
        .bindMenu(this.CityMenuBuilder())

        Row({ space: 4 }) {
          Text(this.currentBrand).fontSize(13).fontColor(this.currentBrand === '全部品牌' ? ColorConstants.TEXT_PRIMARY : ColorConstants.PRIMARY_RED)
          Image($r('sys.media.ohos_ic_public_arrow_down')).width(10).height(10).fillColor(this.currentBrand === '全部品牌' ? ColorConstants.TEXT_PRIMARY : ColorConstants.PRIMARY_RED)
        }
        .bindMenu(this.BrandMenuBuilder())
      }.width('100%').padding({ left: 16, right: 16, bottom: 12 }).justifyContent(FlexAlign.Start)

      if (this.displayList.length === 0) {
        Text('该城市暂无符合条件的影院').fontSize(14).fontColor(ColorConstants.TEXT_SECONDARY).margin({ top: 50 })
      } else {
        List({ space: 12 }) {
          ForEach(this.displayList, (cinema: VenueItem) => {
            ListItem() {
              Column({ space: 8 }) {
                Row() {
                  Text(cinema.name).fontSize(16).fontWeight(FontWeight.Bold).layoutWeight(1).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
                  Text('新人 ').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                  Text(`￥${cinema.minPrice}`).fontSize(18).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY)
                  Text('起').fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                }.width('100%').alignItems(VerticalAlign.Bottom)

                Row() {
                  Text(cinema.address).fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY).layoutWeight(1).maxLines(1).textOverflow({ overflow: TextOverflow.Ellipsis })
                  Text(cinema.distance).fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                }.width('100%')

                Row({ space: 6 }) {
                  // 👇 5. 修复：因为后端返回的 tags 是 JSON 格式的 string，这里需要做个兼容处理转回数组
                  ForEach(typeof cinema.tags === 'string' ? JSON.parse(cinema.tags || '[]') : (cinema.tags || []), (tag: string) => {
                    Text(tag).fontSize(10).fontColor(tag === '退票' || tag === '改签' ? '#1684FC' : ColorConstants.PRIMARY_ORANGE)
                      .padding({ left: 4, right: 4, top: 2, bottom: 2 }).border({ width: 0.5, color: tag === '退票' || tag === '改签' ? '#1684FC' : ColorConstants.PRIMARY_ORANGE }).borderRadius(4)
                  })
                }.width('100%')
              }
              .width('100%').padding(16).backgroundColor(Color.White).borderRadius(12)
              .onClick(() => {
                // 👇 6. 核心对接：路由跳转携带的 ID 改为最新对齐后端的 venueId
                let param: Record<string, string> = { 'cinemaId': cinema.venueId };
                this.pageStack.pushPathByName('CinemaDetail', param);
              })
            }
          })
        }.width('100%').padding({ left: 16, right: 16, bottom: 40 }).scrollBar(BarState.Off).height('100%')
      }
    }
  }

  // ----------------- 场馆列表构建器 -----------------
  @Builder VenueContentBuilder() {
    Column() {
      List({ space: 16 }) {
        ForEach(this.venueCategories, (cat: string) => {
          ListItem() {
            Text(cat).fontSize(14)
              .fontColor(this.currentVenueCategory === cat ? ColorConstants.TEXT_PRIMARY : ColorConstants.TEXT_SECONDARY)
              .fontWeight(this.currentVenueCategory === cat ? FontWeight.Bold : FontWeight.Normal)
              .onClick(() => this.currentVenueCategory = cat)
          }
        })
      }.listDirection(Axis.Horizontal).scrollBar(BarState.Off).width('100%').height(30).padding({ left: 16, right: 16, bottom: 10 })

      if (this.displayList.length === 0) {
        Text('该城市暂无场馆数据').fontSize(14).fontColor(ColorConstants.TEXT_SECONDARY).margin({ top: 50 })
      } else {
        List({ space: 16 }) {
          // 👇 7. 补充唯一键生成逻辑，用 venueId 防止复用报错
          ForEach(this.displayList, (venue: VenueItem) => {
            ListItem() {
              Column({ space: 12 }) {
                Row({ space: 12 }) {
                  Image(venue.imageUrl).width(60).height(60).borderRadius(30).backgroundColor('#E5E5E5')
                  Column({ space: 6 }) {
                    Row({ space: 8 }) {
                      Text(venue.name).fontSize(16).fontWeight(FontWeight.Bold)
                      Text('V').fontSize(10).fontColor(Color.White).backgroundColor(ColorConstants.PRIMARY_ORANGE).padding(2).borderRadius(4)
                    }
                    Text(venue.address).fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                    Text(`${venue.fansCount}粉丝 | ${venue.events?.length || 0}场在售演出`).fontSize(12).fontColor(ColorConstants.TEXT_SECONDARY)
                  }.alignItems(HorizontalAlign.Start).layoutWeight(1)

                  // 👇 8. 修复被删除的 Mock 假数据，改用组件内的 localFollowedIds 控制
                  Button(this.localFollowedIds.includes(venue.venueId) ? '已关注' : '+ 关注')
                    .backgroundColor(this.localFollowedIds.includes(venue.venueId) ? '#F2F3F5' : ColorConstants.PRIMARY_ORANGE)
                    .fontColor(this.localFollowedIds.includes(venue.venueId) ? '#999' : Color.White)
                    .height(28).fontSize(12)
                    .onClick(() => {
                      let idx = this.localFollowedIds.indexOf(venue.venueId);
                      if (idx > -1) {
                        this.localFollowedIds.splice(idx, 1);
                      } else {
                        this.localFollowedIds.push(venue.venueId);
                      }
                    })
                }.width('100%')

                if (venue.events && venue.events.length > 0) {
                  List({ space: 12 }) {
                    ForEach(venue.events, (event: PublicEventItem) => {
                      ListItem() {
                        Column() {
                          // 👇 9. 核心对接：图片资源对齐后端 coverImage，缺失则用占位灰色
                          Image(event.coverImage).width(100).height(135).borderRadius(8).backgroundColor('#E5E5E5')
                          Text(event.title).fontSize(12).fontWeight(FontWeight.Medium).maxLines(2).textOverflow({ overflow: TextOverflow.Ellipsis }).margin({ top: 6, bottom: 4 }).width(100)
                          Text(`￥${event.minPrice} 起`).fontSize(14).fontColor(ColorConstants.PRIMARY_RED).fontWeight(FontWeight.Bold)
                        }.alignItems(HorizontalAlign.Start).width(100)
                        .onClick(() => {
                          // 👇 10. 核心对接：路由跳转携带的 ID 改为最新对齐后端的 eventId
                          let param: Record<string, string> = { 'eventId': event.eventId };
                          this.pageStack.pushPathByName('EventDetail', param);
                        })
                      }
                    })
                  }.listDirection(Axis.Horizontal).scrollBar(BarState.Off).width('100%').height(210)
                }
              }
              .width('100%').padding(16).backgroundColor(Color.White).borderRadius(12)
            }
          }, (venue: VenueItem) => venue.venueId)
        }.width('100%').padding({ left: 16, right: 16, bottom: 40 }).scrollBar(BarState.Off).height('100%')
      }
    }
  }
}