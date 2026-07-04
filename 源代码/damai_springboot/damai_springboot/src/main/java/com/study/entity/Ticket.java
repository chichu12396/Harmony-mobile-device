package com.study.entity;

import lombok.Data;

@Data
public class Ticket {
    private Integer ticketId;
    private Long orderId;        // 必须用 Long 对应 Orders 表的 orderId
    private Integer seatId;
    private Integer attendeeId;
    private Double ticketPrice;
}