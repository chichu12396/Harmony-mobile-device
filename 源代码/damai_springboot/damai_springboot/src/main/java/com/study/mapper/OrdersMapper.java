package com.study.mapper;

import com.study.entity.Orders;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface OrdersMapper {
    // 👇 1. 取消自增依赖，手动将 orderId 写入 SQL
	// 👇 7个列，对应 7个 #{...} 变量！且千万不要加 @Options 注解！
    @Insert("INSERT INTO orders(order_id, user_id, show_id, total_amount, order_status, event_title, seats_info) " +
            "VALUES(#{orderId}, #{userId}, #{showId}, #{totalAmount}, #{orderStatus}, #{eventTitle}, #{seatsInfo})")
    int insert(Orders order);

    // 查询用户的订单列表（按时间倒序）
    @Select("SELECT * FROM orders WHERE user_id = #{userId} ORDER BY create_time DESC")
    List<Orders> selectByUserId(Integer userId);
    
    @Delete("DELETE FROM orders WHERE order_id = #{orderId}") 
    int deleteById(Long orderId);
    @Update("UPDATE orders SET order_status = #{status} WHERE order_id = #{orderId}")
    int updateStatus(@Param("orderId") Long orderId, @Param("status") Integer status);
}