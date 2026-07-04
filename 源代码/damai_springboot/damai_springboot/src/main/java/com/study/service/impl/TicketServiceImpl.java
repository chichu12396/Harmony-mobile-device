package com.study.service.impl;

import com.study.entity.Ticket;
import com.study.mapper.TicketMapper;
import com.study.service.TicketService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class TicketServiceImpl implements TicketService {

    @Autowired
    private TicketMapper ticketMapper;

    @Override
    public boolean createTicket(Ticket ticket) {
        return ticketMapper.insert(ticket) > 0;
    }

    @Override
    public List<Ticket> getTicketsByOrderId(Long orderId) {
        return ticketMapper.selectByOrderId(orderId);
    }
}