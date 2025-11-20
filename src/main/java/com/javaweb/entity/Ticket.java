package com.javaweb.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;

import javax.persistence.*;

@Entity
@Table(name = "tickets")
public class Ticket extends BaseEntity {

    // Mối quan hệ: Một Ticket thuộc về một TicketType cụ thể
    @ManyToOne
    @JoinColumn(name = "ticket_type_id", nullable = false)
    @JsonBackReference // Ngăn lặp vô hạn khi serialize Ticket
    private TicketType ticketType;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "entered", nullable = false)
    private Boolean entered = false;

    // Getters & Setters
    public TicketType getTicketType() {
        return ticketType;
    }

    public void setTicketType(TicketType ticketType) {
        this.ticketType = ticketType;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public Boolean getEntered() {
        return entered;
    }

    public void setEntered(Boolean entered) {
        this.entered = entered;
    }
}