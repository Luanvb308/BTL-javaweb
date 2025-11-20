package com.javaweb.model.dto;

import org.springframework.format.annotation.DateTimeFormat;

import java.math.BigDecimal;
import java.util.Date;

public class EventDTO extends AbstractDTO<EventDTO> {

    private String name;
    private String location;
    private String imageUrl;
    private String description;

    // Thay thế 'price' bằng 'minPrice' và 'maxPrice'
    private BigDecimal minPrice;
    private BigDecimal maxPrice;

    private Integer maxTicket;
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date date;
    private Long eventTypeId;

    // Getter/Setter
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    // Getters & Setters cho Min/Max Price
    public BigDecimal getMinPrice() { return minPrice; }
    public void setMinPrice(BigDecimal minPrice) { this.minPrice = minPrice; }

    public BigDecimal getMaxPrice() { return maxPrice; }
    public void setMaxPrice(BigDecimal maxPrice) { this.maxPrice = maxPrice; }

    public Integer getMaxTicket() { return maxTicket; }
    public void setMaxTicket(Integer maxTicket) { this.maxTicket = maxTicket; }

    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }

    public Long getEventTypeId() { return eventTypeId; }
    public void setEventTypeId(Long eventTypeId) { this.eventTypeId = eventTypeId; }
}