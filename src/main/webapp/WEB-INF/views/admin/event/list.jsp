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
        <li class="active">Danh sách sự kiện</li>
      </ul>
    </div>

    <div class="page-content">
      <div class="row">
        <div class="col-xs-12">
          <!-- Nút thêm sự kiện -->
          <a href="<c:url value='/admin/event-add'/>" class="btn btn-success" style="margin-bottom:10px;">
            <i class="ace-icon fa fa-plus"></i> Thêm mới
          </a>

          <!-- Bảng sự kiện -->
          <table class="table table-striped table-bordered table-hover">
            <thead>
            <tr>
              <th>ID</th>
              <th>Tên</th>
              <th>Địa điểm</th>
              <th>Ngày</th>
              <th>Giá min</th>
              <th>Giá max</th>
              <th>Hành động</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="event" items="${model.listResult}">
              <tr>
                <td>${event.id}</td>
                <td>${event.name}</td>
                <td>${event.location}</td>
                <td><fmt:formatDate value="${event.date}" pattern="dd/MM/yyyy"/></td>
                <td>${event.minPrice}</td>
                <td>${event.maxPrice}</td>
                <td>
                  <a href="<c:url value='/admin/event-${event.id}/ticket-type-list'/>" class="btn btn-info btn-sm">
                    <i class="ace-icon fa fa-eye"></i> DS loại vé
                  </a>
                  <a href="<c:url value='/admin/event-edit-${event.id}'/>" class="btn btn-info btn-sm">
                    <i class="ace-icon fa fa-pencil"></i> Sửa
                  </a>
                  <a href="<c:url value='/admin/event-delete-${event.id}'/>" class="btn btn-danger btn-sm"
                     onclick="return confirm('Bạn có chắc muốn xóa sự kiện này không?');">
                    <i class="ace-icon fa fa-trash"></i> Xóa
                  </a>
                </td>
              </tr>
            </c:forEach>
            </tbody>
          </table>

          <!-- Phân trang -->
          <c:if test="${model.totalPages > 1}">
            <ul class="pagination">
              <!-- Nút Previous -->
              <li class="${model.page == 1 ? 'disabled' : ''}">
                <a href="<c:url value='/admin/event-list?page=${model.page - 1}&searchValue=${model.searchValue}&eventTypeId=${model.eventTypeId}'/>">«</a>
              </li>

              <!-- Số trang -->
              <c:forEach var="i" begin="1" end="${model.totalPages}">
                <li class="${i == model.page ? 'active' : ''}">
                  <a href="<c:url value='/admin/event-list?page=${i}&searchValue=${model.searchValue}&eventTypeId=${model.eventTypeId}'/>">${i}</a>
                </li>
              </c:forEach>

              <!-- Nút Next -->
              <li class="${model.page == model.totalPages ? 'disabled' : ''}">
                <a href="<c:url value='/admin/event-list?page=${model.page + 1}&searchValue=${model.searchValue}&eventTypeId=${model.eventTypeId}'/>">»</a>
              </li>
            </ul>
          </c:if>

        </div>
      </div>
    </div>
  </div>
</div>
