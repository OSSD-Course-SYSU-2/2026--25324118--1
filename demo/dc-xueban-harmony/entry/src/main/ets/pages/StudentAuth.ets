import {
  PRIMARY_COLOR, BG_COLOR, CARD_BG, TEXT_PRIMARY, TEXT_HINT, BORDER_COLOR,
  FORM_SUBJECT_OPTIONS
} from '../model/DataModel'
import { NavBar } from '../components/NavBar'
import { showToast } from '../common/ToastUtil'

@Entry
@Component
struct StudentAuth {
  @State subjectIdx: number = -1
  @State submitted: boolean = false
  @State schoolInput: string = ''
  @State majorInput: string = ''
  @State phoneInput: string = ''

  build() {
    Column() {
      NavBar({ title: '大学生认证' })

      Scroll() {
        Column() {
          Column() {
            this.FormSection()
          }
          .width('100%')
          .constraintSize({ maxWidth: 600 })
          .padding(18)
          .borderRadius(16)
          .backgroundColor(CARD_BG)
          .shadow({ radius: 6, color: '#10000000', offsetY: 2 })

          Button('提交认证')
            .width('100%')
            .constraintSize({ maxWidth: 600 })
            .height(44)
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .backgroundColor(PRIMARY_COLOR)
            .borderRadius(12)
            .margin({ top: 14 })
            .onClick(() => {
              this.submitted = true
              showToast(this, '认证已提交')
            })

          Text(this.submitted ? '认证已提交！通过后将生成教员对接编码（T开头），家长可通过编码联系您' :
            '认证通过后将生成教员对接编码（T开头），家长可通过编码联系您')
            .fontSize(12)
            .fontColor(TEXT_HINT)
            .textAlign(TextAlign.Center)
            .margin({ top: 20 })
            .constraintSize({ maxWidth: 600 })
            .lineHeight(20)
        }
        .padding({ left: 16, right: 16, top: 8, bottom: 16 })
        .alignItems(HorizontalAlign.Center)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(BG_COLOR)
  }

  @Builder
  FormSection() {
    Column() {
      Text('所在学校')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10 })

      TextInput({ placeholder: '如：中山大学' })
        .width('100%')
        .height(44)
        .fontSize(14)
        .borderRadius(12)
        .backgroundColor('#f5f5f5')
        .placeholderColor('#bbbbbb')
        .onChange((v: string) => { this.schoolInput = v })

      Text('所学专业')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10, top: 10 })

      TextInput({ placeholder: '如：数学与应用数学' })
        .width('100%')
        .height(44)
        .fontSize(14)
        .borderRadius(12)
        .backgroundColor('#f5f5f5')
        .placeholderColor('#bbbbbb')
        .onChange((v: string) => { this.majorInput = v })

      Text('联系方式')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10, top: 10 })

      TextInput({ placeholder: '请输入手机号（仅展示脱敏信息）' })
        .width('100%')
        .height(44)
        .fontSize(14)
        .borderRadius(12)
        .backgroundColor('#f5f5f5')
        .placeholderColor('#bbbbbb')
        .type(InputType.PhoneNumber)
        .onChange((v: string) => { this.phoneInput = v })

      Text('学生证上传')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10, top: 10 })

      Column() {
        Text('+')
          .fontSize(28)
          .fontColor('#cccccc')
        Text('点击上传学生证照片')
          .fontSize(12)
          .fontColor(TEXT_HINT)
          .margin({ top: 8 })
      }
      .width('100%')
      .padding(28)
      .borderRadius(12)
      .backgroundColor('#f5f5f5')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)

      Text('擅长科目')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10, top: 10 })

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(FORM_SUBJECT_OPTIONS, (s: string, i: number) => {
          Text(s)
            .fontSize(13)
            .padding({ left: 18, right: 18, top: 7, bottom: 7 })
            .borderRadius(20)
            .fontColor(this.subjectIdx === i ? Color.White : TEXT_PRIMARY)
            .backgroundColor(this.subjectIdx === i ? PRIMARY_COLOR : '#f5f5f5')
            .border({ width: 1, color: this.subjectIdx === i ? PRIMARY_COLOR : BORDER_COLOR })
            .margin({ right: 10, bottom: 10 })
            .onClick(() => {
              this.subjectIdx = i
            })
        }, (s: string) => s)
      }
    }
    .alignItems(HorizontalAlign.Start)
  }
}