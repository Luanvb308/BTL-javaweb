package com.javaweb.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;

import javax.persistence.*;
import java.math.BigDecimal;
import java.util.List;

@Entity
@Table(name = "ticket_types")
public class TicketType extends BaseEntity {

    @Column(name = "name", nullable = false)
    private String name; // Ví dụ: "Vé thường", "Vé VIP", "Vé sớm"

    @Column(name = "price", nullable = false)
    private BigDecimal price; // Giá của loại vé này

    // TRƯỜNG MỚI: Số lượng vé tối đa có sẵn cho loại này
    @Column(name = "quantity", nullable = false)
    private Integer quantity;

    // Mối quan hệ: Nhiều TicketType thuộc về một Event
    @ManyToOne
    @JoinColumn(name = "event_id", nullable = false)
    @JsonBackReference // Ngăn lặp vô hạn khi serialize TicketType
    private Event event;

    // Mối quan hệ: Một loại vé có nhiều Ticket (đã mua)
    @OneToMany(mappedBy = "ticketType", cascade = CascadeType.ALL)
    @JsonManagedReference
    private List<Ticket> tickets;

    // Getters & Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }

    // GETTER & SETTER MỚI
    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }

    public Event getEvent() { return event; }
    public void setEvent(Event event) { this.event = event; }

    public List<Ticket> getTickets() { return tickets; }
    public void setTickets(List<Ticket> tickets) { this.tickets = tickets; }
}