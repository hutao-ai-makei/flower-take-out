Page({
  data: {
    orderList: [],
    isRefreshing: false
  },

  onLoad() {
    this.loadOrders();
  },

  // 加载待抢订单列表
  loadOrders() {
    wx.request({
      url: 'http://localhost:8080/rider/order/list', 
      method: 'GET',
      header: {
        'authentication': wx.getStorageSync('token')
      },
      success: (res) => {
        if (res.data.code === 1) {
          this.setData({ orderList: res.data.data.records });
        }
      }
    });
  },

  // 跳转到个人中心
  navToMy() {
    wx.navigateTo({
      url: '/pages/my/my'
    });
  },

  // 抢单逻辑反馈增强版
  handleGrab(e) {
    const id = e.currentTarget.dataset.id;
    // 从缓存获取当前骑手ID
    const riderId = wx.getStorageSync('riderId'); 
    console.log("当前骑手ID:", riderId);

    wx.showModal({
      title: '确认抢单',
      content: '抢单后请尽快配送',
      success: (res) => {
        if (res.confirm) {
          // 1. 开始请求，显示加载中，防止重复点击
          wx.showLoading({ title: '正在抢单...', mask: true });

          wx.request({
            // 拼接后端抢单接口地址
            url: `http://localhost:8080/rider/order/grab/${id}`, 
            method: 'PUT',
            header: {
              'authentication': wx.getStorageSync('token')
            },
            success: (res) => {
              if (res.data.code === 1) {
                // 2. 成功反馈：手机短震动
                wx.vibrateShort(); 

                // 3. 提示成功
                wx.showToast({
                  title: '抢单成功！',
                  icon: 'success',
                  duration: 2000
                });

                // 4. 延迟 1.5 秒后重新拉取列表，单子就会从待抢列表消失
                setTimeout(() => {
                  this.loadOrders();
                }, 1500);

              } else {
                // 如果单子被别人先抢了，显示后端返回的错误信息
                wx.showToast({
                  title: res.data.msg || '抢单失败',
                  icon: 'none'
                });
              }
            },
            fail: () => {
              wx.showToast({ title: '网络异常', icon: 'none' });
            },
            complete: () => {
              // 无论成功失败都关闭 Loading
              wx.hideLoading();
            }
          });
        }
      }
    });
  }
})