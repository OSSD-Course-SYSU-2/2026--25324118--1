import {
  PRIMARY_COLOR, BG_COLOR, CARD_BG, TEXT_PRIMARY, TEXT_HINT, BORDER_COLOR,
  FORM_GRADE_OPTIONS, FORM_SUBJECT_OPTIONS
} from '../model/DataModel'
import { NavBar } from '../components/NavBar'
import { showToast } from '../common/ToastUtil'

@Entry
@Component
struct ParentPost {
  @State gradeIdx: number = -1
  @State subjectIdx: number = -1
  @State submitted: boolean = false
  @State commuteInput: string = ''
  @State phoneInput: string = ''
  @State remarkInput: string = ''

  build() {
    Column() {
      NavBar({ title: '发布家教需求' })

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

          Button('提交需求')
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
              showToast(this, '需求已提交')
            })

          Text(this.submitted ? '需求已提交！系统将生成家长对接编码（P开头），教员通过编码联系您' :
            '提交后系统将生成家长对接编码（P开头），教员通过编码联系您')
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
      Text('孩子学段')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10 })

      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(FORM_GRADE_OPTIONS, (g: string, i: number) => {
          Text(g)
            .fontSize(13)
            .padding({ left: 18, right: 18, top: 7, bottom: 7 })
            .borderRadius(20)
            .fontColor(this.gradeIdx === i ? Color.White : TEXT_PRIMARY)
            .backgroundColor(this.gradeIdx === i ? PRIMARY_COLOR : '#f5f5f5')
            .border({ width: 1, color: this.gradeIdx === i ? PRIMARY_COLOR : BORDER_COLOR })
            .margin({ right: 10, bottom: 10 })
            .onClick(() => {
              this.gradeIdx = i
            })
        }, (g: string) => g)
      }

      Text('辅导科目')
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

      Text('家长住址到中大南校区通勤时间')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10, top: 10 })

      TextInput({ placeholder: '如：地铁30分钟' })
        .width('100%')
        .height(44)
        .fontSize(14)
        .borderRadius(12)
        .backgroundColor('#f5f5f5')
        .placeholderColor('#bbbbbb')
        .onChange((v: string) => { this.commuteInput = v })

      Text('家长联系方式')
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

      Text('需求备注')
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(TEXT_PRIMARY)
        .margin({ bottom: 10, top: 10 })

      TextArea({ placeholder: '请描述具体需求，如上课频率、时间偏好等' })
        .width('100%')
        .height(100)
        .fontSize(14)
        .borderRadius(12)
        .backgroundColor('#f5f5f5')
        .placeholderColor('#bbbbbb')
        .onChange((v: string) => { this.remarkInput = v })
    }
    .alignItems(HorizontalAlign.Start)
  }
}