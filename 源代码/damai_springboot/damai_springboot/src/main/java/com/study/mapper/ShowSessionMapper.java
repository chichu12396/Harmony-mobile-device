package com.study.mapper;

import com.study.entity.ShowSession;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface ShowSessionMapper {
    // 查询某场演出的所有场次（排期）
    @Select("SELECT * FROM show_session WHERE event_id = #{eventId}")
    List<ShowSession> selectByEventId(String eventId);

    // 购票时扣减库存（使用乐观锁思想，保证库存不超卖）
    @Update("UPDATE show_session SET available_stock = available_stock - #{count} " +
            "WHERE show_id = #{showId} AND available_stock >= #{count}")
    int deductStock(@Param("showId") Integer showId, @Param("count") Integer count);
}