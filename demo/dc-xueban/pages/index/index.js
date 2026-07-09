var app = getApp()

Page({
  data: {},

  onShow: function () {
    if (app.globalData.showPopup) {
      this.selectComponent('#popup').show()
      app.globalData.showPopup = false
    }
  },

  closePopup: function () {
    this.selectComponent('#popup').hide()
  },

  goTeacher: function () {
    wx.navigateTo({ url: '/pages/teacher/teacher' })
  },

  goParent: function () {
    wx.navigateTo({ url: '/pages/parent/parent' })
  },

  goStudent: function () {
    wx.navigateTo({ url: '/pages/student/student' })
  },

  goMine: function () {
    wx.navigateTo({ url: '/pages/mine/mine' })
  },

  goIndex: function () {}
})