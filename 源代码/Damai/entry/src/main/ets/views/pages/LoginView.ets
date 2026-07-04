import { HttpUtil } from '../../common/utils/HttpUtil';
import { promptAction } from '@kit.ArkUI';

@Component
export struct LoginView {
  @Consume('pageStack') pageStack: NavPathStack;

  @State phone: string = '13800000001'; // 方便测试，默认填一个
  @State code: string = '';
  @State isLoggingIn: boolean = false;

  // 模拟发送验证码
  sendCode() {
    if (this.phone.length !== 11) {
      promptAction.showToast({ message: '请输入正确的11位手机号' });
      return;
    }
    this.code = '1234'; // 模拟收到的验证码
    promptAction.showToast({ message: '验证码已发送: 1234' });
  }

  // 执行登录动作
  async handleLogin() {
    if (!this.phone || !this.code) {
      promptAction.showToast({ message: '请填写手机号和验证码' });
      return;
    }

    this.isLoggingIn = true;

    // 调用你后端的快捷登录接口
    let res = await HttpUtil.post<Record<string, Object>>('/api/user/login', { 'phone': this.phone } as Record<string, string>);

    this.isLoggingIn = false;

    if (res.code === 200 && res.data) {
      // 登录成功！将 Token 和用户信息持久化保存到 AppStorage
      AppStorage.setOrCreate('token', res.data['token']);
      AppStorage.setOrCreate('currentUser', res.data['user']);

      promptAction.showToast({ message: '登录成功' });
      this.pageStack.pop(); // 返回上一页（比如“我的”页面）
    } else {
      promptAction.showToast({ message: res.msg || '登录失败' });
    }
  }

  build() {
    NavDestination() {
      Stack() {
        // 1. 极简浅色背景
        Column().width('100%').height('100%').backgroundColor('#F5F6F8')

        // 2. 毛玻璃登录卡片
        Column({ space: 24 }) {
          Text('欢迎来到大麦').fontSize(24).fontWeight(FontWeight.Bold).fontColor('#1D2129')
          Text('未注册的手机号验证后将自动创建账号').fontSize(12).fontColor('#86909C').margin({ top: -16 })

          // 手机号胶囊输入框
          TextInput({ placeholder: '请输入手机号', text: this.phone })
            .type(InputType.Number)
            .maxLength(11)
            .height(48)
            .borderRadius(999)
            .backgroundColor('#FFFFFF')
            .onChange((value: string) => this.phone = value)

          // 验证码区域
          Row({ space: 12 }) {
            TextInput({ placeholder: '验证码', text: this.code })
              .type(InputType.Number)
              .maxLength(4)
              .height(48)
              .layoutWeight(1)
              .borderRadius(999)
              .backgroundColor('#FFFFFF')
              .onChange((value: string) => this.code = value)

            Button('获取验证码')
              .height(48)
              .borderRadius(999)
              .backgroundColor('rgba(22, 93, 255, 0.1)')
              .fontColor('#FF5400')
              .onClick(() => this.sendCode())
          }.width('100%')

          // 登录胶囊按钮
          Button(this.isLoggingIn ? '登录中...' : '登录 / 注册')
            .width('100%')
            .height(48)
            .borderRadius(999)
            .backgroundColor('#FF1268')
            .fontColor('#FFFFFF')
            .fontWeight(FontWeight.Medium)
            .margin({ top: 12 })
            .onClick(async () => { await this.handleLogin() })

        }
        .width('85%')
        .padding(32)
        .backgroundColor('rgba(255, 255, 255, 0.65)') // 基础白底半透明
        .backdropBlur(20) // 毛玻璃效果
        .border({ width: 1.5, color: 'rgba(255, 255, 255, 0.8)' })
        .borderRadius(24)
        .shadow({ radius: 30, color: 'rgba(22, 93, 255, 0.08)', offsetY: 10 })
      }.width('100%').height('100%')
    }
    .hideTitleBar(true)
  }
}