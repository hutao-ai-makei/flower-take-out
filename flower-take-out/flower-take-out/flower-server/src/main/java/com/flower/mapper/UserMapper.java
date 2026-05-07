package com.flower.mapper;

import com.flower.entity.User;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.Map;

@Mapper
public interface UserMapper {

    /**
     * 根据openid查询用户
     * @param openid
     * @return
     */
    @Select("select * from user where openid = #{openid}")
    User getByOpenid(String openid);

    /**
     * 插入数据
     * @param user
     */
    void insert(User user);

    @Select("select * from user where id =#{id}")
    User getById(Long userId);

    /**
     * 动态调整
     * @param map
     * @return
     */
    Integer countByMap(Map map);
}
