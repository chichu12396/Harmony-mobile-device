package com.study.mapper;

import com.study.entity.Event;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface EventMapper {
    // 查询某个场馆下的所有演出活动
    @Select("SELECT * FROM event WHERE venue_id = #{venueId}")
    List<Event> selectByVenueId(String venueId);
    
    // 根据ID查询单个活动详情
    @Select("SELECT * FROM event WHERE event_id = #{eventId}")
    Event selectById(String eventId);
    
    @Select("<script>" +
            "SELECT * FROM event WHERE 1=1 " +
            "<if test=\"city != null and city != '全国'\"> AND city = #{city} </if>" +
            "<if test=\"category != null and category != 'All'\"> AND category = #{category} </if>" +
            "</script>")
    List<Event> selectByCondition(@Param("city") String city, @Param("category") String category);
    
    
}