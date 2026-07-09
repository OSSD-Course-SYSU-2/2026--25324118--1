App({
  onLaunch: function () {
    var firstOpen = wx.getStorageSync('firstOpen')
    if (!firstOpen) {
      wx.setStorageSync('firstOpen', true)
      this.globalData.showPopup = true
    } else {
      this.globalData.showPopup = false
    }
  },
  globalData: {
    showPopup: false
  }
})