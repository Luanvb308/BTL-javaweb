package com.javaweb.repository;

import com.javaweb.entity.EventStatus;
import com.javaweb.repository.custom.EventStatusRepositoryCustom;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface EventStatusRepository extends JpaRepository<EventStatus, Long>, EventStatusRepositoryCustom {

    // Hàm tìm kiếm thống kê dựa trên ID của sự kiện
    EventStatus findByEvent_Id(Long eventId);
}