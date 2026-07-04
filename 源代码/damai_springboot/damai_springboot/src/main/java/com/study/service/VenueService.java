package com.study.service;

import com.study.entity.Venue;
import java.util.List;

public interface VenueService {
    // 终极多维条件过滤：支持城市、影院/场馆类型筛选
    List<Venue> getVenuesByCondition(String city, String type);

    // 动态提取当前已有的所有城市列表（供给前端右上角城市切换栏）
    List<String> getAvailableCities();

    // 动态提取已有的影城品牌列表（供给前端多维筛选横条）
    List<String> getAvailableBrands();
    Venue getVenueById(String venueId);
}