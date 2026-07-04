import { UserExtrasViewModel } from '../../viewmodels/UserExtrasViewModel';
import { AttendeeItem } from '../../models/UserExtrasModel';

@Component
export struct AddAttendee {
  @Consume('pageStack') pageStack: NavPathStack;
  private viewModel: UserExtrasViewModel = new UserExtrasViewModel();

  @State editId: string = '';
  @State name: string = '';
  @State idNumber: string = '';
  @State isChecked: boolean = false;

  aboutToAppear() {
    let params = this.pageStack.getParamByName('AddAttendee')[0] as AttendeeItem;
    if (params) {
      // 👇 1. 核心字段兼容：同时提取后端新字段和 UI 旧字段，哪个有值用哪个
      this.editId = params.id || (params.attendeeId ? params.attendeeId.toString() : '');
      this.name = params.name || params.realName || '';
      this.idNumber = params.idNumber || params.idCard || '';
      if (this.editId) {
        this.isChecked = true;
      }
    }
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor('#333').onClick(() => this.pageStack.pop())
          Text(this.editId ? '编辑实名观演人' : '新增实名观演人').fontSize(18).fontWeight(FontWeight.Bold).layoutWeight(1).textAlign(TextAlign.Center)
          Blank().width(24)
        }.width('100%').padding(16)

        // 提示 Banner
        Row() {
          Text('!').fontSize(12).fontColor(Color.White).backgroundColor('#FF9900').width(16).height(16).textAlign(TextAlign.Center).borderRadius(8).margin({ right: 8 })
          Text('项目若有实名制购票或实名制入场要求，以详情页公示为准。特别提示：实名制入场项目要求本人持购票时填写的有效证件入场。').fontSize(12).fontColor('#FF6600').layoutWeight(1).lineHeight(18)
        }.width('100%').padding(16).backgroundColor('#FFF5E5')

        Column() {
          Row() { Text('姓名').width(80).fontSize(16).fontWeight(FontWeight.Bold); TextInput({ placeholder: '请填写观演人姓名', text: this.name }).backgroundColor(Color.Transparent).onChange(v => this.name = v) }.height(56).border({ width: { bottom: 0.5 }, color: '#EEE' })
          Row() { Text('证件类型').width(80).fontSize(16).fontWeight(FontWeight.Bold); Text('身份证').fontSize(16).fontWeight(FontWeight.Bold).layoutWeight(1); Image($r('sys.media.ohos_ic_public_arrow_right')).width(16).height(16).fillColor('#999') }.height(56).border({ width: { bottom: 0.5 }, color: '#EEE' })
          Row() { Text('证件号码').width(80).fontSize(16).fontWeight(FontWeight.Bold); TextInput({ placeholder: '请填写证件号码', text: this.idNumber }).backgroundColor(Color.Transparent).onChange(v => this.idNumber = v) }.height(56).border({ width: { bottom: 0.5 }, color: '#EEE' })

          Row() {
            Checkbox().select(this.isChecked).onChange(v => this.isChecked = v)
            Text('我已阅读并同意《实名须知》').fontSize(14).fontColor('#999')
          }.width('100%').margin({ top: 16 })
        }.padding(16).backgroundColor(Color.White).margin(16).borderRadius(12)

        Blank()

        Button('确定')
          .width('90%').height(44).fontColor(Color.White).margin({ bottom: 20 })
          .linearGradient({ direction: GradientDirection.Right, colors: [['#FF9900', 0.0], ['#FF1268', 1.0]] })
          .onClick(async () => { // 👇 2. 加上 async
            if (this.name && this.idNumber && this.isChecked) {

              // 👇 3. 构造同时满足前后端需求的混合对象，抛弃前端假修改逻辑
              let newItem: AttendeeItem = {
                attendeeId: this.editId ? parseInt(this.editId) : Date.now(), // 后端需求
                userId: 1,           // 后端需求：当前登录用户的 ID
                realName: this.name, // 后端需求
                idCard: this.idNumber,// 后端需求

                id: this.editId || ('AT_' + Date.now()), // 兼容旧版UI需求
                name: this.name,                         // 兼容旧版UI需求
                idType: '身份证',                         // 兼容旧版UI需求
                idNumber: this.idNumber                  // 兼容旧版UI需求
              } as AttendeeItem;

              // 真实场景如果是编辑，应该调用 updateAttendee；新增则调用 addAttendee。
              // 目前我们在 ViewModel 里统一用了 addAttendee 来容错
              await this.viewModel.addAttendee(newItem);
              this.pageStack.pop();
            }
          })
      }.width('100%').height('100%').backgroundColor('#F2F3F5')
    }.hideTitleBar(true)
  }
}