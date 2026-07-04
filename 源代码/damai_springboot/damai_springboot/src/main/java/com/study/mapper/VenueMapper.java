package com.study.mapper;

import com.study.entity.Venue;
import org.apache.ibatis.annotations.*;
import java.util.List;

@Mapper
public interface VenueMapper {
    // 根据类型和城市查询场馆
	// 动态SQL：如果传入的 city 不为空字符串，才执行 AND city = ? 过滤
    @Select("<script>" +
            "SELECT * FROM venue WHERE type = #{type} " +
            "<if test='city != null and city != \"\"'> AND city = #{city} </if>" +
            "</script>")
    List<Venue> selectByTypeAndCity(@Param("type") String type, @Param("city") String city);

    // 获取所有去重后的城市列表
    @Select("SELECT DISTINCT city FROM venue")
    List<String> selectAllCities();

    // 获取所有的影院品牌（去重）
    @Select("SELECT DISTINCT brand FROM venue WHERE type = 'cinema' AND brand IS NOT NULL")
    List<String> selectAllBrands();
    
    @Select("SELECT * FROM venue WHERE venue_id = #{venueId}")
    Venue selectById(@Param("venueId") String venueId);
  
}