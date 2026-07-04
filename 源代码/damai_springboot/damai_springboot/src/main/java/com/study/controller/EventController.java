package com.study.controller;

import com.study.entity.Result;
import com.study.entity.Event;
import com.study.service.EventService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/event")
public class EventController {

    @Autowired
    private EventService eventService;

    // 根据场馆ID查旗下活动
    @GetMapping("/listByVenue")
    public Result<List<Event>> getListByVenue(@RequestParam String venueId) {
        return Result.success(eventService.getEventsByVenueId(venueId));
    }

    // 查看单个活动详情
    @GetMapping("/detail")
    public Result<Event> getDetail(@RequestParam String eventId) {
        return Result.success(eventService.getEventById(eventId));
    }
    
 // 首页大盘：多维条件查询活动列表
    @GetMapping("/list")
    public Result<List<Event>> getEventList(@RequestParam(required = false) String city, 
                                            @RequestParam(required = false) String category) {
        return Result.success(eventService.getEventsByCondition(city, category));
    }
}