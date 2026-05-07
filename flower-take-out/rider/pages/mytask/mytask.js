Page({
  data: {
    taskList: [] // 存放配送中的订单
  },

  onShow() {
    this.getMyTask();
  },

  // 获取“配送中任务”数据
  getMyTask() {
    wx.showLoading({ title: '加载中...' });
    wx.request({
      url: 'http://localhost:8080/rider/common/order/current',
      method: 'GET',
      header: {
        'authentication': wx.getStorageSync('token')
      },
      success: (res) => {
        if (res.data.code === 1) {
          this.setData({
            taskList: res.data.data
          });
        } else {
          wx.showToast({ title: '加载失败', icon: 'none' });
        }
      },
      complete: () => {
        wx.hideLoading();
      }
    });
  },
// 返回个人中心
navToMy() {
  wx.navigateBack({
    delta: 1 // 返回上一层，即个人中心页
  });
},

// 跳转到任务大厅（抢单页）
goToIndex() {
  wx.reLaunch({
    url: '/pages/index/index'
  });
},

// 确认送达逻辑（预留）
onFinish(e) {
  const id = e.currentTarget.dataset.id;
  wx.showModal({
    title: '确认送达',
    content: '请确认已将外卖送达客户手中',
    success: (res) => {
      if (res.confirm) {
        wx.showLoading({ title: '处理中...' });
        wx.request({
          url: `http://localhost:8080/rider/common/order/complete/${id}`,
          method: 'PUT',
          header: {
            'authentication': wx.getStorageSync('token')
          },
          success: (resp) => {
            if (resp.data.code === 1) {
              wx.showToast({ title: '送达成功', icon: 'success' });
              this.getMyTask();
            } else {
              wx.showToast({ title: resp.data.msg || '送达失败', icon: 'none' });
            }
          },
          fail: () => {
            wx.showToast({ title: '网络异常', icon: 'none' });
          },
          complete: () => {
            wx.hideLoading();
          }
        });
      }
    }
  });
}
})