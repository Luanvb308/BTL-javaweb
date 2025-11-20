<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<div class="main-content">
  <div class="main-content-inner">
    <div class="breadcrumbs ace-save-state" id="breadcrumbs">
      <ul class="breadcrumb">
        <li><i class="ace-icon fa fa-home home-icon"></i><a href="#">Trang chủ</a></li>
        <li class="active">${model.id != null ? "Sửa voucher" : "Thêm voucher"}</li>
      </ul>
    </div>

    <div class="page-content">
      <div class="row">
        <div class="col-xs-12">

          <form action="<c:url value='/admin/voucher-save'/>" method="post">
            <input type="hidden" name="id" value="${model.id}" />

            <div class="form-group">
              <label>Tên voucher</label>
              <input type="text" name="name" value="${model.name}" class="form-control" required/>
            </div>

            <div class="form-group">
              <label>Giảm giá (%)</label>
              <input type="number" name="discountPercentage" value="${model.discountPercentage}" class="form-control" required/>
            </div>

            <div class="form-group">
              <label>Ngày bắt đầu</label>
              <input type="date" name="startDate" value="<fmt:formatDate value='${model.startDate}' pattern='yyyy-MM-dd'/>" class="form-control" required/>
            </div>

            <div class="form-group">
              <label>Ngày kết thúc</label>
              <input type="date" name="endDate" value="<fmt:formatDate value='${model.endDate}' pattern='yyyy-MM-dd'/>" class="form-control" required/>
            </div>

            <div class="form-group">
              <label>Trạng thái</label>
              <select name="status" class="form-control">
                <option value="1" ${model.status == 1 ? 'selected' : ''}>Hoạt động</option>
                <option value="0" ${model.status == 0 ? 'selected' : ''}>Không hoạt động</option>
              </select>
            </div>

            <div class="form-group">
              <label>
                <input type="checkbox" name="applyToAllEvents" value="true" ${model.applyToAllEvents ? 'checked' : ''}/>
                Áp dụng cho tất cả sự kiện
              </label>
            </div>

            <div class="form-group">
              <label>Banner (URL ảnh)</label>
              <input type="text" name="banner" value="${model.banner}" class="form-control"/>
              <c:if test="${not empty model.banner}">
                <img src="${model.banner}" alt="Banner" style="max-width: 200px; margin-top: 5px;"/>
              </c:if>
            </div>

            <button type="submit" class="btn btn-primary">
              <i class="ace-icon fa fa-save"></i> ${model.id != null ? "Cập nhật" : "Thêm mới"}
            </button>

            <a href="<c:url value='/admin/voucher-list'/>" class="btn btn-default">
              <i class="ace-icon fa fa-reply"></i> Quay lại
            </a>
          </form>

        </div>
      </div>
    </div>
  </div>
</div>
