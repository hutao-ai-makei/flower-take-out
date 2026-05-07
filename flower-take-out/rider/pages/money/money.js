Page({
  data: {
    statistics: {
      todayIncome: '0.00',
      totalIncome: '0.00',
      orderCount: 0
    }
  },

  onShow() {
    this.getStatistics();
  },

  // 调用后端接口获取统计数据
  getStatistics() {
    wx.showLoading({ title: '加载中...' });
    wx.request({
      url: 'http://localhost:8080/rider/common/order/statistics',
      method: 'GET',
      header: {
        'authentication': wx.getStorageSync('token')
      },
      success: (res) => {
        if (res.data.code === 1 && res.data.data) {
          this.setData({
            statistics: res.data.data
          });
        } else {
          wx.showToast({ title: '获取数据失败', icon: 'none' });
        }
      },
      complete: () => {
        wx.hideLoading();
      }
    });
  },

  backToMy() {
    wx.navigateBack();
  },

  handleWithdraw() {
    wx.showToast({
      title: '提现功能暂未开放',
      icon: 'none'
    });
  }
})