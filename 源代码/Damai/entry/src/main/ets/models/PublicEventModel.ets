// 演出/活动项目实体模型 (严格对齐后端的 Event.java)
export interface PublicEventItem {
  // ================= 与后端 MySQL 严格对应的基础字段 =================
  eventId: string;       // 对应后端的 eventId (以前叫 id)
  venueId: string;       // 对应后端的 venueId
  title: string;         // 对应后端的 title
  category: string;      // 对应后端的 category (如 'Movie', 'Concert')
  coverImage: string;    // 对应后端的 coverImage (网络图片URL，以前叫 posterUrl)
  description?: string;  // 对应后端的 description
  venueName?: string;
  // ================= 兼容前端旧版 UI 的扩展字段 =================
  // 加了问号 '?' 代表可选，这样你的 UI 组件暂时不会报错。
  // 真实全栈开发中，这些附加信息通常会在后端通过写连表查询（VO），
  // 或者在前端 ViewModel 里多发几次请求拼装起来。
  city?: string;
  venue?: string;
  startTime?: string;
  minPrice?: number;
  originalPrice?: number;
  tags?: string[];
  isGlassmorphismUi?: boolean;
  score?: string;
  duration?: string;
}