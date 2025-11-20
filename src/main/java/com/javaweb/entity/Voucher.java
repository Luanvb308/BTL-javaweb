package com.javaweb.entity;

import com.javaweb.entity.BaseEntity;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Table;
import java.util.Date;

@Entity
@Table(name = "voucher")
public class Voucher extends BaseEntity {

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "discount_percentage")
    private Integer discountPercentage;

    @Column(name = "start_date")
    private Date startDate;

    @Column(name = "end_date")
    private Date endDate;

    @Column(name = "status")
    private Integer status; // 1 = active, 0 = inactive

    @Column(name = "apply_to_all_events")
    private Boolean applyToAllEvents = true;

    @Column(name = "banner_url")
    private String bannerUrl; // ✅ trường banner ảnh

    // ======= Getter / Setter =======

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public Integer getDiscountPercentage() {
        return discountPercentage;
    }

    public void setDiscountPercentage(Integer discountPercentage) {
        this.discountPercentage = discountPercentage;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Boolean getApplyToAllEvents() {
        return applyToAllEvents;
    }

    public void setApplyToAllEvents(Boolean applyToAllEvents) {
        this.applyToAllEvents = applyToAllEvents;
    }

    public String getBanner() {
        return bannerUrl;
    }

    public void setBanner(String bannerUrl) {
        this.bannerUrl = bannerUrl;
    }
}
