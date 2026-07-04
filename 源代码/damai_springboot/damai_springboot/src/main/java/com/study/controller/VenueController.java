package com.study.controller;

import com.study.entity.Result;
import com.study.entity.Venue;
import com.study.service.VenueService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/venue")
public class VenueController {

    @Autowired
    private VenueService venueService;

    // 根据城市和类型筛选场馆/影院
    @GetMapping("/list")
    public Result<List<Venue>> getVenueList(@RequestParam(required = false) String city, @RequestParam String type) {
        return Result.success(venueService.getVenuesByCondition(city, type));
    }

    // 获取所有城市列表
    @GetMapping("/cities")
    public Result<List<String>> getCities() {
        return Result.success(venueService.getAvailableCities());
    }

    // 获取所有品牌
    @GetMapping("/brands")
    public Result<List<String>> getBrands() {
        return Result.success(venueService.getAvailableBrands());
    }
    @GetMapping("/detail")
    public Result<Venue> getVenueDetail(@RequestParam("venueId") String venueId) {
        return Result.success(venueService.getVenueById(venueId));
    }
}