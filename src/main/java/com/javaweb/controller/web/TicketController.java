package com.javaweb.controller.web;

import com.javaweb.constant.SystemConstant;
import com.javaweb.model.dto.EventDTO;
import com.javaweb.model.dto.TicketTypeDTO;
import com.javaweb.service.IEventService;
import com.javaweb.service.ITicketTypeService;
import com.javaweb.utils.DisplayTagUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import java.util.List;

@Controller(value = "ticketTypeControllerOfWeb")
public class TicketController {
    @Autowired
    private IEventService eventService;

    @Autowired
    private ITicketTypeService ticketTypeService;

    @RequestMapping(value = "/ticket-type/{id}", method = RequestMethod.GET)
    public ModelAndView viewTicketType(@PathVariable("id") Long id,
                                       HttpServletRequest request) {

        ModelAndView mav = new ModelAndView("web/ticket/detail");

        // Lấy dữ liệu từ service (List nhưng thực tế chỉ 1 phần tử)
        List<TicketTypeDTO> result = ticketTypeService.searchByTicketTypeId(id);

        TicketTypeDTO model = result.stream()
                .findFirst()
                .orElse(new TicketTypeDTO()); // Không có thì model rỗng

        // Đẩy dữ liệu sang JSP
        mav.addObject(SystemConstant.MODEL, model);

        return mav;
    }
    @RequestMapping(value = "/event-{eventId}/ticket-type-list", method = RequestMethod.GET)
    public ModelAndView listTicketTypes(@PathVariable("eventId") Long eventId,
                                        @ModelAttribute(SystemConstant.MODEL) TicketTypeDTO model,
                                        HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("/web/ticket");
        EventDTO event = eventService.getEventById(eventId);
        mav.addObject("event", event);

        // 1. Set EventId vào model để giữ ngữ cảnh cho phân trang/thêm mới
        model.setEventId(eventId);

        // 2. Lấy dữ liệu loại vé thuộc EventId này
        List<TicketTypeDTO> ticketTypes = ticketTypeService.searchByEvent(eventId);

        // 3. Setup hiển thị (Giả định DisplayTagUtils xử lý cả pagination setup)
        DisplayTagUtils.of(request, model);

        // Do service không có hàm phân trang, ta chỉ set kết quả và tổng số
        model.setListResult(ticketTypes);
        model.setTotalItems(ticketTypes.size());

        mav.addObject(SystemConstant.MODEL, model);
        return mav;
    }
    @PostMapping("/pay")
    public ModelAndView informationPage() {
        // Chỉ khởi tạo view và trả về, không cần tham số hay logic xử lý dữ liệu
        ModelAndView mav = new ModelAndView("web/payment");
        return mav;
    }
}
