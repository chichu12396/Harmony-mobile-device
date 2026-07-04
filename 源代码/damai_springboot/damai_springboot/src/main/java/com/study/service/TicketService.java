package com.study.service;

import com.study.entity.Ticket;
import java.util.List;

public interface TicketService {
    // 批量或逐条为购买成功的座位生成电子门票
    boolean createTicket(Ticket ticket);

    // 根据主订单号，获取属于该订单下的所有实体电子票据（带动态二维码）
    List<Ticket> getTicketsByOrderId(Long orderId);
}