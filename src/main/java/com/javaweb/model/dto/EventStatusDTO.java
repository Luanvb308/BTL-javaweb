package com.javaweb.model.dto;

import java.math.BigDecimal;

public class EventStatusDTO extends AbstractDTO {

    private Long eventId;
    private Integer totalTicketPurchased;
    private Integer totalTicketEntered;
    private Integer totalTicketDeleted;
    private BigDecimal revenue;

    public Long getEventId() { return eventId; }
    public void setEventId(Long eventId) { this.eventId = eventId; }
    public Integer getTotalTicketPurchased() { return totalTicketPurchased; }
    public void setTotalTicketPurchased(Integer totalTicketPurchased) { this.totalTicketPurchased = totalTicketPurchased; }
    public Integer getTotalTicketEntered() { return totalTicketEntered; }
    public void setTotalTicketEntered(Integer totalTicketEntered) { this.totalTicketEntered = totalTicketEntered; }
    public Integer getTotalTicketDeleted() { return totalTicketDeleted; }
    public void setTotalTicketDeleted(Integer totalTicketDeleted) { this.totalTicketDeleted = totalTicketDeleted; }
    public BigDecimal getRevenue() { return revenue; }
    public void setRevenue(BigDecimal revenue) { this.revenue = revenue; }
}
