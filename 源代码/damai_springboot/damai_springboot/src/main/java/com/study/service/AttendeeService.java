package com.study.service;

import com.study.entity.Attendee;
import java.util.List;

public interface AttendeeService {
    // 获取当前用户名下的所有常用观演人列表
    List<Attendee> getAttendeesByUserId(Integer userId);

    // 新增观演人
    boolean addAttendee(Attendee attendee);
}