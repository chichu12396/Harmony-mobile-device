package com.study.entity;

import lombok.Data;

@Data
public class Seat {
    private Integer seatId;
    private Integer showId;
    private Integer rowNum;
    private Integer colNum;
    private Double price;
    private Integer status; // 0:可选, 1:已售
}