Page({
  goStudentAuth: function () {
    wx.navigateTo({ url: '/pages/student-auth/student-auth' })
  },

  goParentEntry: function () {
    wx.navigateTo({ url: '/pages/parent/parent' })
  },

  goIndex: function () {
    wx.navigateTo({ url: '/pages/index/index' })
  }
})