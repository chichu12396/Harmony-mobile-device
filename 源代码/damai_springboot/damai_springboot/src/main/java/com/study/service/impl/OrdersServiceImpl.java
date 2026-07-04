package com.study.service.impl;

import com.study.entity.Orders;
import com.study.entity.Ticket;
import com.study.mapper.OrdersMapper;
import com.study.mapper.SeatMapper;
import com.study.mapper.ShowSessionMapper;
import com.study.mapper.TicketMapper;
import com.study.service.OrdersService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class OrdersServiceImpl implements OrdersService {

    @Autowired
    private OrdersMapper ordersMapper;
    @Autowired
    private TicketMapper ticketMapper;
    @Autowired
    private SeatMapper seatMapper;
    @Autowired
    private ShowSessionMapper showSessionMapper;

    // 1. 下单核心并发事务逻辑
    @Override
    @Transactional(rollbackFor = Exception.class)
    public Orders createOrder(Integer userId, Integer showId, List<Integer> seatIds, Integer attendeeId, Double totalAmount,Integer status,String eventTitle, String seatsInfo) {
        int ticketCount = seatIds.size();

        // 扣减场次总库存
        int updatedStock = showSessionMapper.deductStock(showId, ticketCount);
        if (updatedStock == 0) {
            throw new RuntimeException("手慢了，库存不足！");
        }

        // 锁定对应的物理座位
        for (Integer seatId : seatIds) {
            int updatedSeat = seatMapper.updateStatus(seatId, 1);
            if (updatedSeat == 0) {
                throw new RuntimeException("座位已被抢占！");
            }
        }

        // 生成主订单记录
        Orders order = new Orders();
        order.setUserId(userId);
        order.setShowId(showId);
        order.setTotalAmount(totalAmount);
        order.setOrderStatus(status);
        order.setEventTitle(eventTitle);
        order.setSeatsInfo(seatsInfo);
        long uniqueOrderId = System.currentTimeMillis() * 1000 + new java.util.Random().nextInt(1000);
        order.setOrderId(uniqueOrderId);
        ordersMapper.insert(order);


        // 生成具体的票卡明细
        for (Integer seatId : seatIds) {
            Ticket ticket = new Ticket();
            ticket.setOrderId(order.getOrderId());
            ticket.setSeatId(seatId);
            ticket.setAttendeeId(attendeeId);
            ticket.setTicketPrice(totalAmount / ticketCount);
            ticketMapper.insert(ticket);
        }

        return order;
    }

    // 2. 查询列表逻辑
    @Override
    public List<Orders> getOrdersByUserId(Integer userId) {
        return ordersMapper.selectByUserId(userId);
    }

    // 3. 退票核心事务逻辑
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean cancelOrder(Long orderId) {
        List<Ticket> tickets = ticketMapper.selectByOrderId(orderId);
        for (Ticket t : tickets) {
            seatMapper.updateStatus(t.getSeatId(), 0); // 释放座位
        }
        ticketMapper.deleteByOrderId(orderId);
        return ordersMapper.deleteById(orderId) > 0;
    }
    
    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean payOrder(Long orderId) {
        // 核心：直接把状态改为 1 (待观演)
        return ordersMapper.updateStatus(orderId, 1) > 0;
    }
}