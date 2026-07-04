import { ColorConstants } from '../../common/constants/ColorConstants';
import { AddressItem } from '../../models/UserExtrasModel';
import { UserExtrasViewModel } from '../../viewmodels/UserExtrasViewModel';

@Component
export struct AddressList {
  @Consume('pageStack') pageStack: NavPathStack;
  private viewModel: UserExtrasViewModel = new UserExtrasViewModel();
  @State addresses: AddressItem[] = [];

  // 👇 1. 核心修复：改为 async，去掉展开运算符 [...]
  async refreshData() {
    this.addresses = await this.viewModel.getAddresses();
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor(ColorConstants.TEXT_PRIMARY).onClick(() => this.pageStack.pop())
          Text('收货地址').fontSize(20).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY).margin({ left: 16 })
        }.width('100%').padding({ left: 20, top: 40, bottom: 20 })

        List({ space: 15 }) {
          ForEach(this.addresses, (item: AddressItem) => {
            ListItem() {
              Column({ space: 8 }) {
                Row() {
                  Text(`${item.name}  ${item.phone}`).fontSize(16).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY)
                  Blank()
                  Image($r('sys.media.ohos_ic_public_edit')).width(18).height(18).fillColor('#999')
                    .onClick(() => {
                      this.pageStack.pushPathByName('AddAddress', item);
                    })
                }.width('100%')
                Text(`${item.region} ${item.detail}`).fontSize(14).fontColor(ColorConstants.TEXT_SECONDARY)
              }.width('100%').padding(20).backgroundColor(Color.White).borderRadius(12)
            }
          })
        }.width('100%').layoutWeight(1).padding({ left: 20, right: 20 })

        Button('添加新地址').width('90%').height(45).backgroundColor(ColorConstants.PRIMARY_RED).fontColor(Color.White).borderRadius(ColorConstants.PILL_BORDER_RADIUS).margin({ bottom: 30 })
          .onClick(() => {
            this.pageStack.pushPathByName('AddAddress', null);
          })
      }.width('100%').height('100%').backgroundColor(ColorConstants.BACKGROUND_LIGHT)
    }
    .hideTitleBar(true)
    .onShown(() => {
      this.refreshData();
    })
  }
}