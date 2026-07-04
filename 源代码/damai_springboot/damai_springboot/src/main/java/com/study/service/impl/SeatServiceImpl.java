package com.study.service.impl;

import com.study.entity.Seat;
import com.study.mapper.SeatMapper;
import com.study.service.SeatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class SeatServiceImpl implements SeatService {

    @Autowired
    private SeatMapper seatMapper;

    @Override
    public List<Seat> getSeatsByShowId(Integer showId) {
        return seatMapper.selectByShowId(showId);
    }

    @Override
    public boolean lockSeat(Integer seatId) {
        // 将座位状态变更为 1(已售)
        return seatMapper.updateStatus(seatId, 1) > 0;
    }
}