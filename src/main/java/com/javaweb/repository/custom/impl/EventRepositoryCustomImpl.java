package com.javaweb.repository.custom.impl;

import com.javaweb.entity.Event;
import com.javaweb.repository.custom.EventRepositoryCustom;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.TypedQuery;
import java.awt.print.Pageable;
import java.math.BigDecimal;
import java.util.List;

@Repository
public class EventRepositoryCustomImpl implements EventRepositoryCustom {

    @PersistenceContext
    private EntityManager em;

    @Override
    public List<Event> searchByKeyword(String keyword) {
        String jpql = "SELECT e FROM Event e WHERE LOWER(e.name) LIKE :kw OR LOWER(e.description) LIKE :kw";
        TypedQuery<Event> query = em.createQuery(jpql, Event.class);
        query.setParameter("kw", "%" + keyword.toLowerCase() + "%");
        return query.getResultList();
    }

    @Override
    public List<Event> searchByEventType(Long eventTypeId) {
        String jpql = "SELECT e FROM Event e WHERE e.eventType.id = :typeId";
        TypedQuery<Event> query = em.createQuery(jpql, Event.class);
        query.setParameter("typeId", eventTypeId);
        return query.getResultList();
    }

    @Override
    public List<Event> searchNewest(Pageable pageable) {
        String jpql = "SELECT e FROM Event e ORDER BY e.createdDate DESC";
        TypedQuery<Event> query = em.createQuery(jpql, Event.class);
        return query.getResultList();
    }


}
