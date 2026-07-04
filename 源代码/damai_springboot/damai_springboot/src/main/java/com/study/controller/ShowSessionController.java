package com.study.controller;

import com.study.entity.Result;
import com.study.entity.ShowSession;
import com.study.service.ShowSessionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/session")
public class ShowSessionController {

    @Autowired
    private ShowSessionService showSessionService;

    // 获取某活动的排期时间表
    @GetMapping("/listByEvent")
    public Result<List<ShowSession>> getByEvent(@RequestParam String eventId) {
        return Result.success(showSessionService.getSessionsByEventId(eventId));
    }
}