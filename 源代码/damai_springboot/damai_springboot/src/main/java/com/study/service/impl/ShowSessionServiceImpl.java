package com.study.service.impl;

import com.study.entity.ShowSession;
import com.study.mapper.ShowSessionMapper;
import com.study.service.ShowSessionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class ShowSessionServiceImpl implements ShowSessionService {

    @Autowired
    private ShowSessionMapper showSessionMapper;

    @Override
    public List<ShowSession> getSessionsByEventId(String eventId) {
        return showSessionMapper.selectByEventId(eventId);
    }

    @Override
    public boolean decreaseStock(Integer showId, Integer count) {
        return showSessionMapper.deductStock(showId, count) > 0;
    }
}