package com.flower.service;

import com.flower.dto.UserLoginDTO;
import com.flower.entity.User;

public interface UserService {

    /**
     * 微信登录
     * @param userLoginDTO
     * @return
     */
    User wxLogin(UserLoginDTO userLoginDTO);
}
