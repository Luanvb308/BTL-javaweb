package com.javaweb.service.impl;

import com.javaweb.entity.Voucher;
import com.javaweb.model.dto.VoucherDTO;
import com.javaweb.repository.VoucherRepository;
import com.javaweb.service.IVoucherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class VoucherService implements IVoucherService {

    @Autowired
    private VoucherRepository voucherRepository;

    @Override
    public List<VoucherDTO> findAll() {
        return voucherRepository.findAll().stream()
                .map(VoucherDTO::new).collect(Collectors.toList());
    }

    @Override
    public VoucherDTO findById(Long id) {
        return voucherRepository.findById(id).map(VoucherDTO::new).orElse(null);
    }

    @Override
    public VoucherDTO save(VoucherDTO dto) {
        Voucher entity = dto.toEntity();
        voucherRepository.save(entity);
        return new VoucherDTO(entity);
    }

    @Override
    public void delete(Long id) {
        voucherRepository.deleteById(id);
    }
}

