Page({
  data: {
    subjectFilter: '全部',
    gradeFilter: '全部',
    demands: [
      {
        id: 1,
        parentName: '周',
        grade: '初中',
        subjects: ['数学', '物理'],
        commute: '地铁25分钟',
        desc: '初二男生，数学基础薄弱，需每周2次辅导，周末优先',
        code: 'P20240001'
      },
      {
        id: 2,
        parentName: '吴',
        grade: '小学',
        subjects: ['英语'],
        commute: '公交15分钟',
        desc: '四年级女生，英语口语提升，希望有留学背景教员',
        code: 'P20240002'
      },
      {
        id: 3,
        parentName: '郑',
        grade: '高中',
        subjects: ['化学', '数学'],
        commute: '地铁35分钟',
        desc: '高一学生，化学竞赛辅导，需有竞赛经验教员',
        code: 'P20240003'
      },
      {
        id: 4,
        parentName: '孙',
        grade: '小学',
        subjects: ['语文', '英语'],
        commute: '步行10分钟',
        desc: '三年级学生，阅读写作+英语启蒙，每周3次',
        code: 'P20240004'
      },
      {
        id: 5,
        parentName: '黄',
        grade: '初中',
        subjects: ['物理'],
        commute: '地铁20分钟',
        desc: '初三物理冲刺，需有中考辅导经验教员，时间灵活',
        code: 'P20240005'
      }
    ]
  },

  filterSubject: function (e) {
    this.setData({ subjectFilter: e.currentTarget.dataset.val })
  },

  filterGrade: function (e) {
    this.setData({ gradeFilter: e.currentTarget.dataset.val })
  },

  grabOrder: function () {
    wx.showToast({
      title: '接单成功',
      icon: 'success'
    })
  }
})