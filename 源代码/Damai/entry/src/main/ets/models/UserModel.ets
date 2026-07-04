// 订单角标数据统计 (保留)
export interface OrderStats {
  pendingPayment: number;
  pendingPerformance: number;
  pendingComment: number;
  afterSales: number;
}

// 用户数据实体模型 (严格对齐后端 User.java)
export interface UserProfile {
  // ================= 严格对齐后端 =================
  userId: number;        // 对应后端的 userId
  phone?: string;        // 对应后端的 phone
  nickname?: string;     // 对应后端的 nickname
  avatar?: string;       // 对应后端的 avatar (存的是图片路径或URL)
  registerTime?: string; // 对应后端的 registerTime

  // ================= 兼容旧UI =================
  uid?: string;
  avatarUrl?: Resource | string;
  memberType?: string;
  wantToSeeCount?: number;
  seenCount?: number;
  followingCount?: number;
  orderStats?: OrderStats;
  phoneNumber?: string;
}