import { router } from '@kit.ArkUI'
import {
  PRIMARY_COLOR, PRIMARY_LIGHT, BLUE_COLOR, BLUE_LIGHT,
  BG_COLOR, CARD_BG, TEXT_PRIMARY, TEXT_HINT,
  PLATFORM_RULES
} from '../model/DataModel'
import { BottomNav } from '../components/BottomNav'

@Entry
@Component
struct Mine {
  build() {
    Column() {
      Scroll() {
        Column() {
          Row() {
            Row() {
              Text('我')
                .fontSize(22)
                .fontWeight(FontWeight.Bold)
                .fontColor(PRIMARY_COLOR)
            }
            .width(56)
            .height(56)
            .borderRadius(28)
            .backgroundColor(PRIMARY_LIGHT)
            .justifyContent(FlexAlign.Center)

            Column() {
              Text('用户')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .fontColor(TEXT_PRIMARY)
              Text('选择您的身份进入')
                .fontSize(12)
                .fontColor(TEXT_HINT)
                .margin({ top: 4 })
            }
            .alignItems(HorizontalAlign.Start)
            .margin({ left: 14 })
          }
          .width('100%')
          .padding({ top: 24, bottom: 16 })

          Text('身份入口')
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor(TEXT_PRIMARY)
            .margin({ bottom: 16, left: 10 })
            .borderWidth({ left: 3 })
            .borderColor(PRIMARY_COLOR)
            .padding({ left: 10 })

          this.IdentityCard('学', '大学生认证', '认证后可浏览家长需求、接单授课',
            PRIMARY_LIGHT, PRIMARY_COLOR, 'pages/StudentAuth')
          this.IdentityCard('家', '家长入口', '无需认证，可直接发布家教需求、浏览教员',
            BLUE_LIGHT, BLUE_COLOR, 'pages/ParentPost')

          Text('平台规则')
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor(TEXT_PRIMARY)
            .margin({ top: 28, bottom: 16, left: 10 })
            .borderWidth({ left: 3 })
            .borderColor(PRIMARY_COLOR)
            .padding({ left: 10 })

          Column() {
            ForEach(PLATFORM_RULES, (r: string) => {
              Row() {
                Circle({ width: 6, height: 6 })
                  .fill(PRIMARY_COLOR)
                  .margin({ right: 10, top: 7 })
                Text(r)
                  .fontSize(13)
                  .fontColor(TEXT_PRIMARY)
                  .layoutWeight(1)
                  .lineHeight(22)
              }
              .width('100%')
              .margin({ bottom: 14 })
              .alignItems(VerticalAlign.Top)
            }, (r: string) => r)
          }
          .width('100%')
          .padding(18)
          .borderRadius(16)
          .backgroundColor(CARD_BG)
          .shadow({ radius: 6, color: '#10000000', offsetY: 2 })
        }
        .padding({ left: 16, right: 16 })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)

      BottomNav({ activeTab: 'mine' })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(BG_COLOR)
  }

  @Builder
  IdentityCard(icon: string, name: string, desc: string, bgColor: ResourceColor, iconColor: ResourceColor, url: string) {
    Row() {
      Row() {
        Text(icon)
          .fontSize(20)
          .fontWeight(FontWeight.Bolder)
          .fontColor(iconColor)
      }
      .width(44)
      .height(44)
      .borderRadius(12)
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