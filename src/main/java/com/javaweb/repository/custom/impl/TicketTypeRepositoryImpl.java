package com.javaweb.repository.custom.impl;

import com.javaweb.entity.TicketType;
import com.javaweb.repository.TicketTypeRepository;
import com.javaweb.repository.custom.TicketTypeRepositotyCustom;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.TypedQuery;
import java.util.Collections;
import java.util.List;

@Repository
public class TicketTypeRepositoryImpl implements TicketTypeRepositotyCustom { // Lưu ý: Thường ta implements TicketTypeRepositoryCustom nếu dùng Spring Data JPA

    @PersistenceContext
    private EntityManager em;

    @Override
    public List<TicketType> findByEvent_Id(Long eventId) {
        // SỬA LỖI: t.event.id thay vì t.id
        String sql = "SELECT t FROM TicketType t WHERE t.event.id = :eventId";
        TypedQuery<TicketType> query = em.createQuery(sql, TicketType.class);
        query.setParameter("eventId", eventId);
        return query.getResultList();
    }

    @Override
    public List<TicketType> findByTicketType_Id(Long ticketTypeId) {
        // 1. Dùng tên biến trong JPQL và tham số truyền vào: ticketTypeId
        String sql = "SELECT t FROM TicketType t WHERE t.id = :ticketTypeId";

        TypedQuery<TicketType> query = em.createQuery(sql, TicketType.class);

        // 2. Đặt tham số chính xác
        query.setParameter("ticketTypeId", ticketTypeId);

        // Lưu ý: Nếu tìm kiếm bằng ID, hàm này thường chỉ trả về 0 hoặc 1 kết quả.
        return query.getResultList();
    }
}