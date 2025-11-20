<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang chủ</title>

</head>
<body>

<main class="page-content">

    <section class="hero-banner">
        <img src="https://viet-power.vn/wp-content/uploads/2024/06/banner-su-kien-2.jpg" alt="Hero Banner">
    </section>

    <section class="event-section">
        <h2>Sự kiện</h2>

        <nav class="event-tabs">
            <ul>
                <li><a href="${pageContext.request.contextPath}/trang-chu/0"
                       class="${activeTypeId == 0 ? 'active' : ''}">Tất cả</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/1"
                       class="${activeTypeId == 1 ? 'active' : ''}">Nhạc sống</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/2"
                       class="${activeTypeId == 2 ? 'active' : ''}">Fan Meeting</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/3"
                       class="${activeTypeId == 3 ? 'active' : ''}">Merchandise</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/4"
                       class="${activeTypeId == 4 ? 'active' : ''}">Sân khấu & Nghệ thuật</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/5"
                       class="${activeTypeId == 5 ? 'active' : ''}">Thể thao</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/6"
                       class="${activeTypeId == 6 ? 'active' : ''}">Hội thảo & Cộng đồng</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/7"
                       class="${activeTypeId == 7 ? 'active' : ''}">Khoá học</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/8"
                       class="${activeTypeId == 8 ? 'active' : ''}">Nightlife</a></li>
                <li><a href="${pageContext.request.contextPath}/trang-chu/9"
                       class="${activeTypeId == 9 ? 'active' : ''}">Livestream</a></li>
            </ul>
        </nav>

        <div class="product-grid">
            <c:forEach var="item" items="${newestEvents}">
                <a class="card-link" href="<c:url value='/trang-chu/event-detail/${item.id}'/> ">
                    <div class="product-card">
                        <div class="card-image">
                            <img src="${item.imageUrl}" alt="${item.name}">
                        </div>
                        <div class="card-content">
                    <span class="card-category">
                        <c:choose>
                            <c:when test="${item.eventTypeId == 1}">Nhạc sống</c:when>
                            <c:when test="${item.eventTypeId == 2}">Fan Meeting</c:when>
                            <c:when test="${item.eventTypeId == 3}">Mẻchandise</c:when>
                            <c:when test="${item.eventTypeId == 4}">Sân khấu & Nghệ thuật</c:when>
                            <c:when test="${item.eventTypeId == 5}">Thể thao</c:when>
                            <c:when test="${item.eventTypeId == 6}">Hội thảo & Cộng đồng</c:when>
                            <c:when test="${item.eventTypeId == 7}">Khoá Học</c:when>
                            <c:when test="${item.eventTypeId == 8}">Nightlife</c:when>
                            <c:when test="${item.eventTypeId == 9}">Livestream</c:when>

                        </c:choose>
                    </span>
                            <span class="card-location">
                        ${item.location}, <fmt:formatDate value="${item.date}" pattern="dd-MM-yyyy"/>
                    </span>
                            <h3 class="card-title">${item.name}</h3>
                        </div>
                    </div>
                </a>
            </c:forEach>
        </div>
    </section>

</main>
</body>
</html>
