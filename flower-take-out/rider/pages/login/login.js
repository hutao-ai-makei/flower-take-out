Page({
  data: {
    phone: '',
    password: ''
  },

  onPhoneInput(e) { this.setData({ phone: e.detail.value }) },
  onPasswordInput(e) { this.setData({ password: e.detail.value }) },

  handleLogin() {
    const { phone, password } = this.data;

    // 1. 基础校验
    if (!phone || phone.length !== 11) {
      wx.showToast({ title: '请输入正确的手机号', icon: 'none' });
      return;
    }
    if (!password) {
      wx.showToast({ title: '请输入密码', icon: 'none' });
      return;
    }

    wx.showLoading({ title: '正在登录...' });

    // 2. 发起登录请求
    wx.request({
      url: 'http://localhost:8080/rider/common/login', // 确保后端已启动
      method: 'POST',
      data: { phone, password },
      success: (res) => {
        wx.hideLoading();
        if (res.data.code === 1) {
          // 保存 Token 和骑手信息
          wx.setStorageSync('token', res.data.data.token);
          wx.setStorageSync('riderInfo', res.data.data);
          
          wx.showToast({ title: '登录成功', icon: 'success' });

          // 3. 登录成功跳转到首页（抢单大厅）
          setTimeout(() => {
            wx.reLaunch({ url: '/pages/index/index' });
          }, 1000);
        } else {
          wx.showToast({ title: res.data.msg || '登录失败', icon: 'none' });
        }
      },
      fail: () => {
        wx.hideLoading();
        wx.showToast({ title: '连接服务器失败', icon: 'none' });
      }
    });
  },
  navToRegister() {
    wx.navigateTo({
      url: '/pages/register/register'
    });
  }
})