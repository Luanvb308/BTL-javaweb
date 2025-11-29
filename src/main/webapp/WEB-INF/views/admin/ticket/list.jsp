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
        <li>
          <a href="<c:url value='/admin/event-list'/>">Danh sách sự kiện</a>
        </li>
        <li class="active">Loại vé của sự kiện #${model.eventId}</li>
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

          <!-- Bảng danh sách loại vé -->
          <table class="table table-striped table-bordered table-hover">
            <thead>
            <tr>
              <th>ID</th>
              <th>Tên loại vé</th>
              <th>Giá</th>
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
                  <fmt:formatNumber value="${ticket.price}" pattern="#,###"/> đ
                </td>
                <td>${ticket.quantity}</td>

                <td>
                  <!-- Sửa -->
                  <a href="<c:url value='/admin/ticket-type-edit-${ticket.id}?eventId=${model.eventId}'/>"
                     class="btn btn-info btn-sm">
                    <i class="ace-icon fa fa-pencil"></i> Sửa
                  </a>

                  <!-- Xóa -->
                  <a href="<c:url value='/admin/ticket-type-delete-${ticket.id}?eventId=${model.eventId}'/>"
                     class="btn btn-danger btn-sm"
                     onclick="return confirm('Bạn có chắc muốn xóa loại vé này không?');">
                    <i class="ace-icon fa fa-trash"></i> Xóa
                  </a>
                </td>
              </tr>
            </c:forEach>
            </tbody>
          </table>

          <!-- Phân trang (nếu có DisplayTagUtils hỗ trợ) -->
          <c:if test="${model.totalPages > 1}">
            <ul class="pagination">

              <!-- Previous -->
              <li class="${model.page == 1 ? 'disabled' : ''}">
                <a href="<c:url value='/admin/event-${model.eventId}/ticket-type-list?page=${model.page - 1}'/>">«</a>
              </li>

              <!-- Numbered pages -->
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
