import { PublicEventItem } from '../models/PublicEventModel';
import { HttpUtil } from '../common/utils/HttpUtil';

export class LiveViewModel {
  // 定义 UI 标签名与后台数据 Category 的映射关系
  private categoryMap: Record<string, string> = {
    '全部': 'All', '演唱会': 'Concert', '话剧音乐剧': 'Drama', '电影': 'Movie',
    '体育': 'Sports', '音乐节': 'MusicFest', '舞蹈舞剧': 'Dance',
    '展览': 'Exhibition', '脱口秀': 'TalkShow', '相声曲艺': 'Crosstalk'
  };

  // 1. 获取支持的城市列表
  async getAvailableCities(): Promise<string[]> {
    let res = await HttpUtil.get<string[]>('/api/venue/cities');
    if (res.code === 200 && res.data) {
      return ['全国', ...res.data];
    }
    return ['全国', '北京', '上海', '广州', '深圳', '成都'];
  }

  // 2. 终极多维过滤：分类、城市、关键字 (直接请求 Event 接口)
  async getFilteredEvents(categoryName: string, cityName: string = '全国', keyword: string = ''): Promise<PublicEventItem[]> {
    const targetCategory = this.categoryMap[categoryName] || 'All';

    // 👇 发起真实网络请求，直接拉取大盘演出数据
    let res = await HttpUtil.get<PublicEventItem[]>(
      '/api/event/list',
      { 'city': cityName, 'category': targetCategory } as Record<string, string>
    );

    let result: PublicEventItem[] = [];
    if (res.code === 200 && res.data) {
      result = res.data;
    }

    // 本地关键字搜索过滤
    if (keyword.trim() !== '') {
      result = result.filter(event =>
      (event.title && event.title.includes(keyword)) ||
        (event.venueName && event.venueName.includes(keyword))
      );
    }

    return result;
  }

  // 3. 获取抢票播报站数据 (复用大盘接口)
  async getBroadcastEvent(cityName: string): Promise<PublicEventItem | undefined> {
    let allEvents = await this.getFilteredEvents('全部', cityName);

    // 后端传过来的 tags 是字符串(如 '["即将开票"]')，String 的 includes 方法可以直接判断
    let events = allEvents.filter(e =>
    e.tags && (e.tags.includes('即将开票') || e.tags.includes('预售中'))
    );

    return events.length > 0 ? events[0] : (allEvents.length > 0 ? allEvents[0] : undefined);
  }

  // 4. 获取今日秒杀数据 (复用大盘接口)
  async getFlashSaleEvent(cityName: string): Promise<PublicEventItem | undefined> {
    let allEvents = await this.getFilteredEvents('全部', cityName);

    // 只要有划线原价的，就认为是秒杀活动
    let events = allEvents.filter(e => e.originalPrice !== undefined && e.originalPrice !== null);

    return events.length > 0 ? events[0] : (allEvents.length > 0 ? allEvents[0] : undefined);
  }
}