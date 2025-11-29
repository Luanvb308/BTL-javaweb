package com.javaweb.model.dto;

import java.math.BigDecimal;

public class CartItemDTO extends AbstractDTO { // Kế thừa AbstractDTO để có sẵn id, createdDate...

    private Long id;              // ID của dòng CartItem (để dùng cho nút Xóa/Sửa)

    // --- Thông tin lấy từ TicketType ---
    private Long ticketTypeId;
    private String ticketTypeName; // Ví dụ: "Vé VIP", "Vé Thường"
    private BigDecimal unitPrice;  // Giá gốc của 1 vé

    // --- Thông tin lấy từ Event (thông qua TicketType) ---
    private Long eventId;          // ID sự kiện (để click vào xem chi tiết nếu cần)
    private String eventName;      // Tên sự kiện (VD: "Liveshow Sơn Tùng")
    private String eventImage;     // Ảnh sự kiện (Thumbnail)

    // --- Thông tin mua hàng của User ---
    private Integer quantity;      // Số lượng khách chọn mua
    private BigDecimal totalPrice; // Thành tiền (unitPrice * quantity)

    // --- Constructors ---
    public CartItemDTO() {}

    // --- Getters & Setters ---
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getTicketTypeId() {
        return ticketTypeId;
    }

    public void setTicketTypeId(Long ticketTypeId) {
        this.ticketTypeId = ticketTypeId;
    }

    public String getTicketTypeName() {
        return ticketTypeName;
    }

    public void setTicketTypeName(String ticketTypeName) {
        this.ticketTypeName = ticketTypeName;
    }

    public BigDecimal getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(BigDecimal unitPrice) {
        this.unitPrice = unitPrice;
    }

    public Long getEventId() {
        return eventId;
    }

    public void setEventId(Long eventId) {
        this.eventId = eventId;
    }

    public String getEventName() {
        return eventName;
    }

    public void setEventName(String eventName) {
        this.eventName = eventName;
    }

    public String getEventImage() {
        return eventImage;
    }

    public void setEventImage(String eventImage) {
        this.eventImage = eventImage;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(BigDecimal totalPrice) {
        this.totalPrice = totalPrice;
    }
}