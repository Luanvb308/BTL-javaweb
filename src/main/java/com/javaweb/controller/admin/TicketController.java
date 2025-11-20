package com.javaweb.controller.admin;

import com.javaweb.constant.SystemConstant;
import com.javaweb.model.dto.TicketTypeDTO;
import com.javaweb.service.ITicketTypeService;
import com.javaweb.utils.DisplayTagUtils;
import com.javaweb.utils.MessageUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import java.util.List;
import java.util.Map;

@Controller(value = "ticketTypeControllerOfAdmin")
public class TicketController {

    @Autowired
    private ITicketTypeService ticketTypeService;

    @Autowired
    private MessageUtils messageUtil; // Giả định MessageUtils tồn tại

    // --- 1. HIỂN THỊ DANH SÁCH (READ) ---
    // Hiển thị danh sách Loại Vé thuộc một Event cụ thể
    @RequestMapping(value = "/admin/event-{eventId}/ticket-type-list", method = RequestMethod.GET)
    public ModelAndView listTicketTypes(@PathVariable("eventId") Long eventId,
                                        @ModelAttribute(SystemConstant.MODEL) TicketTypeDTO model,
                                        HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/ticket/list");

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
        initMessageResponse(mav, request); // Hiển thị thông báo (thành công/lỗi)
        return mav;
    }

    // --- 2. HIỂN THỊ FORM THÊM MỚI (ADD FORM) ---
    @RequestMapping(value = "/admin/ticket-type-add", method = RequestMethod.GET)
    public ModelAndView addTicketType(@ModelAttribute(SystemConstant.MODEL) TicketTypeDTO model,
                                      @RequestParam(value = "eventId", required = true) Long eventId,
                                      HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/ticket/add");

        // Đặt EventId vào model để form biết loại vé thuộc sự kiện nào
        model.setEventId(eventId);

        initMessageResponse(mav, request);
        mav.addObject(SystemConstant.MODEL, model); // Truyền model rỗng cho form
        return mav;
    }


    // --- 3. HIỂN THỊ FORM CHỈNH SỬA (EDIT FORM) ---
    @RequestMapping(value = "/admin/ticket-type-edit-{id}", method = RequestMethod.GET)
    public ModelAndView updateTicketType(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/ticket/add");

        // 1. Gọi Service để lấy List các loại vé theo ID (đã biết là chỉ có 1 hoặc 0 phần tử)
        List<TicketTypeDTO> results = ticketTypeService.searchByTicketTypeId(id);

        // 2. Lấy phần tử đầu tiên từ List, nếu List rỗng thì tạo DTO mới
        TicketTypeDTO model = results.stream()
                .findFirst()
                .orElse(new TicketTypeDTO());

        // Đảm bảo ID được set lại cho Model nếu không tìm thấy (để tránh mất ID trong trường hợp lỗi)
        if (model.getId() == null) {
            model.setId(id);
        }

        // 3. Xử lý message và truyền model
        initMessageResponse(mav, request);
        mav.addObject(SystemConstant.MODEL, model);
        return mav;
    }

    // --- 4. XỬ LÝ LƯU (THÊM/SỬA) (SAVE) ---
    @RequestMapping(value = "/admin/ticket-type-save", method = RequestMethod.POST)
    public String saveTicketType(@ModelAttribute(SystemConstant.MODEL) TicketTypeDTO model) {
        String redirectUrl;

        // Service dùng saveEvent/updateEvent. Dùng saveTicketType để đồng bộ với Service của bạn.
        // Bạn có thể dùng addTicketType/updateTicketType và kiểm tra kết quả null

        if (model.getId() == null) {
            // Thêm mới
            ticketTypeService.addTicketType(model);
            redirectUrl = "/admin/event-" + model.getEventId() + "/ticket-type-list?message=addSuccess";
        } else {
            // Cập nhật
            ticketTypeService.updateTicketType(model);
            redirectUrl = "/admin/event-" + model.getEventId() + "/ticket-type-list?message=updateSuccess";
        }

        // Chuyển hướng về trang danh sách của Event đó
        return "redirect:" + redirectUrl;
    }


    // --- 5. XỬ LÝ XÓA (DELETE) ---
    @RequestMapping(value = "/admin/ticket-type-delete-{id}", method = RequestMethod.GET)
    public String deleteTicketType(@PathVariable("id") Long id,
                                   @RequestParam(value = "eventId", required = true) Long eventId) {
        ticketTypeService.deleteTicketType(id);

        // Chuyển hướng về trang danh sách của Event đó
        return "redirect:/admin/event-" + eventId + "/ticket-type-list?message=deleteSuccess";
    }

    // --- UTILITY METHODS ---

    /** Khởi tạo message hiển thị */
    private void initMessageResponse(ModelAndView mav, HttpServletRequest request) {
        String message = request.getParameter("message");
        if (message != null && StringUtils.isNotEmpty(message)) {
            Map<String, String> messageMap = messageUtil.getMessage(message);
            mav.addObject(SystemConstant.ALERT, messageMap.get(SystemConstant.ALERT));
            mav.addObject(SystemConstant.MESSAGE_RESPONSE, messageMap.get(SystemConstant.MESSAGE_RESPONSE));
        }
    }

    // Lưu ý: Cần đảm bảo ITicketTypeService có hàm getTicketTypeById(Long id) để hàm updateTicketType hoạt động.
}