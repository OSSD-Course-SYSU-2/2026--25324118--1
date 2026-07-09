import {
  PRIMARY_COLOR, PRIMARY_LIGHT, ORANGE_COLOR, ORANGE_LIGHT,
  BG_COLOR, CARD_BG, TEXT_PRIMARY, TEXT_SECONDARY, TEXT_HINT, BORDER_COLOR,
  DEMAND_LIST, DEMAND_SUBJECT_OPTIONS, GRADE_OPTIONS,
  DemandInfo
} from '../model/DataModel'
import { NavBar } from '../components/NavBar'
import { showToast } from '../common/ToastUtil'

@Entry
@Component
struct StudentFind {
  @State subjectFilter: string = '全部'
  @State gradeFilter: string = '全部'
  @State filteredDemands: DemandInfo[] = DEMAND_LIST

  filterDemands() {
    this.filteredDemands = DEMAND_LIST.filter(d => {
      const matchSubject = this.subjectFilter === '全部' || d.subjects.includes(this.subjectFilter)
      const matchGrade = this.gradeFilter === '全部' || d.grade === this.gradeFilter
      return matchSubject && matchGrade
    })
  }

  build() {
    Column() {
      NavBar({ title: '大学生找单' })

      Scroll() {
        Column() {
          this.FilterBar()

          if (this.filteredDemands.length === 0) {
            Text('暂无匹配的需求')
              .fontSize(14)
              .fontColor(TEXT_HINT)
              .margin({ top: 60 })
          }

          ForEach(this.filteredDemands, (d: DemandInfo) => {
            this.DemandCard(d)
          }, (d: DemandInfo) => d.id.toString())
        }
        .padding({ left: 16, right: 16, top: 8, bottom: 16 })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(BG_COLOR)
  }

  @Builder
  FilterBar() {
    Column() {
      Text('学科')
        .fontSize(13)
        .fontColor(TEXT_HINT)
        .margin({ bottom: 8 })
      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(DEMAND_SUBJECT_OPTIONS, (s: string) => {
          Text(s)
            .fontSize(13)
            .padding({ left: 16, right: 16, top: 6, bottom: 6 })
            .borderRadius(20)
            .fontColor(this.subjectFilter === s ? Color.White : TEXT_SECONDARY)
            .backgroundColor(this.subjectFilter === s ? PRIMARY_COLOR : CARD_BG)
            .border({ width: 1, color: this.subjectFilter === s ? PRIMARY_COLOR : BORDER_COLOR })
            .margin({ right: 8, bottom: 8 })
            .onClick(() => {
              this.subjectFilter = s
              this.filterDemands()
            })
        }, (s: string) => s)
      }

      Text('学段')
        .fontSize(13)
        .fontColor(TEXT_HINT)
        .margin({ bottom: 8, top: 6 })
      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(GRADE_OPTIONS, (g: string) => {
          Text(g)
            .fontSize(13)
            .padding({ left: 16, right: 16, top: 6, bottom: 6 })
            .borderRadius(20)
            .fontColor(this.gradeFilter === g ? Color.White : TEXT_SECONDARY)
            .backgroundColor(this.gradeFilter === g ? PRIMARY_COLOR : CARD_BG)
            .border({ width: 1, color: this.gradeFilter === g ? PRIMARY_COLOR : BORDER_COLOR })
            .margin({ right: 8, bottom: 8 })
            .onClick(() => {
              this.gradeFilter = g
              this.filterDemands()
            })
        }, (g: string) => g)
      }
    }
    .width('100%')
    .padding(16)
    .margin({ bottom: 16 })
    .borderRadius(16)
    .backgroundColor(CARD_BG)
    .shadow({ radius: 6, color: '#10000000', offsetY: 2 })
  }

  @Builder
  DemandCard(d: DemandInfo) {
    Column() {
      Row() {
        Text(`${d.parentName}家长`)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(TEXT_PRIMARY)
          .layoutWeight(1)

        Text(d.code)
          .fontSize(11)
          .fontColor(ORANGE_COLOR)
          .padding({ left: 10, right: 10, top: 2, bottom: 2 })
          .borderRadius(6)
          .backgroundColor(ORANGE_LIGHT)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')

      Row() {
        Text(d.grade)
          .fontSize(11)
          .fontColor(PRIMARY_COLOR)
          .padding({ left: 10, right: 10, top: 3, bottom: 3 })
          .borderRadius(6)
          .backgroundColor(PRIMARY_LIGHT)
          .margin({ right: 8 })
        ForEach(d.subjects, (s: string) => {
          Text(s)
            .fontSize(11)
            .fontColor(PRIMARY_COLOR)
            .padding({ left: 10, right: 10, top: 3, bottom: 3 })
            .borderRadius(6)
            .backgroundColor(PRIMARY_LIGHT)
            .margin({ right: 8 })
        }, (s: string) => s)
      }
      .margin({ top: 12 })

      Text(`通勤时长：${d.commute}`)
        .fontSize(12)
        .fontColor(TEXT_SECONDARY)
        .margin({ top: 8 })

      Text(d.desc)
        .fontSize(13)
        .fontColor(TEXT_HINT)
        .margin({ top: 6 })
        .lineHeight(20)

      Row() {
        Button('接单')
          .fontSize(13)
          .fontColor(Color.White)
          .backgroundColor(PRIMARY_COLOR)
          .borderRadius(20)
          .padding({ left: 24, right: 24, top: 6, bottom: 6 })
          .height(32)
          .onClick(() => {
            showToast(this, `已接单：${d.parentName}家长的需求`)
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.End)
      .margin({ top: 12 })
    }
    .width('100%')
    .padding(18)
    .margin({ bottom: 14 })
    .borderRadius(16)
    .backgroundColor(CARD_BG)
    .shadow({ radius: 6, color: '#10000000', offsetY: 2 })
    .alignItems(HorizontalAlign.Start)
  }
}