package com.study.entity;

import lombok.Data;

@Data
public class Event {
    private String eventId;
    private String venueId;
    private String title;
    private String category;
    private String coverImage;
    private String description;
    
    private String city;
    private String venueName;
    private String startTime;
    private Double minPrice;
    private Double originalPrice;
    private String tags; // 后端直接传 String，前端会自动解析
    private String score;
    private String duration;
}