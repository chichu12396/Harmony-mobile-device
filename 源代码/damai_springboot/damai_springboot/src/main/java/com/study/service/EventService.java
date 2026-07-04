package com.study.service;

import com.study.entity.Event;
import java.util.List;

public interface EventService {
    // 根据场馆 ID 获取该场馆当前在售的所有演出或排映列表
    List<Event> getEventsByVenueId(String venueId);

    // 查看具体某项演出/电影的详情页
    Event getEventById(String eventId);
 // 根据城市和分类多维度筛选演出列表
    List<Event> getEventsByCondition(String city, String category);
}