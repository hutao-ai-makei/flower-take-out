package com.sky.service;

import com.sky.dto.RiderLoginDTO;
import com.sky.dto.RiderRegisterDTO;
import com.sky.entity.Orders;
import com.sky.entity.Rider;

import java.util.List;

public interface RiderService {


    /**
     * 骑手登录
     * @param riderLoginDTO
     * @return
     */
    Rider login(RiderLoginDTO riderLoginDTO);

    /**
     * 骑手注册
     * @param riderRegisterDTO
     */
    void register(RiderRegisterDTO riderRegisterDTO);


}