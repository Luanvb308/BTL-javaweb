package com.javaweb.service.impl;

import com.javaweb.entity.EventStatus;
import com.javaweb.model.dto.EventStatusDTO;
import com.javaweb.repository.EventStatusRepository;
import com.javaweb.service.IEventStatusService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

@Service
@Transactional
public class EventStatusServiceImpl implements IEventStatusService {

    @Autowired
    private EventStatusRepository eventStatusRepository;

    @Override
    public List<EventStatusDTO> getTopRevenueStats(Integer limit) {
        // 1. Gọi Repository lấy dữ liệu Entity
        List<EventStatus> entities = eventStatusRepository.findTopRevenueEvents(limit);

        // 2. Chuyển đổi sang DTO
        List<EventStatusDTO> dtos = new ArrayList<>();
        for (EventStatus entity : entities) {
            dtos.add(convertToDTO(entity));
        }

        return dtos;
    }

    // Hàm chuyển đổi Entity -> DTO (Map đúng các trường bạn có trong DTO)
    private EventStatusDTO convertToDTO(EventStatus entity) {
        EventStatusDTO dto = new EventStatusDTO();

        // Set ID của bản ghi Status (Thừa kế từ AbstractDTO)
        dto.setId(entity.getId());

        // Set các thông tin thống kê
        dto.setTotalTicketPurchased(entity.getTotalTicketPurchased());
        dto.setTotalTicketEntered(entity.getTotalTicketEntered());
        dto.setTotalTicketDeleted(entity.getTotalTicketDeleted());
        dto.setRevenue(entity.getRevenue());

        // Set Event ID (Vì DTO của bạn không có EventName nên chỉ set ID)
        if (entity.getEvent() != null) {
            dto.setEventId(entity.getEvent().getId());
        }




        return dto;
    }
}