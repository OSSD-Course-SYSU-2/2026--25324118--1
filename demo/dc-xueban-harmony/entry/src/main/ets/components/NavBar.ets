import { router } from '@kit.ArkUI'
import { PRIMARY_COLOR } from '../model/DataModel'

@Component
export struct NavBar {
  @Prop title: string = ''

  build() {
    Row() {
      Row() {
        Text('<')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .margin({ right: 4 })
        Text('返回')
          .fontSize(14)
          .fontColor(Color.White)
      }
      .onClick(() => {
        try {
          router.back()
        } catch (e) {
          router.replaceUrl({ url: 'pages/Index' }).catch(() => {})
        }
      })
      .layoutWeight(1)

      Text(this.title)
        .fontSize(17)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.White)
        .layoutWeight(2)
        .textAlign(TextAlign.Center)

      Row()
        .layoutWeight(1)
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor(PRIMARY_COLOR)
    .alignItems(VerticalAlign.Center)
  }
}