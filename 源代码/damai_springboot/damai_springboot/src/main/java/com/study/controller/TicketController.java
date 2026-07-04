package com.study.controller;

import com.study.entity.Result;
import com.study.entity.Ticket;
import com.study.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/ticket")
public class TicketController {

    @Autowired
    private TicketService ticketService;

    // 查看某个订单包含的全部实体票据
    @GetMapping("/listByOrder")
    public Result<List<Ticket>> getTicketsByOrder(@RequestParam Long orderId) {
        return Result.success(ticketService.getTicketsByOrderId(orderId));
    }
}