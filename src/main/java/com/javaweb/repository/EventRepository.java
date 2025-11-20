package com.javaweb.repository;

import com.javaweb.entity.Event;
import com.javaweb.repository.custom.EventRepositoryCustom;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.util.List;

@Repository
public interface EventRepository extends JpaRepository<Event, Long>, EventRepositoryCustom {

    // Query method chuẩn Spring Data JPA (có thể dùng ngay)
    List<Event> findByEventType_Id(Long eventTypeId);
    List<Event> findByNameContainingIgnoreCaseOrDescriptionContainingIgnoreCase(String name, String desc);
    List<Event> findAllByOrderByCreatedDateDesc(Pageable pageable);

}
