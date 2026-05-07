Page({
  backToHome() {
    wx.reLaunch({
      url: '/pages/index/index'
    });
  },
  // 跳转至 配送中任务
  goToMyTask() {
    wx.navigateTo({
      url: '/pages/mytask/mytask' // 请确保你的 app.json 中已注册该路径
    })
  },

  // 跳转至 历史订单
  goToHistory() {
    wx.navigateTo({
      url: '/pages/history/history'
    })
  },

  // 跳转至 结算中心
  goToMoney() {
    wx.navigateTo({
      url: '/pages/money/money'
    })
  },// 退出登录
  handleLogout() {
    wx.showModal({
      title: '提示',
      content: '确定要退出登录吗？',
      success: (res) => {
        if (res.confirm) {
          wx.clearStorageSync(); // 清除 token
          wx.reLaunch({
            url: '/pages/login/login'
          })
        }
      }
    })
  }
})