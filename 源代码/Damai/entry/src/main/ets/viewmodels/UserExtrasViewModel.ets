import { AttendeeItem, AddressItem } from '../models/UserExtrasModel';
import { HttpUtil } from '../common/utils/HttpUtil';

export class UserExtrasViewModel {

  // 1. 从后端获取当前用户的观演人列表 (假设当前测试用户ID为1)
  async getAttendees(userId: number = 1): Promise<AttendeeItem[]> {
    // 👇 严格类型声明，避免 arkts-no-untyped-obj-literals 报错
    let res = await HttpUtil.get<AttendeeItem[]>('/api/attendee/list', { 'userId': userId } as Record<string, number>);
    if (res.code === 200 && res.data) {
      return res.data;
    }
    return [];
  }

  // 2. 新增观演人 (后端暂未写接口，先返回 true 通融一下UI组件)
  async addAttendee(item: AttendeeItem): Promise<boolean> {
    return true;
  }

  // 3. 获取地址操作 (后端暂未建表，返回空数组防止报错)
  async getAddresses(): Promise<AddressItem[]> {
    return [];
  }

  // 4. 新增地址
  async addAddress(item: AddressItem): Promise<boolean> {
    return true;
  }
}