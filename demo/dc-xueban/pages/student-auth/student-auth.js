Page({
  data: {
    subjectIdx: -1
  },

  selectSubject: function (e) {
    var idx = e.currentTarget.dataset.idx
    this.setData({ subjectIdx: idx })
  },

  submitAuth: function () {
    wx.showToast({
      title: '认证已提交',
      icon: 'success'
    })
  }
})