Page({
  data: {
    historyList: [],
    page: 1,
    pageSize: 10,
    total: 0,
    isLoading: false
  },

  onLoad() {
    this.getHistoryList();
  },

  // 获取历史订单
  getHistoryList() {
    if (this.data.isLoading) return;
    this.setData({ isLoading: true });

    wx.showLoading({ title: '加载中...' });

    wx.request({
      url: 'http://localhost:8080/rider/common/order/history',
      method: 'GET',
      data: {
        page: this.data.page,
        pageSize: this.data.pageSize
      },
      header: {
        'authentication': wx.getStorageSync('token')
      },
      success: (res) => {
        if (res.data.code === 1) {
          // 将新查到的数据拼接到原有列表后面
          const newList = this.data.historyList.concat(res.data.data.records);
          this.setData({
            historyList: newList,
            total: res.data.data.total
          });
        }
      },
      complete: () => {
        this.setData({ isLoading: false });
        wx.hideLoading();
      }
    });
  },

  // 触底加载更多
  onReachBottom() {
    if (this.data.historyList.length < this.data.total) {
      this.setData({
        page: this.data.page + 1
      }, () => {
        this.getHistoryList();
      });
    }
  },

  backToMy() {
    wx.navigateBack();
  }
})