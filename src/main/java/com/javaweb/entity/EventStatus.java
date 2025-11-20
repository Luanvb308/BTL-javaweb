package com.javaweb.entity;

import javax.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "event_status")
public class EventStatus {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // Liên kết với Event
    @OneToOne
    @JoinColumn(name = "event_id", nullable = false, unique = true)
    private Event event;

    @Column(name = "total_ticket_purchased", nullable = false)
    private Integer totalTicketPurchased = 0;

    @Column(name = "total_ticket_entered", nullable = false)
    private Integer totalTicketEntered = 0;

    @Column(name = "total_ticket_deleted", nullable = false)
    private Integer totalTicketDeleted = 0;

    @Column(name = "revenue", nullable = false)
    private BigDecimal revenue = BigDecimal.ZERO;

    // Getters & Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Event getEvent() {
        return event;
    }

    public void setEvent(Event event) {
        this.event = event;
    }

    public Integer getTotalTicketPurchased() {
        return totalTicketPurchased;
    }

    public void setTotalTicketPurchased(Integer totalTicketPurchased) {
        this.totalTicketPurchased = totalTicketPurchased;
    }

    public Integer getTotalTicketEntered() {
        return totalTicketEntered;
    }

    public void setTotalTicketEntered(Integer totalTicketEntered) {
        this.totalTicketEntered = totalTicketEntered;
    }

    public Integer getTotalTicketDeleted() {
        return totalTicketDeleted;
    }

    public void setTotalTicketDeleted(Integer totalTicketDeleted) {
        this.totalTicketDeleted = totalTicketDeleted;
    }

    public BigDecimal getRevenue() {
        return revenue;
    }

    public void setRevenue(BigDecimal revenue) {
        this.revenue = revenue;
    }
}
