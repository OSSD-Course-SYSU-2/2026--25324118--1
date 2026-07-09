import {
  PRIMARY_COLOR, PRIMARY_LIGHT, ORANGE_COLOR, ORANGE_LIGHT,
  BG_COLOR, CARD_BG, TEXT_PRIMARY, TEXT_SECONDARY, TEXT_HINT, BORDER_COLOR,
  TEACHER_LIST, SUBJECT_OPTIONS, GRADE_OPTIONS,
  TeacherInfo
} from '../model/DataModel'
import { NavBar } from '../components/NavBar'

@Entry
@Component
struct TeacherList {
  @State subjectFilter: string = '全部'
  @State gradeFilter: string = '全部'
  @State filteredTeachers: TeacherInfo[] = TEACHER_LIST

  filterTeachers() {
    this.filteredTeachers = TEACHER_LIST.filter(t => {
      const matchSubject = this.subjectFilter === '全部' || t.subjects.includes(this.subjectFilter)
      const matchGrade = this.gradeFilter === '全部' || t.grades.includes(this.gradeFilter)
      return matchSubject && matchGrade
    })
  }

  build() {
    Column() {
      NavBar({ title: '找老师' })

      Scroll() {
        Column() {
          this.FilterBar()

          if (this.filteredTeachers.length === 0) {
            Text('暂无匹配的教员')
              .fontSize(14)
              .fontColor(TEXT_HINT)
              .margin({ top: 60 })
          }

          ForEach(this.filteredTeachers, (t: TeacherInfo) => {
            this.TeacherCard(t)
          }, (t: TeacherInfo) => t.id.toString())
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
        ForEach(SUBJECT_OPTIONS, (s: string) => {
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
              this.filterTeachers()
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
              this.filterTeachers()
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
  TeacherCard(t: TeacherInfo) {
    Column() {
      Row() {
        Row() {
          Text(t.name)
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor(PRIMARY_COLOR)
        }
        .width(44)
        .height(44)
        .borderRadius(22)
        .backgroundColor(PRIMARY_LIGHT)
        .justifyContent(FlexAlign.Center)

        Column() {
          Text(`${t.name}老师`)
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor(TEXT_PRIMARY)
          Text(`${t.school} · ${t.major}`)
            .fontSize(12)
            .fontColor(TEXT_HINT)
            .margin({ top: 2 })
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .alignItems(HorizontalAlign.Start)
        .margin({ left: 12 })
        .layoutWeight(1)

        Text(t.code)
          .fontSize(11)
          .fontColor(ORANGE_COLOR)
          .padding({ left: 10, right: 10, top: 2, bottom: 2 })
          .borderRadius(6)
          .backgroundColor(ORANGE_LIGHT)
          .fontWeight(FontWeight.Bold)
      }
      .width('100%')

      Row() {
        ForEach(t.subjects, (s: string) => {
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

      Text(`擅长学段：${t.grades}`)
        .fontSize(12)
        .fontColor(TEXT_HINT)
        .margin({ top: 8 })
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