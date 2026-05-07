package com.flower.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.flower.constant.MessageConstant;
import com.flower.constant.PasswordConstant;
import com.flower.constant.StatusConstant;
import com.flower.context.BaseContext;
import com.flower.dto.EmployeeDTO;
import com.flower.dto.EmployeeLoginDTO;
import com.flower.dto.EmployeePageQueryDTO;
import com.flower.entity.Employee;
import com.flower.exception.AccountLockedException;
import com.flower.exception.AccountNotFoundException;
import com.flower.exception.PasswordErrorException;
import com.flower.mapper.EmployeeMapper;
import com.flower.result.PageResult;
import com.flower.service.EmployeeService;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class EmployeeServiceImpl implements EmployeeService {

    @Autowired
    private EmployeeMapper employeeMapper;

    public EmployeeServiceImpl() {
        super();
    }



    /**
     * 员工登录
     *
     * @param employeeLoginDTO
     * @return
     */
    public Employee login(EmployeeLoginDTO employeeLoginDTO) {
        String username = employeeLoginDTO.getUsername();
        String password = employeeLoginDTO.getPassword();

        //1、根据用户名查询数据库中的数据
        Employee employee = employeeMapper.getByUsername(username);

        //2、处理各种异常情况（用户名不存在、密码不对、账号被锁定）
        if (employee == null) {
            //账号不存在
            throw new AccountNotFoundException(MessageConstant.ACCOUNT_NOT_FOUND);
        }

        //密码比对
        //对前端传过来的明文密码进行md5加密处理
        password=DigestUtils.md5DigestAsHex(password.getBytes());
        if (!password.equals(employee.getPassword())) {
            //密码错误
            throw new PasswordErrorException(MessageConstant.PASSWORD_ERROR);
        }

        if (employee.getStatus() == StatusConstant.DISABLE) {
            //账号被锁定
            throw new AccountLockedException(MessageConstant.ACCOUNT_LOCKED);
        }

        //3、返回实体对象
        return employee;
    }

}