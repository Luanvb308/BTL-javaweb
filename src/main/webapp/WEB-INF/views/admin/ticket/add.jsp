<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<div class="main-content">
    <div class="main-content-inner">
        <div class="breadcrumbs ace-save-state" id="breadcrumbs">
            <ul class="breadcrumb">
                <li><i class="ace-icon fa fa-home home-icon"></i><a href="<c:url value='/admin/home'/>">Trang chủ</a></li>
                <li><a href="<c:url value='/admin/event-list'/>">Danh sách sự kiện</a></li>
                <li class="active">
                    <c:if test="${not empty model.id}">Sửa loại vé</c:if>
                    <c:if test="${empty model.id}">Thêm loại vé mới</c:if>
                </li>
            </ul>
        </div>

        <div class="page-content">
            <div class="row">
                <div class="col-xs-12">

                    <%-- HIỂN THỊ THÔNG BÁO (TỪ initMessageResponse) --%>
                    <c:if test="${not empty messageResponse}">
                        <div class="alert alert-${alert}">${messageResponse}</div>
                    </c:if>

                    <h3 class="header smaller lighter blue">
                        <c:if test="${not empty model.id}">Sửa thông tin loại vé: ${model.name}</c:if>
                        <c:if test="${empty model.id}">Thêm loại vé mới</c:if>
                    </h3>

                    <form action="<c:url value='/admin/ticket-type-save'/>" method="POST" id="formSubmit">

                        <%-- HIDDEN FIELD: ID của Loại vé (cho Update) --%>
                        <input type="hidden" id="id" name="id" value="${model.id}"/>

                        <%-- HIDDEN FIELD: ID của Sự kiện (Quan trọng cho liên kết và chuyển hướng) --%>
                        <input type="hidden" id="eventId" name="eventId" value="${model.eventId}"/>

                        <div class="form-group">
                            <label for="name">Hạng vé:</label>
                            <input type="text" class="form-control" id="name" name="name" value="${model.name}" required>
                        </div>

                        <div class="form-group">
                            <label for="price">Giá vé (VNĐ):</label>
                            <%-- Sử dụng type=number và step để cho phép số thập phân nếu cần cho giá --%>
                            <input type="number" step="1" class="form-control" id="price" name="price" value="${model.price}" required>
                        </div>

                        <div class="form-group">
                            <label for="quantity">Số lượng vé tối đa:</label>
                            <input type="number" class="form-control" id="quantity" name="quantity" value="${model.quantity}" required>
                        </div>

                        <div class="clearfix form-actions">
                            <div class="col-md-offset-3 col-md-9">
                                <button class="btn btn-info" type="submit">
                                    <i class="ace-icon fa fa-check bigger-110"></i> Lưu lại
                                </button>

                                &nbsp; &nbsp; &nbsp;
                                <button class="btn" type="reset">
                                    <i class="ace-icon fa fa-undo bigger-110"></i> Hủy
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>