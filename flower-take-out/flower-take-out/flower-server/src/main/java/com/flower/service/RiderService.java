package com.flower.service;

import com.flower.dto.RiderLoginDTO;
import com.flower.dto.RiderRegisterDTO;
import com.flower.entity.Orders;
import com.flower.entity.Rider;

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