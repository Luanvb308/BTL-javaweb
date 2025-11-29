package com.javaweb.model.dto;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class CartDTO {

    private Long id;            // ID của giỏ hàng
    private Long userId;        // ID người sở hữu
    private String userName;    // Tên người sở hữu (Optional)

    // Danh sách các vé trong giỏ
    private List<CartItemDTO> items = new ArrayList<>();

    // TỔNG TIỀN THANH TOÁN (Tổng của tất cả item.totalPrice)
    private BigDecimal totalPayment = BigDecimal.ZERO;

    // Tổng số lượng vé (để hiển thị icon giỏ hàng, ví dụ: "Giỏ hàng (3)")
    private Integer totalItems = 0;

    // --- Constructors ---
    public CartDTO() {}

    // --- Getters & Setters ---
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }

    public String getUserName() { return userName; }
    public void setUserName(String userName) { this.userName = userName; }

    public List<CartItemDTO> getItems() { return items; }
    public void setItems(List<CartItemDTO> items) { this.items = items; }

    public BigDecimal getTotalPayment() { return totalPayment; }
    public void setTotalPayment(BigDecimal totalPayment) { this.totalPayment = totalPayment; }

    public Integer getTotalItems() { return totalItems; }
    public void setTotalItems(Integer totalItems) { this.totalItems = totalItems; }
}