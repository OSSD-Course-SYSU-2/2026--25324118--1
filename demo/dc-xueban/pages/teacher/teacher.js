Page({
  data: {
    subjectFilter: '全部',
    gradeFilter: '全部',
    teachers: [
      {
        id: 1,
        name: '李',
        school: '中山大学',
        major: '数学学院',
        subjects: ['数学', '物理'],
        grades: '初中、高中',
        code: 'T20240001'
      },
      {
        id: 2,
        name: '王',
        school: '中山大学',
        major: '外国语学院',
        subjects: ['英语', '语文'],
        grades: '小学、初中',
        code: 'T20240002'
      },
      {
        id: 3,
        name: '张',
        school: '华南理工大学',
        major: '化学工程',
        subjects: ['化学', '数学'],
        grades: '初中、高中',
        code: 'T20240003'
      },
      {
        id: 4,
        name: '陈',
        school: '中山大学',
        major: '物理学院',
        subjects: ['物理', '数学'],
        grades: '高中',
        code: 'T20240004'
      },
      {
        id: 5,
        name: '刘',
        school: '暨南大学',
        major: '文学院',
        subjects: ['语文', '英语'],
        grades: '小学、初中、高中',
        code: 'T20240005'
      },
      {
        id: 6,
        name: '赵',
        school: '中山大学',
        major: '艺术学院',
        subjects: ['钢琴', '美术'],
        grades: '小学、初中',
        code: 'T20240006'
      }
    ]
  },

  filterSubject: function (e) {
    this.setData({ subjectFilter: e.currentTarget.dataset.val })
  },

  filterGrade: function (e) {
    this.setData({ gradeFilter: e.currentTarget.dataset.val })
  }
})