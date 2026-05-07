package com.flower.service.impl;

import com.flower.constant.MessageConstant;
import com.flower.constant.StatusConstant;
import com.flower.dto.RiderLoginDTO;
import com.flower.dto.RiderRegisterDTO;
import com.flower.entity.Rider;
import com.flower.exception.AccountLockedException;
import com.flower.exception.AccountNotFoundException;
import com.flower.exception.BaseException;
import com.flower.exception.PasswordErrorException;
import com.flower.mapper.RiderMapper;
import com.flower.service.RiderService;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;

@Service
public class RiderServiceImpl implements RiderService {

    @Autowired
    private RiderMapper riderMapper;

    public Rider login(RiderLoginDTO riderLoginDTO) {
        String phone = riderLoginDTO.getPhone();
        String password = riderLoginDTO.getPassword();

        // 1、根据手机号查询数据库中的骑手
        Rider rider = riderMapper.getByPhone(phone);
        // 2、处理各种异常情况
        if (rider == null) {
            // 账号不存在
            throw new AccountNotFoundException(MessageConstant.ACCOUNT_NOT_FOUND);
        }
        // 密码比对（进行md5加密后再比对）
        password = DigestUtils.md5DigestAsHex(password.getBytes());
        if (!password.equals(rider.getPassword())) {
            // 密码错误
            throw new PasswordErrorException(MessageConstant.PASSWORD_ERROR);
        }
        if (rider.getStatus() == StatusConstant.DISABLE) {
            // 账号被锁定
            throw new AccountLockedException(MessageConstant.ACCOUNT_LOCKED);
        }
        // 3、返回实体对象
        return rider;
    }

    /**
     * 骑手注册
     * @param riderRegisterDTO
     */
    public void register(RiderRegisterDTO riderRegisterDTO) {
        // 1. 检查手机号是否已存在
        Rider riderDB = riderMapper.getByPhone(riderRegisterDTO.getPhone());
        if (riderDB != null) {
            throw new BaseException("该手机号已注册，请直接登录");
        }

        // 2. 构造骑手对象
        Rider rider = new Rider();
        BeanUtils.copyProperties(riderRegisterDTO, rider);

        // 3. 密码加密（建议使用 MD5 加密，保持与员工登录一致）
        rider.setPassword(DigestUtils.md5DigestAsHex(riderRegisterDTO.getPassword().getBytes()));

        // 4. 设置账号状态（默认启用: 1）
        rider.setStatus(StatusConstant.ENABLE);

        // 5. 调用 Mapper 保存
        riderMapper.insert(rider);
    }
}