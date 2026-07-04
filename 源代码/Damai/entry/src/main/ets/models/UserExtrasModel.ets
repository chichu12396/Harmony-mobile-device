// 1. 观演人模型 (严格对齐后端 Attendee.java)
export interface AttendeeItem {
  // ================= 严格对齐后端 =================
  attendeeId: number;    // 对应后端的 attendeeId
  userId: number;        // 对应后端的 userId
  realName: string;      // 对应后端的 realName
  idCard: string;        // 对应后端的 idCard

  // ================= 兼容旧UI =================
  id?: string;
  name?: string;
  idType?: string;
  idNumber?: string;
  isDefault?: boolean;
}

// 2. 收货地址模型 (暂未写后端表，保留原样)
export interface AddressItem {
  id: string;
  name: string;
  phone: string;
  region: string;
  detail: string;
  isDefault?: boolean;
}