package com.study.controller;

import com.study.entity.Result;
import com.study.entity.Seat;
import com.study.service.SeatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/seat")
public class SeatController {

    @Autowired
    private SeatService seatService;

    // 获取某场次的实时选座图数据
    @GetMapping("/listByShow")
    public Result<List<Seat>> getSeats(@RequestParam Integer showId) {
        return Result.success(seatService.getSeatsByShowId(showId));
    }
}