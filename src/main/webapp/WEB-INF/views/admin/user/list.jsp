<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<div class="main-content">
  <div class="main-content-inner">
    <!-- Breadcrumb -->
    <div class="breadcrumbs ace-save-state" id="breadcrumbs">
      <ul class="breadcrumb">
        <li>
          <i class="ace-icon fa fa-home home-icon"></i>
          <a href="#">Trang chủ</a>
        </li>
        <li class="active">Danh sách người dùng</li>
      </ul>
    </div>

    <!-- Page Content -->
    <div class="page-content">
      <div class="row">
        <div class="col-xs-12">

          <!-- Nút thêm mới người dùng -->
          <a href="<c:url value='/admin/user-edit'/>" class="btn btn-success" style="margin-bottom:10px;">
            <i class="ace-icon fa fa-plus"></i> Thêm mới
          </a>

          <!-- Bảng danh sách người dùng -->
          <table class="table table-striped table-bordered table-hover">
            <thead>
            <tr>
              <th>ID</th>
              <th>Username</th>
              <th>Họ tên</th>
              <th>Vai trò</th>
              <th>Trạng thái</th>
              <th>Hành động</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="user" items="${model.listResult}">
              <tr>
                <td>${user.id}</td>
                <td>${user.userName}</td>
                <td>${user.fullName}</td>
                <td>
                  <c:forEach var="entry" items="${user.roleDTOs}">
                    <span class="label label-info">${entry.value}</span>
                  </c:forEach>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${user.status == 1}">Kích hoạt</c:when>
                    <c:otherwise>Chưa kích hoạt</c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <a href="<c:url value='/admin/user-edit-${user.id}'/>" class="btn btn-info btn-sm">
                    <i class="ace-icon fa fa-pencil"></i> Sửa
                  </a>
                </td>
              </tr>
            </c:forEach>
            </tbody>
          </table>

          <!-- Phân trang -->
          <c:if test="${model.totalPages > 1}">
            <ul class="pagination">
              <li class="${model.page == 1 ? 'disabled' : ''}">
                <a href="<c:url value='/admin/user-list?page=${model.page - 1}&searchValue=${model.searchValue}'/>">«</a>
              </li>
              <c:forEach var="i" begin="1" end="${model.totalPages}">
                <li class="${i == model.page ? 'active' : ''}">
                  <a href="<c:url value='/admin/user-list?page=${i}&searchValue=${model.searchValue}'/>">${i}</a>
                </li>
              </c:forEach>
              <li class="${model.page == model.totalPages ? 'disabled' : ''}">
                <a href="<c:url value='/admin/user-list?page=${model.page + 1}&searchValue=${model.searchValue}'/>">»</a>
              </li>
            </ul>
          </c:if>

        </div>
      </div>
    </div>
  </div>
</div>
