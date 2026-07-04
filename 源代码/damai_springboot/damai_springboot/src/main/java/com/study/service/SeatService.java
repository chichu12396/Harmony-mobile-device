package com.study.service;

import com.study.entity.Seat;
import java.util.List;

public interface SeatService {
    // 根据场次ID，查出该大厅/演播厅对应的全部物理座位状态
    List<Seat> getSeatsByShowId(Integer showId);

    // 变更座位状态（如：下单成功后锁死对应物理座位）
    boolean lockSeat(Integer seatId);
}