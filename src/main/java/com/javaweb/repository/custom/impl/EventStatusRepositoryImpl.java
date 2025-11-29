package com.javaweb.repository.custom.impl;

import com.javaweb.entity.EventStatus;
import com.javaweb.repository.custom.EventStatusRepositoryCustom;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.List;

@Repository
public class EventStatusRepositoryImpl implements EventStatusRepositoryCustom {

    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public List<EventStatus> findTopRevenueEvents(Integer limit) {
        // Sử dụng JPQL để lấy dữ liệu và sắp xếp theo Revenue giảm dần
        // JOIN FETCH e.event: Để lấy luôn thông tin Event (Tên, Ngày) tránh lỗi Lazy Loading
        StringBuilder sql = new StringBuilder("FROM EventStatus e JOIN FETCH e.event ORDER BY e.revenue DESC");

        Query query = entityManager.createQuery(sql.toString());

        // Giới hạn số lượng kết quả (VD: Lấy top 10)
        if (limit != null && limit > 0) {
            query.setMaxResults(limit);
        }

        return query.getResultList();
    }
}