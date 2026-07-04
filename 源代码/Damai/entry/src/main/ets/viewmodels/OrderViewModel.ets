import { OrderItem } from '../models/OrderModel';
import { HttpUtil } from '../common/utils/HttpUtil';

export class OrderViewModel {

  // 1. 获取过滤后的订单列表 (连接后端接口)
  async getFilteredOrders(filter: string, userId: number = 1): Promise<OrderItem[]> {
    // 强制转换为 Record 避免 arkts-no-untyped-obj-literals 报错
    let res = await HttpUtil.get<OrderItem[]>('/api/order/list', { 'userId': userId } as Record<string, number>);

    let orderList: OrderItem[] = [];
    if (res.code === 200 && res.data) {
      orderList = res.data;
    }

    // 后端返回的全部订单，前端根据状态进行选项卡过滤
    if (filter === 'all') {
      return orderList;
    } else {
      // 状态映射：后端 0:待支付, 1:已支付(对应upcoming), 2:已取消(对应refund)
      let targetStatus = -1;
      if (filter === 'unpaid') { targetStatus = 0; }
      if (filter === 'upcoming') { targetStatus = 1; }
      if (filter === 'refund') { targetStatus = 2; }

      return orderList.filter(item => item.orderStatus === targetStatus);
    }
  }



  //=================================================================
  // 以下三个方法属于状态流转，由于我们在大作业中没有专门写后端接口，
  // 这里暂时用异步方法包裹并返回 true，保证前端 UI 点击时不会报错卡死。
  // 在真实的生产环境中，这里应该调用对应的 PUT / POST 接口更新 MySQL 状态。
  // =================================================================

  // 1. 调用后端的真实退票接口
  async cancelOrder(orderId: number): Promise<boolean> {
    // 这里的 orderId 必须是 Long 类型，注意传参格式
    let res = await HttpUtil.postJson<boolean>('/api/order/cancel', { 'orderId': orderId } as Record<string, number>);
    return res.code === 200 && res.data === true;
  }

  // 2. 调用后端的真实支付接口
  async payOrder(orderId: number): Promise<boolean> {
    let res = await HttpUtil.postJson<boolean>('/api/order/pay', { 'orderId': orderId } as Record<string, number>);
    return res.code === 200 && res.data === true;
  }

  async completeOrder(orderId: number): Promise<boolean> {
    return true;
  }

  async addNewOrder(order: OrderItem): Promise<boolean> {
    // 真正的高并发下单逻辑在前端 UI 应该直接调用后端的 /api/order/create 接口，
    // 这个本地 push 方法现在可以功成身退了。
    return true;
  }
}