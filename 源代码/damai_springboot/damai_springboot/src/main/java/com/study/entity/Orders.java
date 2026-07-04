package com.study.entity;

import lombok.Data;
import java.util.Date;

@Data
public class Orders {
    private Long orderId;        // JS时间戳很大，必须用 Long (对应数据库 bigint)
    private Integer userId;
    private Integer showId;
    private Double totalAmount;
    private Integer orderStatus; // 0:待支付, 1:已支付, 2:已取消
    private Date createTime;
    private String eventTitle;
    private String seatsInfo;
}