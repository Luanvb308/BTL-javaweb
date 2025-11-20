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
        <li class="active">Danh sách voucher</li>
      </ul>
    </div>

    <div class="page-content">
      <div class="row">
        <div class="col-xs-12">

          <!-- Nút thêm voucher -->
          <a href="<c:url value='/admin/voucher-add'/>" class="btn btn-success" style="margin-bottom:10px;">
            <i class="ace-icon fa fa-plus"></i> Thêm mới
          </a>

          <!-- Bảng voucher -->
          <table class="table table-striped table-bordered table-hover">
            <thead>
            <tr>
              <th>ID</th>
              <th>Tên voucher</th>
              <th>Giảm (%)</th>
              <th>Bắt đầu</th>
              <th>Kết thúc</th>
              <th>Trạng thái</th>
              <th>Hành động</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="vc" items="${model.listResult}">
              <tr>
                <td>${vc.id}</td>
                <td>${vc.name}</td>
                <td>${vc.discountPercentage}%</td>
                <td><fmt:formatDate value="${vc.startDate}" pattern="dd/MM/yyyy"/></td>
                <td><fmt:formatDate value="${vc.endDate}" pattern="dd/MM/yyyy"/></td>

                <td>
                  <span class="label label-${vc.status == 1 ? 'success' : 'danger'}">
                      ${vc.status == 1 ? 'Hoạt động' : 'Không hoạt động'}
                  </span>
                </td>

                <td>
                  <a href="<c:url value='/admin/voucher-edit-${vc.id}'/>" class="btn btn-info btn-sm">
                    <i class="ace-icon fa fa-pencil"></i> Sửa
                  </a>

                  <a href="<c:url value='/admin/voucher-delete-${vc.id}'/>"
                     onclick="return confirm('Bạn có chắc muốn xóa voucher này không?');"
                     class="btn btn-danger btn-sm">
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

              <li class="${model.page == 1 ? 'disabled' : ''}">
                <a href="<c:url value='/admin/voucher-list?page=${model.page - 1}'/>">«</a>
              </li>

              <c:forEach var="i" begin="1" end="${model.totalPages}">
                <li class="${i == model.page ? 'active' : ''}">
                  <a href="<c:url value='/admin/voucher-list?page=${i}'/>">${i}</a>
                </li>
              </c:forEach>

              <li class="${model.page == model.totalPages ? 'disabled' : ''}">
                <a href="<c:url value='/admin/voucher-list?page=${model.page + 1}'/>">»</a>
              </li>

            </ul>
          </c:if>

        </div>
      </div>
    </div>
  </div>
</div>
