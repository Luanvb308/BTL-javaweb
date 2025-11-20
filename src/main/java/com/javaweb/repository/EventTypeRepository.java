package com.javaweb.repository;

import com.javaweb.entity.EventType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface EventTypeRepository extends JpaRepository<EventType, Long> {
    // Không cần thêm gì, JpaRepository đã đủ
}
