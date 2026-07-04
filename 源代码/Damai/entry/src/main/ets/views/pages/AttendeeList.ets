import { ColorConstants } from '../../common/constants/ColorConstants';
import { AttendeeItem } from '../../models/UserExtrasModel';
import { UserExtrasViewModel } from '../../viewmodels/UserExtrasViewModel';

@Component
export struct AttendeeList {
  @Consume('pageStack') pageStack: NavPathStack;
  private viewModel: UserExtrasViewModel = new UserExtrasViewModel();
  @State attendees: AttendeeItem[] = [];

  // 👇 1. 核心修复：改为 async，处理后端真实数据，并去掉展开运算符
  async refreshData() {
    let rawList = await this.viewModel.getAttendees();

    // 👇 2. 字段映射：保护前端 UI 布局不受影响
    rawList.forEach((item: AttendeeItem) => {
      // 把后端的 attendeeId, realName, idCard 映射回前端 UI 绑定的旧字段
      item.id = item.id || (item.attendeeId ? item.attendeeId.toString() : '');
      item.name = item.name || item.realName || '';
      item.idType = item.idType || '身份证';
      item.idNumber = item.idNumber || item.idCard || '';
    });

    this.attendees = rawList;
  }

  build() {
    NavDestination() {
      Column() {
        Row() {
          Image($r('sys.media.ohos_ic_public_arrow_left')).width(24).height(24).fillColor(ColorConstants.TEXT_PRIMARY).onClick(() => this.pageStack.pop())
          Text('常用观演人').fontSize(20).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY).margin({ left: 16 })
        }.width('100%').padding({ left: 20, top: 40, bottom: 20 })

        List({ space: 15 }) {
          ForEach(this.attendees, (item: AttendeeItem) => {
            ListItem() {
              Column({ space: 8 }) {
                Row() {
                  Text(item.name).fontSize(18).fontWeight(FontWeight.Bold).fontColor(ColorConstants.TEXT_PRIMARY)
                  if (item.isDefault) {
                    Text('默认').fontSize(10).fontColor(ColorConstants.PRIMARY_RED).padding({ left: 4, right: 4, top: 2, bottom: 2 }).border({ width: 0.5, color: ColorConstants.PRIMARY_RED }).borderRadius(4).margin({ left: 8 })
                  }
                  Blank()
                  Image($r('sys.media.ohos_ic_public_edit')).width(18).height(18).fillColor('#999')
                    .onClick(() => {
                      this.pageStack.pushPathByName('AddAttendee', item);
                    })
                }.width('100%')
                Text(`${item.idType}：${item.idNumber}`).fontSize(14).fontColor(ColorConstants.TEXT_SECONDARY)
              }.width('100%').padding(20).backgroundColor(Color.White).borderRadius(12)
            }
          })
        }.width('100%').layoutWeight(1).padding({ left: 20, right: 20 })

        Button('添加新观演人').width('90%').height(45).backgroundColor(ColorConstants.PRIMARY_RED).fontColor(Color.White).borderRadius(ColorConstants.PILL_BORDER_RADIUS).margin({ bottom: 30 })
          .onClick(() => {
            this.pageStack.pushPathByName('AddAttendee', null);
          })
      }.width('100%').height('100%').backgroundColor(ColorConstants.BACKGROUND_LIGHT)
    }
    .hideTitleBar(true)
    .onShown(() => {
      this.refreshData();
    })
  }
}