package com.javaweb.controller.admin;

import com.javaweb.model.dto.EventStatusDTO;
import com.javaweb.service.IEventStatusService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller; // Dùng @Controller thường
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

@Controller(value = "eventStatsControllerOfAdmin") // Đặt tên Bean nếu cần
public class EventStatusController {

    @Autowired
    private IEventStatusService eventStatusService;

    /** HIỂN THỊ TRANG THỐNG KÊ DOANH THU */
    @GetMapping("/admin/revenue")
    public ModelAndView getRevenueStats() {
        // 1. Định nghĩa view sẽ trả về
        ModelAndView mav = new ModelAndView("admin/event_status/diagram");

        // 2. Lấy dữ liệu từ Service (Top 10 sự kiện doanh thu cao nhất)
        List<EventStatusDTO> listResult = eventStatusService.getTopRevenueStats(10);

        // 3. Đẩy dữ liệu sang View (Giống cách bạn làm với VoucherDTO)
        // Ở đây mình đẩy trực tiếp list sang, đặt tên biến là "statsList"
        mav.addObject("statsList", listResult);

        return mav;
    }
}