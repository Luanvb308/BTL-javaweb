package com.javaweb.model.dto;

import java.util.Date;
import java.util.List;
import com.javaweb.entity.Voucher;

public class VoucherDTO extends AbstractDTO<VoucherDTO> {

    private String name;
    private Integer discountPercentage;
    private Date startDate;
    private Date endDate;
    private Integer status;           // 1 = active, 0 = inactive
    private Boolean applyToAllEvents; // true = áp dụng tất cả events
    private String banner;         // ✅ banner ảnh

    // Danh sách cho list view
    private List<VoucherDTO> listResult;

    public VoucherDTO() {}

    /** Chuyển từ Entity → DTO */
    public VoucherDTO(Voucher entity) {
        this.setId(entity.getId());
        this.name = entity.getName();
        this.discountPercentage = entity.getDiscountPercentage();
        this.startDate = entity.getStartDate();
        this.endDate = entity.getEndDate();
        this.status = entity.getStatus();
        this.applyToAllEvents = entity.getApplyToAllEvents();
        this.banner = entity.getBanner(); // ✅ map banner
        this.setCreatedDate(entity.getCreatedDate());
        this.setModifiedDate(entity.getModifiedDate());
    }

    /** Chuyển từ DTO → Entity */
    public Voucher toEntity() {
        Voucher entity = new Voucher();
        if (this.getId() != null) entity.setId(this.getId());
        entity.setName(this.name);
        entity.setDiscountPercentage(this.discountPercentage);
        entity.setStartDate(this.startDate);
        entity.setEndDate(this.endDate);
        entity.setStatus(this.status);
        entity.setApplyToAllEvents(this.applyToAllEvents != null ? this.applyToAllEvents : false);
        entity.setBanner(this.banner); // ✅ set banner
        return entity;
    }

    // ============================
    // Getter & Setter
    // ============================

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public Integer getDiscountPercentage() { return discountPercentage; }
    public void setDiscountPercentage(Integer discountPercentage) { this.discountPercentage = discountPercentage; }

    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }

    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }

    public Integer getStatus() { return status; }
    public void setStatus(Integer status) { this.status = status; }

    public Boolean getApplyToAllEvents() { return applyToAllEvents; }
    public void setApplyToAllEvents(Boolean applyToAllEvents) { this.applyToAllEvents = applyToAllEvents; }

    public String getBanner() { return banner; }
    public void setBannerUrl(String bannerUrl) { this.banner = bannerUrl; }

    public List<VoucherDTO> getListResult() { return listResult; }
    public void setListResult(List<VoucherDTO> listResult) { this.listResult = listResult; }
}
