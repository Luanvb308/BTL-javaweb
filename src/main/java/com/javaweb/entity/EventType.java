package com.javaweb.entity;

import com.fasterxml.jackson.annotation.JsonManagedReference;

import javax.persistence.*;
import java.util.List;

@Entity
@Table(name = "event_types")
public class EventType extends BaseEntity {

    @Column(name = "name", nullable = false, unique = true)
    private String name;

    // Một loại sự kiện có nhiều event
    @OneToMany(mappedBy = "eventType", cascade = CascadeType.ALL)
    @JsonManagedReference  // Kết hợp với @JsonBackReference ở Event
    private List<Event> events;

    // Getters & Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public List<Event> getEvents() { return events; }
    public void setEvents(List<Event> events) { this.events = events; }
}
