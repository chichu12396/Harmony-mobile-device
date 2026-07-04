package com.study.mapper;

import com.study.entity.Seat;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface SeatMapper {
    // 查询某个场次的所有座位状态（用于渲染选座图）
    @Select("SELECT * FROM seat WHERE show_id = #{showId}")
    List<Seat> selectByShowId(Integer showId);

    // 更新座位状态（0变1）
    @Update("UPDATE seat SET status = #{status} WHERE seat_id = #{seatId}")
    int updateStatus(@Param("seatId") Integer seatId, @Param("status") Integer status);
}