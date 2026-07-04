import http from '@ohos.net.http';

export interface Result<T> {
  code: number;
  msg: string;
  data: T | null;
}

export class HttpUtil {
  private static readonly BASE_URL = 'http://10.0.2.2:8080';

  // 1. GET 请求 (已加上 Token 自动携带)
  public static async get<T>(url: string, extraData?: Record<string, string | number | boolean>): Promise<Result<T>> {
    let httpRequest = http.createHttp();
    let finalUrl = HttpUtil.BASE_URL + url;
    let token = AppStorage.get<string>('token') || ''; // 👇 自动捞取 Token

    if (extraData) {
      let paramsArray: string[] = [];
      Object.keys(extraData).forEach(key => {
        paramsArray.push(`${key}=${encodeURIComponent(extraData[key].toString())}`);
      });
      finalUrl += '?' + paramsArray.join('&');
    }

    try {
      let response = await httpRequest.request(finalUrl, {
        method: http.RequestMethod.GET,
        header: {
          'Content-Type': 'application/json',
          'token': token,             // 👇 兼容常见的 Header Key
          'Authorization': token      // 👇 兼容标准的 Header Key
        },
        expectDataType: http.HttpDataType.OBJECT
      });
      if (response.responseCode === 200) { return response.result as Result<T>; }
      else { throw new Error(`HTTP Error: ${response.responseCode}`); }
    } catch (error) {
      return { code: 500, msg: '网络请求失败', data: null };
    } finally {
      httpRequest.destroy();
    }
  }

  // 2. 原版 POST 请求 (专供 Login 这种需要表单提交的接口)
  public static async post<T>(url: string, extraData?: Record<string, string | number | boolean>): Promise<Result<T>> {
    let httpRequest = http.createHttp();
    let extraDataStr = '';
    let token = AppStorage.get<string>('token') || '';

    if (extraData) {
      let paramsArray: string[] = [];
      Object.keys(extraData).forEach(key => {
        paramsArray.push(`${key}=${encodeURIComponent(extraData[key].toString())}`);
      });
      extraDataStr = paramsArray.join('&');
    }

    try {
      let response = await httpRequest.request(HttpUtil.BASE_URL + url, {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'token': token,
          'Authorization': token
        },
        extraData: extraDataStr,
        expectDataType: http.HttpDataType.OBJECT
      });
      if (response.responseCode === 200) { return response.result as Result<T>; }
      else { throw new Error(`HTTP Error: ${response.responseCode}`); }
    } catch (error) {
      return { code: 500, msg: '网络请求失败', data: null };
    } finally {
      httpRequest.destroy();
    }
  }

  // 👇 3. 新增：专供 Order 下单这种需要传 @RequestBody (JSON) 的接口！
  public static async postJson<T>(url: string, extraData?: Object): Promise<Result<T>> {
    let httpRequest = http.createHttp();
    let token = AppStorage.get<string>('token') || '';

    try {
      let response = await httpRequest.request(HttpUtil.BASE_URL + url, {
        method: http.RequestMethod.POST,
        header: {
          'Content-Type': 'application/json', // 核心：声明发的是 JSON
          'token': token,
          'Authorization': token
        },
        extraData: JSON.stringify(extraData), // 核心：转成 JSON 字符串
        expectDataType: http.HttpDataType.OBJECT
      });
      if (response.responseCode === 200) { return response.result as Result<T>; }
      else { throw new Error(`HTTP Error: ${response.responseCode}`); }
    } catch (error) {
      return { code: 500, msg: '网络请求失败', data: null };
    } finally {
      httpRequest.destroy();
    }
  }
}