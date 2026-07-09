import { PRIMARY_COLOR, PLATFORM_RULES } from '../model/DataModel'

@CustomDialog
export struct PopupDialog {
  controller: CustomDialogController

  build() {
    Column() {
      Text('DC学伴平台须知')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(PRIMARY_COLOR)
        .margin({ bottom: 24 })

      Column() {
        ForEach(PLATFORM_RULES, (rule: string) => {
          Row() {
            Circle({ width: 7, height: 7 })
              .fill(PRIMARY_COLOR)
              .margin({ right: 10, top: 7 })
            Text(rule)
              .fontSize(14)
              .fontColor('#333333')
              .layoutWeight(1)
              .lineHeight(22)
          }
          .alignItems(VerticalAlign.Top)
          .margin({ bottom: 14 })
          .width('100%')
        }, (rule: string) => rule)
      }
      .margin({ bottom: 28 })

      Button('我已了解')
        .width('100%')
        .height(44)
        .backgroundColor(PRIMARY_COLOR)
        .fontColor(Color.White)
        .fontSize(15)
        .fontWeight(FontWeight.Bold)
        .borderRadius(12)
        .onClick(() => {
          this.controller.close()
        })
    }
    .padding({ left: 28, right: 28, top: 32, bottom: 28 })
    .borderRadius(20)
    .backgroundColor(Color.White)
  }
}