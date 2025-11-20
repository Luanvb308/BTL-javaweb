package com.javaweb.model.dto;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class AbstractDTO<T> implements Serializable {

    private Long id;
    private Date createdDate;
    private String createdBy;
    private Date modifiedDate;
    private String modifiedBy;

    // Paging
    private int page = 1;
    private int maxPageItems = 10;
    private int totalItems = 0;
    private List<T> listResult = new ArrayList<>();

    // Searching
    private String searchValue;

    // DisplayTag support
    private String tableId = "tableList";

    // ---- Getter / Setter ----
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Date getCreatedDate() { return createdDate; }
    public void setCreatedDate(Date createdDate) { this.createdDate = createdDate; }

    public String getCreatedBy() { return createdBy; }
    public void setCreatedBy(String createdBy) { this.createdBy = createdBy; }

    public Date getModifiedDate() { return modifiedDate; }
    public void setModifiedDate(Date modifiedDate) { this.modifiedDate = modifiedDate; }

    public String getModifiedBy() { return modifiedBy; }
    public void setModifiedBy(String modifiedBy) { this.modifiedBy = modifiedBy; }

    public int getPage() { return page; }
    public void setPage(int page) { this.page = page; }

    public int getMaxPageItems() { return maxPageItems; }
    public void setMaxPageItems(int maxPageItems) { this.maxPageItems = maxPageItems; }

    public int getTotalItems() { return totalItems; }
    public void setTotalItems(int totalItems) { this.totalItems = totalItems; }

    public List<T> getListResult() { return listResult; }
    public void setListResult(List<T> listResult) { this.listResult = listResult; }

    public String getSearchValue() { return searchValue; }
    public void setSearchValue(String searchValue) { this.searchValue = searchValue; }

    public String getTableId() { return tableId; }
    public void setTableId(String tableId) { this.tableId = tableId; }

    // ---- Pagination ----
    /** Tổng số trang (JSP dùng totalPage) */
    public int getTotalPage() {
        if (maxPageItems == 0) return 1;
        return (int) Math.ceil((double) totalItems / maxPageItems);
    }

    /** Tổng số trang (JSP khác có thể dùng totalPages => thêm để tránh lỗi EL) */
    public int getTotalPages() {
        return getTotalPage();
    }
}
