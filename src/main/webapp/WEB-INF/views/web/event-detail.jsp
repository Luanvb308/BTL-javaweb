<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${eventDetail.name}</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>
        html {
            height: 100%;
        }

        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 40px;
            color: #ffffff; /* Chữ trắng */

            /* Lớp phủ màu đỏ đô bán trong suốt */
            background-color: rgba(58, 15, 15, 0.85);

            position: relative;
            min-height: 100vh;
            box-sizing: border-box;
        }

        /* Ảnh nền mờ */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;

            /* --- THAY ẢNH NỀN CỦA BẠN VÀO ĐÂY --- */
            /* Ảnh này chỉ là ví dụ, bạn hãy thay bằng URL ảnh của mình */
            background: url('${eventDetail.imageUrl}') no-repeat center center;
            background-size: cover;

            -webkit-filter: blur(10px);
            filter: blur(10px);
            transform: scale(1.1);
        }

        .detail-container {
            display: flex;
            gap: 40px;
            max-width: 1100px;
            margin: auto;
        }

        .poster-column {
            width: 40%;
        }

        .event-poster {
            width: 100%;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        .buy-button {
            width: 100%;
            padding: 15px;
            margin-top: 20px;
            font-size: 18px;
            /* Màu hồng magenta như trong hình */
            background: #e01e7a;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            text-transform: uppercase;
            font-weight: bold;
        }

        .info-column {
            width: 60%;
        }

        .status-tag {
            display: inline-block;
            padding: 6px 12px;
            /* Màu xanh lá nhạt như trong hình */
            background: #6aaa64;
            color: white;
            border-radius: 6px;
            margin-bottom: 15px;
            font-size: 14px;
            font-weight: bold;
        }

        .event-title {
            margin: 10px 0 25px 0;
            font-size: 32px;
            text-transform: uppercase;
            font-weight: bold;
            color: #ffffff;
        }

        .info-block {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .info-item {
            display: flex;
            gap: 20px;
            margin-bottom: 25px;
            font-size: 16px;
            align-items: flex-start;
        }

        .info-item i {
            font-size: 20px;
            color: #e0e0e0;
            margin-top: 5px;
            width: 20px;
            text-align: center;
        }

        .info-text strong {
            display: block;
            font-size: 17px;
            color: #ffffff;
            margin-bottom: 4px;
        }

        .info-text span {
            color: #e0e0e0; /* Màu chữ phụ xám nhạt */
        }

        /* --- CSS CHO MÔ TẢ (Giữ nguyên) --- */
        .description-block {
            margin-top: 30px;
            margin-bottom: 25px;
            border-top: 1px solid #7a7a7a; /* Đường kẻ phân cách */
            padding-top: 25px;
        }

        .description-block h3 {
            font-size: 18px;
            font-weight: bold;
            text-transform: uppercase;
            color: #ffffff;
            margin: 0 0 10px 0;
        }

        .description-block p {
            font-size: 16px;
            color: #e0e0e0;
            line-height: 1.6; /* Giãn dòng cho dễ đọc */
            margin: 0;
            /* Cho phép xuống dòng tự động từ \n trong database */
            white-space: pre-wrap;
        }
        /* --- KẾT THÚC CSS MÔ TẢ --- */


        .share-buttons {
            margin-top: 20px;
            display: flex;
            gap: 10px;
            /* --- THAY ĐỔI: Căn lề = 20px (width icon) + 20px (gap) --- */
            margin-left: 40px;
        }

        .share-btn {
            background: #4a4a4a;
            color: #fff;
            border-radius: 50%;
            /* --- THAY ĐỔI: Thu nhỏ nút --- */
            width: 32px;
            height: 32px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 15px; /* <-- Thu nhỏ icon */
            text-decoration: none;
        }
    </style>
</head>
<body>

<div class="detail-container">

    <div class="poster-column">

        <img class="event-poster"
             src="${eventDetail.imageUrl}"
             alt="${eventDetail.name}">

        <!-- Nếu CHƯA đăng nhập -->
        <c:if test="${pageContext.request.userPrincipal == null}">
            <a href="<c:url value='/login'/>">
                <button class="buy-button">
                    Đăng nhập để mua vé
                </button>
            </a>
        </c:if>

        <!-- Nếu ĐÃ đăng nhập -->
        <c:if test="${pageContext.request.userPrincipal != null}">
            <a  href="<c:url value='/event-${eventDetail.id}/ticket-type-list'/>">
                <button class="buy-button">
                    Mua ngay
                </button>
            </a>
        </c:if>


        <div class="description-block">
            <h3>Mô tả sự kiện</h3>
            <p>${eventDetail.description}</p>
        </div>
    </div>

    <div class="info-column">

        <span class="status-tag">Đang mở bán</span>

        <h1 class="event-title">${eventDetail.name}</h1>

        <ul class="info-block">

            <li class="info-item">
                <i class="fas fa-calendar-alt"></i>
                <div class="info-text">
                    <strong>
                        <%-- Giữ nguyên định dạng gốc của bạn --%>
                        <fmt:formatDate value="${eventDetail.date}" pattern="dd MMMM yyyy"/>
                    </strong>
                    <span>Từ 20:00</span>
                </div>
            </li>

            <li class="info-item">
                <i class="fas fa-map-marker-alt"></i>
                <div class="info-text">
                    <strong>${eventDetail.location}</strong>
                </div>
            </li>

            <li class="info-item">
                <i class="fas fa-dollar-sign"></i>
                <div class="info-text">
                    <strong>Giá vé</strong>
                    <span>
                        <fmt:formatNumber value="${eventDetail.maxPrice}" type="currency" currencySymbol="VNĐ"/> - <fmt:formatNumber value="${eventDetail.minPrice}" type="currency" currencySymbol="VNĐ"/>
                    </span>
                </div>
            </li>

        </ul>

        <div class="share-buttons">
            <a href="#" class="share-btn"><i class="fab fa-facebook-f"></i></a>
            <a href="#" class="share-btn"><i class="fab fa-twitter"></i></a>
            <a href="#" class="share-btn"><i class="fas fa-link"></i></a>
        </div>

    </div>

</div>

</body>
</html>