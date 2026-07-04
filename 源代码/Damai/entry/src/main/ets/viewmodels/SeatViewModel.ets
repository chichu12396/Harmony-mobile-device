import { SeatItem, STANDARD_SEAT_LAYOUT } from '../models/SeatModel';
import { HttpUtil } from '../common/utils/HttpUtil';

export class SeatViewModel {

  /**
   * 生成最终的座位矩阵：物理模板 + 后端查出的真实售出状态
   * @param showId 场次ID (注意：对接后端改为了 number 类型)
   */
  async getSeatMatrixForShowtime(showId: number): Promise<SeatItem[][]> {

    // 1. 发起网络请求，获取后端真实座位状态
    let res = await HttpUtil.get<SeatItem[]>('/api/seat/listByShow', { 'showId': showId.toString() });

    let dbSeats: SeatItem[] = [];
    if (res.code === 200 && res.data) {
      dbSeats = res.data; // 拿到了包含了真实 seatId 和 status 的数组
    }

    let matrix: SeatItem[][] = [];

    // 2. 遍历物理模板，注入真实状态
    for (let r = 0; r < STANDARD_SEAT_LAYOUT.length; r++) {
      let rowArray: SeatItem[] = [];
      for (let c = 0; c < STANDARD_SEAT_LAYOUT[r].length; c++) {
        let isBlank = STANDARD_SEAT_LAYOUT[r][c] === 0;
        let realRow = r + 1;
        let realCol = c + 1;
        let seatIdUi = `${realRow}-${realCol}`; // 供前端 UI 循环渲染用的 Key

        // 👇 核心修复：默认把所有座位设为【已售/不可点】，只有从数据库里查到真实数据的，才给绿色！
        let isSold = true;
        let dbSeatId = 0;

        if (!isBlank && dbSeats.length > 0) {
          let targetSeat = dbSeats.find(s => s.rowNum === realRow && s.colNum === realCol);
          if (targetSeat) {
            isSold = (targetSeat.status === 1); // 数据库里有这个座位，再看它有没有被买走
            dbSeatId = targetSeat.seatId;       // 拿到真实的主键 ID
          }
        }

        // 把拼装好的 SeatItem 塞进矩阵
        rowArray.push({
          id: seatIdUi,
          seatId: dbSeatId, // 🌟 极其重要：一会传给下单接口就靠它了！
          row: realRow,
          col: realCol,
          isBlank: isBlank,
          isSold: isSold
        } as SeatItem);
      }
      matrix.push(rowArray);
    }

    return matrix;
  }
}