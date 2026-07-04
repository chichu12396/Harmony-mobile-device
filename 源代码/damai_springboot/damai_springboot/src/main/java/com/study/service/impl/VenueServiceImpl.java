package com.study.service.impl;

import com.study.entity.Venue;
import com.study.mapper.VenueMapper;
import com.study.service.VenueService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class VenueServiceImpl implements VenueService {

    @Autowired
    private VenueMapper venueMapper;

    @Override
    public List<Venue> getVenuesByCondition(String city, String type) {
        return venueMapper.selectByTypeAndCity(type, city);
    }

    @Override
    public List<String> getAvailableCities() {
        return venueMapper.selectAllCities();
    }

    @Override
    public List<String> getAvailableBrands() {
        return venueMapper.selectAllBrands();
    }
    @Override
    public Venue getVenueById(String venueId) {
        return venueMapper.selectById(venueId);
    }
}