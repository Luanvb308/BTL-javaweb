package com.javaweb.repository.custom;

import com.javaweb.entity.TicketType;

import java.util.List;

public interface TicketTypeRepositotyCustom {
    List<TicketType> findByEvent_Id(Long eventId);
    List<TicketType> findByTicketType_Id(Long ticketTypeId);


}
