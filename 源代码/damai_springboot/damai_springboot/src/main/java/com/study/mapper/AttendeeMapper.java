package com.study.mapper;

import com.study.entity.Attendee;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface AttendeeMapper {
    // 获取当前登录用户的所有实名观演人
    @Select("SELECT * FROM attendee WHERE user_id = #{userId}")
    List<Attendee> selectByUserId(Integer userId);
}