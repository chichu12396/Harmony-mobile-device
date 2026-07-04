package com.study.controller;

import com.study.entity.Result;
import com.study.entity.Orders;
import com.study.service.OrdersService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import lombok.Data;
import java.util.List;

@RestController
@RequestMapping("/api/order")
public class OrdersController {

    @Autowired
    private OrdersService ordersService; 

    // 👇 1. 专门为接收前端 JSON 准备的实体类
    @Data
    public static class OrderCreateReq {
        private Integer userId;
        private Integer showId;
        private List<Integer> seatIds;
        private Integer attendeeId;
        private Double totalAmount;
        private Integer status;
        private String eventTitle; 
        private String seatsInfo;
    }

    @Data
    public static class OrderCancelReq {
        private Long orderId;
    }

    @GetMapping("/list")
    public Result<List<Orders>> getList(@RequestParam Integer userId) {
        return Result.success(ordersService.getOrdersByUserId(userId));
    }

    // 👇 2. 下单接口：改用 @RequestBody
    @PostMapping("/create")
    public Result<Orders> createOrder(@RequestBody OrderCreateReq req) {
        try {
        	Orders order = ordersService.createOrder(
        		    req.getUserId(), req.getShowId(), req.getSeatIds(), 
        		    req.getAttendeeId(), req.getTotalAmount(), req.getStatus(), // 👈 多传一个参数
        		    req.getEventTitle(), req.getSeatsInfo()
        		);
            
            return Result.success(order);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
    }

 // 1. 取消订单（逻辑删除订单 + 释放座位库存）
    @PostMapping("/cancel")
    public Result<Boolean> cancelOrder(@RequestBody OrderCancelReq req) {
        return Result.success(ordersService.cancelOrder(req.getOrderId()));
    }

    @PostMapping("/pay")
    public Result<Boolean> payOrder(@RequestBody OrderCancelReq req) {
        return Result.success(ordersService.payOrder(req.getOrderId()));
    }
}