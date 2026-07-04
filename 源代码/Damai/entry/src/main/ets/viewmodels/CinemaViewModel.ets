import { ShowSessionItem } from '../models/CinemaScheduleModel';
import { PublicEventItem } from '../models/PublicEventModel';
import { VenueItem } from '../models/VenueModel';
import { HttpUtil } from '../common/utils/HttpUtil';

export class CinemaViewModel {

  // 1. 获取影院信息 (直接调用后端根据 ID 查询详情的接口，干净利落)
  async getCinemaInfo(venueId: string): Promise<VenueItem | undefined> {
    let res = await HttpUtil.get<VenueItem>(
      '/api/venue/detail',
      { 'venueId': venueId } as Record<string, string>
    );
    if (res.code === 200 && res.data) {
      return res.data;
    }
    return undefined;
  }

  // 2. 获取某家影院当前上映的所有电影详细信息
  async getMoviesForCinema(venueId: string): Promise<PublicEventItem[]> {
    let res = await HttpUtil.get<PublicEventItem[]>(
      '/api/event/listByVenue',
      { 'venueId': venueId } as Record<string, string>
    );
    if (res.code === 200 && res.data) {
      return res.data;
    }
    return [];
  }

  // 3. 获取某家影院某部电影的所有可选日期
  async getDatesForMovie(venueId: string, eventId: string): Promise<string[]> {
    let res = await HttpUtil.get<ShowSessionItem[]>(
      '/api/session/listByEvent',
      { 'eventId': eventId } as Record<string, string>
    );

    if (res.code === 200 && res.data) {
      // 后端的 showTime 可能是 "2026-05-09 14:30:00" 格式，提取前面的日期部分
      let dateSet = new Set<string>();
      res.data.forEach(session => {
        if (session.showTime) {
          dateSet.add(session.showTime.substring(0, 10)); // 截取 "YYYY-MM-DD"
        }
      });
      return Array.from(dateSet);
    }
    return [];
  }

  // 4. 获取终极数据：某电影 + 某日期 下的所有场次列表
  async getShowtimes(venueId: string, eventId: string, dateLabel: string): Promise<ShowSessionItem[]> {
    let res = await HttpUtil.get<ShowSessionItem[]>(
      '/api/session/listByEvent',
      { 'eventId': eventId } as Record<string, string>
    );

    if (res.code === 200 && res.data) {
      // 过滤出符合指定日期的场次
      return res.data.filter(session => session.showTime && session.showTime.startsWith(dateLabel));
    }
    return [];
  }
}