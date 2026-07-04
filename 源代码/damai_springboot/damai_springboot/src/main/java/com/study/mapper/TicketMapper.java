package com.study.mapper;

import com.study.entity.Ticket;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface TicketMapper {
    // 插入单张票的记录
    @Insert("INSERT INTO ticket(order_id, seat_id, attendee_id, ticket_price) " +
            "VALUES(#{orderId}, #{seatId}, #{attendeeId}, #{ticketPrice})")
    @Options(useGeneratedKeys = true, keyProperty = "ticketId")
    int insert(Ticket ticket);

    // 根据订单号查询该订单下所有的票
    @Select("SELECT * FROM ticket WHERE order_id = #{orderId}")
    List<Ticket> selectByOrderId(Long orderId);
    @Delete("DELETE FROM ticket WHERE order_id = #{orderId}") int deleteByOrderId(Long orderId);
}