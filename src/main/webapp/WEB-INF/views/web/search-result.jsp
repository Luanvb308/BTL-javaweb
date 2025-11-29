<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kết quả tìm kiếm: ${currentKeyword}</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>

    </style>
</head>
<body>

<%-- <jsp:include page="/common/header.jsp" /> --%>

<div class="container">



    <h1 class="search-title">
        <c:choose>
            <c:when test="${not empty newestEvents}">
                ${newestEvents.size()} kết quả tìm kiếm cho "${currentKeyword}"
            </c:when>
            <c:otherwise>
                0 kết quả tìm kiếm cho "${currentKeyword}"
            </c:otherwise>
        </c:choose>
    </h1>

    <div class="status-tabs">
        <div class="tab-item active">Tất cả</div>
        <div class="tab-item">Chờ mở bán</div>
        <div class="tab-item">Đang mở bán</div>
        <div class="tab-item">Đã bán hết vé</div>
        <div class="tab-item">Đã đóng</div>
    </div>

    <div class="event-grid">
        <c:forEach var="item" items="${newestEvents}">

            <a href="<c:url value='/trang-chu/event-detail/${item.id}'/>" class="event-card">

                <div class="img-wrapper">
                    <c:choose>
                        <c:when test="${item.maxTicket <= 0}">
                            <span class="status-badge">Đã bán hết</span>
                        </c:when>
                        <c:otherwise>
                            <span class="status-badge">Đang mở bán</span>
                        </c:otherwise>
                    </c:choose>

                    <img src="${not empty item.imageUrl ? item.imageUrl : 'https://via.placeholder.com/400x250'}" alt="${item.name}">
                </div>

                <div class="card-content">
                    <c:choose>
                        <c:when test="${item.eventTypeId == 2}"> <span class="category-tag tag-green">Fan Meeting</span>
                        </c:when>
                        <c:when test="${item.eventTypeId == 3}"> <span class="category-tag">Merchandise</span>
                        </c:when>
                        <c:when test="${item.eventTypeId == 5}"> <span class="category-tag tag-gray">Thể thao</span>
                        </c:when>
                        <c:otherwise>
                            <span class="category-tag">Sự kiện</span>
                        </c:otherwise>
                    </c:choose>

                    <div class="card-location">
                            ${not empty item.location ? item.location : 'Việt Nam'},
                        <fmt:formatDate value="${item.date}" pattern="dd.MM"/>
                    </div>

                    <h3 class="card-title">${item.name}</h3>
                </div>
            </a>

        </c:forEach>
    </div>

    <c:if test="${not empty newestEvents}">
        <div class="load-more-container">
            <button class="btn-load-more">Xem thêm</button>
        </div>
    </c:if>

</div>

<%-- <jsp:include page="/common/footer.jsp" /> --%>

</body>
</html>