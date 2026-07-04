@Component
export struct About {
  @Consume('pageStack') pageStack: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor('#333').onClick(() => this.pageStack.pop())
          Text('关于大麦').fontSize(18).fontWeight(FontWeight.Bold).layoutWeight(1).textAlign(TextAlign.Center)
          Blank().width(24)
        }.width('100%').padding(16).backgroundColor(Color.White)

        Scroll() {
          Column({ space: 20 }) {
            // 大麦 Logo 占位 (红粉相间)
            Row() {
              Text('大麦').fontSize(36).fontWeight(FontWeight.Bolder).fontColor('#FF1268')
            }.margin({ top: 30, bottom: 20 })

            Text('　　大麦网成立于2004年，是全球华语排名领先的知名票务品牌，我们致力于为用户提供演唱会、音乐会、话剧、体育比赛等上万种门票订购服务。我们在为用户提供真实票源的同时，持续创新售前导购能力并着力提升售后服务，用“一张票”拉近用户与现场娱乐的距离，通过现场娱乐为生活带去更多新鲜与乐趣。')
              .fontSize(15).lineHeight(26).fontColor('#333')

            Text('　　在大麦App，我们引入了丰富的演出项目与资讯，方便用户快速找到感兴趣的演出；支持在线选座，支持支付宝支付、微信支付等多种支付方式方便您的支付；在取票验票时，我们支持电子票、纸质票快递等多种方式，使演出观看更为便捷。')
              .fontSize(15).lineHeight(26).fontColor('#333')

            Text('　　感谢您对大麦网的支持，如果在购买过程中有任何疑问，请拨打客服热线1010-3721。').fontSize(15).lineHeight(26).fontColor('#333')

            Column({ space: 8 }) {
              Text('举报投诉邮箱：').fontSize(15).fontColor('#333')
              Text('damai_tousu@member.alibaba.com').fontSize(15).fontColor('#333')
              Text('违法不良信息举报电话：020-62108294').fontSize(15).fontColor('#333')
            }.width('100%').alignItems(HorizontalAlign.Start).margin({ top: 10 })

            Column({ space: 8 }) {
              Text('手机版 9.0.20').fontSize(14).fontColor('#333')
              Row() {
                Text('备案号：').fontSize(14).fontColor('#333')
                Text('京ICP备11043884号-17A').fontSize(14).fontColor('#1684FC') // 蓝色链接
              }
            }.margin({ top: 60, bottom: 40 }).alignItems(HorizontalAlign.Center).width('100%')

          }.padding({ left: 24, right: 24 })
        }.width('100%').layoutWeight(1).backgroundColor(Color.White)
      }.width('100%').height('100%')
    }.hideTitleBar(true)
  }
}