package com.study.service;

import com.study.entity.User;

public interface UserService {
    // 根据用户ID获取个人资产信息与资产统计数
    User getUserById(Integer userId);

    // 手机号登录/快捷登录接口 [cite: 305-306]
    User loginByPhone(String phone);
}