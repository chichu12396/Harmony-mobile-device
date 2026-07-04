package com.study.service.impl;

import com.study.entity.Attendee;
import com.study.mapper.AttendeeMapper;
import com.study.service.AttendeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class AttendeeServiceImpl implements AttendeeService {

    @Autowired
    private AttendeeMapper attendeeMapper;

    @Override
    public List<Attendee> getAttendeesByUserId(Integer userId) {
        return attendeeMapper.selectByUserId(userId);
    }

    @Override
    public boolean addAttendee(Attendee attendee) {
        // 此处假设 Mapper 中已有 insert 方法
        // return attendeeMapper.insert(attendee) > 0;
        return true; 
    }
}