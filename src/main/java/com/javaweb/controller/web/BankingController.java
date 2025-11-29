package com.javaweb.controller.web;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class BankingController {

    @PostMapping("/chuyen_khoan")
    public ModelAndView informationPage() {
        // Chỉ đơn giản là chuyển hướng đến file banking.jsp
        return new ModelAndView("web/banking");
    }
}