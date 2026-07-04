import { ColorConstants } from '../../common/constants/ColorConstants';

@Component
export struct CustomerService {
  @Consume('pageStack') pageStack: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor(ColorConstants.TEXT_PRIMARY).onClick(() => this.pageStack.pop())
          Text('在线客服').fontSize(20).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY).margin({ left: 16 })
        }.width('100%').padding({ left: 20, top: 40, bottom: 20 }).backgroundColor(ColorConstants.BACKGROUND_LIGHT)

        // 聊天记录区
        Column({ space: 20 }) {
          // 客服的话
          Row() {
            Image($r('app.media.ohos_ic_public_user')).width(40).height(40).borderRadius(20).backgroundColor(Color.White)
            Text('您好！我是大麦智能客服，请问有什么可以帮您？').fontSize(14).backgroundColor(Color.White).padding(12).borderRadius(12).margin({ left: 12 })
          }.width('100%').alignItems(VerticalAlign.Top)

          // 用户的提问
          Row() {
            Text('我买错场次了，可以退票吗？').fontSize(14).backgroundColor(ColorConstants.PRIMARY_RED).fontColor(Color.White).padding(12).borderRadius(12).margin({ right: 12 })
            Image($r('app.media.ohos_ic_public_user')).width(40).height(40).borderRadius(20).backgroundColor(Color.Gray)
          }.width('100%').justifyContent(FlexAlign.End).alignItems(VerticalAlign.Top)
        }
        .width('100%').layoutWeight(1).padding(20).backgroundColor('#F5F5F5')

        // 底部输入区
        Row({ space: 10 }) {
          TextInput({ placeholder: '请输入您的问题...' }).layoutWeight(1).height(40).backgroundColor(Color.White).borderRadius(20)
          Button('发送').backgroundColor(ColorConstants.PRIMARY_RED).height(40)
        }.width('100%').padding(15).backgroundColor('#EFEFEF')
      }
      .width('100%').height('100%')
    }.hideTitleBar(true)
  }
}