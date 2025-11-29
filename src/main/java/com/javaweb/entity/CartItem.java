package com.javaweb.entity;

import javax.persistence.*;

@Entity
@Table(name = "cart_item")
public class CartItem extends BaseEntity {

    @Column(name = "quantity", nullable = false)
    private Integer quantity;

    // Liên kết ngược về cái Giỏ to
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "cart_id", nullable = false)
    private Cart cart;

    // Lưu ID vé (TicketType)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ticket_type_id", nullable = false)
    private TicketType ticketType;

    // Constructors
    public CartItem() {}

    public CartItem(Cart cart, TicketType ticketType, Integer quantity) {
        this.cart = cart;
        this.ticketType = ticketType;
        this.quantity = quantity;
    }

    // Getters & Setters
    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }

    public Cart getCart() { return cart; }
    public void setCart(Cart cart) { this.cart = cart; }

    public TicketType getTicketType() { return ticketType; }
    public void setTicketType(TicketType ticketType) { this.ticketType = ticketType; }
}