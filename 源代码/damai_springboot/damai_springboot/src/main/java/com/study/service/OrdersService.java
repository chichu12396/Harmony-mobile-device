package com.study.service;

import com.study.entity.Orders;
import java.util.List;

public interface OrdersService {
    // 核心并发抢票入口（多表联动事务）
    Orders createOrder(Integer userId, Integer showId, List<Integer> seatIds, Integer attendeeId, Double totalAmount,Integer status,String eventTitle, String seatsInfo);

    // 查询当前登录用户的全部历史购票记录
    List<Orders> getOrdersByUserId(Integer userId);

    // 核心事务删除入口（退票）
    boolean cancelOrder(Long orderId);

	boolean payOrder(Long orderId);
}