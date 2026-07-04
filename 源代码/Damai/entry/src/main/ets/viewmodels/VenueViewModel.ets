import { VenueItem } from '../models/VenueModel';
import { PublicEventItem } from '../models/PublicEventModel';
// 👇 引入我们刚刚封装好的网络请求工具
import { HttpUtil } from '../common/utils/HttpUtil';

export class VenueViewModel {

  // 1. 动态获取城市列表
  async getAvailableCities(): Promise<string[]> {
    // 调用后端的 /api/venue/cities 接口
    let res = await HttpUtil.get<string[]>('/api/venue/cities');
    if (res.code === 200 && res.data) {
      // 保留前端自带的“全国”兜底选项，拼上数据库里的真实城市
      return ['全国', ...res.data];
    }
    // 降级容错方案
    return ['全国', '北京', '上海', '深圳'];
  }

  // 2. 动态获取影城品牌
  async getAvailableBrands(): Promise<string[]> {
    let res = await HttpUtil.get<string[]>('/api/venue/brands');
    if (res.code === 200 && res.data) {
      return ['全部品牌', ...res.data];
    }
    return ['全部品牌'];
  }

  // 3. 终极多维过滤 (先发网络请求获取基础列表，再在前端做精确过滤)
  async getFilteredVenues(
    cityName: string,
    tabIndex: number,
    keyword: string = '',
    venueCategory: string = '全部',
    brand: string = '全部品牌'
  ): Promise<VenueItem[]> {

    const targetType = tabIndex === 0 ? 'cinema' : 'venue';

    // 👇 核心修复 1：动态拼装参数。如果是“全国”，干脆不要把 city 放进参数里！
    let queryCity = (cityName === '全国' || cityName === '全国全城') ? '' : cityName;

    let params: Record<string, string> = {
      'type': targetType,
      'city': queryCity  // 👈 乖乖带上 city 参数，哪怕它是空的
    };

    // 发起真实的网络请求，传入动态处理好的 params
    let res = await HttpUtil.get<VenueItem[]>('/api/venue/list', params);

    let dbVenues: VenueItem[] = [];
    if (res.code === 200 && res.data) {
      dbVenues = res.data;

      // 👇 核心修复：遍历查出来的场馆，呼叫你早就写好的接口，把活动组装进去！
      // 为了不影响影院（cinema）的加载速度，我们只给场馆（venue）查活动
      for (let i = 0; i < dbVenues.length; i++) {
        let currentVenue = dbVenues[i];
        if (currentVenue.type === 'venue') {
          // 调用你 EventController 里的 listByVenue 接口
          let eventRes = await HttpUtil.get<PublicEventItem[]>(
            '/api/event/listByVenue',
            { 'venueId': currentVenue.venueId } as Record<string, string>
          );

          if (eventRes.code === 200 && eventRes.data) {
            // 把查出来的真实活动列表，赋值给当前场馆的 events 属性
            currentVenue.events = eventRes.data;
          }
        }
      }
    }

    // 👇 2. 拿到数据库的数据后，继续在前端执行关键词、品牌等二次过滤
    const categoryMap: Record<string, string> = {
      '全部': 'All', '演唱会': 'Concert', '话剧音乐剧': 'Drama', '电影': 'Movie',
      '体育': 'Sports', '音乐节': 'MusicFest', '舞蹈舞剧': 'Dance',
      '展览': 'Exhibition', '脱口秀': 'TalkShow', '相声曲艺': 'Crosstalk'
    };
    const targetEventCategory = categoryMap[venueCategory] || 'All';

    return dbVenues.filter((item: VenueItem) => {
      const isKeywordMatch = keyword.trim() === '' || item.name.includes(keyword) || item.address.includes(keyword);
      // 品牌过滤
      const isBrandMatch = (tabIndex === 1) || brand === '全部品牌' || item.brand === brand;
      return isKeywordMatch && isBrandMatch;
    }).map((venue: VenueItem) => {
      // 处理活动的过滤 (如果后端有传 events 过来的话)
      if (venue.type === 'venue' && venue.events) {
        const filteredEvents = venue.events.filter(event =>
        targetEventCategory === 'All' || event.category === targetEventCategory
        );
        venue.events = filteredEvents;
        return venue;
      }
      return venue;
    });
  }

  // 4. 获取推荐厂牌
  async getRecommendedBrand(cityName: string): Promise<VenueItem | undefined> {
    let queryCity = (cityName === '全国' || cityName === '全国全城') ? '' : cityName;

    let params: Record<string, string> = {
      'type': 'cinema',
      'city': queryCity
    };

    let res = await HttpUtil.get<VenueItem[]>('/api/venue/list', params);
    if (res.code === 200 && res.data && res.data.length > 0) { // 加个 length > 0 保底
      let brands = res.data.filter(v => v.isRecommendedBrand === 1);
      // 选出那个天选厂牌
      let targetBrand = brands.length > 0 ? brands[0] : res.data[0];

      // 👇 核心修复：单独为这个厂牌请求旗下活动！
      if (targetBrand) {
        let eventRes = await HttpUtil.get<PublicEventItem[]>(
          '/api/event/listByVenue',
          { 'venueId': targetBrand.venueId } as Record<string, string>
        );
        if (eventRes.code === 200 && eventRes.data) {
          targetBrand.events = eventRes.data; // 塞入真实的活动数据
        }
      }
      return targetBrand;
    }
    return undefined;
  }

  // 5. 获取知名场馆
  async getRecommendedVenue(cityName: string): Promise<VenueItem | undefined> {
    let queryCity = (cityName === '全国' || cityName === '全国全城') ? '' : cityName;

    let params: Record<string, string> = {
      'type': 'venue',
      'city': queryCity
    };

    let res = await HttpUtil.get<VenueItem[]>('/api/venue/list', params);
    if (res.code === 200 && res.data && res.data.length > 0) {
      let venues = res.data.filter(v => v.isRecommendedVenue === 1);
      // 选出那个天选场馆
      let targetVenue = venues.length > 0 ? venues[0] : res.data[0];

      // 👇 核心修复：单独为这个场馆请求旗下演出！
      if (targetVenue) {
        let eventRes = await HttpUtil.get<PublicEventItem[]>(
          '/api/event/listByVenue',
          { 'venueId': targetVenue.venueId } as Record<string, string>
        );
        if (eventRes.code === 200 && eventRes.data) {
          targetVenue.events = eventRes.data; // 塞入真实的活动数据
        }
      }
      return targetVenue;
    }
    return undefined;
  }
}