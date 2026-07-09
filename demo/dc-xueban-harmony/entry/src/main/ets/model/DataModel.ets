export interface TeacherInfo {
  id: number
  name: string
  school: string
  major: string
  subjects: string[]
  grades: string
  code: string
}

export interface DemandInfo {
  id: number
  parentName: string
  grade: string
  subjects: string[]
  commute: string
  desc: string
  code: string
}

export const TEACHER_LIST: TeacherInfo[] = [
  { id: 1, name: '李', school: '中山大学', major: '数学学院', subjects: ['数学', '物理'], grades: '初中、高中', code: 'T20240001' },
  { id: 2, name: '王', school: '中山大学', major: '外国语学院', subjects: ['英语', '语文'], grades: '小学、初中', code: 'T20240002' },
  { id: 3, name: '张', school: '华南理工大学', major: '化学工程', subjects: ['化学', '数学'], grades: '初中、高中', code: 'T20240003' },
  { id: 4, name: '陈', school: '中山大学', major: '物理学院', subjects: ['物理', '数学'], grades: '高中', code: 'T20240004' },
  { id: 5, name: '刘', school: '暨南大学', major: '文学院', subjects: ['语文', '英语'], grades: '小学、初中、高中', code: 'T20240005' },
  { id: 6, name: '赵', school: '中山大学', major: '艺术学院', subjects: ['钢琴', '美术'], grades: '小学、初中', code: 'T20240006' }
]

export const DEMAND_LIST: DemandInfo[] = [
  { id: 1, parentName: '周', grade: '初中', subjects: ['数学', '物理'], commute: '地铁25分钟', desc: '初二男生，数学基础薄弱，需每周2次辅导，周末优先', code: 'P20240001' },
  { id: 2, parentName: '吴', grade: '小学', subjects: ['英语'], commute: '公交15分钟', desc: '四年级女生，英语口语提升，希望有留学背景教员', code: 'P20240002' },
  { id: 3, parentName: '郑', grade: '高中', subjects: ['化学', '数学'], commute: '地铁35分钟', desc: '高一学生，化学竞赛辅导，需有竞赛经验教员', code: 'P20240003' },
  { id: 4, parentName: '孙', grade: '小学', subjects: ['语文', '英语'], commute: '步行10分钟', desc: '三年级学生，阅读写作+英语启蒙，每周3次', code: 'P20240004' },
  { id: 5, parentName: '黄', grade: '初中', subjects: ['物理'], commute: '地铁20分钟', desc: '初三物理冲刺，需有中考辅导经验教员，时间灵活', code: 'P20240005' }
]

export const SUBJECT_OPTIONS: string[] = ['全部', '语文', '数学', '英语', '物理', '化学', '钢琴', '美术']
export const DEMAND_SUBJECT_OPTIONS: string[] = ['全部', '语文', '数学', '英语', '物理', '化学']
export const GRADE_OPTIONS: string[] = ['全部', '小学', '初中', '高中']
export const FORM_GRADE_OPTIONS: string[] = ['幼儿园', '小学', '初中', '高中', '成人']
export const FORM_SUBJECT_OPTIONS: string[] = ['语文', '数学', '英语', '物理', '化学', '生物', '钢琴', '美术']

export const PRIMARY_COLOR: string = '#4CAF50'
export const PRIMARY_LIGHT: string = '#E8F5E9'
export const ORANGE_COLOR: string = '#E65100'
export const ORANGE_LIGHT: string = '#FFF3E0'
export const BLUE_COLOR: string = '#1976D2'
export const BLUE_LIGHT: string = '#E3F2FD'
export const BG_COLOR: string = '#f5f5f5'
export const CARD_BG: string = '#ffffff'
export const TEXT_PRIMARY: string = '#333333'
export const TEXT_SECONDARY: string = '#666666'
export const TEXT_HINT: string = '#999999'
export const BORDER_COLOR: string = '#e0e0e0'

export const PLATFORM_RULES: string[] = [
  '平台无任何报名费 / 信息费',
  '仅前三节课收取少量佣金用于风控审核',
  '后期零抽成，教员收入全额归己',
  '平台采用编码对接制度，保护双方安全'
]