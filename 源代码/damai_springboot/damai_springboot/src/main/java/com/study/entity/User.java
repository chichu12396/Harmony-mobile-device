package com.study.entity;

import lombok.Data;
import java.util.Date;

@Data
public class User {
    private Integer userId;
    private String phone;
    private String nickname;
    private String avatar;
    private Date registerTime;
}