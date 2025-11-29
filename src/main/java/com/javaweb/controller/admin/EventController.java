package com.javaweb.controller.admin;

import com.javaweb.constant.SystemConstant;
import com.javaweb.model.dto.EventDTO;
import com.javaweb.service.IEventService;
import com.javaweb.utils.DisplayTagUtils;
import com.javaweb.utils.MessageUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller(value = "eventControllerOfAdmin")
public class EventController {

    @Autowired
    private IEventService eventService;

    @Autowired
    private MessageUtils messageUtil;

    /** Danh sách Event */
    @RequestMapping(value = "/admin/event-list", method = RequestMethod.GET)
    public ModelAndView listEvents(@ModelAttribute(SystemConstant.MODEL) EventDTO model,
                                   HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/event/list");

        DisplayTagUtils.of(request, model);

        List<EventDTO> events = eventService.getAllEvents(
                PageRequest.of(model.getPage() - 1, model.getMaxPageItems())
        );

        model.setListResult(events);
        model.setTotalItems((int) eventService.countTotalItems());

        mav.addObject(SystemConstant.MODEL, model);
        initMessageResponse(mav, request);
        return mav;
    }

    /** Thêm Event mới */
    @RequestMapping(value = "/admin/event-add", method = RequestMethod.GET)
    public ModelAndView addEvent(@ModelAttribute(SystemConstant.MODEL) EventDTO model,
                                 HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/event/add");

        model.setEventTypeId(null);

        // Map loại sự kiện cho dropdown (Java 8)
        Map<Long, String> eventTypes = new HashMap<>();
        eventTypes.put(1L, "Music");
        eventTypes.put(2L, "Theater");
        eventTypes.put(3L, "Sports");
        mav.addObject("eventTypes", eventTypes);

        initMessageResponse(mav, request);
        mav.addObject(SystemConstant.MODEL, model);
        return mav;
    }


    /** Sửa Event theo id */
    @RequestMapping(value = "/admin/event-edit-{id}", method = RequestMethod.GET)
    public ModelAndView updateEvent(@PathVariable("id") Long id, HttpServletRequest request) {
        ModelAndView mav = new ModelAndView("admin/event/add");

        EventDTO model = eventService.getEventById(id);

        // Map loại sự kiện cho dropdown (Java 8)
        Map<Long, String> eventTypes = new HashMap<>();
        eventTypes.put(1L, "Music");
        eventTypes.put(2L, "Theater");
        eventTypes.put(3L, "Sports");
        mav.addObject("eventTypes", eventTypes);

        initMessageResponse(mav, request);
        mav.addObject(SystemConstant.MODEL, model);
        return mav;
    }
    @RequestMapping(value = "/admin/event-save", method = RequestMethod.POST)
    public String saveEvent(@ModelAttribute(SystemConstant.MODEL) EventDTO model) {
        if (model.getId() == null) {
            // Thêm mới
            eventService.saveEvent(model);
            return "redirect:/admin/event-list?message=addSuccess";
        } else {
            // Cập nhật
            eventService.updateEvent(model);
            return "redirect:/admin/event-list?message=updateSuccess";
        }
    }


    /** Xóa Event */
    @RequestMapping(value = "/admin/event-delete-{id}", method = RequestMethod.GET)
    public String deleteEvent(@PathVariable("id") Long id) {
        eventService.deleteEvent(id);
        return "redirect:/admin/event-list?message=deleteSuccess";
    }

    /** Khởi tạo message hiển thị */
    private void initMessageResponse(ModelAndView mav, HttpServletRequest request) {
        String message = request.getParameter("message");
        if (message != null && StringUtils.isNotEmpty(message)) {
            Map<String, String> messageMap = messageUtil.getMessage(message);
            mav.addObject(SystemConstant.ALERT, messageMap.get(SystemConstant.ALERT));
            mav.addObject(SystemConstant.MESSAGE_RESPONSE, messageMap.get(SystemConstant.MESSAGE_RESPONSE));
        }
    }



    @GetMapping("/trang-chu/tim-kiem")
    public ModelAndView searchEvents(@RequestParam(value = "keyword", required = false) String keyword) {

        // ĐỔI TÊN VIEW TỪ "web/home" THÀNH "web/search-result"
        ModelAndView mav = new ModelAndView("web/search-result");

        List<EventDTO> resultList = new ArrayList<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            resultList = eventService.searchByKeyword(keyword.trim());
        }

        mav.addObject("newestEvents", resultList);
        mav.addObject("currentKeyword", keyword);

        return mav;
    }
}
