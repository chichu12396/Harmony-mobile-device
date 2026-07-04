import { PublicEventItem } from './PublicEventModel';

// 1. 单个场次模型 (严格对齐后端 ShowSession.java)
export interface ShowSessionItem {
  showId: number;        // 对应后端的 showId
  eventId: string;       // 对应后端的 eventId
  showTime: string;      // 对应后端的 showTime (后端传来的日期字符串)
  hallName: string;      // 对应后端的 hallName
  availableStock: number;// 对应后端的 availableStock (剩余库存)

  // ================= 兼容旧UI =================
  id?: string;
  startTime?: string;
  endTime?: string;
  langVersion?: string;
  hall?: string;
  price?: number;
  vipPrice?: number;
}

// 2. 单日排期模型 (前端 UI 聚合专用，保留原样)
export interface DailySchedule {
  dateLabel: string;
  showtimes: ShowSessionItem[]; // 替换为新的场次类型
}

// 3. 影院中的单部电影排期模型 (保留原样)
export interface CinemaMovieSchedule {
  movieId: string;
  schedules: DailySchedule[];
}

// 4. 影院全局排期模型 (保留原样)
export interface CinemaDetailData {
  cinemaId: string;
  movieSchedules: CinemaMovieSchedule[];
}