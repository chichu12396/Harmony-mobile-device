import { UserProfile } from '../models/UserModel';
import { OrderItem } from '../models/OrderModel';
import { HttpUtil } from '../common/utils/HttpUtil';

export class UserViewModel {

  // 1. 获取当前用户信息 (测试数据固定取 userId: 1)
  async getUserInfo(userId: number = 1): Promise<UserProfile | undefined> {
    let res = await HttpUtil.get<UserProfile>('/api/user/info', { 'userId': userId } as Record<string, number>);
    if (res.code === 200 && res.data) {
      return res.data;
    }
    return undefined;
  }

  // 2. 根据不同的订单状态获取数量 (直接查库再过滤)
  async getOrderCountByStatus(statusStr: string, userId: number = 1): Promise<number> {
    let res = await HttpUtil.get<OrderItem[]>('/api/order/list', { 'userId': userId } as Record<string, number>);
    if (res.code === 200 && res.data) {
      // 匹配后端状态码映射：0:待支付(unpaid), 1:已支付待观演(upcoming), 2:已退款(refund)
      let targetStatus = -1;
      if (statusStr === 'unpaid') { targetStatus = 0; }
      if (statusStr === 'upcoming') { targetStatus = 1; }
      if (statusStr === 'refund') { targetStatus = 2; }

      return res.data.filter(o => o.orderStatus === targetStatus).length;
    }
    return 0;
  }

  // 3. 想看数量 (由于后端精简了User表，这里先做安全容错，直接返回0)
  async getWantToSeeCount(userId: number = 1): Promise<number> {
    let user = await this.getUserInfo(userId);
    // 使用严格判断防止 undefined
    if (user && user.wantToSeeCount !== undefined) {
      return user.wantToSeeCount;
    }
    return 0;
  }

  // 4. 关注数量
  async getFollowingCount(userId: number = 1): Promise<number> {
    let user = await this.getUserInfo(userId);
    if (user && user.followingCount !== undefined) {
      return user.followingCount;
    }
    return 0;
  }

  // 5. 看过数量
  async getSeenCount(userId: number = 1): Promise<number> {
    let user = await this.getUserInfo(userId);
    let finishedCount = await this.getOrderCountByStatus('finished', userId);

    let baseSeen = 0;
    if (user && user.seenCount !== undefined) {
      baseSeen = user.seenCount;
    }
    return baseSeen + finishedCount;
  }
}