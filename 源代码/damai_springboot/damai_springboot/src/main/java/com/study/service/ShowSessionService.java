package com.study.service;

import com.study.entity.ShowSession;
import java.util.List;

public interface ShowSessionService {
    // 根据活动ID查询其包含的所有场次排期（如今天、明天各有哪些时段）
    List<ShowSession> getSessionsByEventId(String eventId);

    // 预扣减某一车场次的可用库存量（抢票锁定库存）
    boolean decreaseStock(Integer showId, Integer count);
}