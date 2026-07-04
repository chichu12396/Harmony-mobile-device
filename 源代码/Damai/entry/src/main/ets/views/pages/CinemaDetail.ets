import { PublicEventItem } from '../../models/PublicEventModel';
import { ShowSessionItem } from '../../models/CinemaScheduleModel'; // 👇 改为最新的排期模型
import { CinemaViewModel } from '../../viewmodels/CinemaViewModel';
import { VenueItem } from '../../models/VenueModel';
import { TicketParams } from '../../models/OrderModel';

@Component
export struct CinemaDetail {
  @Consume('pageStack') pageStack: NavPathStack;

  private viewModel: CinemaViewModel = new CinemaViewModel();

  // 当前接收到的影院 ID
  @State cinemaId: string = 'C_001';
  @State cinemaInfo: VenueItem | undefined = undefined;

  // ================= 联动状态机 =================
  @State movies: PublicEventItem[] = [];           // 1. 顶部海报列表
  @State selectedMovieIndex: number = 0;           // 2. 选中的海报索引

  @State availableDates: string[] = [];            // 3. 该电影的可选日期列表
  @State selectedDate: string = '';                // 4. 当前选中的日期

  @State currentShowtimes: ShowSessionItem[] = []; // 5. 最终要渲染的场次列表

  @State isWantToSee: boolean = false;
  // 👇 1. 新增：用组件局部状态替代被删掉的 MockWantToSeeIds，防止报错
  @State localWantToSeeIds: string[] = [];

  async aboutToAppear() { // 👇 2. 改为 async
    // 从路由接收影院 ID
    let params = this.pageStack.getParamByName('CinemaDetail')[0] as Record<string, string>;
    if (params && params.cinemaId) {
      this.cinemaId = params.cinemaId;
    }
    await this.loadInitialData();
  }

  // 👇 3. 初始化加载数据 (全异步)
  async loadInitialData() {
    this.cinemaInfo = await this.viewModel.getCinemaInfo(this.cinemaId);
    this.movies = await this.viewModel.getMoviesForCinema(this.cinemaId);
    if (this.movies.length > 0) {
      await this.handleMovieChange(0); // 默认选中第一部电影
    }
  }

  // 👇 4. 联动核心 1：切换电影海报时触发 (改为 async)
  async handleMovieChange(index: number) {
    this.selectedMovieIndex = index;
    const currentEventId = this.movies[index].eventId; // 字段对齐后端

    this.isWantToSee = this.localWantToSeeIds.includes(currentEventId);

    // 获取这部新电影的排期日期
    this.availableDates = await this.viewModel.getDatesForMovie(this.cinemaId, currentEventId);

    // 如果有日期，默认选中第一个日期
    if (this.availableDates.length > 0) {
      await this.handleDateChange(this.availableDates[0]);
    } else {
      this.selectedDate = '';
      this.currentShowtimes = [];
    }
  }

  // 👇 5. 联动核心 2：切换日期时触发 (改为 async)
  async handleDateChange(date: string) {
    this.selectedDate = date;
    const currentEventId = this.movies[this.selectedMovieIndex].eventId;
    // 终极查询：拉取当天的场次
    this.currentShowtimes = await this.viewModel.getShowtimes(this.cinemaId, currentEventId, date);
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.Top }) {
        Row().width('100%').height(250)
          .linearGradient({ direction: GradientDirection.Bottom, colors: [['#4A0E17', 0.0], ['#F2F3F5', 1.0]] })

        Column() {
          Row() {
            Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor(Color.White).onClick(() => this.pageStack.pop())
            Blank()
            Image($r('app.media.heart'))
              .width(24)
              .height(24)
              .fillColor(this.isWantToSee ? '#FF1268' : Color.White)
              .onClick(() => {
                const currentEventId = this.movies[this.selectedMovieIndex].eventId;
                this.isWantToSee = !this.isWantToSee;
                if (this.isWantToSee) {
                  this.localWantToSeeIds.push(currentEventId);
                } else {
                  this.localWantToSeeIds.splice(this.localWantToSeeIds.indexOf(currentEventId), 1);
                }
              })
          }.width('100%').padding({ left: 16, right: 16, top: 20, bottom: 20 })

          Scroll() {
            Column({ space: 16 }) {
              Column({ space: 12 }) {
                Row() {
                  Column({ space: 6 }) {
                    Text(`${this.cinemaInfo?.name || '未知影院'} >`).fontSize(18).fontWeight(FontWeight.Bold)
                    Text(`${this.cinemaInfo?.address || ''} ${this.cinemaInfo?.distance || ''}`).fontSize(12).fontColor('#666')
                    // 兼容后端 tags
                    Text(`好评度${this.cinemaInfo?.rating || '100%'} · ${(typeof this.cinemaInfo?.tags === 'string' ? JSON.parse(this.cinemaInfo.tags) : (this.cinemaInfo?.tags || [])).join(' · ')}`).fontSize(12).fontColor('#999')
                  }.alignItems(HorizontalAlign.Start).layoutWeight(1)

                  Row({ space: 16 }) {
                    Column({ space: 4 }) { Image($r('sys.media.ohos_ic_public_arrow_down')).width(20).height(20).fillColor('#333'); Text('电话').fontSize(10).fontColor('#666') }
                    Column({ space: 4 }) { Image($r('app.media.ohos_ic_public_user')).width(20).height(20).fillColor('#165DFF'); Text('地图').fontSize(10).fontColor('#666') }
                  }
                }.width('100%').alignItems(VerticalAlign.Center)
              }
              .width('100%').padding(16).backgroundColor(Color.White).borderRadius(12)
              .shadow({ radius: 10, color: 'rgba(0,0,0,0.05)' })

              // ================= 横向滑动的电影海报选择器 =================
              Column() {
                List({ space: 16, initialIndex: 0 }) {
                  ForEach(this.movies, (movie: PublicEventItem, index: number) => {
                    ListItem() {
                      // 👇 字段对齐：改为 coverImage
                      Image(movie.coverImage || $r('app.media.icon'))
                        .width(this.selectedMovieIndex === index ? 90 : 75)
                        .height(this.selectedMovieIndex === index ? 130 : 105)
                        .borderRadius(8)
                        .border({ width: this.selectedMovieIndex === index ? 2 : 0, color: '#FF5400' })
                        .shadow(this.selectedMovieIndex === index ? { radius: 10, color: 'rgba(255,84,0,0.3)' } : { radius: 0 })
                    }.onClick(async () => { // 加上 async
                      await this.handleMovieChange(index);
                    })
                  })
                }.listDirection(Axis.Horizontal).scrollBar(BarState.Off).width('100%').height(140)

                if (this.movies[this.selectedMovieIndex]) {
                  Text() {
                    Span(this.movies[this.selectedMovieIndex].title + ' ').fontSize(18).fontWeight(FontWeight.Bold)
                    Span(`淘票票评分 ${this.movies[this.selectedMovieIndex].score || '9.0'}`).fontSize(14).fontColor('#FFB000')
                  }.margin({ top: 12 })
                  // 👇 容错处理 tags
                  Text(`${this.movies[this.selectedMovieIndex].duration || '120分钟'} · ${(typeof (this.movies[this.selectedMovieIndex].tags as Object) === 'string' ? JSON.parse(this.movies[this.selectedMovieIndex].tags as Object as string) : (this.movies[this.selectedMovieIndex].tags || [])).join(' · ')} · 详情 >`)
                    .fontSize(12).fontColor('#666').margin({ top: 8 })
                }
              }.width('100%').padding({ top: 20 })

              // ================= 动态日期排期选择 =================
              if (this.availableDates.length > 0) {
                Row({ space: 20 }) {
                  ForEach(this.availableDates, (dateStr: string) => {
                    Text(dateStr)
                      .fontSize(14)
                      .fontWeight(this.selectedDate === dateStr ? FontWeight.Bold : FontWeight.Normal)
                      .fontColor(this.selectedDate === dateStr ? '#FF1268' : '#333')
                      .border({ width: { bottom: this.selectedDate === dateStr ? 2 : 0 }, color: '#FF1268' })
                      .padding({ bottom: 4 })
                      .onClick(async () => { // 加上 async
                        await this.handleDateChange(dateStr);
                      })
                  })
                }.width('100%').padding({ top: 10, bottom: 10 }).border({ width: { bottom: 0.5 }, color: '#EEE' })
              } else {
                Text('暂无排期').fontSize(14).fontColor('#999').margin({ top: 20 })
              }

              // ================= 动态场次列表 =================
              Column({ space: 12 }) {
                ForEach(this.currentShowtimes, (showtime: ShowSessionItem) => {
                  this.ShowtimeItemBuilder(showtime)
                })
              }.width('100%')

            }
            .padding({ left: 16, right: 16, bottom: 40 })
          }.layoutWeight(1).scrollBar(BarState.Off)
        }.width('100%').height('100%')
      }.width('100%').height('100%').backgroundColor('#F2F3F5')
    }
    .hideTitleBar(true)
  }

  // 👇 6. UI 字段兼容兜底：优先用旧UI字段，没有就从后端的 showTime 等真实字段里截取
  @Builder ShowtimeItemBuilder(st: ShowSessionItem) {
    Row() {
      Column({ space: 4 }) {
        Text(st.startTime || (st.showTime ? st.showTime.substring(11, 16) : '14:30')).fontSize(18).fontWeight(FontWeight.Bold)
        Text(st.endTime || '散场待定').fontSize(12).fontColor('#999')
      }.alignItems(HorizontalAlign.Start).width(80)

      Column({ space: 4 }) {
        Text(st.langVersion || '国语 2D').fontSize(14).fontColor('#333')
        Text(st.hall || st.hallName).fontSize(12).fontColor('#999')
      }.alignItems(HorizontalAlign.Start).layoutWeight(1)

      Column({ space: 4 }) {
        Row() { Text('新人价 ￥').fontSize(10).fontColor('#FF5400'); Text((st.price || 40).toString()).fontSize(18).fontColor('#FF5400').fontWeight(FontWeight.Bold) }
        Text(`影城卡价 ￥${st.vipPrice || 35}`).fontSize(10).fontColor('#999')
      }.alignItems(HorizontalAlign.End).margin({ right: 16 })

      Button('购票').backgroundColor('#FFE5E5').fontColor('#FF1268').fontSize(12).height(28).width(56)
        .onClick(() => {
          let params: TicketParams = {
            showtimeId: st.showId.toString(), // 字段对齐后端
            movieTitle: this.movies[this.selectedMovieIndex].title,
            timeStr: `${this.selectedDate} ${st.startTime || (st.showTime ? st.showTime.substring(11, 16) : '14:30')}`,
            venueStr: `${this.cinemaInfo?.name || ''} | ${st.hallName}`,
            price: st.price || 40,
            posterUrl: this.movies[this.selectedMovieIndex].coverImage // 字段对齐后端
          };
          this.pageStack.pushPathByName('SeatSelect', params);
        })
    }.width('100%').padding(16).backgroundColor(Color.White).borderRadius(12)
  }
}