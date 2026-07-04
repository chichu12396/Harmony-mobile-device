import { SeatItem } from '../../models/SeatModel';
import { SeatViewModel } from '../../viewmodels/SeatViewModel';
import { TicketParams } from '../../models/OrderModel';

@Component
export struct SeatSelect {
  @Consume('pageStack') pageStack: NavPathStack;
  private viewModel: SeatViewModel = new SeatViewModel();

  // 接收上个页面传来的场次 ID
  @State showtimeId: string = '';
  @State movieTitle: string = '';
  @State timeStr: string = '';
  @State venueStr: string = '';
  @State posterUrl: Resource | string = '';

  // 座位矩阵数据
  @State seatMatrix: SeatItem[][] = [];
  // 用户当前选中的座位 ID 列表
  @State selectedSeatIds: string[] = [];
  @State selectedRealSeatIds: number[] = [];
  // 单张票价
  private unitPrice: number = 59;

  async aboutToAppear() {
    let params = this.pageStack.getParamByName('SeatSelect')[0] as TicketParams;
    if (params) {
      this.showtimeId = params.showtimeId || '';
      this.movieTitle = params.movieTitle || '';
      this.timeStr = params.timeStr || '';
      this.venueStr = params.venueStr || '';
      this.unitPrice = params.price || 59;
      this.posterUrl = params.posterUrl || '';
    }

    this.seatMatrix = await this.viewModel.getSeatMatrixForShowtime(Number(this.showtimeId) || 1);
  }

  // 👇 1. 核心修复：处理可能为 undefined 的 id
  toggleSeatSelection(seat: SeatItem) {
    if (seat.isBlank || seat.isSold || !seat.id) return; // 空白、已售、或者无ID直接返回

    let validId = seat.id as string; // 明确告诉编译器这是 string
    let index = this.selectedSeatIds.indexOf(validId);

    if (index === -1) {
      if (this.selectedSeatIds.length < 4) {
        this.selectedSeatIds.push(validId);
        this.selectedRealSeatIds.push(seat.seatId); // 👇 同步压入真实的数据库 ID
      }
    } else {
      this.selectedSeatIds.splice(index, 1);
      this.selectedRealSeatIds.splice(index, 1);    // 👇 同步剔除真实的数据库 ID
    }

  }

  build() {
    NavDestination() {
      Column() {
        // ================= 1. 顶部导航栏 =================
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor('#333').onClick(() => this.pageStack.pop())
          Text(this.venueStr.split(' | ')[0] || '选择座位')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .layoutWeight(1)
            .textAlign(TextAlign.Center)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
          Text('一起选座').fontSize(14).fontColor('#1684FC')
        }.width('100%').padding({ left: 16, right: 16, top: 16, bottom: 16 })

        // ================= 2. 图例区 (已售 / 可选 / 选中) =================
        Row({ space: 24 }) {
          Row({ space: 6 }) {
            Image($r('app.media.seat')).width(16).height(16).fillColor('#FF4D4F').borderRadius(4)
            Text('已售').fontSize(12).fontColor('#666')
          }
          Row({ space: 6 }) {
            Image($r('app.media.seat')).width(16).height(16).fillColor('#75CB0F').borderRadius(4)
            Text('可选').fontSize(12).fontColor('#666')
          }
          Row({ space: 6 }) {
            Image($r('app.media.seat')).width(16).height(16).fillColor('#1684FC').borderRadius(4)
            Text('选中').fontSize(12).fontColor('#666')
          }
        }.width('100%').justifyContent(FlexAlign.Center).padding({ bottom: 16 })

        // ================= 3. 选座主区域 =================
        Stack({ alignContent: Alignment.Top }) {
          // 银幕弧线
          Column() {
            Text('1号激光厅银幕').fontSize(10).fontColor('#999').margin({ top: 10 })
          }
          .width(200).height(30).border({ width: { top: 2 }, color: '#FF4D4F', radius: { topLeft: 100, topRight: 100 } }).margin({ top: 10 })

          // 座位滚动区
          Scroll() {
            Row() {
              // 左侧：排号指示条
              Column({ space: 8 }) {
                ForEach(this.seatMatrix, (row: SeatItem[], index: number) => {
                  Text((index + 1).toString()).fontSize(10).fontColor(Color.White).width(16).height(20).textAlign(TextAlign.Center)
                })
              }.backgroundColor('rgba(0,0,0,0.3)').borderRadius(8).padding({ top: 8, bottom: 8 }).margin({ right: 16 })

              // 右侧：座位矩阵
              Column({ space: 8 }) {
                ForEach(this.seatMatrix, (row: SeatItem[]) => {
                  Row({ space: 6 }) {
                    ForEach(row, (seat: SeatItem) => {
                      if (seat.isBlank) {
                        Row().width(20).height(20).backgroundColor(Color.Transparent)
                      } else {
                        Image($r('app.media.seat'))
                          .width(22).height(22)
                          .fillColor(
                            seat.isSold ? '#FF4D4F' : (
                              // 👇 2. 核心修复：加上 || '' 防止 undefined 报错
                              this.selectedSeatIds.includes(seat.id || '') ? '#1684FC' : '#75CB0F'
                            )
                          )
                          .onClick(() => {
                            this.toggleSeatSelection(seat);
                          })
                      }
                    })
                  }
                })
              }.alignItems(HorizontalAlign.Center)
            }.padding({ top: 60, bottom: 40 })
          }.scrollable(ScrollDirection.Horizontal).width('100%').height('100%')

        }.layoutWeight(1).width('100%').backgroundColor('#F5F6F8')

        // ================= 4. 底部信息与确认面板 =================
        Column() {
          Row() {
            Column({ space: 6 }) {
              Text(this.movieTitle).fontSize(16).fontWeight(FontWeight.Bold)
              Text(this.timeStr).fontSize(12).fontColor('#666')
            }.alignItems(HorizontalAlign.Start)
            Blank()
            Text('切换场次').fontSize(12).fontColor('#1684FC')
          }.width('100%').padding({ left: 16, right: 16, top: 16, bottom: 12 })

          // 显示已选的座位标签
          if (this.selectedSeatIds.length > 0) {
            Row({ space: 8 }) {
              ForEach(this.selectedSeatIds, (seatId: string) => {
                Row() {
                  Text(`${seatId.split('-')[0]}排${seatId.split('-')[1]}座`).fontSize(12).fontColor('#333')
                }.padding({ left: 8, right: 8, top: 4, bottom: 4 }).backgroundColor('#F2F3F5').borderRadius(4)
              })
            }.width('100%').padding({ left: 16, right: 16, bottom: 12 })
          }

          // 确认购买按钮
          Button(this.selectedSeatIds.length === 0 ? '请先选座' : `￥${this.selectedSeatIds.length * this.unitPrice} 确认选座`)
            .width('90%')
            .height(44)
            .backgroundColor(this.selectedSeatIds.length === 0 ? '#FFD4B3' : '#FF5400')
            .fontColor(Color.White)
            .enabled(this.selectedSeatIds.length > 0)
            .onClick(() => {
              let params: TicketParams = {
                // 👇 3. 把座位信息转换传递过去
                selectedSeats: this.selectedSeatIds.join(','),
                realSeatIds: this.selectedRealSeatIds.join(','),
                showtimeId: this.showtimeId,
                movieTitle: this.movieTitle,
                timeStr: this.timeStr,
                venueStr: this.venueStr,
                price: this.unitPrice,
                posterUrl: this.posterUrl
              };
              this.pageStack.pushPathByName('Checkout', params);
            })
            .margin({ bottom: 20 })
        }.width('100%').backgroundColor(Color.White).borderRadius({ topLeft: 16, topRight: 16 })
      }
      .width('100%').height('100%').backgroundColor(Color.White)
    }
    .hideTitleBar(true)
  }
}