import { router } from '@kit.ArkUI'
import { PRIMARY_COLOR, TEXT_HINT } from '../model/DataModel'

@Component
export struct BottomNav {
  @Prop activeTab: string = 'home'

  build() {
    Row() {
      Column() {
        Text('首')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.activeTab === 'home' ? PRIMARY_COLOR : TEXT_HINT)
        Text('首页')
          .fontSize(11)
          .fontColor(this.activeTab === 'home' ? PRIMARY_COLOR : TEXT_HINT)
          .margin({ top: 2 })
      }
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)
      .onClick(() => {
        router.replaceUrl({ url: 'pages/Index' })
      })

      Column() {
        Text('我')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.activeTab === 'mine' ? PRIMARY_COLOR : TEXT_HINT)
        Text('我的')
          .fontSize(11)
          .fontColor(this.activeTab === 'mine' ? PRIMARY_COLOR : TEXT_HINT)
          .margin({ top: 2 })
      }
      .layoutWeight(1)
      .justifyContent(FlexAlign.Center)
      .onClick(() => {
        router.replaceUrl({ url: 'pages/Mine' })
      })
    }
    .width('100%')
    .height(60)
    .backgroundColor(Color.White)
    .border({ width: { top: 0.5 }, color: '#eeeeee' })
  }
}