package com.javaweb.service.impl;

import com.javaweb.entity.Event;
import com.javaweb.entity.TicketType;
import com.javaweb.model.dto.TicketTypeDTO;
import com.javaweb.repository.EventRepository;
import com.javaweb.repository.TicketTypeRepository;
import com.javaweb.service.ITicketTypeService;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@Transactional
public class TicketTypeService implements ITicketTypeService {

    @Autowired
    private TicketTypeRepository ticketTypeRepository;

    @Autowired
    private EventRepository eventRepository;

    @Autowired
    private ModelMapper modelMapper;

    @Override
    public TicketTypeDTO addTicketType(TicketTypeDTO dto) {
        // 1. Tìm Event dựa trên eventId từ DTO
        Optional<Event> eventOpt = eventRepository.findById(dto.getEventId());
        if (!eventOpt.isPresent()) {
            return null; // Hoặc throw Exception tùy logic của bạn
        }

        // 2. Convert DTO -> Entity
        TicketType ticketType = modelMapper.map(dto, TicketType.class);

        // 3. Set Event cho TicketType (Quan trọng)
        ticketType.setEvent(eventOpt.get());

        // 4. Lưu vào database
        ticketType = ticketTypeRepository.save(ticketType);

        // 5. Trả về DTO
        return modelMapper.map(ticketType, TicketTypeDTO.class);
    }

    @Override
    public void saveTicketType(TicketTypeDTO ticketTypeDTO) {
        // Hàm này chức năng tương tự add/update nhưng trả về void
        TicketType ticketType = modelMapper.map(ticketTypeDTO, TicketType.class);
        if (ticketTypeDTO.getEventId() != null) {
            Event event = eventRepository.findById(ticketTypeDTO.getEventId()).orElse(null);
            ticketType.setEvent(event);
        }
        ticketTypeRepository.save(ticketType);
    }

    @Override
    public TicketTypeDTO updateTicketType(TicketTypeDTO dto) {
        // 1. Kiểm tra xem TicketType có tồn tại không
        Optional<TicketType> oldTicketTypeOpt = ticketTypeRepository.findById(dto.getId());
        if (!oldTicketTypeOpt.isPresent()) {
            return null;
        }

        TicketType oldTicketType = oldTicketTypeOpt.get();

        // 2. Cập nhật các trường thông tin
        oldTicketType.setName(dto.getName());
        oldTicketType.setPrice(dto.getPrice());
        oldTicketType.setQuantity(dto.getQuantity()); // Nếu có trường quantity
        // oldTicketType.setDescription(dto.getDescription());

        // 3. Lưu lại
        oldTicketType = ticketTypeRepository.save(oldTicketType);

        return modelMapper.map(oldTicketType, TicketTypeDTO.class);
    }

    @Override
    public List<TicketTypeDTO> searchByTicketTypeId(Long ticketTypeId) {
        // LỖI LOGIC: Code cũ sử dụng biến 'eventId' không được định nghĩa
        // SỬA: Tìm kiếm TicketType bằng chính ID của nó.

        Optional<TicketType> entityOpt = ticketTypeRepository.findById(ticketTypeId);

        if (entityOpt.isPresent()) {
            // Chuyển Entity sang DTO
            TicketTypeDTO dto = modelMapper.map(entityOpt.get(), TicketTypeDTO.class);

            // Trả về một List chỉ chứa một phần tử (để khớp với signature List<TicketTypeDTO>)
            return Collections.singletonList(dto);
        }

        // Trả về danh sách rỗng nếu không tìm thấy
        return Collections.emptyList();
    }

    @Override
    public void deleteTicketType(Long id) {
        if (ticketTypeRepository.existsById(id)) {
            ticketTypeRepository.deleteById(id);
        }
    }

    @Override
    public List<TicketTypeDTO> searchByEvent(Long eventId) {
        // 1. Gọi Repository lấy danh sách Entity
        List<TicketType> entities = ticketTypeRepository.findByEvent_Id(eventId);

        // 2. Convert List<Entity> -> List<DTO>
        return entities.stream()
                .map(entity -> modelMapper.map(entity, TicketTypeDTO.class))
                .collect(Collectors.toList());
    }

    @Override
    public long countTotalItems() {
        return ticketTypeRepository.count();
    }
}