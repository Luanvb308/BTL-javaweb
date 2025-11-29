package com.javaweb.entity;

import javax.persistence.*;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "cart")
public class Cart extends BaseEntity {

    // 1. Giỏ này thuộc về 1 User
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private UserEntity user;
    // 3. QUAN TRỌNG: Một giỏ chứa NHIỀU món (nhiều loại vé khác nhau)
    // cascade = ALL: Khi lưu Cart, nó tự động lưu luôn danh sách items
    @OneToMany(mappedBy = "cart", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<CartItem> items = new ArrayList<>();

    // --- Helper Methods để thêm vé vào list dễ hơn ---
    public void addItem(CartItem item) {
        items.add(item);
        item.setCart(this);
    }

    public void removeItem(CartItem item) {
        items.remove(item);
        item.setCart(null);
    }

    // Getters & Setters
    public UserEntity getUser() { return user; }
    public void setUser(UserEntity user) { this.user = user; }



    public List<CartItem> getItems() { return items; }
    public void setItems(List<CartItem> items) { this.items = items; }
}