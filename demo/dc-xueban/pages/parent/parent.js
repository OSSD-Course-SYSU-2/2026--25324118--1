Page({
  data: {
    gradeIdx: -1,
    subjectIdx: -1
  },

  selectGrade: function (e) {
    var idx = e.currentTarget.dataset.idx
    this.setData({ gradeIdx: idx })
  },

  selectSubject: function (e) {
    var idx = e.currentTarget.dataset.idx
    this.setData({ subjectIdx: idx })
  },

  submitForm: function () {
    wx.showToast({
      title: '需求已提交',
      icon: 'success'
    })
  }
})