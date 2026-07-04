import { PublicEventItem } from './PublicEventModel';

export interface VenueItem {
  // ================= 严格对齐后端 =================
  venueId: string;       // 对应后端的 venueId
  type: string;          // 对应后端的 type ('cinema' 或 'venue')
  name: string;
  city: string;
  address: string;
  brand?: string;
  minPrice?: number;
  distance?: string;
  tags?: string;         // 注意！后端传来的是 JSON 字符串，所以改成 string
  rating?: string;
  fansCount?: string;
  isRecommendedBrand?: number; // 后端传来的是 1/0
  isRecommendedVenue?: number; // 后端传来的是 1/0

  // ================= 兼容旧UI =================
  id?: string;           // 暂时保留防报错
  imageUrl?: Resource | string;
  events?: PublicEventItem[];
}