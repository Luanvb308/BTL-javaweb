<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chọn vé - ${event.name}</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* CSS CŨ */
        .qty-box { display: flex; align-items: center; gap: 10px; }
        .qty-btn { width: 32px; height: 32px; border-radius: 5px; border: 1px solid #999; display: flex; align-items: center; justify-content: center; cursor: pointer; font-size: 18px; select-user: none; }
        .qty-input { width: 45px; text-align: center; font-size: 16px; padding: 5px 0; }

        .continue-btn {
            width: 100%; padding: 14px; border-radius: 8px; border: none;
            background: #ccc; color: #fff; font-size: 18px; font-weight: bold;
            cursor: not-allowed; transition: background 0.3s;
        }
        .continue-btn.active { background: #ff4d4f; cursor: pointer; }

        /* CSS TÓM TẮT */
        .summary-section {
            background-color: #f8f9fa;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 15px;
            font-size: 14px;
            display: none;
            border: 1px dashed #ccc;
        }
        .summary-item { display: flex; justify-content: space-between; margin-bottom: 5px; color: #555; }

        /* CSS MỚI: Định dạng dòng tổng tiền */
        .summary-total {
            border-top: 1px solid #ddd;
            margin-top: 8px;
            padding-top: 8px;
            display: flex; justify-content: space-between;
            font-weight: bold; font-size: 16px; color: #ff4d4f;
        }

        .left-panel img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 10px;
            display: block;
        }
    </style>
</head>

<body>

<header class="top-header">
    <div class="header-left">
        <span class="back-btn"><i class="fas fa-chevron-left"></i></span>
        <div class="steps">
            <div class="step-item active"><span class="step-circle">1</span> Chọn vé</div>
            <div class="step-item"><i class="fas fa-chevron-right" style="font-size: 10px; color: #ccc; margin: 0 5px;"></i></div>
            <div class="step-item"><span class="step-circle">2</span> Nhập thông tin</div>
            <div class="step-item"><i class="fas fa-chevron-right" style="font-size: 10px; color: #ccc; margin: 0 5px;"></i></div>
            <div class="step-item"><span class="step-circle">3</span> Thanh toán</div>
        </div>
    </div>
</header>

<div class="info-bar">
    <span class="event-name-highlight">${event.name}</span>
    <span><i class="far fa-calendar-alt"></i> ${event.date}</span>
    <span><i class="fas fa-map-marker-alt"></i> ${event.location}</span>
</div>

<div class="main-container">
    <div class="left-panel">
        <img src="${event.imageUrl}" alt="${event.name}">
    </div>

    <div class="right-panel">
        <div class="ticket-list-container">
            <div class="section-title">
                <span>Loại vé</span>
                <span>Số lượng</span>
            </div>

            <c:forEach var="item" items="${model.listResult}">
                <fmt:formatNumber var="cleanPrice" value="${item.price}" pattern="#" />

                <div class="ticket-item" id="ticket-row-${item.id}" data-name="${item.name}" data-price="${cleanPrice}">
                    <div class="ticket-info">
                        <h4>${item.name}</h4>
                        <div class="ticket-price">
                            <fmt:formatNumber value="${item.price}" type="number"/> VNĐ
                        </div>
                        <div class="ticket-quantity">Còn lại: ${item.quantity}</div>
                    </div>

                    <div class="qty-box">
                        <div class="qty-btn" onclick="changeQty(${item.id}, -1)">−</div>
                        <input id="qty-${item.id}" class="qty-input" type="text" value="0" readonly>
                        <div class="qty-btn" onclick="changeQty(${item.id}, 1)">+</div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <div class="booking-footer">
            <div class="footer-header">
                <h4><i class="fas fa-chevron-down"></i> Vé đã chọn</h4>
            </div>

            <div id="order-summary" class="summary-section"></div>

            <form action="<c:url value='/pay'/>" method="post">
                <input type="hidden" id="ticketData" name="ticketData" value="${ticketData}" />

                <button type="submit" class="continue-btn" id="continueBtn" disabled>
                    Tiếp tục
                </button>
            </form>
        </div>
    </div>
</div>

<script>
    let ticketMap = {};

    function changeQty(id, step) {
        let input = document.getElementById("qty-" + id);
        let value = parseInt(input.value);
        value += step;
        if (value < 0) value = 0;

        input.value = value;

        if (value > 0) {
            ticketMap[id] = value;
        } else {
            delete ticketMap[id];
        }

        updateUI();
    }

    function updateUI() {
        const summaryContainer = document.getElementById("order-summary");
        const btn = document.getElementById("continueBtn");
        const dataInput = document.getElementById("ticketData");

        let htmlContent = '';
        let grandTotal = 0;
        let totalQty = 0;

        for (let [id, qty] of Object.entries(ticketMap)) {
            if (qty > 0) {
                totalQty += qty;

                const rowElement = document.getElementById("ticket-row-" + id);
                const name = rowElement.getAttribute("data-name");

                // Lấy giá tiền và xử lý lỗi nếu không đọc được số
                let price = parseFloat(rowElement.getAttribute("data-price"));
                if(isNaN(price)) price = 0;

                const totalItemPrice = price * qty;
                grandTotal += totalItemPrice;

                // SỬA 3: Thêm dấu gạch chéo ngược \ trước các biến
                // để JSP không can thiệp, để dành cho Javascript xử lý
                htmlContent += `
                    <div class="summary-item">
                        <span>\${name} (x\${qty})</span>
                        <span>\${totalItemPrice.toLocaleString('vi-VN')} đ</span>
                    </div>
                `;
            }
        }

        // Cập nhật Input ẩn
        if (dataInput) dataInput.value = JSON.stringify(ticketMap);

        if (totalQty > 0) {
            // SỬA 4: Thêm dấu \ trước ${grandTotal}
            htmlContent += `
                <div class="summary-total">
                    <span>Tổng cộng:</span>
                    <span>\${grandTotal.toLocaleString('vi-VN')} VNĐ</span>
                </div>
            `;

            summaryContainer.innerHTML = htmlContent;
            summaryContainer.style.display = "block";

            btn.classList.add("active");
            btn.disabled = false;
            btn.style.cursor = "pointer";
            btn.innerHTML = "Tiếp tục";

        } else {
            summaryContainer.innerHTML = "";
            summaryContainer.style.display = "none";

            btn.classList.remove("active");
            btn.disabled = true;
            btn.style.cursor = "not-allowed";
            btn.innerHTML = "Tiếp tục";

            if (dataInput) dataInput.value = "";
        }
    }
</script>

</body>
</html>