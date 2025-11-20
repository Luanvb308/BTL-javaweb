<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chọn Vé - ${eventDetail.name}</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <style>
        /* CSS Tùy chỉnh */
        :root {
            --primary-pink: #e01e7a; /* Màu hồng đậm cho nút */
            --dark-blue: #3b5998; /* Màu xanh đậm cho bước Active */
            --time-red: #dc3545; /* Màu đỏ cho Timer */
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #fff;
            color: #333;
            /* Đảm bảo có padding dưới cùng cho footer cố định */
            padding-bottom: 80px;
        }

        /* Header Navigation (Top Bar) */
        .header-top {
            background-color: #fff;
            border-bottom: 1px solid #eee;
            padding: 10px 0;
        }

        .header-top .logo {
            font-size: 1.5rem;
            font-weight: bold;
            color: #000;
        }

        .user-info {
            font-size: 0.9rem;
        }

        /* Progress Bar */
        .progress-bar-cticket {
            margin-top: 20px;
            padding: 20px 0;
            border-bottom: 1px solid #eee;
        }

        .progress-bar-cticket .step {
            display: flex;
            align-items: center;
            font-size: 0.9rem;
            font-weight: 500;
            color: #ccc;
        }

        .progress-bar-cticket .step-icon {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin-right: 8px;
            border: 2px solid #ccc;
            background-color: #fff;
        }

        .progress-bar-cticket .active .step-icon {
            background-color: var(--dark-blue);
            border-color: var(--dark-blue);
            color: #fff;
        }

        .progress-bar-cticket .active {
            color: var(--dark-blue);
        }

        /* Event Info Strip */
        .event-info-strip {
            background-color: #f7f7f7;
            padding: 10px 0;
            font-size: 0.85rem;
            color: #555;
            border-bottom: 1px solid #eee;
        }

        /* Seat Map Container */
        .seat-map-container img {
            max-width: 100%;
            height: auto;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        /* Ticket Item Styles */
        .ticket-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #eee;
        }

        .ticket-item .price {
            font-size: 1rem;
            font-weight: bold;
            color: #000;
        }

        .ticket-item .ticket-name {
            font-weight: bold;
        }

        .ticket-item .status-sold-out {
            color: var(--time-red);
            font-weight: 600;
            font-size: 0.9rem;
        }

        /* Footer/Checkout button */
        .checkout-footer {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background-color: #fff;
            padding: 15px 0;
            border-top: 1px solid #eee;
            box-shadow: 0 -2px 10px rgba(0, 0, 0, 0.05);
            z-index: 1000;
        }

        .btn-continue {
            background-color: var(--primary-pink);
            border-color: var(--primary-pink);
            color: #fff;
            padding: 10px 30px;
            font-size: 1rem;
            font-weight: bold;
            border-radius: 5px;
            min-width: 150px;
        }

        .btn-continue:hover:not(:disabled) {
            background-color: #c91867;
            border-color: #c91867;
            color: #fff;
        }

        .btn-continue:disabled {
            background-color: #cccccc !important;
            border-color: #cccccc !important;
            cursor: not-allowed;
        }

        .time-remaining {
            font-size: 1.5rem;
            font-weight: bold;
            color: var(--time-red);
        }
    </style>
</head>
<body>
<form id="ticketForm" action="/nhap-thong-tin" method="GET">

    <header class="header-top">
        <div class="container-fluid px-5">
            <div class="d-flex justify-content-between align-items-center">
                <div class="logo">CTicket</div>
                <div class="d-flex align-items-center user-info">
                    <span class="me-3"><i class="fas fa-user-circle"></i> <c:out value="${pageContext.request.userPrincipal.name != null ? pageContext.request.userPrincipal.name : 'Khách'}" /></span>
                    <span class="me-3">|</span>
                    <span class="me-2"><i class="fas fa-globe"></i> VN</span>
                    <i class="fas fa-caret-down"></i>
                </div>
            </div>
        </div>
    </header>

    <div class="container-fluid px-5 progress-bar-cticket">
        <div class="row align-items-center">
            <div class="col-8">
                <div class="d-flex">
                    <div class="step active me-4">
                        <span class="step-icon">1</span>
                        Chọn vé
                    </div>
                    <div class="step me-4">
                        <span class="step-icon">2</span>
                        Nhập thông tin
                    </div>
                    <div class="step me-4">
                        <span class="step-icon">3</span>
                        Thanh toán
                    </div>
                </div>
            </div>
            <div class="col-4 text-end">
                <small class="text-muted me-2">Thời gian đặt vé còn lại:</small>
                <span class="time-remaining" id="timer">09:59</span>
            </div>
        </div>
    </div>

    <div class="event-info-strip">
        <div class="container-fluid px-5">
            <i class="fas fa-calendar-alt me-2"></i>
            <fmt:formatDate value="${eventDetail.date}" pattern="EEEE, dd/MM/yyyy"/> - 18:00
            <span class="mx-3">|</span>
            <i class="fas fa-map-marker-alt me-2"></i> ${eventDetail.location}
        </div>
    </div>

    <div class="container-fluid px-5 main-content-area">
        <div class="row pt-4">

            <div class="col-lg-6 seat-map-container">
                <div class="text-center">
                    <img src="${eventDetail.imageUrl}" alt="Seat Map" class="img-fluid">
                </div>

                <div class="mt-3">
                    <p class="mb-1 fw-bold">${eventDetail.name}</p>
                    <small class="text-muted">
                        <fmt:formatDate value="${eventDetail.date}" pattern="EEEE, dd/MM/yyyy"/> - 18:00 |
                        ${eventDetail.location}
                    </small>
                </div>
            </div>

            <div class="col-lg-6 ticket-selection-area">

                <%-- Header chọn ngày/giờ --%>
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <p class="fw-bold mb-0">
                        <fmt:formatDate value="${eventDetail.date}" pattern="EEEE, dd/MM/yyyy"/> - 18:00
                    </p>
                    <a href="/su-kien/${eventDetail.id}" class="btn btn-sm btn-outline-secondary">Thay đổi</a>
                </div>

                <%-- Header danh sách vé --%>
                <div class="row fw-bold border-bottom pb-2 mb-3">
                    <div class="col-7">Loại vé</div>
                    <div class="col-5 text-end">Số lượng</div>
                </div>

                <%-- Danh sách các loại vé (TicketType) --%>
                <div class="ticket-list">
                    <c:choose>
                        <c:when test="${not empty eventDetail.ticketTypes}">
                            <c:forEach var="ticketType" items="${eventDetail.ticketTypes}" varStatus="loop">
                                <div class="ticket-item">
                                    <div>
                                        <p class="mb-0 ticket-name">${ticketType.name}</p>
                                        <span class="price">
                                            <fmt:formatNumber value="${ticketType.price}" type="currency" currencySymbol="VNĐ"/>
                                        </span>
                                    </div>
                                    <div class="text-end">
                                            <%-- Giả định vé luôn còn hàng để cho phép chọn (vì không có thông tin tồn kho) --%>
                                            <%-- Thay thế bằng logic kiểm tra tồn kho nếu có --%>
                                        <select class="form-select form-select-sm w-auto d-inline-block ticket-quantity"
                                                name="ticket_quantity_${ticketType.id}"
                                                data-price="${ticketType.price}"
                                                data-id="${ticketType.id}"
                                                style="min-width: 80px;">
                                            <option value="0">0</option>
                                            <c:forEach begin="1" end="5" var="i">
                                                <option value="${i}">${i}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <p class="alert alert-warning mt-3">Sự kiện chưa có loại vé nào được cấu hình.</p>
                        </c:otherwise>
                    </c:choose>
                </div>

                <%-- Truyền ID sự kiện để trang sau biết đang xử lý sự kiện nào --%>
                <input type="hidden" name="eventId" value="${eventDetail.id}">
            </div>
        </div>
    </div>
</form>

<div class="checkout-footer">
    <div class="container-fluid px-5">
        <div class="d-flex justify-content-between align-items-center">
            <div class="d-flex flex-column">
                <p class="mb-0 text-muted">Vé đã chọn</p>
                <p class="mb-0 fw-bold fs-5" id="totalSummary">0 vé / 0 VNĐ</p>
            </div>
            <button class="btn btn-continue" id="btnContinue" disabled form="ticketForm">Tiếp tục</button>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const quantitySelectors = document.querySelectorAll('.ticket-quantity');
        const totalSummary = document.getElementById('totalSummary');
        const btnContinue = document.getElementById('btnContinue');
        const ticketForm = document.getElementById('ticketForm');

        // Hàm định dạng tiền tệ
        const formatCurrency = (amount) => {
            return new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(amount);
        };

        // Hàm tính toán tổng tiền và cập nhật giao diện
        const updateSummary = () => {
            let totalQuantity = 0;
            let totalPrice = 0;
            let selectedTickets = [];

            quantitySelectors.forEach(select => {
                const quantity = parseInt(select.value);
                const price = parseFloat(select.getAttribute('data-price'));
                const ticketId = select.getAttribute('data-id');

                if (quantity > 0) {
                    totalQuantity += quantity;
                    totalPrice += quantity * price;

                    // Thêm input ẩn để gửi ID và Số lượng của loại vé đã chọn
                    selectedTickets.push({ id: ticketId, quantity: quantity });
                }
            });

            // Cập nhật giao diện
            totalSummary.textContent = `${totalQuantity} vé / ${formatCurrency(totalPrice)}`;

            // Cập nhật trạng thái nút Tiếp tục
            btnContinue.disabled = totalQuantity === 0;

            // Xóa các input ẩn cũ
            document.querySelectorAll('.hidden-ticket-input').forEach(input => input.remove());

            // Thêm các input ẩn mới cho các loại vé đã chọn
            selectedTickets.forEach(ticket => {
                const idInput = document.createElement('input');
                idInput.type = 'hidden';
                idInput.name = `ticketTypeId`;
                idInput.value = ticket.id;
                idInput.classList.add('hidden-ticket-input');
                ticketForm.appendChild(idInput);

                const quantityInput = document.createElement('input');
                quantityInput.type = 'hidden';
                quantityInput.name = `quantity`;
                quantityInput.value = ticket.quantity;
                quantityInput.classList.add('hidden-ticket-input');
                ticketForm.appendChild(quantityInput);
            });
        };

        // Thêm sự kiện lắng nghe thay đổi số lượng
        quantitySelectors.forEach(select => {
            select.addEventListener('change', updateSummary);
        });

        // Khởi tạo lần đầu để hiển thị 0/0
        updateSummary();

        // Logic Timer (Giả lập)
        let time = 9 * 60 + 59; // 9 phút 59 giây
        const timerElement = document.getElementById('timer');

        const countdown = setInterval(() => {
            const minutes = Math.floor(time / 60);
            let seconds = time % 60;
            seconds = seconds < 10 ? '0' + seconds : seconds;

            timerElement.textContent = `${minutes}:${seconds}`;
            time--;

            if (time < 0) {
                clearInterval(countdown);
                timerElement.textContent = '00:00';
                alert('Thời gian giữ vé đã hết. Vui lòng chọn lại.');
                // Tùy chọn: Tải lại trang hoặc vô hiệu hóa việc chọn vé
            }
        }, 1000);
    });
</script>
</body>
</html>