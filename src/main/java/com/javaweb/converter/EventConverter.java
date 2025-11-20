package com.javaweb.converter;

import com.javaweb.entity.Event;
import com.javaweb.model.dto.EventDTO;
import org.springframework.stereotype.Component;

@Component
public class EventConverter {

    public EventDTO toDTO(Event entity) {
        EventDTO dto = new EventDTO();
        dto.setId(entity.getId());
        dto.setName(entity.getName());
        dto.setLocation(entity.getLocation());
        dto.setImageUrl(entity.getImageUrl());
        dto.setDescription(entity.getDescription());

        // Ánh xạ Min/Max Price từ Entity sang DTO
        dto.setMinPrice(entity.getMinPrice());
        dto.setMaxPrice(entity.getMaxPrice());

        dto.setMaxTicket(entity.getMaxTicket());
        dto.setDate(entity.getDate());
        dto.setEventTypeId(
                entity.getEventType() != null ? entity.getEventType().getId() : null
        );
        return dto;
    }

    public Event toEntity(EventDTO dto) {
        Event entity = new Event();
        entity.setName(dto.getName());
        entity.setLocation(dto.getLocation());
        entity.setImageUrl(dto.getImageUrl());
        entity.setDescription(dto.getDescription());

        // Ánh xạ Min/Max Price từ DTO sang Entity
        entity.setMinPrice(dto.getMinPrice());
        entity.setMaxPrice(dto.getMaxPrice());

        entity.setMaxTicket(dto.getMaxTicket());
        entity.setDate(dto.getDate());
        return entity;
    }

    public Event toEntity(EventDTO dto, Event entity) {
        entity.setName(dto.getName());
        entity.setLocation(dto.getLocation());
        entity.setImageUrl(dto.getImageUrl());
        entity.setDescription(dto.getDescription());

        // Ánh xạ Min/Max Price từ DTO sang Entity
        entity.setMinPrice(dto.getMinPrice());
        entity.setMaxPrice(dto.getMaxPrice());

        entity.setMaxTicket(dto.getMaxTicket());
        entity.setDate(dto.getDate());
        return entity;
    }
}