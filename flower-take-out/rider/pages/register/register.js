Page({
  data: {
    name: '',
    phone: '',
    password: ''
  },
  onNameInput(e) { this.setData({ name: e.detail.value }) },
  onPhoneInput(e) { this.setData({ phone: e.detail.value }) },
  onPasswordInput(e) { this.setData({ password: e.detail.value }) },

  handleRegister() {
    const { name, phone, password } = this.data;
    if (!name || !phone || !password) {
      wx.showToast({ title: '请填写完整信息', icon: 'none' });
      return;
    }

    wx.request({
      url: 'http://localhost:8080/rider/common/register', 
      method: 'POST',
      data: { name, phone, password },
      success: (res) => {
        if (res.data.code === 1) {
          wx.showToast({ title: '注册成功' });
          setTimeout(() => { wx.navigateTo({ url: '/pages/login/login' }) }, 1500);
        } else {
          wx.showToast({ title: res.data.msg || '注册失败', icon: 'none' });
        }
      }
    });
  },
  navToLogin() { console.log("点击了去登录"); // 加上这行，看控制台有没有输出
    
  // 如果登录页已经在页面栈里（比如从登录跳过来的），用 navigateBack
  // 如果是直接进入的注册页，用 reLaunch 或 redirectTo
  wx.navigateBack({
    delta: 1,
    fail: (err) => {
      // 如果返回失败（比如页面栈空了），则强制跳转
      wx.reLaunch({ url: '/pages/login/login' });
    }
  });
},
})