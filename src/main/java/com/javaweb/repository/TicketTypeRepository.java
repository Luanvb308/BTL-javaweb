package com.javaweb.repository;

import com.javaweb.entity.TicketType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TicketTypeRepository extends JpaRepository<TicketType, Long> {

    List<TicketType> findByEvent_Id(Long eventId);
    List<TicketType> findByTicketType_Id(Long ticketTypeId);
}