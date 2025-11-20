package com.javaweb.model.dto;

public class TicketDTO extends AbstractDTO {

    private Long eventId;
    private String eventName;
    private Long userId;
    private Boolean entered;

    public Long getEventId() { return eventId; }
    public void setEventId(Long eventId) { this.eventId = eventId; }
    public String getEventName() { return eventName; }
    public void setEventName(String eventName) { this.eventName = eventName; }
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }
    public Boolean getEntered() { return entered; }
    public void setEntered(Boolean entered) { this.entered = entered; }
}
