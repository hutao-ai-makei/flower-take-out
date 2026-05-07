package com.flower.service;

import com.flower.dto.EmployeeDTO;
import com.flower.dto.EmployeeLoginDTO;
import com.flower.dto.EmployeePageQueryDTO;
import com.flower.entity.Employee;
import com.flower.result.PageResult;

public interface EmployeeService {

    /**
     * 员工登录
     * @param employeeLoginDTO
     * @return
     */
    Employee login(EmployeeLoginDTO employeeLoginDTO);


}
