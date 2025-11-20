package com.javaweb.controller.admin;

import com.javaweb.model.dto.VoucherDTO;
import com.javaweb.service.IVoucherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.propertyeditors.CustomDateEditor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.text.SimpleDateFormat;
import java.util.Date;

@Controller
@RequestMapping("/admin")
public class VoucherController {

    @Autowired
    private IVoucherService voucherService;

    /** LIST */
    @GetMapping("/voucher-list")
    public ModelAndView getVoucherList() {
        ModelAndView mav = new ModelAndView("admin/voucher/list");

        VoucherDTO model = new VoucherDTO();
        model.setListResult(voucherService.findAll());
        mav.addObject("model", model);
        return mav;
    }

    /** CREATE */
    @GetMapping("/voucher-add")
    public ModelAndView addVoucher() {
        ModelAndView mav = new ModelAndView("admin/voucher/edit");
        mav.addObject("model", new VoucherDTO());
        return mav;
    }

    /** EDIT */
    @GetMapping("/voucher-edit-{id}")
    public ModelAndView editVoucher(@PathVariable("id") Long id) {
        ModelAndView mav = new ModelAndView("admin/voucher/edit");
        VoucherDTO dto = voucherService.findById(id);
        mav.addObject("model", dto);
        return mav;
    }

    /** SAVE */
    @PostMapping("/voucher-save")
    public String saveVoucher(@ModelAttribute("model") VoucherDTO dto) {
        // Banner đã có trong DTO, service sẽ lưu cùng
        voucherService.save(dto);
        return "redirect:/admin/voucher-list?message=success";
    }

    /** DELETE */
    @GetMapping("/voucher-delete-{id}")
    public String deleteVoucher(@PathVariable("id") Long id) {
        voucherService.delete(id);
        return "redirect:/admin/voucher-list?message=deleted";
    }

    /** InitBinder cho Date (yyyy-MM-dd) */
    @InitBinder
    public void initBinder(WebDataBinder binder) {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        sdf.setLenient(false);
        binder.registerCustomEditor(Date.class, new CustomDateEditor(sdf, true));
    }
}
