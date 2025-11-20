package com.javaweb.converter;



import com.javaweb.entity.TicketType;
import com.javaweb.model.dto.TicketTypeDTO;
import org.springframework.stereotype.Component;

@Component
public class TicketTypeConverter {

    /**
     * Chuyển đổi từ TicketType Entity sang TicketTypeDTO.
     * @param entity đối tượng TicketType cần chuyển đổi
     * @return TicketTypeDTO
     */
    public TicketTypeDTO toDTO(TicketType entity) {
        TicketTypeDTO dto = new TicketTypeDTO();

        // Ánh xạ các thuộc tính của BaseEntity
        dto.setId(entity.getId());

        // Ánh xạ các thuộc tính của TicketType
        dto.setName(entity.getName());
        dto.setPrice(entity.getPrice());

        // Ánh xạ Event ID
        if (entity.getEvent() != null) {
            dto.setEventId(entity.getEvent().getId());
        } else {
            dto.setEventId(null);
        }

        return dto;
    }

    /**
     * Chuyển đổi từ TicketTypeDTO sang TicketType Entity (dùng cho việc tạo mới).
     * KHÔNG ánh xạ mối quan hệ ManyToOne (Event) vì việc đó cần được xử lý ở tầng Service.
     * @param dto đối tượng TicketTypeDTO cần chuyển đổi
     * @return TicketType
     */
    public TicketType toEntity(TicketTypeDTO dto) {
        TicketType entity = new TicketType();

        // Ánh xạ các thuộc tính của TicketType
        entity.setName(dto.getName());
        entity.setPrice(dto.getPrice());

        // Lưu ý: ID và Event (ManyToOne) không được ánh xạ ở đây
        return entity;
    }

    /**
     * Cập nhật một TicketType Entity đã tồn tại từ TicketTypeDTO.
     * @param dto đối tượng DTO chứa dữ liệu mới
     * @param entity đối tượng Entity cần cập nhật
     * @return TicketType đã được cập nhật
     */
    public TicketType toEntity(TicketTypeDTO dto, TicketType entity) {
        // ID không cần ánh xạ vì Entity đã tồn tại

        // Cập nhật các thuộc tính của TicketType
        entity.setName(dto.getName());
        entity.setPrice(dto.getPrice());

        // Event (ManyToOne) không được cập nhật ở đây
        return entity;
    }
}
