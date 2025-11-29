package com.javaweb.service;

import com.javaweb.model.dto.EventStatusDTO;
import java.util.List;

public interface IEventStatusService {
    // Lấy thống kê Top doanh thu
    List<EventStatusDTO> getTopRevenueStats(Integer limit);
}