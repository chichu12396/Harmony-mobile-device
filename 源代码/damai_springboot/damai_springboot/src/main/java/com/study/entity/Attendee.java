package com.study.entity;

import lombok.Data;

@Data
public class Attendee {
    private Integer attendeeId;
    private Integer userId;
    private String realName;
    private String idCard;
}