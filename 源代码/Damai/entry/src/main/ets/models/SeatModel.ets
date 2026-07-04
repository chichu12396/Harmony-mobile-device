// 单个座位的实体定义 (严格对齐后端 Seat.java)
export interface SeatItem {
  // ================= 严格对齐后端 =================
  seatId: number;        // 对应后端的 seatId
  showId: number;        // 对应后端的 showId
  rowNum: number;        // 对应后端的 rowNum
  colNum: number;        // 对应后端的 colNum
  price: number;         // 对应后端的 price
  status: number;        // 对应后端的 status (0:可选, 1:已售)

  // ================= 兼容旧UI =================
  id?: string;
  row?: number;
  col?: number;
  isBlank?: boolean;
  isSold?: boolean;
}

// 全局通用的影厅物理布局模板 (原样保留，用于 UI 渲染骨架)
export const STANDARD_SEAT_LAYOUT: number[][] = [
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
  [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0],
  [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0],
  [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0],
  [0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0],
  [0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0],
  [0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0],
  [0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 0]
];