// 用于页面间路由跳转传递的参数，与后端数据库解耦，保持原样即可！
export interface TicketParams {
  showtimeId?: string;
  movieTitle?: string;
  timeStr?: string;
  venueStr?: string;
  price?: number;
  posterUrl?: Resource | string;
  selectedSeats?: string; // 选座页之后才会用到
  realSeatIds?: string;
  orderId?: string;
}

// 订单主表 数据模型 (严格对齐后端的 Orders.java)
export interface OrderItem {
  // ================= 与后端 MySQL 严格对应的基础字段 =================
  orderId: number;         // 对应后端的 orderId (注意：后端是 Integer，前端是 number)
  userId: number;          // 对应后端的 userId
  showId: number;          // 对应后端的 showId
  totalAmount: number;     // 对应后端的 totalAmount
  orderStatus: number;     // 对应后端的 orderStatus (0:待支付, 1:已支付, 2:已取消)
  createTime?: string;     // 对应后端的 createTime (日期字符串)

  // ================= 兼容前端旧版 UI 的扩展字段 =================
  // 因为票夹列表展示需要海报、时间、场馆等信息，而订单表里只有 showId。
  // 等会儿我们在 ViewModel 里获取订单后，可以根据 showId 去查出场次信息补全这些字段。
  eventTitle?: string;
  seatsInfo?: string;
  posterUrl?: Resource | string;
  time?: string;
  location?: string;
  price?: number;
  status?: 'unpaid' | 'upcoming' | 'unrated' | 'refund' | 'finished';
  showtimeId?: string;
  rawSeats?: string;
}

// 👇 新增：票务明细 数据模型 (严格对齐后端的 Ticket.java)
export interface TicketItem {
  ticketId: number;
  orderId: number;
  seatId: number;
  attendeeId: number;
  ticketPrice: number;
}