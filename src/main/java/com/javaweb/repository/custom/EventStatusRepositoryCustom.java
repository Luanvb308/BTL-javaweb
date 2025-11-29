package com.javaweb.repository.custom;

import com.javaweb.entity.EventStatus;
import java.util.List;

public interface EventStatusRepositoryCustom {
    // Lấy danh sách sự kiện có doanh thu cao nhất (có giới hạn số lượng)
    List<EventStatus> findTopRevenueEvents(Integer limit);
}