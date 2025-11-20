package com.javaweb.service.impl;

import com.javaweb.converter.EventConverter;
import com.javaweb.entity.Event;
import com.javaweb.entity.EventType;
import com.javaweb.model.dto.EventDTO;
import com.javaweb.repository.EventRepository;
import com.javaweb.repository.EventTypeRepository;
import com.javaweb.service.IEventService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class EventService implements IEventService {

    @Autowired
    private EventRepository eventRepository;

    @Autowired
    private EventConverter eventConverter;

    @Autowired
    private EventTypeRepository eventTypeRepository;

    @Override
    public List<EventDTO> getAllEvents(Pageable pageable) {
        return eventRepository.findAll(pageable)
                .stream()
                .map(eventConverter::toDTO)
                .collect(Collectors.toList());
    }

    @Override
    public EventDTO addEvent(EventDTO dto) {
        // Lưu ý: Phương thức này không xử lý EventType, nên cần bổ sung nếu cần
        Event entity = eventConverter.toEntity(dto);
        // Cần thiết lập EventType trước khi lưu
        if (dto.getEventTypeId() != null) {
            EventType type = eventTypeRepository.findById(dto.getEventTypeId()).orElse(null);
            entity.setEventType(type);
        }
        entity = eventRepository.save(entity);
        return eventConverter.toDTO(entity);
    }

    @Override
    public void saveEvent(EventDTO eventDTO) {
        Event event = new Event();
        if (eventDTO.getId() != null) {
            event = eventRepository.findById(eventDTO.getId()).orElse(new Event());
        }

        // --- Cập nhật các trường MinPrice và MaxPrice ---
        event.setName(eventDTO.getName());
        event.setLocation(eventDTO.getLocation());
        event.setImageUrl(eventDTO.getImageUrl());
        event.setDescription(eventDTO.getDescription());
        // Thay thế event.setPrice(eventDTO.getPrice());
        event.setMinPrice(eventDTO.getMinPrice());
        event.setMaxPrice(eventDTO.getMaxPrice());
        // ------------------------------------------------

        event.setMaxTicket(eventDTO.getMaxTicket());
        event.setDate(eventDTO.getDate());

        // Lấy EventType từ DB theo eventTypeId
        if (eventDTO.getEventTypeId() != null) {
            EventType type = eventTypeRepository.findById(eventDTO.getEventTypeId()).orElse(null);
            event.setEventType(type);
        }

        eventRepository.save(event);
    }

    @Override
    public EventDTO updateEvent(EventDTO dto) {
        Event entity = eventRepository.findById(dto.getId()).orElse(null);
        if (entity != null) {
            // Sử dụng converter để ánh xạ các trường (bao gồm minPrice/maxPrice)
            entity = eventConverter.toEntity(dto, entity);

            // Xử lý EventType nếu có thay đổi
            if (dto.getEventTypeId() != null) {
                EventType type = eventTypeRepository.findById(dto.getEventTypeId()).orElse(null);
                entity.setEventType(type);
            }

            entity = eventRepository.save(entity);
            return eventConverter.toDTO(entity);
        }
        return null;
    }

    @Override
    public void deleteEvent(Long id) {
        eventRepository.deleteById(id);
    }

    @Override
    public EventDTO getEventById(Long id) {
        return eventRepository.findById(id)
                .map(eventConverter::toDTO)
                .orElse(null);
    }

    @Override
    public List<EventDTO> searchByKeyword(String keyword) {
        return eventRepository.findByNameContainingIgnoreCaseOrDescriptionContainingIgnoreCase(keyword, keyword)
                .stream()
                .map(eventConverter::toDTO)
                .collect(Collectors.toList());
    }

    @Override
    public List<EventDTO> searchByEventType(Long eventTypeId) {
        return eventRepository.findByEventType_Id(eventTypeId)
                .stream()
                .map(eventConverter::toDTO)
                .collect(Collectors.toList());
    }

    @Override
    public List<EventDTO> searchNewest(Pageable pageable) {
        Pageable topThree = PageRequest.of(0, 12);
        return eventRepository.findAllByOrderByCreatedDateDesc(topThree)
                .stream()
                .map(eventConverter::toDTO)
                .collect(Collectors.toList());
    }




//    @Override
//    public List<EventDTO> searchByPrice(BigDecimal price) {
//        // Giả định: Tìm kiếm các sự kiện có giá Tối thiểu (MinPrice) bằng với giá truyền vào
//        // (Bạn cần phải cập nhật EventRepository để có phương thức findByMinPrice)
//        // return eventRepository.findByMinPrice(price)
//        //         .stream()
//        //         .map(eventConverter::toDTO)
//        //         .collect(Collectors.toList());
//
//        // Hiện tại, tôi giữ nguyên cấu trúc cũ nếu bạn không muốn thay đổi EventRepository
//        // Nhưng nếu EventRepository không có findByPrice, nó sẽ lỗi.
//        // Tốt nhất là loại bỏ hoặc định nghĩa lại logic tìm kiếm theo khoảng giá.
//        // Tôi sẽ trả về danh sách trống và bạn cần cập nhật EventRepository nếu muốn sử dụng.
//        return eventRepository.findByMinPrice(price) // Giả định EventRepository có phương thức này
//                .stream()
//                .map(eventConverter::toDTO)
//                .collect(Collectors.toList());
//    }
//
//    @Override
//    public List<EventDTO> searchAbove1m() {
//        // Thay đổi logic: Tìm kiếm các sự kiện có MinPrice > 1,000,000
//        BigDecimal priceThreshold = new BigDecimal("1000000");
//
//        // Bạn cần phải cập nhật EventRepository để có phương thức findByMinPriceGreaterThan
//        return eventRepository.findByMinPriceGreaterThan(priceThreshold)
//                .stream()
//                .map(eventConverter::toDTO)
//                .collect(Collectors.toList());
//    }

    @Override
    public long countTotalItems() {
        return eventRepository.count();
    }
}