import { UserExtrasViewModel } from '../../viewmodels/UserExtrasViewModel';
import { AddressItem } from '../../models/UserExtrasModel';

@Component
export struct AddAddress {
  @Consume('pageStack') pageStack: NavPathStack;
  private viewModel: UserExtrasViewModel = new UserExtrasViewModel();

  @State editId: string = '';
  @State name: string = '';
  @State phone: string = '';
  @State detail: string = '';

  aboutToAppear() {
    let params = this.pageStack.getParamByName('AddAddress')[0] as AddressItem;
    if (params && params.id) {
      this.editId = params.id;
      this.name = params.name || '';
      this.phone = params.phone || '';
      this.detail = params.detail || '';
    }
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor('#333').onClick(() => this.pageStack.pop())
          Text(this.editId ? '编辑收货地址' : '新增收货地址').fontSize(18).fontWeight(FontWeight.Bold).layoutWeight(1).textAlign(TextAlign.Center)
          Blank().width(24)
        }.width('100%').padding(16)

        Column() {
          Row() { Text('收货人').width(80).fontSize(16); TextInput({ placeholder: '请填写收货人姓名', text: this.name }).backgroundColor(Color.Transparent).onChange(v => this.name = v) }.height(56).border({ width: { bottom: 0.5 }, color: '#EEE' })
          Row() { Text('手机号').width(80).fontSize(16); TextInput({ placeholder: '请填写收货人手机号', text: this.phone }).backgroundColor(Color.Transparent).onChange(v => this.phone = v) }.height(56).border({ width: { bottom: 0.5 }, color: '#EEE' })
          Row() { Text('详细地址').width(80).fontSize(16); TextInput({ placeholder: '请填写详细地址，不少于4个字', text: this.detail }).backgroundColor(Color.Transparent).onChange(v => this.detail = v) }.height(56)
        }.padding(16).backgroundColor(Color.White)

        Blank()

        Button('保存')
          .width('90%').height(44).fontColor(Color.White).margin({ bottom: 20 })
          .linearGradient({ direction: GradientDirection.Right, colors: [['#FF9900', 0.0], ['#FF1268', 1.0]] })
          .onClick(async () => { // 👇 1. 加上 async
            if (this.name && this.phone && this.detail) {

              // 👇 2. 摒弃本地数组操作。由于没写后端接口，这里直接调用 addAddress 通融一下
              let newItem: AddressItem = {
                id: this.editId || ('AD_' + Date.now()),
                name: this.name,
                phone: this.phone,
                region: '所在地区',
                detail: this.detail
              } as AddressItem;

              await this.viewModel.addAddress(newItem);
              this.pageStack.pop();
            }
          })
      }.width('100%').height('100%').backgroundColor('#F2F3F5')
    }.hideTitleBar(true)
  }
}