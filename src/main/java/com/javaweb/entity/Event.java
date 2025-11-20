package com.javaweb.entity;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonManagedReference;

import javax.persistence.*;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

@Entity
@Table(name = "event")
public class Event extends BaseEntity {

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "location")
    private String location;

    @Column(name = "image_url")
    private String imageUrl;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    // Thay thế 'price' bằng 'minPrice' và 'maxPrice'
    @Column(name = "min_price", nullable = false)
    private BigDecimal minPrice;

    @Column(name = "max_price", nullable = false)
    private BigDecimal maxPrice;

    @Column(name = "max_ticket", nullable = false)
    private Integer maxTicket;

    @Column(name = "event_date")
    private Date date;

    // Mối quan hệ: Nhiều sự kiện có cùng một EventType
    @ManyToOne
    @JoinColumn(name = "event_type_id")
    @JsonBackReference
    private EventType eventType;

    // Mối quan hệ: Một event có nhiều loại vé (TicketType)
    @OneToMany(mappedBy = "event", cascade = CascadeType.ALL)
    @JsonManagedReference // Để ngăn lặp vô hạn khi serialize Event
    private List<TicketType> ticketTypes;

    // Getters & Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public BigDecimal getMinPrice() { return minPrice; }
    public void setMinPrice(BigDecimal minPrice) { this.minPrice = minPrice; }

    public BigDecimal getMaxPrice() { return maxPrice; }
    public void setMaxPrice(BigDecimal maxPrice) { this.maxPrice = maxPrice; }

    public Integer getMaxTicket() { return maxTicket; }
    public void setMaxTicket(Integer maxTicket) { this.maxTicket = maxTicket; }

    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }

    public EventType getEventType() { return eventType; }
    public void setEventType(EventType eventType) { this.eventType = eventType; }

    public List<TicketType> getTicketTypes() { return ticketTypes; }
    public void setTicketTypes(List<TicketType> ticketTypes) { this.ticketTypes = ticketTypes; }
}