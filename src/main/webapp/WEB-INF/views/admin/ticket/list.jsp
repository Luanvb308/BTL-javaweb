<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<div class="main-content">
  <div class="main-content-inner">

    <!-- Breadcrumb -->
    <div class="breadcrumbs ace-save-state" id="breadcrumbs">
      <ul class="breadcrumb">
        <li>
          <i class="ace-icon fa fa-home home-icon"></i>
          <a href="#">Trang chủ</a>
        </li>
        <li class="active">Danh sách loại vé</li>
      </ul>
    </div>

    <div class="page-content">
      <div class="row">
        <div class="col-xs-12">

          <!-- Nút thêm loại vé -->
          <a href="<c:url value='/admin/ticket-type-add?eventId=${model.eventId}'/>"
             class="btn btn-success" style="margin-bottom:10px;">
            <i class="ace-icon fa fa-plus"></i> Thêm loại vé
          </a>

          <!-- Thông báo -->
          <c:if test="${not empty alert}">
            <div class="alert alert-${alert}">
                ${messageResponse}
            </div>
          </c:if>

          <!-- Bảng danh sách loại vé -->
          <table class="table table-bordered table-hover">
            <thead>
            <tr>
              <th>ID</th>
              <th>Tên loại vé</th>
              <th>Giá (VNĐ)</th>
              <th>Số lượng</th>
              <th>Hành động</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="ticket" items="${model.listResult}">
              <tr>
                <td>${ticket.id}</td>
                <td>${ticket.name}</td>
                <td>
                  <fmt:formatNumber value="${ticket.price}" type="number"/>
                </td>
                <td>${ticket.quantity}</td>

                <td>
                  <!-- Nút xem danh sách vé -->
                  <a href="<c:url value='/admin/ticket-type-edit-${ticket.id}'/>"
                     class="btn btn-info btn-sm">
                    <i class="ace-icon fa fa-pencil"></i> Sửa
                  </a>

                  <a href="<c:url value='/admin/ticket-type-delete-${ticket.id}?eventId=${model.eventId}'/>"
                     class="btn btn-danger btn-sm"
                     onclick="return confirm('Bạn chắc chắn muốn xóa loại vé này?');">
                    <i class="ace-icon fa fa-trash"></i> Xóa
                  </a>
                </td>
              </tr>
            </c:forEach>

            <!-- Nếu không có dữ liệu -->
            <c:if test="${empty model.listResult}">
              <tr>
                <td colspan="5" style="text-align:center;">Không có loại vé nào.</td>
              </tr>
            </c:if>

            </tbody>
          </table>

          <!-- Phân trang (nếu cần) -->
          <c:if test="${model.totalPages > 1}">
            <ul class="pagination">

              <!-- Previous -->
              <li class="${model.page == 1 ? 'disabled' : ''}">
                <a href="<c:url value='/admin/event-${model.eventId}/ticket-type-list?page=${model.page - 1}'/>">«</a>
              </li>

              <!-- Page numbers -->
              <c:forEach var="i" begin="1" end="${model.totalPages}">
                <li class="${i == model.page ? 'active' : ''}">
                  <a href="<c:url value='/admin/event-${model.eventId}/ticket-type-list?page=${i}'/>">${i}</a>
                </li>
              </c:forEach>

              <!-- Next -->
              <li class="${model.page == model.totalPages ? 'disabled' : ''}">
                <a href="<c:url value='/admin/event-${model.eventId}/ticket-type-list?page=${model.page + 1}'/>">»</a>
              </li>

            </ul>
          </c:if>

        </div>
      </div>
    </div>

  </div>
</div>
