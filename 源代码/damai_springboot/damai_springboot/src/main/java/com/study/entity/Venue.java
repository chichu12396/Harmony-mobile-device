package com.study.entity;

import lombok.Data;

@Data
public class Venue {
    private String venueId;
    private String type;
    private String name;
    private String city;
    private String address;
    private String brand;
    private Double minPrice;
    private String distance;
    private String tags;      // 数据库和前端都是 JSON 数组的字符串，后端直接用 String 传
    private String rating;
    private String fansCount;
    private Integer isRecommendedBrand; // 1: 是, 0: 否
    private Integer isRecommendedVenue; // 1: 是, 0: 否
    private String imageUrl;
}