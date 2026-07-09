import { router } from '@kit.ArkUI'
import { preferences } from '@kit.ArkData'
import {
  PRIMARY_COLOR, PRIMARY_LIGHT, ORANGE_COLOR, ORANGE_LIGHT,
  BLUE_COLOR, BLUE_LIGHT, BG_COLOR, CARD_BG, TEXT_PRIMARY, TEXT_HINT
} from '../model/DataModel'
import { BottomNav } from '../components/BottomNav'
import { PopupDialog } from '../components/PopupDialog'

@Entry
@Component
struct Index {
  dialogController: CustomDialogController = new CustomDialogController({
    builder: PopupDialog(),
    autoCancel: false,
    alignment: DialogAlignment.Center,
    customStyle: true
  })

  aboutToAppear() {
    let context = getContext(this)
    try {
      let prefs = preferences.getPreferencesSync(context, { name: 'dc_xueban_prefs' })
      let firstOpen = prefs.getSync('first_open', '') as string
      if (!firstOpen) {
        prefs.putSync('first_open', '1')
        prefs.flushSync()
        setTimeout(() => {
          this.dialogController.open()
        }, 500)
      }
    } catch (e) {
      setTimeout(() => {
        this.dialogController.open()
      }, 500)
    }
  }

  build() {
    Column() {
      Scroll() {
        Column() {
          Column() {
            Text('DC学伴')
              .fontSize(28)
              .fontWeight(FontWeight.Bolder)
              .fontColor(PRIMARY_COLOR)
              .letterSpacing(2)
            Text('大学生家教 · 编码对接 · 安全透明')
              .fontSize(12)
              .fontColor(TEXT_HINT)
              .margin({ top: 8 })
          }
          .width('100%')
          .padding({ top: 36, bottom: 24 })
          .alignItems(HorizontalAlign.Center)

          this.EntryCard('师', '找老师', '家长筛选优质大学生教员', PRIMARY_LIGHT, PRIMARY_COLOR, 'pages/TeacherList')
          this.EntryCard('需', '发布家教需求', '家长一键发布辅导需求', BLUE_LIGHT, BLUE_COLOR, 'pages/ParentPost')
          this.EntryCard('单', '大学生找单', '教员反向筛选家长需求', ORANGE_LIGHT, ORANGE_COLOR, 'pages/StudentFind')
        }
        .padding({ left: 16, right: 16 })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)

      BottomNav({ activeTab: 'home' })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(BG_COLOR)
  }

  @Builder
  EntryCard(icon: string, name: string, desc: string, bgColor: ResourceColor, iconColor: ResourceColor, url: string) {
    Row() {
      Row() {
        Text(icon)
          .fontSize(22)
          .fontWeight(FontWeight.Bolder)
          .fontColor(iconColor)
      }
      .width(48)
      .height(48)
      .borderRadius(14)
      .backgroundColor(bgColor)
      .justifyContent(FlexAlign.Center)

      Column() {
        Text(name)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(TEXT_PRIMARY)
        Text(desc)
          .fontSize(12)
          .fontColor(TEXT_HINT)
          .margin({ top: 4 })
      }
      .alignItems(HorizontalAlign.Start)
      .margin({ left: 14 })
      .layoutWeight(1)

      Text('›')
        .fontSize(20)
        .fontColor('#cccccc')
    }
    .width('100%')
    .padding(22)
    .margin({ bottom: 14 })
    .borderRadius(16)
    .backgroundColor(CARD_BG)
    .shadow({ radius: 6, color: '#10000000', offsetY: 2 })
    .onClick(() => {
      router.pushUrl({ url: url }).catch(() => {})
    })
  }
}