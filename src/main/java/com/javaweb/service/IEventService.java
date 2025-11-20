package com.javaweb.service;

import com.javaweb.model.dto.EventDTO;
import org.springframework.data.domain.Pageable;

import java.math.BigDecimal;
import java.util.List;

public interface IEventService {

    // Lấy tất cả event theo phân trang
    List<EventDTO> getAllEvents(Pageable pageable);

    // Thêm event
    EventDTO addEvent(EventDTO dto);
    void saveEvent(EventDTO eventDTO);


    // Sửa event
    EventDTO updateEvent(EventDTO dto);

    // Xóa event
    void deleteEvent(Long id);

    // Lấy event theo id
    EventDTO getEventById(Long id);

    // Tìm kiếm event theo keyword
    List<EventDTO> searchByKeyword(String keyword);

    // Tìm kiếm event theo event type
    List<EventDTO> searchByEventType(Long eventTypeId);

    // Tìm event mới nhất
    List<EventDTO> searchNewest(Pageable pageable);
    //phuong thuc dem tong so event
    long countTotalItems();
}
