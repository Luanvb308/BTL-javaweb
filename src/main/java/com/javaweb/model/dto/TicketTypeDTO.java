package com.javaweb.model.dto;

import java.math.BigDecimal;

// Giả định AbstractDTO tồn tại và cung cấp thuộc tính ID
public class TicketTypeDTO extends AbstractDTO<TicketTypeDTO> {

    private String name;
    private BigDecimal price;
    private Long eventId; // ID của Event mà TicketType này thuộc về

    // TRƯỜNG MỚI: Số lượng vé tối đa
    private Integer quantity;

    // Getters & Setters
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public Long getEventId() {
        return eventId;
    }

    public void setEventId(Long eventId) {
        this.eventId = eventId;
    }

    // GETTER & SETTER MỚI
    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }
}