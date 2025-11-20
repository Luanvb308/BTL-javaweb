package com.javaweb.service;

import com.javaweb.model.dto.VoucherDTO;

import java.util.List;

public interface IVoucherService {
    List<VoucherDTO> findAll();
    VoucherDTO findById(Long id);
    VoucherDTO save(VoucherDTO dto);
    void delete(Long id);
}

