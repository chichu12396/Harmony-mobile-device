package com.study.entity;

import lombok.Data;

@Data
public class ShowSession {
    private Integer showId;
    private String eventId;
    private String showTime; // 对应数据库 varchar，前端直接展示，避免时区格式化报错
    private String hallName;
    private Integer availableStock;
    
    private Double price;       // 当前场次单价
    private Double vipPrice;    // VIP/影城卡价
    private String langVersion; // 语言版本 (如 "国语 2D")
}