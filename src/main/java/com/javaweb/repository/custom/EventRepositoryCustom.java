package com.javaweb.repository.custom;

import com.javaweb.entity.Event;

import java.awt.print.Pageable;
import java.math.BigDecimal;
import java.util.List;

public interface EventRepositoryCustom {
    List<Event> searchByKeyword(String keyword);
    List<Event> searchByEventType(Long eventTypeId);
    List<Event> searchNewest(Pageable pageable);

}
