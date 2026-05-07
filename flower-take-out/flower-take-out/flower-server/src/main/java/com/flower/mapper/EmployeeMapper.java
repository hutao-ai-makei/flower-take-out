package com.flower.mapper;

import com.github.pagehelper.Page;
import com.flower.annotation.AutoFill;
import com.flower.dto.EmployeePageQueryDTO;
import com.flower.entity.Employee;
import com.flower.enumeration.OperationType;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Options;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface EmployeeMapper {

    /**
     * 根据用户名查询员工
     * @param username
     * @return
     */
    @Select("select * from employee where username = #{username}")
    Employee getByUsername(String username);


}
