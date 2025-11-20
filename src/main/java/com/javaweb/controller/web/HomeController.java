package com.javaweb.controller.web;

import com.javaweb.model.dto.EventDTO;
import com.javaweb.service.IEventService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.logout.SecurityContextLogoutHandler;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.List;

@Controller(value = "homeControllerOfWeb")
public class HomeController {

	@Autowired
	IEventService eventService;
	// Sử dụng @PathVariable để lấy ID từ URL
	@RequestMapping(value = "/trang-chu/{event_type_id}", method = RequestMethod.GET)
	public ModelAndView homePage(@PathVariable("event_type_id") Long eventTypeId) {

		ModelAndView mav = new ModelAndView("web/home");

		// Khai báo một List để lưu kết quả
		List<EventDTO> eventList;

		if (eventTypeId == 0) {
			// TRƯỜNG HỢP 1: ID là 0, lấy 12 sự kiện mới nhất
			Pageable topTwelve = PageRequest.of(0, 12);
			eventList = eventService.searchNewest(topTwelve);
		} else {
			// TRƯỜNG HỢP 2: ID khác 0, lọc theo loại sự kiện
			// (Phương thức này là phương thức bạn đã cung cấp)
			eventList = eventService.searchByEventType(eventTypeId);
		}

		// Thêm danh sách (đã lọc hoặc mới nhất) vào model
		// Tên "newestEvents" phải khớp với `items` trong <c:forEach> của JSP
		mav.addObject("newestEvents", eventList);

		// (Nên có) Thêm ID đang active để JSP highlight đúng tab
		mav.addObject("activeTypeId", eventTypeId);

		return mav;
	}



	@RequestMapping(value = "/trang-chu/event-detail/{event_id}",method = RequestMethod.GET)
	public ModelAndView eventDetail(@PathVariable("event_id") Long eventId) {
		ModelAndView mav = new ModelAndView("web/event-detail");
		EventDTO eventDetail = eventService.getEventById(eventId);
		mav.addObject("eventDetail", eventDetail);
		return mav;
	}





	@RequestMapping(value = "/login", method = RequestMethod.GET)
	public ModelAndView login() {
		ModelAndView mav = new ModelAndView("login");
		return mav;
	}

	@RequestMapping(value = "/access-denied", method = RequestMethod.GET)
	public ModelAndView accessDenied() {
		return new ModelAndView("redirect:/login?accessDenied");
	}

	@RequestMapping(value = "/logout", method = RequestMethod.GET)
	public ModelAndView logout(HttpServletRequest request, HttpServletResponse response, HttpSession session) {
		Authentication auth = SecurityContextHolder.getContext().getAuthentication();
		if (auth != null) {
			new SecurityContextLogoutHandler().logout(request, response, auth);
		}
		return new ModelAndView("redirect:/trang-chu");
	}
}
