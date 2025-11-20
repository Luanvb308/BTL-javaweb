package com.javaweb.model.dto;

import java.util.ArrayList;
import java.util.List;

public class EventTypeDTO extends AbstractDTO {

    private String name;
    private List<EventDTO> events = new ArrayList<>();

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public List<EventDTO> getEvents() {
        return events;
    }

    public void setEvents(List<EventDTO> events) {
        this.events = events;
    }
}
