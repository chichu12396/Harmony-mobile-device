package com.study.service.impl;

import com.study.entity.Event;
import com.study.mapper.EventMapper;
import com.study.service.EventService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class EventServiceImpl implements EventService {

    @Autowired
    private EventMapper eventMapper;

    @Override
    public List<Event> getEventsByVenueId(String venueId) {
        return eventMapper.selectByVenueId(venueId);
    }

    @Override
    public Event getEventById(String eventId) {
        return eventMapper.selectById(eventId);
    }
    
    @Override
    public List<Event> getEventsByCondition(String city, String category) {
        return eventMapper.selectByCondition(city, category);
    }
}