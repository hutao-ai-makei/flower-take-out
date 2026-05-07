App({
  // 全局请求工具
  request(options) {
    const token = wx.getStorageSync('token');
    return new Promise((resolve, reject) => {
      wx.request({
        ...options,
        url: 'http://localhost:8080' + options.url, // 替换为你的服务器IP
        header: {
          ...options.header,
          'authentication': token // 必须与后端拦截器获取的key一致
        },
        success: (res) => {
          if (res.data.code === 1) resolve(res.data);
          else {
            wx.showToast({ title: res.data.msg || '请求失败', icon: 'none' });
            reject(res.data);
          }
        },
        fail: (err) => reject(err)
      });
    });
  }
})
