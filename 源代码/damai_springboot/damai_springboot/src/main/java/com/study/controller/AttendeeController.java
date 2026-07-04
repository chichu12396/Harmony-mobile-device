package com.study.controller;

import com.study.entity.Result;
import com.study.entity.Attendee;
import com.study.service.AttendeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/attendee")
public class AttendeeController {

    @Autowired
    private AttendeeService attendeeService;

    // 获取我的观演人列表
    @GetMapping("/list")
    public Result<List<Attendee>> getList(@RequestParam Integer userId) {
        return Result.success(attendeeService.getAttendeesByUserId(userId));
    }
}