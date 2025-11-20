package com.javaweb.service;

import com.javaweb.entity.TicketType;
import com.javaweb.model.dto.EventDTO;
import com.javaweb.model.dto.TicketTypeDTO;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface ITicketTypeService {
    // Thêm ticketType
    TicketTypeDTO addTicketType(TicketTypeDTO dto);


    //sửa ticketType
    void saveTicketType(TicketTypeDTO ticketTypeDTO);


    // Sửa ticketType
    TicketTypeDTO updateTicketType(TicketTypeDTO dto);


    List<TicketTypeDTO> searchByTicketTypeId(Long ticketTypeId);

    // Xóa ticketType
    void deleteTicketType(Long id);


    // Tìm kiếm ticket theo event
    List<TicketTypeDTO> searchByEvent(Long eventId);




    //phuong thuc dem tong so event
    long countTotalItems();
}
