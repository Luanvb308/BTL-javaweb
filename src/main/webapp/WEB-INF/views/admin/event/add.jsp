<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<div class="main-content">
  <div class="main-content-inner">
    <div class="breadcrumbs ace-save-state" id="breadcrumbs">
      <ul class="breadcrumb">
        <li>
          <i class="ace-icon fa fa-home home-icon"></i>
          <a href="#">Trang chủ</a>
        </li>
        <li class="active">${model.id != null ? "Sửa sự kiện" : "Thêm mới sự kiện"}</li>
      </ul>
    </div>

    <div class="page-content">
      <div class="row">
        <div class="col-xs-12">
          <form action="<c:url value='/admin/event-save'/>" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="${model.id}" />

            <div class="form-group">
              <label for="name">Tên sự kiện</label>
              <input type="text" id="name" name="name" value="${model.name}" class="form-control" required/>
            </div>

            <div class="form-group">
              <label for="location">Địa điểm</label>
              <input type="text" id="location" name="location" value="${model.location}" class="form-control" required/>
            </div>

            <div class="form-group">
              <label for="date">Ngày diễn ra</label>
              <input type="date" id="date" name="date" value="<fmt:formatDate value='${model.date}' pattern='yyyy-MM-dd'/>" class="form-control" required/>
            </div>

            <div class="form-group">
              <label for="minprice">Giá vé min</label>
              <input type="number" id="minprice" name="price" value="${model.minPrice}" class="form-control" required/>
            </div>
            <div class="form-group">
              <label for="maxprice">Giá vé max</label>
              <input type="number" id="maxprice" name="price" value="${model.maxPrice}" class="form-control" required/>
            </div>

            <div class="form-group">
              <label for="maxTicket">Số vé tối đa</label>
              <input type="number" id="maxTicket" name="maxTicket" value="${model.maxTicket}" class="form-control" required/>
            </div>

            <div class="form-group">
              <label for="description">Mô tả</label>
              <textarea id="description" name="description" class="form-control" rows="4">${model.description}</textarea>
            </div>

            <div class="form-group">
              <label for="imageUrl">Hình ảnh (URL hoặc upload)</label>
              <input type="text" id="imageUrl" name="imageUrl" value="${model.imageUrl}" class="form-control"/>
            </div>

            <div class="form-group">
              <label for="eventTypeId">Loại sự kiện</label>
              <select id="eventTypeId" name="eventTypeId" class="form-control" required>
                <option value="">-- Chọn loại sự kiện --</option>
                <option value="1" <c:if test="${model.eventTypeId eq 1}">selected</c:if>>Nhạc sống</option>
                <option value="2" <c:if test="${model.eventTypeId eq 2}">selected</c:if>>Fan Meeting</option>
                <option value="3" <c:if test="${model.eventTypeId eq 3}">selected</c:if>>Merchandise</option>
                <option value="4" <c:if test="${model.eventTypeId eq 4}">selected</c:if>>Sân khấu & Nghệ thuật</option>
                <option value="5" <c:if test="${model.eventTypeId eq 5}">selected</c:if>>Thể thao</option>
                <option value="6" <c:if test="${model.eventTypeId eq 6}">selected</c:if>>Hội thảo & Cộng đồng</option>
                <option value="7" <c:if test="${model.eventTypeId eq 7}">selected</c:if>>Khoá học</option>
                <option value="8" <c:if test="${model.eventTypeId eq 8}">selected</c:if>>Nightlife</option>
                <option value="9" <c:if test="${model.eventTypeId eq 9}">selected</c:if>>Livestream</option>
              </select>
              </select>
            </div>

            <button type="submit" class="btn btn-primary">
              <i class="ace-icon fa fa-save"></i> ${model.id != null ? "Cập nhật" : "Thêm mới"}
            </button>
            <a href="<c:url value='/admin/event-list'/>" class="btn btn-default">
              <i class="ace-icon fa fa-reply"></i> Quay lại
            </a>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>
