package com.flower.mapper;

import com.flower.entity.Rider;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface RiderMapper {

    /**
     * 根据手机号查询骑手
     * @param phone
     * @return
     */
    @Select("select * from rider where phone = #{phone}")
    Rider getByPhone(String phone);

    @Insert("insert into rider (name, phone, password, status, create_time, update_time) " +
            "values (#{name}, #{phone}, #{password}, #{status}, now(), now())")
    void insert(Rider rider);

}