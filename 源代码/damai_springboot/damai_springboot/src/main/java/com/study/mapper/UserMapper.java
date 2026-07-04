package com.study.mapper;

import com.study.entity.User;
import org.apache.ibatis.annotations.*;

@Mapper
public interface UserMapper {
    @Select("SELECT * FROM user WHERE user_id = #{userId}")
    User selectById(Integer userId);
    
    // 模拟根据手机号查用户（用于登录）
    @Select("SELECT * FROM user WHERE phone = #{phone}")
    User selectByPhone(String phone);
}